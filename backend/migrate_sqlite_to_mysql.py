"""
One-time SQLite -> MySQL data migration for Smart Damage System.

Prerequisites:
    pip install pymysql

Create the MySQL database first:
    CREATE DATABASE smart_damage_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

Set MYSQL_DATABASE_URL or edit the fallback URL below.

Run from backend folder:
    python migrate_sqlite_to_mysql.py
"""

import os

from sqlalchemy import create_engine, inspect, select
from sqlalchemy.orm import sessionmaker

from database import Base
from models import User, DamageReport

SQLITE_URL = os.getenv(
    "SQLITE_DATABASE_URL",
    "sqlite:///./damage_reports.db",
)

MYSQL_URL = os.getenv(
    "MYSQL_DATABASE_URL",
    os.getenv(
        "DATABASE_URL",
        "mysql+pymysql://root:fyp2@2026@127.0.0.1:3306/smart_damage_db",
    ),
)

if "sqlite" in MYSQL_URL.lower():
    raise RuntimeError(
        "MYSQL_DATABASE_URL/DATABASE_URL still points to SQLite. "
        "Set it to a MySQL URL before running this migration."
    )

sqlite_engine = create_engine(
    SQLITE_URL,
    connect_args={"check_same_thread": False},
)
mysql_engine = create_engine(
    MYSQL_URL,
    pool_pre_ping=True,
)

SQLiteSession = sessionmaker(bind=sqlite_engine)
MySQLSession = sessionmaker(bind=mysql_engine)


def copy_rows(model, source, target):
    rows = source.execute(select(model)).scalars().all()

    for row in rows:
        data = {
            column.name: getattr(row, column.name)
            for column in model.__table__.columns
        }
        target.merge(model(**data))

    target.commit()
    return len(rows)


def main():
    if not inspect(sqlite_engine).has_table("users"):
        raise RuntimeError("SQLite users table was not found.")

    if not inspect(sqlite_engine).has_table("damage_reports"):
        raise RuntimeError("SQLite damage_reports table was not found.")

    # Creates the same SQLAlchemy schema in MySQL.
    Base.metadata.create_all(bind=mysql_engine)

    source = SQLiteSession()
    target = MySQLSession()

    try:
        users = copy_rows(User, source, target)
        reports = copy_rows(DamageReport, source, target)

        print(f"Users migrated: {users}")
        print(f"Damage reports migrated: {reports}")
        print("SQLite -> MySQL migration completed successfully.")
    except Exception:
        target.rollback()
        raise
    finally:
        source.close()
        target.close()


if __name__ == "__main__":
    main()
