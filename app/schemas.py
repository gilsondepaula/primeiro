from datetime import datetime
from typing import List, Optional

from pydantic import BaseModel, EmailStr


class Token(BaseModel):
    access_token: str
    token_type: str = "bearer"


class LoginRequest(BaseModel):
    email: EmailStr
    password: str


class UserBase(BaseModel):
    name: str
    email: EmailStr
    role: str


class UserCreate(UserBase):
    password: str


class User(UserBase):
    id: int
    is_active: bool
    created_at: datetime

    class Config:
        orm_mode = True


class QueueBase(BaseModel):
    name: str
    description: Optional[str] = None


class QueueCreate(QueueBase):
    pass


class Queue(QueueBase):
    id: int
    is_active: bool

    class Config:
        orm_mode = True


class RequestBase(BaseModel):
    title: str
    description: Optional[str] = None
    priority: str = "normal"


class RequestCreate(RequestBase):
    queue_id: int


class RequestUpdate(BaseModel):
    status: Optional[str] = None
    priority: Optional[str] = None
    assignee_id: Optional[int] = None


class RequestNoteCreate(BaseModel):
    message: str


class RequestNote(BaseModel):
    id: int
    author_id: int
    message: str
    created_at: datetime

    class Config:
        orm_mode = True


class Request(RequestBase):
    id: int
    status: str
    requester_id: int
    assignee_id: Optional[int]
    queue_id: int
    created_at: datetime
    updated_at: datetime
    updates: List[RequestNote] = []

    class Config:
        orm_mode = True
