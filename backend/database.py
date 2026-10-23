# # # from sqlalchemy import create_engine
# # # from sqlalchemy.ext.declarative import declarative_base
# # # from sqlalchemy.orm import sessionmaker

# # # DATABASE_URL = "sqlite:///./damage_reports.db"

# # # engine = create_engine(
# # #     DATABASE_URL, connect_args={"check_same_thread": False}
# # # )

# # # SessionLocal = sessionmaker(bind=engine)

# # # Base = declarative_base()


# # # from sqlalchemy import create_engine
# # # from sqlalchemy.ext.declarative import declarative_base
# # # from sqlalchemy.orm import sessionmaker

# # # DATABASE_URL = "sqlite:///./damage_reports.db"

# # # engine = create_engine(
# # #     DATABASE_URL,
# # #     connect_args={"check_same_thread": False}
# # # )

# # # SessionLocal = sessionmaker(
# # #     autocommit=False,
# # #     autoflush=False,
# # #     bind=engine
# # # )

# # # Base = declarative_base()

# # from sqlalchemy import create_engine
# # from sqlalchemy.ext.declarative import declarative_base
# # from sqlalchemy.orm import sessionmaker

# # DATABASE_URL = "sqlite:///./damage_reports.db"

# # engine = create_engine(
# #     DATABASE_URL, connect_args={"check_same_thread": False}
# # )

# # SessionLocal = sessionmaker(bind=engine)

# # Base = declarative_base()
# import os

# from sqlalchemy import create_engine
# from sqlalchemy.orm import declarative_base, sessionmaker

# # MySQL connection format:
# # mysql+pymysql://USERNAME:PASSWORD@HOST:PORT/DATABASE
# #
# # Recommended: set DATABASE_URL as an environment variable.
# # The fallback below is convenient for local FYP development.
# DATABASE_URL = os.getenv(
#     "DATABASE_URL",
#     "mysql+pymysql://root:fyp2@2026@127.0.0.1:3306/smart_damage_db",
# )

# engine = create_engine(
#     DATABASE_URL,
#     pool_pre_ping=True,
# )

# SessionLocal = sessionmaker(
#     autocommit=False,
#     autoflush=False,
#     bind=engine,
# )

# Base = declarative_base()
import os
from pathlib import Path

from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.orm import declarative_base, sessionmaker


# =========================================================
# LOAD ENVIRONMENT VARIABLES
# =========================================================

BASE_DIR = Path(__file__).resolve().parent
ENV_FILE = BASE_DIR / ".env"

load_dotenv(dotenv_path=ENV_FILE)


# =========================================================
# DATABASE CONFIGURATION
# =========================================================

DATABASE_URL = os.getenv("DATABASE_URL")

if not DATABASE_URL:
    raise RuntimeError(
        "DATABASE_URL is not configured. "
        "Create a .env file in the backend directory."
    )


# =========================================================
# SQLALCHEMY ENGINE
# =========================================================

engine = create_engine(
    DATABASE_URL,
    pool_pre_ping=True,
)


# =========================================================
# DATABASE SESSION
# =========================================================

SessionLocal = sessionmaker(
    autocommit=False,
    autoflush=False,
    bind=engine,
)


# =========================================================
# BASE MODEL
# =========================================================

Base = declarative_base()