from datetime import date, datetime
from decimal import Decimal
from sqlalchemy import (
    Boolean, Column, Date, DateTime, ForeignKey, Integer, Numeric, String, Text,
    func,
)
from sqlalchemy.orm import relationship
from app.db.base import Base


class ProgramCategory(Base):
    __tablename__ = "program_categories"

    id = Column(Integer, primary_key=True)
    name = Column(String(50), nullable=False, unique=True)
    display_order = Column(Integer)

    programs = relationship("LoyaltyProgram", back_populates="category")


class LoyaltyProgram(Base):
    __tablename__ = "loyalty_programs"

    id = Column(Integer, primary_key=True)
    name = Column(String(200), nullable=False)
    category_id = Column(Integer, ForeignKey("program_categories.id"))
    currency_name = Column(String(100))
    estimated_cpp = Column(Numeric(10, 4))
    website = Column(String(500))
    notes = Column(Text)
    is_active = Column(Boolean, default=True)
    display_order = Column(Integer)

    category = relationship("ProgramCategory", back_populates="programs")
    card_links = relationship("CardProgramLink", back_populates="program")
    balances = relationship("PointBalance", back_populates="program")
    transactions = relationship("PointTransaction", back_populates="program")


class CardIssuer(Base):
    __tablename__ = "card_issuers"

    id = Column(Integer, primary_key=True)
    name = Column(String(200), nullable=False, unique=True)
    website = Column(String(500))
    display_order = Column(Integer)

    cards = relationship("CreditCard", back_populates="issuer")


class CreditCard(Base):
    __tablename__ = "credit_cards"

    id = Column(Integer, primary_key=True)
    issuer_id = Column(Integer, ForeignKey("card_issuers.id"))
    card_name = Column(String(300), nullable=False)
    annual_fee = Column(Numeric(10, 2))
    network = Column(String(50))
    is_active = Column(Boolean, default=True)
    display_order = Column(Integer)

    issuer = relationship("CardIssuer", back_populates="cards")
    program_links = relationship("CardProgramLink", back_populates="card")


class CardProgramLink(Base):
    __tablename__ = "card_program_links"

    id = Column(Integer, primary_key=True)
    credit_card_id = Column(Integer, ForeignKey("credit_cards.id"))
    loyalty_program_id = Column(Integer, ForeignKey("loyalty_programs.id"))
    is_primary = Column(Boolean, default=False)
    earn_rate_description = Column(Text)

    card = relationship("CreditCard", back_populates="program_links")
    program = relationship("LoyaltyProgram", back_populates="card_links")


class PointBalance(Base):
    __tablename__ = "point_balances"

    id = Column(Integer, primary_key=True)
    loyalty_program_id = Column(Integer, ForeignKey("loyalty_programs.id"))
    balance = Column(Numeric(12, 2), default=0)
    last_updated = Column(DateTime, default=func.now())
    notes = Column(Text)

    program = relationship("LoyaltyProgram", back_populates="balances")


class PointTransaction(Base):
    __tablename__ = "point_transactions"

    id = Column(Integer, primary_key=True)
    loyalty_program_id = Column(Integer, ForeignKey("loyalty_programs.id"))
    amount = Column(Numeric(12, 2))
    description = Column(String(500))
    transaction_date = Column(Date)
    created_at = Column(DateTime, default=func.now())

    program = relationship("LoyaltyProgram", back_populates="transactions")
