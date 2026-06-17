from datetime import datetime

from sqlalchemy import Boolean, Column, DateTime, ForeignKey, Integer, String, Text
from sqlalchemy.orm import relationship

from app.db import Base


class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(120), nullable=False)
    email = Column(String(160), unique=True, index=True, nullable=False)
    hashed_password = Column(String(255), nullable=False)
    is_active = Column(Boolean, default=True)
    role = Column(String(60), default="requester")
    created_at = Column(DateTime, default=datetime.utcnow)

    requests = relationship("UserRequest", back_populates="requester")
    assignments = relationship("UserRequest", back_populates="assignee", foreign_keys="UserRequest.assignee_id")


class Queue(Base):
    __tablename__ = "queues"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String(120), unique=True, nullable=False)
    description = Column(Text, nullable=True)
    is_active = Column(Boolean, default=True)

    requests = relationship("UserRequest", back_populates="queue")


class UserRequest(Base):
    __tablename__ = "user_requests"

    id = Column(Integer, primary_key=True, index=True)
    title = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    status = Column(String(40), default="open")
    priority = Column(String(40), default="normal")
    requester_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    assignee_id = Column(Integer, ForeignKey("users.id"), nullable=True)
    queue_id = Column(Integer, ForeignKey("queues.id"), nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)

    requester = relationship("User", back_populates="requests", foreign_keys=[requester_id])
    assignee = relationship("User", back_populates="assignments", foreign_keys=[assignee_id])
    queue = relationship("Queue", back_populates="requests")
    updates = relationship("RequestUpdate", back_populates="request")


class RequestUpdate(Base):
    __tablename__ = "request_updates"

    id = Column(Integer, primary_key=True, index=True)
    request_id = Column(Integer, ForeignKey("user_requests.id"), nullable=False)
    author_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    message = Column(Text, nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow)

    request = relationship("UserRequest", back_populates="updates")
