# # # from datetime import datetime, timezone

# # # from sqlalchemy import (
# # #     Column,
# # #     Integer,
# # #     String,
# # #     Float,
# # #     DateTime,
# # #     ForeignKey,
# # # )
# # # from sqlalchemy.orm import relationship

# # # from database import Base


# # # # ==================================================
# # # # USER MODEL
# # # # ==================================================

# # # class User(Base):
# # #     __tablename__ = "users"

# # #     # --------------------------------------------------
# # #     # PRIMARY KEY
# # #     # --------------------------------------------------

# # #     id = Column(
# # #         Integer,
# # #         primary_key=True,
# # #         index=True,
# # #     )

# # #     # --------------------------------------------------
# # #     # ACCOUNT INFORMATION
# # #     # --------------------------------------------------

# # #     full_name = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     email = Column(
# # #         String,
# # #         unique=True,
# # #         index=True,
# # #         nullable=False,
# # #     )

# # #     password_hash = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     # user / admin
# # #     role = Column(
# # #         String,
# # #         nullable=False,
# # #         default="user",
# # #     )

# # #     # --------------------------------------------------
# # #     # SAVED PROPERTY INFORMATION
# # #     # --------------------------------------------------

# # #     flat_number = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     address = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     building_type = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     location_sensitivity = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     latitude = Column(
# # #         Float,
# # #         nullable=False,
# # #     )

# # #     longitude = Column(
# # #         Float,
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # TIMESTAMP
# # #     # --------------------------------------------------

# # #     created_at = Column(
# # #         DateTime,
# # #         default=lambda: datetime.now(timezone.utc),
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # RELATIONSHIP
# # #     # --------------------------------------------------

# # #     reports = relationship(
# # #         "DamageReport",
# # #         back_populates="user",
# # #     )


# # # # ==================================================
# # # # DAMAGE REPORT MODEL
# # # # ==================================================

# # # class DamageReport(Base):
# # #     __tablename__ = "damage_reports"

# # #     # --------------------------------------------------
# # #     # PRIMARY KEY
# # #     # --------------------------------------------------

# # #     id = Column(
# # #         Integer,
# # #         primary_key=True,
# # #         index=True,
# # #     )

# # #     # --------------------------------------------------
# # #     # REPORT OWNER
# # #     # --------------------------------------------------
# # #     #
# # #     # nullable=True is intentional for now.
# # #     #
# # #     # Your existing database already contains old
# # #     # reports that do not have a user account.
# # #     # This allows us to preserve those records during
# # #     # migration.
# # #     # --------------------------------------------------

# # #     user_id = Column(
# # #         Integer,
# # #         ForeignKey("users.id"),
# # #         nullable=True,
# # #         index=True,
# # #     )

# # #     # --------------------------------------------------
# # #     # WORKFLOW STATUS
# # #     # --------------------------------------------------

# # #     status = Column(
# # #         String,
# # #         nullable=False,
# # #         default="Pending",
# # #     )

# # #     # --------------------------------------------------
# # #     # USER / LOCATION INFORMATION
# # #     # --------------------------------------------------

# # #     address = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     latitude = Column(
# # #         Float,
# # #         nullable=False,
# # #     )

# # #     longitude = Column(
# # #         Float,
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # USER DESCRIPTION
# # #     # --------------------------------------------------

# # #     # Optional contextual information supplied by the
# # #     # reporter. It is NOT used in priority calculation.
# # #     description = Column(
# # #         String(500),
# # #         nullable=True,
# # #     )

# # #     # --------------------------------------------------
# # #     # IMAGE
# # #     # --------------------------------------------------

# # #     image_path = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     # Perceptual image hash used by duplicate detection.
# # #     # Nullable so existing/legacy reports remain valid.
# # #     image_hash = Column(
# # #         String,
# # #         nullable=True,
# # #     )

# # #     # --------------------------------------------------
# # #     # CNN PREDICTION
# # #     # --------------------------------------------------

# # #     prediction = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     confidence = Column(
# # #         Float,
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # BUILDING RISK
# # #     # --------------------------------------------------

# # #     building_type = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     building_risk = Column(
# # #         Integer,
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # LOCATION SENSITIVITY
# # #     # --------------------------------------------------

# # #     location_sensitivity = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     location_sensitivity_value = Column(
# # #         Integer,
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # OBSERVED CRACK CONDITION / SEVERITY
# # #     # --------------------------------------------------

# # #     observed_condition = Column(
# # #         String,
# # #         nullable=False,
# # #     )

# # #     severity_value = Column(
# # #         Integer,
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # REPORT FREQUENCY
# # #     # --------------------------------------------------

# # #     report_frequency = Column(
# # #         Integer,
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # PRIORITY RESULT
# # #     # --------------------------------------------------

# # #     priority_score = Column(
# # #         Float,
# # #         nullable=False,
# # #         default=0.0,
# # #     )

# # #     priority_level = Column(
# # #         String,
# # #         nullable=False,
# # #         default="Normal",
# # #     )

# # #     # --------------------------------------------------
# # #     # TIMESTAMP
# # #     # --------------------------------------------------

# # #     created_at = Column(
# # #         DateTime,
# # #         default=lambda: datetime.now(timezone.utc),
# # #         nullable=False,
# # #     )

# # #     # --------------------------------------------------
# # #     # USER RELATIONSHIP
# # #     # --------------------------------------------------

# # #     user = relationship(
# # #         "User",
# # #         back_populates="reports",
# # #     )
    
    
# # from datetime import datetime, timezone

# # from sqlalchemy import (
# #     Column,
# #     Integer,
# #     String,
# #     Float,
# #     DateTime,
# #     ForeignKey,
# # )
# # from sqlalchemy.orm import relationship

# # from database import Base


# # # ==================================================
# # # USER MODEL
# # # ==================================================

# # class User(Base):
# #     __tablename__ = "users"

# #     # --------------------------------------------------
# #     # PRIMARY KEY
# #     # --------------------------------------------------

# #     id = Column(
# #         Integer,
# #         primary_key=True,
# #         index=True,
# #     )

# #     # --------------------------------------------------
# #     # ACCOUNT INFORMATION
# #     # --------------------------------------------------

# #     full_name = Column(
# #         String(150),
# #         nullable=False,
# #     )

# #     email = Column(
# #         String(255),
# #         unique=True,
# #         index=True,
# #         nullable=False,
# #     )

# #     password_hash = Column(
# #         String(255),
# #         nullable=False,
# #     )

# #     # user / admin
# #     role = Column(
# #         String(20),
# #         nullable=False,
# #         default="user",
# #     )

# #     # --------------------------------------------------
# #     # SAVED PROPERTY INFORMATION
# #     # --------------------------------------------------

# #     flat_number = Column(
# #         String(100),
# #         nullable=False,
# #     )

# #     address = Column(
# #         String(500),
# #         nullable=False,
# #     )

# #     building_type = Column(
# #         String(100),
# #         nullable=False,
# #     )

# #     location_sensitivity = Column(
# #         String(50),
# #         nullable=False,
# #     )

# #     latitude = Column(
# #         Float,
# #         nullable=False,
# #     )

# #     longitude = Column(
# #         Float,
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # TIMESTAMP
# #     # --------------------------------------------------

# #     created_at = Column(
# #         DateTime,
# #         default=lambda: datetime.now(timezone.utc),
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # RELATIONSHIP
# #     # --------------------------------------------------

# #     reports = relationship(
# #         "DamageReport",
# #         back_populates="user",
# #     )


# # # ==================================================
# # # DAMAGE REPORT MODEL
# # # ==================================================

# # class DamageReport(Base):
# #     __tablename__ = "damage_reports"

# #     # --------------------------------------------------
# #     # PRIMARY KEY
# #     # --------------------------------------------------

# #     id = Column(
# #         Integer,
# #         primary_key=True,
# #         index=True,
# #     )

# #     # --------------------------------------------------
# #     # REPORT OWNER
# #     # --------------------------------------------------
# #     #
# #     # nullable=True is intentional for now.
# #     #
# #     # Your existing database already contains old
# #     # reports that do not have a user account.
# #     # This allows us to preserve those records during
# #     # migration.
# #     # --------------------------------------------------

# #     user_id = Column(
# #         Integer,
# #         ForeignKey("users.id"),
# #         nullable=True,
# #         index=True,
# #     )

# #     # --------------------------------------------------
# #     # WORKFLOW STATUS
# #     # --------------------------------------------------

# #     status = Column(
# #         String(50),
# #         nullable=False,
# #         default="Pending",
# #     )

# #     # --------------------------------------------------
# #     # USER / LOCATION INFORMATION
# #     # --------------------------------------------------

# #     address = Column(
# #         String(500),
# #         nullable=False,
# #     )

# #     latitude = Column(
# #         Float,
# #         nullable=False,
# #     )

# #     longitude = Column(
# #         Float,
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # USER DESCRIPTION
# #     # --------------------------------------------------

# #     # Optional contextual information supplied by the
# #     # reporter. It is NOT used in priority calculation.
# #     description = Column(
# #         String(500),
# #         nullable=True,
# #     )

# #     # --------------------------------------------------
# #     # IMAGE
# #     # --------------------------------------------------

# #     image_path = Column(
# #         String(500),
# #         nullable=False,
# #     )

# #     # Perceptual image hash used by duplicate detection.
# #     # Nullable so existing/legacy reports remain valid.
# #     image_hash = Column(
# #         String(64),
# #         nullable=True,
# #     )

# #     # --------------------------------------------------
# #     # CNN PREDICTION
# #     # --------------------------------------------------

# #     prediction = Column(
# #         String(50),
# #         nullable=False,
# #     )

# #     confidence = Column(
# #         Float,
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # BUILDING RISK
# #     # --------------------------------------------------

# #     building_type = Column(
# #         String(100),
# #         nullable=False,
# #     )

# #     building_risk = Column(
# #         Integer,
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # LOCATION SENSITIVITY
# #     # --------------------------------------------------

# #     location_sensitivity = Column(
# #         String(50),
# #         nullable=False,
# #     )

# #     location_sensitivity_value = Column(
# #         Integer,
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # OBSERVED CRACK CONDITION / SEVERITY
# #     # --------------------------------------------------

# #     observed_condition = Column(
# #         String(50),
# #         nullable=False,
# #     )

# #     severity_value = Column(
# #         Integer,
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # REPORT FREQUENCY
# #     # --------------------------------------------------

# #     report_frequency = Column(
# #         Integer,
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # PRIORITY RESULT
# #     # --------------------------------------------------

# #     priority_score = Column(
# #         Float,
# #         nullable=False,
# #         default=0.0,
# #     )

# #     priority_level = Column(
# #         String(50),
# #         nullable=False,
# #         default="Normal",
# #     )

# #     # --------------------------------------------------
# #     # TIMESTAMP
# #     # --------------------------------------------------

# #     created_at = Column(
# #         DateTime,
# #         default=lambda: datetime.now(timezone.utc),
# #         nullable=False,
# #     )

# #     # --------------------------------------------------
# #     # USER RELATIONSHIP
# #     # --------------------------------------------------

# #     user = relationship(
# #         "User",
# #         back_populates="reports",
# #     )
    
    
# from datetime import datetime, timezone

# from sqlalchemy import (
#     Column,
#     Integer,
#     String,
#     Float,
#     DateTime,
#     ForeignKey,
#     Text,
# )
# from sqlalchemy.orm import relationship

# from database import Base


# # ==================================================
# # USER MODEL
# # ==================================================

# class User(Base):
#     __tablename__ = "users"

#     # --------------------------------------------------
#     # PRIMARY KEY
#     # --------------------------------------------------

#     id = Column(
#         Integer,
#         primary_key=True,
#         index=True,
#     )

#     # --------------------------------------------------
#     # ACCOUNT INFORMATION
#     # --------------------------------------------------

#     full_name = Column(
#         String(150),
#         nullable=False,
#     )

#     email = Column(
#         String(255),
#         unique=True,
#         index=True,
#         nullable=False,
#     )

#     password_hash = Column(
#         String(255),
#         nullable=False,
#     )

#     # user / admin
#     role = Column(
#         String(20),
#         nullable=False,
#         default="user",
#     )

#     # --------------------------------------------------
#     # SAVED PROPERTY INFORMATION
#     # --------------------------------------------------

#     flat_number = Column(
#         String(100),
#         nullable=False,
#     )

#     address = Column(
#         String(500),
#         nullable=False,
#     )

#     building_type = Column(
#         String(100),
#         nullable=False,
#     )

#     location_sensitivity = Column(
#         String(50),
#         nullable=False,
#     )

#     latitude = Column(
#         Float,
#         nullable=False,
#     )

#     longitude = Column(
#         Float,
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # TIMESTAMP
#     # --------------------------------------------------

#     created_at = Column(
#         DateTime,
#         default=lambda: datetime.now(timezone.utc),
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # RELATIONSHIP
#     # --------------------------------------------------

#     reports = relationship(
#         "DamageReport",
#         back_populates="user",
#     )

#     notifications = relationship(
#         "Notification",
#         back_populates="user",
#         cascade="all, delete-orphan",
#     )


# # ==================================================
# # DAMAGE REPORT MODEL
# # ==================================================

# class DamageReport(Base):
#     __tablename__ = "damage_reports"

#     # --------------------------------------------------
#     # PRIMARY KEY
#     # --------------------------------------------------

#     id = Column(
#         Integer,
#         primary_key=True,
#         index=True,
#     )

#     # --------------------------------------------------
#     # REPORT OWNER
#     # --------------------------------------------------
#     #
#     # nullable=True is intentional for now.
#     #
#     # Your existing database already contains old
#     # reports that do not have a user account.
#     # This allows us to preserve those records during
#     # migration.
#     # --------------------------------------------------

#     user_id = Column(
#         Integer,
#         ForeignKey("users.id"),
#         nullable=True,
#         index=True,
#     )

#     # --------------------------------------------------
#     # WORKFLOW STATUS
#     # --------------------------------------------------

#     status = Column(
#         String(50),
#         nullable=False,
#         default="Pending",
#     )

#     # --------------------------------------------------
#     # USER / LOCATION INFORMATION
#     # --------------------------------------------------

#     address = Column(
#         String(500),
#         nullable=False,
#     )

#     latitude = Column(
#         Float,
#         nullable=False,
#     )

#     longitude = Column(
#         Float,
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # USER DESCRIPTION
#     # --------------------------------------------------

#     # Optional contextual information supplied by the
#     # reporter. It is NOT used in priority calculation.
#     description = Column(
#         String(500),
#         nullable=True,
#     )

#     # --------------------------------------------------
#     # IMAGE
#     # --------------------------------------------------

#     image_path = Column(
#         String(500),
#         nullable=False,
#     )

#     # Perceptual image hash used by duplicate detection.
#     # Nullable so existing/legacy reports remain valid.
#     image_hash = Column(
#         String(64),
#         nullable=True,
#     )

#     # --------------------------------------------------
#     # CNN PREDICTION
#     # --------------------------------------------------

#     prediction = Column(
#         String(50),
#         nullable=False,
#     )

#     confidence = Column(
#         Float,
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # BUILDING RISK
#     # --------------------------------------------------

#     building_type = Column(
#         String(100),
#         nullable=False,
#     )

#     building_risk = Column(
#         Integer,
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # LOCATION SENSITIVITY
#     # --------------------------------------------------

#     location_sensitivity = Column(
#         String(50),
#         nullable=False,
#     )

#     location_sensitivity_value = Column(
#         Integer,
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # OBSERVED CRACK CONDITION / SEVERITY
#     # --------------------------------------------------

#     observed_condition = Column(
#         String(50),
#         nullable=False,
#     )

#     severity_value = Column(
#         Integer,
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # REPORT FREQUENCY
#     # --------------------------------------------------

#     report_frequency = Column(
#         Integer,
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # PRIORITY RESULT
#     # --------------------------------------------------

#     priority_score = Column(
#         Float,
#         nullable=False,
#         default=0.0,
#     )

#     priority_level = Column(
#         String(50),
#         nullable=False,
#         default="Normal",
#     )

#     # --------------------------------------------------
#     # TIMESTAMP
#     # --------------------------------------------------

#     created_at = Column(
#         DateTime,
#         default=lambda: datetime.now(timezone.utc),
#         nullable=False,
#     )

#     # --------------------------------------------------
#     # USER RELATIONSHIP
#     # --------------------------------------------------

#     user = relationship(
#         "User",
#         back_populates="reports",
#     )
    

# # ==================================================
# # NOTIFICATION MODEL
# # ==================================================

# class Notification(Base):
#     __tablename__ = "notifications"

#     id = Column(Integer, primary_key=True, index=True)
#     user_id = Column(Integer, ForeignKey("users.id"), nullable=False, index=True)
#     report_id = Column(Integer, ForeignKey("damage_reports.id"), nullable=True, index=True)
#     title = Column(String(150), nullable=False)
#     message = Column(Text, nullable=False)
#     is_read = Column(Integer, nullable=False, default=0)
#     created_at = Column(
#         DateTime,
#         default=lambda: datetime.now(timezone.utc),
#         nullable=False,
#     )

#     user = relationship("User", back_populates="notifications")
#     report = relationship("DamageReport")

from datetime import datetime, timezone

from sqlalchemy import (
    Column,
    Integer,
    String,
    Float,
    DateTime,
    ForeignKey,
    Text,
)
from sqlalchemy.orm import relationship

from database import Base


# ==================================================
# USER MODEL
# ==================================================

class User(Base):
    __tablename__ = "users"

    # --------------------------------------------------
    # PRIMARY KEY
    # --------------------------------------------------

    id = Column(
        Integer,
        primary_key=True,
        index=True,
    )

    # --------------------------------------------------
    # ACCOUNT INFORMATION
    # --------------------------------------------------

    full_name = Column(
        String(150),
        nullable=False,
    )

    email = Column(
        String(255),
        unique=True,
        index=True,
        nullable=False,
    )

    password_hash = Column(
        String(255),
        nullable=False,
    )

    # user / admin
    role = Column(
        String(20),
        nullable=False,
        default="user",
    )

    # --------------------------------------------------
    # SAVED PROPERTY INFORMATION
    # --------------------------------------------------

    flat_number = Column(
        String(100),
        nullable=False,
    )

    address = Column(
        String(500),
        nullable=False,
    )

    building_type = Column(
        String(100),
        nullable=False,
    )

    location_sensitivity = Column(
        String(50),
        nullable=False,
    )

    latitude = Column(
        Float,
        nullable=False,
    )

    longitude = Column(
        Float,
        nullable=False,
    )

    # --------------------------------------------------
    # TIMESTAMP
    # --------------------------------------------------

    created_at = Column(
        DateTime,
        default=lambda: datetime.now(timezone.utc),
        nullable=False,
    )

    # --------------------------------------------------
    # RELATIONSHIP
    # --------------------------------------------------

    reports = relationship(
        "DamageReport",
        back_populates="user",
    )

    notifications = relationship(
        "Notification",
        back_populates="user",
        cascade="all, delete-orphan",
    )


# ==================================================
# DAMAGE REPORT MODEL
# ==================================================

class DamageReport(Base):
    __tablename__ = "damage_reports"

    # --------------------------------------------------
    # PRIMARY KEY
    # --------------------------------------------------

    id = Column(
        Integer,
        primary_key=True,
        index=True,
    )

    # --------------------------------------------------
    # REPORT OWNER
    # --------------------------------------------------
    #
    # nullable=True is intentional for now.
    #
    # Your existing database already contains old
    # reports that do not have a user account.
    # This allows us to preserve those records during
    # migration.
    # --------------------------------------------------

    user_id = Column(
        Integer,
        ForeignKey("users.id"),
        nullable=True,
        index=True,
    )

    # --------------------------------------------------
    # WORKFLOW STATUS
    # --------------------------------------------------

    status = Column(
        String(50),
        nullable=False,
        default="Pending",
    )

    # --------------------------------------------------
    # USER / LOCATION INFORMATION
    # --------------------------------------------------

    address = Column(
        String(500),
        nullable=False,
    )

    latitude = Column(
        Float,
        nullable=False,
    )

    longitude = Column(
        Float,
        nullable=False,
    )

    # --------------------------------------------------
    # USER DESCRIPTION
    # --------------------------------------------------

    # Optional contextual information supplied by the
    # reporter. It is NOT used in priority calculation.
    description = Column(
        String(500),
        nullable=True,
    )

    # --------------------------------------------------
    # IMAGE
    # --------------------------------------------------

    image_path = Column(
        String(500),
        nullable=False,
    )

    # Perceptual image hash used by duplicate detection.
    # Nullable so existing/legacy reports remain valid.
    image_hash = Column(
        String(64),
        nullable=True,
    )

    # --------------------------------------------------
    # CNN PREDICTION
    # --------------------------------------------------

    prediction = Column(
        String(50),
        nullable=False,
    )

    confidence = Column(
        Float,
        nullable=False,
    )

    # --------------------------------------------------
    # BUILDING RISK
    # --------------------------------------------------

    building_type = Column(
        String(100),
        nullable=False,
    )

    building_risk = Column(
        Integer,
        nullable=False,
    )

    # --------------------------------------------------
    # LOCATION SENSITIVITY
    # --------------------------------------------------

    location_sensitivity = Column(
        String(50),
        nullable=False,
    )

    location_sensitivity_value = Column(
        Integer,
        nullable=False,
    )

    # --------------------------------------------------
    # OBSERVED CRACK CONDITION / SEVERITY
    # --------------------------------------------------

    observed_condition = Column(
        String(50),
        nullable=False,
    )

    severity_value = Column(
        Integer,
        nullable=False,
    )

    # --------------------------------------------------
    # REPORT FREQUENCY
    # --------------------------------------------------

    report_frequency = Column(
        Integer,
        nullable=False,
    )

    # --------------------------------------------------
    # PRIORITY RESULT
    # --------------------------------------------------

    priority_score = Column(
        Float,
        nullable=False,
        default=0.0,
    )

    priority_level = Column(
        String(50),
        nullable=False,
        default="Normal",
    )

    # --------------------------------------------------
    # TIMESTAMP
    # --------------------------------------------------

    created_at = Column(
        DateTime,
        default=lambda: datetime.now(timezone.utc),
        nullable=False,
    )

    # --------------------------------------------------
    # USER RELATIONSHIP
    # --------------------------------------------------

    user = relationship(
        "User",
        back_populates="reports",
    )

    status_history = relationship(
        "ReportStatusHistory",
        back_populates="report",
        cascade="all, delete-orphan",
        order_by="ReportStatusHistory.changed_at",
    )
    

# ==================================================
# REPORT STATUS HISTORY MODEL
# ==================================================

class ReportStatusHistory(Base):
    __tablename__ = "report_status_history"

    id = Column(Integer, primary_key=True, index=True)
    report_id = Column(
        Integer,
        ForeignKey("damage_reports.id"),
        nullable=False,
        index=True,
    )
    status = Column(String(50), nullable=False)
    changed_at = Column(
        DateTime,
        default=lambda: datetime.now(timezone.utc),
        nullable=False,
    )

    report = relationship(
        "DamageReport",
        back_populates="status_history",
    )


# ==================================================
# NOTIFICATION MODEL
# ==================================================

class Notification(Base):
    __tablename__ = "notifications"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id"), nullable=False, index=True)
    report_id = Column(Integer, ForeignKey("damage_reports.id"), nullable=True, index=True)
    title = Column(String(150), nullable=False)
    message = Column(Text, nullable=False)
    is_read = Column(Integer, nullable=False, default=0)
    created_at = Column(
        DateTime,
        default=lambda: datetime.now(timezone.utc),
        nullable=False,
    )

    user = relationship("User", back_populates="notifications")
    report = relationship("DamageReport")
