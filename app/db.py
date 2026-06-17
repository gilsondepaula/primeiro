from functools import lru_cache
from typing import Generator

from pydantic import BaseSettings, Field
from sqlalchemy import create_engine
from sqlalchemy.orm import declarative_base, sessionmaker


class Settings(BaseSettings):
    database_url: str = Field(
        default=(
            "mssql+pyodbc://sa:YourStrong!Passw0rd@localhost:1433/"
            "primeiro?driver=ODBC+Driver+18+for+SQL+Server"
        ),
        env="DATABASE_URL",
    )
    auth_secret_key: str = Field(default="change-me", env="AUTH_SECRET_KEY")
    auth_algorithm: str = Field(default="HS256", env="AUTH_ALGORITHM")
    auth_token_exp_minutes: int = Field(default=60, env="AUTH_TOKEN_EXP_MINUTES")

    class Config:
        env_file = ".env"
        case_sensitive = False


@lru_cache
def get_settings() -> Settings:
    return Settings()


settings = get_settings()

engine = create_engine(settings.database_url, pool_pre_ping=True)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

Base = declarative_base()


def get_db() -> Generator:
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()
