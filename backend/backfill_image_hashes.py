import os

import imagehash
from PIL import Image

from database import SessionLocal
from models import DamageReport


def backfill_image_hashes():

    db = SessionLocal()

    updated = 0
    skipped = 0
    missing = 0
    failed = 0

    try:

        reports = (
            db.query(DamageReport)
            .filter(
                DamageReport.image_hash.is_(None)
            )
            .all()
        )

        print(
            f"Reports requiring image hash: "
            f"{len(reports)}"
        )

        for report in reports:

            image_path = report.image_path

            if not image_path:

                print(
                    f"Report #{report.id}: "
                    f"no image path - skipped."
                )

                skipped += 1
                continue

            if not os.path.exists(image_path):

                print(
                    f"Report #{report.id}: "
                    f"image not found at "
                    f"{image_path}"
                )

                missing += 1
                continue

            try:

                with Image.open(
                    image_path
                ) as uploaded_image:

                    image = (
                        uploaded_image.convert(
                            "RGB"
                        )
                    )

                    report.image_hash = str(
                        imagehash.phash(
                            image
                        )
                    )

                updated += 1

                print(
                    f"Report #{report.id}: "
                    f"hash generated -> "
                    f"{report.image_hash}"
                )

            except Exception as e:

                failed += 1

                print(
                    f"Report #{report.id}: "
                    f"failed -> {str(e)}"
                )

        db.commit()

        print()
        print(
            "================================"
        )
        print(
            "IMAGE HASH BACKFILL COMPLETE"
        )
        print(
            "================================"
        )
        print(
            f"Updated: {updated}"
        )
        print(
            f"Skipped: {skipped}"
        )
        print(
            f"Missing images: {missing}"
        )
        print(
            f"Failed: {failed}"
        )

    except Exception as e:

        db.rollback()

        print(
            f"Backfill failed: {str(e)}"
        )

    finally:

        db.close()


if __name__ == "__main__":

    backfill_image_hashes()