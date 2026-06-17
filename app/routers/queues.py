from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app import crud, schemas
from app.db import get_db
from app.deps import get_current_user

router = APIRouter(prefix="/queues", tags=["queues"])


@router.get("", response_model=list[schemas.Queue])
def list_queues(db: Session = Depends(get_db), _=Depends(get_current_user)) -> list[schemas.Queue]:
    return crud.list_queues(db)


@router.post("", response_model=schemas.Queue)
def create_queue(
    payload: schemas.QueueCreate,
    db: Session = Depends(get_db),
    _=Depends(get_current_user),
) -> schemas.Queue:
    return crud.create_queue(db, payload)
