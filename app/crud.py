from typing import List, Optional

from sqlalchemy.orm import Session

from app import auth, models, schemas


def create_user(db: Session, user_in: schemas.UserCreate) -> models.User:
    user = models.User(
        name=user_in.name,
        email=user_in.email,
        role=user_in.role,
        hashed_password=auth.get_password_hash(user_in.password),
    )
    db.add(user)
    db.commit()
    db.refresh(user)
    return user


def list_queues(db: Session) -> List[models.Queue]:
    return db.query(models.Queue).filter(models.Queue.is_active.is_(True)).order_by(models.Queue.name).all()


def create_queue(db: Session, queue_in: schemas.QueueCreate) -> models.Queue:
    queue = models.Queue(name=queue_in.name, description=queue_in.description)
    db.add(queue)
    db.commit()
    db.refresh(queue)
    return queue


def create_request(db: Session, requester_id: int, request_in: schemas.RequestCreate) -> models.UserRequest:
    request = models.UserRequest(
        title=request_in.title,
        description=request_in.description,
        priority=request_in.priority,
        requester_id=requester_id,
        queue_id=request_in.queue_id,
    )
    db.add(request)
    db.commit()
    db.refresh(request)
    return request


def list_requests(db: Session, queue_id: Optional[int] = None) -> List[models.UserRequest]:
    query = db.query(models.UserRequest).order_by(models.UserRequest.created_at.desc())
    if queue_id is not None:
        query = query.filter(models.UserRequest.queue_id == queue_id)
    return query.all()


def get_request(db: Session, request_id: int) -> Optional[models.UserRequest]:
    return db.query(models.UserRequest).filter(models.UserRequest.id == request_id).first()


def update_request(db: Session, request: models.UserRequest, update_in: schemas.RequestUpdate) -> models.UserRequest:
    data = update_in.dict(exclude_unset=True)
    for key, value in data.items():
        setattr(request, key, value)
    db.commit()
    db.refresh(request)
    return request


def add_request_note(db: Session, request: models.UserRequest, author_id: int, note_in: schemas.RequestNoteCreate) -> models.RequestUpdate:
    note = models.RequestUpdate(request_id=request.id, author_id=author_id, message=note_in.message)
    db.add(note)
    db.commit()
    db.refresh(note)
    return note
