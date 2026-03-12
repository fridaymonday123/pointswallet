"""Initial tables

Revision ID: 0001
Revises:
Create Date: 2026-03-12
"""
from typing import Sequence, Union
from alembic import op
import sqlalchemy as sa

revision: str = "0001"
down_revision: Union[str, None] = None
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.create_table(
        "program_categories",
        sa.Column("id", sa.Integer, primary_key=True),
        sa.Column("name", sa.String(50), nullable=False, unique=True),
        sa.Column("display_order", sa.Integer),
    )
    op.create_table(
        "loyalty_programs",
        sa.Column("id", sa.Integer, primary_key=True),
        sa.Column("name", sa.String(200), nullable=False),
        sa.Column("category_id", sa.Integer, sa.ForeignKey("program_categories.id")),
        sa.Column("currency_name", sa.String(100)),
        sa.Column("estimated_cpp", sa.Numeric(10, 4)),
        sa.Column("website", sa.String(500)),
        sa.Column("notes", sa.Text),
        sa.Column("is_active", sa.Boolean, default=True),
        sa.Column("display_order", sa.Integer),
    )
    op.create_table(
        "card_issuers",
        sa.Column("id", sa.Integer, primary_key=True),
        sa.Column("name", sa.String(200), nullable=False, unique=True),
        sa.Column("website", sa.String(500)),
        sa.Column("display_order", sa.Integer),
    )
    op.create_table(
        "credit_cards",
        sa.Column("id", sa.Integer, primary_key=True),
        sa.Column("issuer_id", sa.Integer, sa.ForeignKey("card_issuers.id")),
        sa.Column("card_name", sa.String(300), nullable=False),
        sa.Column("annual_fee", sa.Numeric(10, 2)),
        sa.Column("network", sa.String(50)),
        sa.Column("is_active", sa.Boolean, default=True),
        sa.Column("display_order", sa.Integer),
    )
    op.create_table(
        "card_program_links",
        sa.Column("id", sa.Integer, primary_key=True),
        sa.Column("credit_card_id", sa.Integer, sa.ForeignKey("credit_cards.id")),
        sa.Column("loyalty_program_id", sa.Integer, sa.ForeignKey("loyalty_programs.id")),
        sa.Column("is_primary", sa.Boolean, default=False),
        sa.Column("earn_rate_description", sa.Text),
    )
    op.create_table(
        "point_balances",
        sa.Column("id", sa.Integer, primary_key=True),
        sa.Column("loyalty_program_id", sa.Integer, sa.ForeignKey("loyalty_programs.id")),
        sa.Column("balance", sa.Numeric(12, 2), default=0),
        sa.Column("last_updated", sa.DateTime, server_default=sa.func.now()),
        sa.Column("notes", sa.Text),
    )
    op.create_table(
        "point_transactions",
        sa.Column("id", sa.Integer, primary_key=True),
        sa.Column("loyalty_program_id", sa.Integer, sa.ForeignKey("loyalty_programs.id")),
        sa.Column("amount", sa.Numeric(12, 2)),
        sa.Column("description", sa.String(500)),
        sa.Column("transaction_date", sa.Date),
        sa.Column("created_at", sa.DateTime, server_default=sa.func.now()),
    )


def downgrade() -> None:
    op.drop_table("point_transactions")
    op.drop_table("point_balances")
    op.drop_table("card_program_links")
    op.drop_table("credit_cards")
    op.drop_table("card_issuers")
    op.drop_table("loyalty_programs")
    op.drop_table("program_categories")
