from fastapi import FastAPI

from app.db import Base, engine
from app.routers import auth, queues, tickets

Base.metadata.create_all(bind=engine)

app = FastAPI(title="Controle de Requisições")

app.include_router(auth.router)
app.include_router(queues.router)
app.include_router(tickets.router)


@app.get("/health")
def health() -> dict:
    return {"status": "ok"}
