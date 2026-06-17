from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app import crud, models, schemas
from app.db import get_db
from app.deps import get_current_user

router = APIRouter(prefix="/tickets", tags=["tickets"])


@router.post("", response_model=schemas.Request, status_code=status.HTTP_201_CREATED)
def create_ticket(
    payload: schemas.RequestCreate,
    db: Session = Depends(get_db),
    current_user: models.User = Depends(get_current_user),
) -> schemas.Request:
    return crud.create_request(db, current_user.id, payload)


@router.get("", response_model=list[schemas.Request])
def list_tickets(
    queue_id: int | None = None,
    db: Session = Depends(get_db),
    _current_user: models.User = Depends(get_current_user),
) -> list[schemas.Request]:
    return crud.list_requests(db, queue_id)


@router.get("/{ticket_id}", response_model=schemas.Request)
def get_ticket(
    ticket_id: int,
    db: Session = Depends(get_db),
    _current_user: models.User = Depends(get_current_user),
) -> schemas.Request:
    ticket = crud.get_request(db, ticket_id)
    if not ticket:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Chamado não encontrado")
    return ticket


@router.patch("/{ticket_id}", response_model=schemas.Request)
def update_ticket(
    ticket_id: int,
    payload: schemas.RequestUpdate,
    db: Session = Depends(get_db),
    _current_user: models.User = Depends(get_current_user),
) -> schemas.Request:
    ticket = crud.get_request(db, ticket_id)
    if not ticket:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Chamado não encontrado")
    return crud.update_request(db, ticket, payload)


@router.post("/{ticket_id}/notes", response_model=schemas.RequestNote, status_code=status.HTTP_201_CREATED)
def add_note(
    ticket_id: int,
    payload: schemas.RequestNoteCreate,
    db: Session = Depends(get_db),
    current_user: models.User = Depends(get_current_user),
) -> schemas.RequestNote:
    ticket = crud.get_request(db, ticket_id)
    if not ticket:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Chamado não encontrado")
    return crud.add_request_note(db, ticket, current_user.id, payload)
