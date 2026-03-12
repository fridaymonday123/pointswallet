from decimal import Decimal
from datetime import date
from fastapi import APIRouter, Depends, Request, Form
from fastapi.responses import RedirectResponse
from fastapi.templating import Jinja2Templates
from sqlalchemy.orm import Session, joinedload
from sqlalchemy import func
from app.db.session import get_db
from app.models.models import (
    ProgramCategory, LoyaltyProgram, CardIssuer, CreditCard,
    CardProgramLink, PointBalance, PointTransaction,
)

router = APIRouter()
templates = Jinja2Templates(directory="app/templates")


@router.get("/")
def index(request: Request, db: Session = Depends(get_db)):
    balances = (
        db.query(PointBalance)
        .options(joinedload(PointBalance.program).joinedload(LoyaltyProgram.category))
        .all()
    )
    total_value = sum(
        (b.balance or 0) * (b.program.estimated_cpp or 0) / 100
        for b in balances
    )
    return templates.TemplateResponse("index.html", {
        "request": request,
        "balances": balances,
        "total_value": total_value,
    })


@router.get("/programs")
def programs(request: Request, db: Session = Depends(get_db)):
    categories = (
        db.query(ProgramCategory)
        .options(joinedload(ProgramCategory.programs))
        .order_by(ProgramCategory.display_order)
        .all()
    )
    return templates.TemplateResponse("programs.html", {
        "request": request,
        "categories": categories,
    })


@router.get("/cards")
def cards(request: Request, db: Session = Depends(get_db)):
    issuers = (
        db.query(CardIssuer)
        .options(
            joinedload(CardIssuer.cards)
            .joinedload(CreditCard.program_links)
            .joinedload(CardProgramLink.program)
        )
        .order_by(CardIssuer.display_order, CardIssuer.name)
        .all()
    )
    return templates.TemplateResponse("cards.html", {
        "request": request,
        "issuers": issuers,
    })


@router.get("/wallet")
def wallet(request: Request, db: Session = Depends(get_db)):
    programs = (
        db.query(LoyaltyProgram)
        .options(joinedload(LoyaltyProgram.category))
        .filter(LoyaltyProgram.is_active == True)
        .order_by(LoyaltyProgram.name)
        .all()
    )
    balances = (
        db.query(PointBalance)
        .options(joinedload(PointBalance.program).joinedload(LoyaltyProgram.category))
        .all()
    )
    return templates.TemplateResponse("wallet.html", {
        "request": request,
        "programs": programs,
        "balances": balances,
    })


@router.post("/wallet/update")
def wallet_update(
    request: Request,
    program_id: int = Form(...),
    balance: str = Form(...),
    db: Session = Depends(get_db),
):
    pb = db.query(PointBalance).filter_by(loyalty_program_id=program_id).first()
    new_balance = Decimal(balance)
    if pb:
        old_balance = pb.balance or Decimal(0)
        diff = new_balance - old_balance
        pb.balance = new_balance
        pb.last_updated = func.now()
        if diff != 0:
            txn = PointTransaction(
                loyalty_program_id=program_id,
                amount=diff,
                description="Manual balance update",
                transaction_date=date.today(),
            )
            db.add(txn)
    else:
        pb = PointBalance(loyalty_program_id=program_id, balance=new_balance)
        db.add(pb)
        if new_balance != 0:
            txn = PointTransaction(
                loyalty_program_id=program_id,
                amount=new_balance,
                description="Initial balance",
                transaction_date=date.today(),
            )
            db.add(txn)
    db.commit()
    return RedirectResponse("/wallet", status_code=303)


@router.get("/history")
def history(request: Request, db: Session = Depends(get_db)):
    transactions = (
        db.query(PointTransaction)
        .options(joinedload(PointTransaction.program))
        .order_by(PointTransaction.created_at.desc())
        .limit(200)
        .all()
    )
    return templates.TemplateResponse("history.html", {
        "request": request,
        "transactions": transactions,
    })
