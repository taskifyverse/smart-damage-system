from database import SessionLocal, engine
from models import Base, DamageReport, ReportStatusHistory


def main():
    # Creates only tables that do not already exist.
    Base.metadata.create_all(bind=engine)

    db = SessionLocal()
    try:
        reports = db.query(DamageReport).all()
        inserted = 0

        for report in reports:
            already_exists = (
                db.query(ReportStatusHistory)
                .filter(ReportStatusHistory.report_id == report.id)
                .first()
            )

            if already_exists is not None:
                continue

            current_status = (report.status or "Pending").strip()

            db.add(
                ReportStatusHistory(
                    report_id=report.id,
                    status=current_status,
                    changed_at=report.created_at,
                )
            )
            inserted += 1

        db.commit()

        print("Report status history migration complete.")
        print(f"Initial history records created: {inserted}")
        print("Existing users, reports, and notifications were preserved.")

    except Exception:
        db.rollback()
        raise
    finally:
        db.close()


if __name__ == "__main__":
    main()
