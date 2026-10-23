from getpass import getpass

from passlib.context import CryptContext

from database import SessionLocal
from models import User


password_context = CryptContext(
    schemes=["bcrypt"],
    deprecated="auto",
)


def main():
    db = SessionLocal()

    try:
        print("\nCreate Smart Damage System Admin\n")

        full_name = input(
            "Admin name: "
        ).strip()

        email = input(
            "Admin email: "
        ).strip().lower()

        password = getpass(
            "Admin password: "
        )

        if not full_name:
            print("Admin name is required.")
            return

        if not email:
            print("Admin email is required.")
            return

        if len(password) < 6:
            print(
                "Password must contain "
                "at least 6 characters."
            )
            return

        existing = (
            db.query(User)
            .filter(
                User.email == email
            )
            .first()
        )

        if existing:
            print(
                "An account with this "
                "email already exists."
            )
            return

        admin = User(
            full_name=full_name,
            email=email,
            password_hash=(
                password_context.hash(
                    password
                )
            ),
            role="admin",

            # Admin does not use a saved property,
            # but the current DB schema requires
            # these fields.
            flat_number="N/A",
            address="Administration",
            building_type="Residential",
            location_sensitivity="Low",
            latitude=0.0,
            longitude=0.0,
        )

        db.add(admin)
        db.commit()

        print()
        print(
            "Admin account created successfully."
        )
        print(f"Email: {email}")
        print("Role: admin")

    except Exception as error:
        db.rollback()
        print(
            f"Unable to create admin: {error}"
        )

    finally:
        db.close()


if __name__ == "__main__":
    main()