from database import engine
from models import Base


def main():
    # SQLAlchemy creates only missing tables; existing MySQL data is preserved.
    Base.metadata.create_all(bind=engine)
    print("Notification table migration complete.")
    print("Existing users and damage reports were preserved.")


if __name__ == "__main__":
    main()