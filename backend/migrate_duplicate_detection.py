from sqlalchemy import inspect, text

from database import engine


def migrate_duplicate_detection():

    inspector = inspect(engine)

    # Make sure the table exists.
    table_names = inspector.get_table_names()

    if "damage_reports" not in table_names:
        print("ERROR: damage_reports table does not exist.")
        return

    # Read existing columns.
    columns = inspector.get_columns("damage_reports")

    column_names = {
        column["name"]
        for column in columns
    }

    # Add image_hash only if it does not already exist.
    if "image_hash" not in column_names:

        print("Adding image_hash column...")

        with engine.begin() as connection:

            connection.execute(
                text(
                    """
                    ALTER TABLE damage_reports
                    ADD COLUMN image_hash VARCHAR
                    """
                )
            )

        print("image_hash column added successfully.")

    else:

        print(
            "image_hash column already exists. "
            "No change required."
        )

    print("Duplicate-detection migration complete.")
    print("Existing reports were preserved.")


if __name__ == "__main__":

    migrate_duplicate_detection()