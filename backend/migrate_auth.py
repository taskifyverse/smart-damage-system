import sqlite3


DATABASE_PATH = "damage_reports.db"


def column_exists(
    cursor,
    table_name,
    column_name,
):
    cursor.execute(
        f"PRAGMA table_info({table_name})"
    )

    columns = cursor.fetchall()

    return any(
        column[1] == column_name
        for column in columns
    )


def table_exists(
    cursor,
    table_name,
):
    cursor.execute(
        """
        SELECT name
        FROM sqlite_master
        WHERE type='table'
        AND name=?
        """,
        (table_name,),
    )

    return cursor.fetchone() is not None


def migrate():
    connection = sqlite3.connect(
        DATABASE_PATH
    )

    cursor = connection.cursor()

    try:
        print(
            "Starting authentication database migration..."
        )

        # ==============================================
        # 1. CREATE USERS TABLE
        # ==============================================

        if not table_exists(
            cursor,
            "users",
        ):
            cursor.execute(
                """
                CREATE TABLE users (
                    id INTEGER PRIMARY KEY,
                    full_name VARCHAR NOT NULL,
                    email VARCHAR NOT NULL UNIQUE,
                    password_hash VARCHAR NOT NULL,
                    role VARCHAR NOT NULL DEFAULT 'user',
                    flat_number VARCHAR NOT NULL,
                    address VARCHAR NOT NULL,
                    building_type VARCHAR NOT NULL,
                    location_sensitivity VARCHAR NOT NULL,
                    latitude FLOAT NOT NULL,
                    longitude FLOAT NOT NULL,
                    created_at DATETIME NOT NULL
                )
                """
            )

            print(
                "Created users table."
            )

        else:
            print(
                "Users table already exists."
            )

        # ==============================================
        # 2. ADD USER_ID TO DAMAGE REPORTS
        # ==============================================

        if not column_exists(
            cursor,
            "damage_reports",
            "user_id",
        ):
            cursor.execute(
                """
                ALTER TABLE damage_reports
                ADD COLUMN user_id INTEGER
                REFERENCES users(id)
                """
            )

            print(
                "Added user_id to damage_reports."
            )

        else:
            print(
                "damage_reports.user_id already exists."
            )

        # ==============================================
        # 3. CREATE INDEX
        # ==============================================

        cursor.execute(
            """
            CREATE INDEX IF NOT EXISTS
            ix_damage_reports_user_id
            ON damage_reports(user_id)
            """
        )

        cursor.execute(
            """
            CREATE UNIQUE INDEX IF NOT EXISTS
            ix_users_email
            ON users(email)
            """
        )

        connection.commit()

        print()
        print(
            "Migration completed successfully."
        )

        # ==============================================
        # 4. VERIFY
        # ==============================================

        cursor.execute(
            "PRAGMA table_info(users)"
        )

        print()
        print("USERS COLUMNS:")

        for column in cursor.fetchall():
            print(
                f" - {column[1]}"
            )

        cursor.execute(
            """
            PRAGMA table_info(
                damage_reports
            )
            """
        )

        print()
        print(
            "DAMAGE_REPORTS COLUMNS:"
        )

        for column in cursor.fetchall():
            print(
                f" - {column[1]}"
            )

    except Exception as error:
        connection.rollback()

        print()
        print(
            f"Migration failed: {error}"
        )

        raise

    finally:
        connection.close()


if __name__ == "__main__":
    migrate()