from sqlalchemy import inspect, text

from database import engine


def migrate():
    inspector = inspect(engine)
    columns = {
        column["name"]
        for column in inspector.get_columns(
            "damage_reports"
        )
    }

    if "description" in columns:
        print(
            "description column already exists. "
            "No changes needed."
        )
        return

    with engine.begin() as connection:
        connection.execute(
            text(
                "ALTER TABLE damage_reports "
                "ADD COLUMN description VARCHAR(500)"
            )
        )

    print(
        "description column added successfully."
    )
    print(
        "Existing reports were preserved."
    )


if __name__ == "__main__":
    migrate()
