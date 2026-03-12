from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
from fastapi.templating import Jinja2Templates
from app.web.routes import router as web_router

app = FastAPI(title="PointsWallet")

app.mount("/static", StaticFiles(directory="app/static"), name="static")
app.include_router(web_router)


@app.get("/health")
def health():
    return {"status": "ok"}
