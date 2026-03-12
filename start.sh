#!/bin/sh
set -eu

echo "[start] PointsWallet starting..."

# Wait for database to be ready
python -c "
import os, time
from sqlalchemy import create_engine, text
db_url = os.getenv('DATABASE_URL')
if not db_url:
    raise SystemExit('DATABASE_URL not set')
engine = create_engine(db_url, pool_pre_ping=True)
for i in range(60):
    try:
        with engine.connect() as c:
            c.execute(text('SELECT 1'))
        print('[start] DB ready')
        break
    except Exception:
        time.sleep(1)
else:
    raise SystemExit('[start] DB not ready after 60s')
"

echo "[start] Running migrations..."
alembic upgrade head

# Seed data if tables are empty (first run only)
python -c "
from app.db.session import SessionLocal
from app.models.models import LoyaltyProgram
db = SessionLocal()
count = db.query(LoyaltyProgram).count()
db.close()
if count == 0:
    print('[start] Empty database — seeding...')
    import subprocess, os
    from urllib.parse import urlparse
    u = urlparse(os.getenv('DATABASE_URL'))
    env = {**os.environ, 'PGPASSWORD': u.password or ''}
    subprocess.run([
        'psql', '-U', u.username or 'postgres',
        '-h', u.hostname or 'localhost',
        '-p', str(u.port or 5432),
        '-d', u.path.lstrip('/'),
        '-f', 'data/seed.sql',
    ], env=env, check=True)
    print('[start] Data seeded.')
else:
    print(f'[start] Already has {count} programs — skipping seed.')
"

echo "[start] Starting uvicorn..."
if [ "${ENV:-}" = "dev" ]; then
  exec uvicorn app.main:app --host 0.0.0.0 --port 8000 --proxy-headers --reload
else
  exec uvicorn app.main:app --host 0.0.0.0 --port 8000 --proxy-headers
fi
