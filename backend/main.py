

from datetime import datetime, timedelta, timezone

from typing import Optional



from fastapi import (

    FastAPI,

    UploadFile,

    File,

    Form,

    HTTPException,

    Depends,

    status,

)

from fastapi.staticfiles import StaticFiles
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials

from pydantic import BaseModel

from tensorflow.keras.models import load_model

from PIL import Image



from jose import JWTError, jwt

from passlib.context import CryptContext



import numpy as np

import os

import math

import shutil

import uuid

import imagehash
import cloudinary
import cloudinary.uploader

from database import engine, SessionLocal

from models import Base, DamageReport, User, Notification, ReportStatusHistory





# ==================================================

# DATABASE SETUP

# ==================================================



Base.metadata.create_all(bind=engine)





# ==================================================

# FASTAPI APP

# ==================================================



app = FastAPI(

    title="Smart Structural Damage Monitoring API",

    version="2.0.0",

)

# Damage evidence storage exposed through HTTP for the mobile app.
UPLOAD_DIR = "uploads"
os.makedirs(UPLOAD_DIR, exist_ok=True)
app.mount(
    "/uploads",
    StaticFiles(directory=UPLOAD_DIR),
    name="uploads",
)






# ==================================================

# AUTH CONFIGURATION

# ==================================================



# FYP/local-development secret.

# Before real production deployment, move this to an

# environment variable and use a strong random secret.

SECRET_KEY = "smart-damage-system-fyp-secret-key-2026"



ALGORITHM = "HS256"



ACCESS_TOKEN_EXPIRE_MINUTES = 60 * 24 * 7





password_context = CryptContext(

    schemes=["bcrypt"],

    deprecated="auto",

)



security = HTTPBearer()





# ==================================================

# DUPLICATE DETECTION CONFIGURATION

# ==================================================

cloudinary.config(
    cloud_name=os.getenv("CLOUDINARY_CLOUD_NAME"),
    api_key=os.getenv("CLOUDINARY_API_KEY"),
    api_secret=os.getenv("CLOUDINARY_API_SECRET"),
    secure=True,
)

# Reports within this geographical distance are

# considered candidates for image comparison.

DUPLICATE_GPS_THRESHOLD_METERS = 15.0



# Maximum perceptual-hash Hamming distance allowed

# for two images to be considered visually similar.

DUPLICATE_HASH_THRESHOLD = 8







def calculate_gps_distance(

    lat1: float,

    lon1: float,

    lat2: float,

    lon2: float,

) -> float:

    """

    Calculate distance between two GPS coordinates

    using the Haversine formula.



    Returns distance in meters.

    """



    earth_radius = 6371000.0



    lat1_rad = math.radians(lat1)

    lat2_rad = math.radians(lat2)



    delta_lat = math.radians(

        lat2 - lat1

    )



    delta_lon = math.radians(

        lon2 - lon1

    )



    a = (

        math.sin(delta_lat / 2) ** 2

        + math.cos(lat1_rad)

        * math.cos(lat2_rad)

        * math.sin(delta_lon / 2) ** 2

    )



    c = 2 * math.atan2(

        math.sqrt(a),

        math.sqrt(1 - a),

    )



    return earth_radius * c



def generate_image_hash(

    image: Image.Image,

) -> str:

    """

    Generate a perceptual hash (pHash) for

    duplicate-image detection.

    """



    rgb_image = image.convert("RGB")



    return str(

        imagehash.phash(rgb_image)

    )



def calculate_hash_distance(

    hash1: str,

    hash2: str,

) -> int:

    """

    Calculate Hamming distance between

    two perceptual image hashes.



    Smaller value = more visually similar.

    """



    first_hash = imagehash.hex_to_hash(

        hash1

    )



    second_hash = imagehash.hex_to_hash(

        hash2

    )



    return first_hash - second_hash



def find_duplicate_report(

    db,

    latitude: float,

    longitude: float,

    new_image_hash: str,

):

    """

    Search existing reports for a potential

    duplicate using BOTH:



    1. GPS proximity

    2. perceptual image similarity



    Returns:

        (report, gps_distance, hash_distance)



    or:

        (None, None, None)

    """



    existing_reports = (

        db.query(DamageReport)

        .filter(

            DamageReport.image_hash.isnot(None)

        )

        .all()

    )



    best_match = None

    best_gps_distance = None

    best_hash_distance = None



    for existing in existing_reports:



        gps_distance = (

            calculate_gps_distance(

                latitude,

                longitude,

                existing.latitude,

                existing.longitude,

            )

        )



        # First filter:

        # report must be geographically nearby.

        if (

            gps_distance

            > DUPLICATE_GPS_THRESHOLD_METERS

        ):

            continue



        try:

            hash_distance = (

                calculate_hash_distance(

                    new_image_hash,

                    existing.image_hash,

                )

            )

        except Exception:

            continue



        # Second filter:

        # image must also be visually similar.

        if (

            hash_distance

            > DUPLICATE_HASH_THRESHOLD

        ):

            continue



        # Keep the strongest image match.

        if (

            best_match is None

            or hash_distance

            < best_hash_distance

        ):

            best_match = existing

            best_gps_distance = gps_distance

            best_hash_distance = hash_distance



    return (

        best_match,

        best_gps_distance,

        best_hash_distance,

    )

# ==================================================

# PYDANTIC SCHEMAS

# ==================================================





class SignupRequest(BaseModel):

    full_name: str

    email: str

    password: str



    flat_number: str

    address: str



    building_type: str

    location_sensitivity: str



    latitude: float

    longitude: float





class LoginRequest(BaseModel):

    email: str

    password: str





class StatusUpdate(BaseModel):

    status: str





# ==================================================

# ALLOWED VALUES

# ==================================================



ALLOWED_STATUSES = {

    "Pending",

    "Under Review",

    "Resolved",

}





# ==================================================

# LOAD CNN MODEL

# ==================================================



model = load_model(

    "best_model.keras",

    compile=False,

)



IMG_SIZE = 224





# ==================================================

# IMAGE PREPROCESSING

# ==================================================



def preprocess_image(image):



    image = image.resize(

        (IMG_SIZE, IMG_SIZE)

    )



    image = np.array(

        image,

        dtype=np.float32,

    ) / 255.0



    image = np.expand_dims(

        image,

        axis=0,

    )



    return image





# ==================================================

# BUILDING RISK

# ==================================================



def get_building_risk(building_type):



    mapping = {

        "residential": 1,

        "commercial": 2,

        "public infrastructure": 3,

    }



    return mapping.get(

        building_type.strip().lower()

    )





# ==================================================

# LOCATION SENSITIVITY

# ==================================================



def get_location_sensitivity(

    location_sensitivity,

):



    mapping = {

        "low": 1,

        "moderate": 2,

        "high": 3,

    }



    return mapping.get(

        location_sensitivity.strip().lower()

    )





# ==================================================

# OBSERVED CONDITION

# ==================================================



def get_severity(

    observed_condition,

):



    mapping = {

        "minor": 1,

        "moderate": 2,

        "major": 3,

    }



    return mapping.get(

        observed_condition.strip().lower()

    )





# ==================================================

# NORMALIZE ADDRESS

# ==================================================



def normalize_address(address):



    return " ".join(

        address.strip().lower().split()

    )





# ==================================================

# REPORT FREQUENCY

# ==================================================



def get_report_frequency(

    db,

    address,

):



    normalized_address = normalize_address(

        address

    )



    previous_reports = (

        db.query(DamageReport)

        .all()

    )



    matching_reports = 0



    for report in previous_reports:



        if normalize_address(

            report.address

        ) == normalized_address:



            matching_reports += 1



    total_reports = (

        matching_reports + 1

    )



    if total_reports == 1:

        return 1



    elif total_reports <= 3:

        return 2



    else:

        return 3





# ==================================================

# PRIORITY CALCULATION

# ==================================================



def calculate_priority(

    severity,

    building_risk,

    report_frequency,

    location_sensitivity,

):



    priority_score = (

        (0.5 * severity)

        + (0.2 * building_risk)

        + (0.2 * report_frequency)

        + (0.1 * location_sensitivity)

    )



    priority_score = round(

        priority_score,

        2,

    )



    # Refined FYP thresholds.
    #
    # The weighted formula naturally ranges from 1.00 to 3.00.
    # These thresholds provide useful Low / Medium / High
    # separation while preserving the original weights.
    #
    # Low:    1.00 - 1.69
    # Medium: 1.70 - 2.19
    # High:   2.20 - 3.00

    if priority_score >= 2.20:



        priority_level = "High"



    elif priority_score >= 1.70:



        priority_level = "Medium"



    else:



        priority_level = "Low"



    return (

        priority_score,

        priority_level,

    )





# ==================================================

# PASSWORD HELPERS

# ==================================================



def hash_password(

    password: str,

):



    return password_context.hash(

        password

    )





def verify_password(

    plain_password: str,

    hashed_password: str,

):



    return password_context.verify(

        plain_password,

        hashed_password,

    )





# ==================================================

# JWT TOKEN

# ==================================================



def create_access_token(

    user: User,

):



    expire = (

        datetime.now(timezone.utc)

        + timedelta(

            minutes=ACCESS_TOKEN_EXPIRE_MINUTES

        )

    )



    payload = {

        "sub": str(user.id),

        "role": user.role,

        "exp": expire,

    }



    return jwt.encode(

        payload,

        SECRET_KEY,

        algorithm=ALGORITHM,

    )





# ==================================================

# CURRENT USER

# ==================================================



def get_current_user(

    credentials: HTTPAuthorizationCredentials = Depends(

        security

    ),

):



    token = credentials.credentials



    credentials_exception = HTTPException(

        status_code=status.HTTP_401_UNAUTHORIZED,

        detail=(

            "Invalid or expired authentication token."

        ),

        headers={

            "WWW-Authenticate": "Bearer"

        },

    )



    try:



        payload = jwt.decode(

            token,

            SECRET_KEY,

            algorithms=[ALGORITHM],

        )



        user_id = payload.get("sub")



        if user_id is None:

            raise credentials_exception



        user_id = int(user_id)



    except (

        JWTError,

        ValueError,

    ):



        raise credentials_exception



    db = SessionLocal()



    try:



        user = (

            db.query(User)

            .filter(

                User.id == user_id

            )

            .first()

        )



        if user is None:

            raise credentials_exception



        # Detach object before DB closes.

        db.expunge(user)



        return user



    finally:



        db.close()





# ==================================================

# ADMIN CHECK

# ==================================================



def require_admin(

    current_user: User = Depends(

        get_current_user

    ),

):



    if current_user.role != "admin":



        raise HTTPException(

            status_code=status.HTTP_403_FORBIDDEN,

            detail="Admin access required.",

        )



    return current_user





# ==================================================

# USER SERIALIZER

# ==================================================



def user_to_dict(

    user: User,

):



    return {

        "id": user.id,

        "full_name": user.full_name,

        "email": user.email,

        "role": user.role,

        "flat_number": user.flat_number,

        "address": user.address,

        "building_type": user.building_type,

        "location_sensitivity": (

            user.location_sensitivity

        ),

        "latitude": user.latitude,

        "longitude": user.longitude,

        "created_at": (

            user.created_at.isoformat()

            if user.created_at

            else None

        ),

    }





# ==================================================

# REPORT SERIALIZER

# ==================================================



def report_to_dict(

    report: DamageReport,

):



    return {

        "id": report.id,

        "user_id": report.user_id,



        "address": report.address,

        "description": report.description,



        "latitude": report.latitude,

        "longitude": report.longitude,



        "image_path": report.image_path,
        "image_hash": report.image_hash,



        "prediction": report.prediction,

        "confidence": report.confidence,



        "building_type": (

            report.building_type

        ),



        "building_risk": (

            report.building_risk

        ),



        "location_sensitivity": (

            report.location_sensitivity

        ),



        "location_sensitivity_value": (

            report.location_sensitivity_value

        ),



        "observed_condition": (

            report.observed_condition

        ),



        "severity_value": (

            report.severity_value

        ),



        "report_frequency": (

            report.report_frequency

        ),



        "priority_score": (

            report.priority_score

        ),



        "priority_level": (

            report.priority_level

        ),



        "status": report.status,



        "created_at": (

            report.created_at.isoformat()

            if report.created_at

            else None

        ),

    }





# ==================================================
# NOTIFICATION SERIALIZER
# ==================================================

def notification_to_dict(notification: Notification):
    return {
        "id": notification.id,
        "user_id": notification.user_id,
        "report_id": notification.report_id,
        "title": notification.title,
        "message": notification.message,
        "is_read": bool(notification.is_read),
        "created_at": (
            notification.created_at.isoformat()
            if notification.created_at
            else None
        ),
    }


# ==================================================
# REPORT STATUS HISTORY SERIALIZER
# ==================================================

def report_status_history_to_dict(item: ReportStatusHistory):
    return {
        "id": item.id, "report_id": item.report_id, "status": item.status,
        "changed_at": item.changed_at.isoformat() if item.changed_at else None,
    }


# ==================================================

# HEALTH CHECK

# ==================================================



@app.get("/")

def root():



    return {

        "message": (

            "Smart Damage Monitoring API is running"

        ),

        "version": "2.0.0",

    }





# ==================================================

# SIGN UP

# ==================================================



@app.post("/auth/signup")

def signup(

    signup_data: SignupRequest,

):



    db = SessionLocal()



    try:



        # ------------------------------------------

        # CLEAN DATA

        # ------------------------------------------



        full_name = (

            signup_data.full_name.strip()

        )



        email = (

            signup_data.email

            .strip()

            .lower()

        )



        flat_number = (

            signup_data.flat_number.strip()

        )



        address = (

            signup_data.address.strip()

        )



        building_type = (

            signup_data.building_type.strip()

        )



        location_sensitivity = (

            signup_data

            .location_sensitivity

            .strip()

        )



        password = signup_data.password





        # ------------------------------------------

        # VALIDATE BASIC INFORMATION

        # ------------------------------------------



        if not full_name:



            raise HTTPException(

                status_code=400,

                detail="Full name is required.",

            )



        if not email:



            raise HTTPException(

                status_code=400,

                detail="Email is required.",

            )



        if (

            "@" not in email

            or "." not in email.split("@")[-1]

        ):



            raise HTTPException(

                status_code=400,

                detail="Enter a valid email address.",

            )



        if len(password) < 6:



            raise HTTPException(

                status_code=400,

                detail=(

                    "Password must contain at least "

                    "6 characters."

                ),

            )



        if not flat_number:



            raise HTTPException(

                status_code=400,

                detail=(

                    "Flat / house number is required."

                ),

            )



        if not address:



            raise HTTPException(

                status_code=400,

                detail="Address is required.",

            )





        # ------------------------------------------

        # VALIDATE PROPERTY INFORMATION

        # ------------------------------------------



        if get_building_risk(

            building_type

        ) is None:



            raise HTTPException(

                status_code=400,

                detail=(

                    "Invalid building type. "

                    "Use Residential, Commercial, "

                    "or Public Infrastructure."

                ),

            )



        if get_location_sensitivity(

            location_sensitivity

        ) is None:



            raise HTTPException(

                status_code=400,

                detail=(

                    "Invalid location sensitivity. "

                    "Use Low, Moderate, or High."

                ),

            )





        # ------------------------------------------

        # VALIDATE GPS

        # ------------------------------------------



        if not (

            -90

            <= signup_data.latitude

            <= 90

        ):



            raise HTTPException(

                status_code=400,

                detail="Invalid latitude.",

            )



        if not (

            -180

            <= signup_data.longitude

            <= 180

        ):



            raise HTTPException(

                status_code=400,

                detail="Invalid longitude.",

            )





        # ------------------------------------------

        # CHECK DUPLICATE EMAIL

        # ------------------------------------------



        existing_user = (

            db.query(User)

            .filter(

                User.email == email

            )

            .first()

        )



        if existing_user:



            raise HTTPException(

                status_code=409,

                detail=(

                    "An account with this email "

                    "already exists."

                ),

            )





        # ------------------------------------------

        # CREATE USER

        # ------------------------------------------



        new_user = User(

            full_name=full_name,

            email=email,



            password_hash=hash_password(

                password

            ),



            # Public signup always creates user.

            role="user",



            flat_number=flat_number,

            address=address,



            building_type=building_type,



            location_sensitivity=(

                location_sensitivity

            ),



            latitude=signup_data.latitude,

            longitude=signup_data.longitude,

        )



        db.add(new_user)



        db.commit()



        db.refresh(new_user)





        # ------------------------------------------

        # LOGIN IMMEDIATELY AFTER SIGNUP

        # ------------------------------------------



        access_token = create_access_token(

            new_user

        )



        return {

            "message": (

                "Account created successfully."

            ),

            "access_token": access_token,

            "token_type": "bearer",

            "user": user_to_dict(

                new_user

            ),

        }



    except HTTPException:



        db.rollback()

        raise



    except Exception as e:



        db.rollback()



        raise HTTPException(

            status_code=500,

            detail=(

                f"Unable to create account: {str(e)}"

            ),

        )



    finally:



        db.close()





# ==================================================

# LOGIN

# ==================================================



@app.post("/auth/login")

def login(

    login_data: LoginRequest,

):



    db = SessionLocal()



    try:



        email = (

            login_data.email

            .strip()

            .lower()

        )



        user = (

            db.query(User)

            .filter(

                User.email == email

            )

            .first()

        )



        if user is None:



            raise HTTPException(

                status_code=401,

                detail=(

                    "Invalid email or password."

                ),

            )



        if not verify_password(

            login_data.password,

            user.password_hash,

        ):



            raise HTTPException(

                status_code=401,

                detail=(

                    "Invalid email or password."

                ),

            )



        access_token = create_access_token(

            user

        )



        return {

            "message": (

                "Login successful."

            ),

            "access_token": access_token,

            "token_type": "bearer",

            "user": user_to_dict(

                user

            ),

        }



    except HTTPException:



        raise



    except Exception as e:



        raise HTTPException(

            status_code=500,

            detail=(

                f"Unable to login: {str(e)}"

            ),

        )



    finally:



        db.close()





# ==================================================

# CURRENT USER PROFILE

# ==================================================



@app.get("/auth/me")

def get_my_profile(

    current_user: User = Depends(

        get_current_user

    ),

):



    return user_to_dict(

        current_user

    )





# ==================================================

# CREATE DAMAGE REPORT

# ==================================================



@app.post("/report")

async def create_report(



    address: str = Form(...),



    latitude: float = Form(...),

    longitude: float = Form(...),



    building_type: str = Form(...),



    location_sensitivity: str = Form(...),



    observed_condition: str = Form(...),

    description: str = Form(""),



    file: UploadFile = File(...),



    current_user: User = Depends(

        get_current_user

    ),

):



    db = SessionLocal()



    file_location = None



    try:

        clean_description = description.strip()

        if len(clean_description) > 500:
            raise HTTPException(
                status_code=400,
                detail=(
                    "Damage description must be "
                    "500 characters or fewer."
                ),
            )



        # ------------------------------------------

        # 1. VALIDATE ADDRESS

        # ------------------------------------------



        address = address.strip()



        if not address:



            raise HTTPException(

                status_code=400,

                detail=(

                    "Address cannot be empty."

                ),

            )





        # ------------------------------------------

        # 2. BUILDING TYPE

        # ------------------------------------------



        building_risk = (

            get_building_risk(

                building_type

            )

        )



        if building_risk is None:



            raise HTTPException(

                status_code=400,

                detail=(

                    "Invalid building type. "

                    "Use Residential, Commercial, "

                    "or Public Infrastructure."

                ),

            )





        # ------------------------------------------

        # 3. LOCATION SENSITIVITY

        # ------------------------------------------



        location_sensitivity_value = (

            get_location_sensitivity(

                location_sensitivity

            )

        )



        if (

            location_sensitivity_value

            is None

        ):



            raise HTTPException(

                status_code=400,

                detail=(

                    "Invalid location sensitivity. "

                    "Use Low, Moderate, or High."

                ),

            )





        # ------------------------------------------

        # 4. OBSERVED CONDITION

        # ------------------------------------------



        severity = get_severity(

            observed_condition

        )



        if severity is None:



            raise HTTPException(

                status_code=400,

                detail=(

                    "Invalid observed condition. "

                    "Use Minor, Moderate, or Major."

                ),

            )





        # ------------------------------------------

        # 5. GPS

        # ------------------------------------------



        if not (

            -90 <= latitude <= 90

        ):



            raise HTTPException(

                status_code=400,

                detail="Invalid latitude.",

            )



        if not (

            -180 <= longitude <= 180

        ):



            raise HTTPException(

                status_code=400,

                detail="Invalid longitude.",

            )





        # ------------------------------------------

        # 6. FILE

        # ------------------------------------------



        if not file.filename:



            raise HTTPException(

                status_code=400,

                detail=(

                    "Image file is required."

                ),

            )



        allowed_extensions = {

            ".jpg",

            ".jpeg",

            ".png",

        }



        file_extension = (

            os.path.splitext(

                file.filename

            )[1].lower()

        )



        if (

            file_extension

            not in allowed_extensions

        ):



            raise HTTPException(

                status_code=400,

                detail=(

                    "Invalid image type. "

                    "Only JPG, JPEG and PNG "

                    "are allowed."

                ),

            )





        # ------------------------------------------

        # 7. UPLOAD FOLDER

        # ------------------------------------------



        os.makedirs(

            "uploads",

            exist_ok=True,

        )





        # ------------------------------------------

        # 8. UNIQUE IMAGE NAME

        # ------------------------------------------



        unique_filename = (

            f"{uuid.uuid4().hex}"

            f"{file_extension}"

        )



        file_location = os.path.join(

            "uploads",

            unique_filename,

        )





        # ------------------------------------------

        # 9. SAVE IMAGE

        # ------------------------------------------



        with open(

            file_location,

            "wb",

        ) as buffer:



            shutil.copyfileobj(

                file.file,

                buffer,

            )





        # ------------------------------------------

        # 10. OPEN IMAGE

        # ------------------------------------------



        try:



            with Image.open(

                file_location

            ) as uploaded_image:



                image = (

                    uploaded_image.convert(

                        "RGB"

                    )

                )



        except Exception:

            if (
                    file_location
                    and os.path.exists(file_location)
                ):



                os.remove(

                    file_location

                )



            raise HTTPException(

                status_code=400,

                detail="Invalid image file.",

            )





        # ------------------------------------------

        # 11. PREPROCESS

        # ------------------------------------------



        processed_image = (

            preprocess_image(

                image

            )

        )





        # ------------------------------------------

        # 12. CNN

        # ------------------------------------------



        prediction = model.predict(

            processed_image,

            verbose=0,

        )



        raw_score = float(

            prediction[0][0]

        )





        # ------------------------------------------

        # CLASS MAPPING

        #

        # crack    = 0

        # no_crack = 1

        # ------------------------------------------



        if raw_score < 0.5:



            result = "Crack"



            confidence = (

                1 - raw_score

            )



        else:



            result = "No Crack"



            confidence = raw_score



        confidence = round(

            confidence,

            4,

        )





        # ------------------------------------------
        # 13. GENERATE IMAGE HASH
        # ------------------------------------------

        new_image_hash = generate_image_hash(
            image
        )


        # ------------------------------------------
        # 14. DUPLICATE DETECTION
        #
        # Duplicate requires BOTH:
        # 1. nearby GPS coordinates
        # 2. visually similar pHash
        # ------------------------------------------

        (
            duplicate_report,
            duplicate_gps_distance,
            duplicate_hash_distance,
        ) = find_duplicate_report(
            db,
            latitude,
            longitude,
            new_image_hash,
        )


        if duplicate_report is not None:

            # Do not create another database row.
            current_frequency = (
                duplicate_report.report_frequency
                or 1
            )

            if current_frequency < 3:
                duplicate_report.report_frequency = (
                    current_frequency + 1
                )
            else:
                duplicate_report.report_frequency = 3


            # Recalculate priority on the existing row.
            if duplicate_report.prediction == "Crack":

                (
                    priority_score,
                    priority_level,
                ) = calculate_priority(
                    duplicate_report.severity_value,
                    duplicate_report.building_risk,
                    duplicate_report.report_frequency,
                    duplicate_report.location_sensitivity_value,
                )

                duplicate_report.priority_score = (
                    priority_score
                )

                duplicate_report.priority_level = (
                    priority_level
                )

            else:

                # Preserve current project behavior.
                duplicate_report.priority_score = 0.0
                duplicate_report.priority_level = "Normal"


            db.commit()
            db.refresh(duplicate_report)


            # No new row is being kept, so remove the
            # newly uploaded duplicate image.
            if (
                file_location
                and os.path.exists(file_location)
            ):
                os.remove(file_location)

            file_location = None


            same_owner = (
                duplicate_report.user_id
                == current_user.id
            )

            response = {
                "duplicate_detected": True,
                "message": (
                    "Similar damage has already been "
                    "reported. The existing report "
                    "frequency and priority were updated."
                ),
                "can_view_existing_report": same_owner,
            }

            # Duplicate detection remains system-wide,
            # but another user's report data is private.
            if same_owner:
                response["existing_report_id"] = (
                    duplicate_report.id
                )
                response["gps_distance_meters"] = round(
                    duplicate_gps_distance,
                    2,
                )
                response["hash_distance"] = (
                    duplicate_hash_distance
                )
                response["report"] = report_to_dict(
                    duplicate_report
                )

            return response


        # ------------------------------------------
        # 15. NEW UNIQUE DAMAGE
        #
        # A unique damage starts at frequency 1.
        # Frequency increases only when that same
        # damage is reported again.
        # ------------------------------------------

        report_frequency = 1


        # ------------------------------------------
        # 16. PRIORITY
        # ------------------------------------------

        if result == "Crack":

            (
                priority_score,
                priority_level,
            ) = calculate_priority(
                severity,
                building_risk,
                report_frequency,
                location_sensitivity_value,
            )

        else:

            priority_score = 0.0
            priority_level = "Normal"


        # ------------------------------------------
        # 17. UPLOAD UNIQUE IMAGE TO CLOUDINARY
        # ------------------------------------------

        try:
            cloudinary_result = cloudinary.uploader.upload(
                file_location,
                folder="smart_damage/reports",
                resource_type="image",
            )
            cloud_image_url = cloudinary_result["secure_url"]

        except Exception as error:

            print(
                f"CLOUDINARY UPLOAD ERROR: "
                f"{type(error).__name__}: {error}",
                flush=True,
            )

            if file_location and os.path.exists(file_location):
                os.remove(file_location)

            file_location = None

            raise HTTPException(
                status_code=500,
                detail="Unable to store damage image in cloud storage.",
            )

        # ------------------------------------------
        # 18. SAVE NEW UNIQUE REPORT
        # ------------------------------------------

        new_report = DamageReport(

            user_id=current_user.id,

            address=address,

            description=(
                clean_description or None
            ),

            latitude=latitude,
            longitude=longitude,

            image_path=cloud_image_url,
            image_hash=new_image_hash,

            prediction=result,
            confidence=confidence,

            building_type=(
                building_type.strip()
            ),

            building_risk=(
                building_risk
            ),

            location_sensitivity=(
                location_sensitivity.strip()
            ),

            location_sensitivity_value=(
                location_sensitivity_value
            ),

            observed_condition=(
                observed_condition.strip()
            ),

            severity_value=severity,

            report_frequency=(
                report_frequency
            ),

            priority_score=(
                priority_score
            ),

            priority_level=(
                priority_level
            ),

            status="Pending",
        )

        db.add(new_report)

        db.commit()

        db.refresh(new_report)

        # Cloudinary now holds the permanent image.
        # Delete the temporary local copy used by Pillow,
        # CNN inference and perceptual hashing.
        if file_location and os.path.exists(file_location):
            os.remove(file_location)

        file_location = None

        return {
            "duplicate_detected": False,
            "message": "Damage report created successfully.",
            "report": report_to_dict(
                new_report
            ),
        }



    except HTTPException:



        db.rollback()

        raise



    except Exception as e:



        db.rollback()



        if (

            file_location

            and os.path.exists(

                file_location

            )

        ):



            os.remove(

                file_location

            )



        raise HTTPException(

            status_code=500,

            detail=(

                f"Internal server error: {str(e)}"

            ),

        )



    finally:



        db.close()





# ==================================================

# USER - MY REPORTS

# ==================================================



@app.get("/reports/me")

def get_my_reports(

    current_user: User = Depends(

        get_current_user

    ),

):



    db = SessionLocal()



    try:



        reports = (

            db.query(DamageReport)

            .filter(

                DamageReport.user_id

                == current_user.id

            )

            .order_by(

                DamageReport.id.desc()

            )

            .all()

        )



        return [

            report_to_dict(report)

            for report in reports

        ]



    except Exception as e:



        raise HTTPException(

            status_code=500,

            detail=(

                "Unable to retrieve "

                f"your reports: {str(e)}"

            ),

        )



    finally:



        db.close()





# ==================================================

# USER - GET OWN SINGLE REPORT

# ==================================================



@app.get("/reports/me/{report_id}")

def get_my_report(

    report_id: int,



    current_user: User = Depends(

        get_current_user

    ),

):



    db = SessionLocal()



    try:



        report = (

            db.query(DamageReport)

            .filter(

                DamageReport.id

                == report_id,



                DamageReport.user_id

                == current_user.id,

            )

            .first()

        )



        if report is None:



            raise HTTPException(

                status_code=404,

                detail="Report not found.",

            )



        return report_to_dict(

            report

        )



    except HTTPException:



        raise



    except Exception as e:



        raise HTTPException(

            status_code=500,

            detail=(

                f"Unable to retrieve report: {str(e)}"

            ),

        )



    finally:



        db.close()





# ==================================================

# USER - REPORT SAME DAMAGE AGAIN

# ==================================================



@app.post("/reports/me/{report_id}/report-again")

def report_damage_again(

    report_id: int,



    current_user: User = Depends(

        get_current_user

    ),

):



    db = SessionLocal()



    try:



        # ------------------------------------------

        # 1. FIND REPORT AND VERIFY OWNERSHIP

        # ------------------------------------------



        report = (

            db.query(DamageReport)

            .filter(

                DamageReport.id == report_id,

                DamageReport.user_id

                == current_user.id,

            )

            .first()

        )



        if report is None:



            raise HTTPException(

                status_code=404,

                detail="Report not found.",

            )



        # ------------------------------------------

        # 2. INCREASE FREQUENCY CATEGORY

        #

        # 1 = First report

        # 2 = Repeated report

        # 3 = Frequent report

        #

        # Do not create another DamageReport row.

        # ------------------------------------------



        current_frequency = (

            report.report_frequency or 1

        )



        if current_frequency < 3:

            report.report_frequency = (

                current_frequency + 1

            )

        else:

            report.report_frequency = 3



        # ------------------------------------------

        # 3. RECALCULATE PRIORITY

        # ------------------------------------------



        if report.prediction == "Crack":



            (

                priority_score,

                priority_level,

            ) = calculate_priority(



                report.severity_value,

                report.building_risk,

                report.report_frequency,

                report.location_sensitivity_value,

            )



            report.priority_score = (

                priority_score

            )



            report.priority_level = (

                priority_level

            )



        else:



            # Preserve existing project rule:

            # No Crack = Normal priority.

            report.priority_score = 0.0

            report.priority_level = "Normal"



        # ------------------------------------------

        # 4. UPDATE SAME DATABASE ROW

        # ------------------------------------------



        db.commit()



        db.refresh(report)



        # ------------------------------------------

        # 5. RETURN UPDATED REPORT

        # ------------------------------------------



        return report_to_dict(

            report

        )



    except HTTPException:



        db.rollback()

        raise



    except Exception as e:



        db.rollback()



        raise HTTPException(

            status_code=500,

            detail=(

                "Unable to report damage again: "

                f"{str(e)}"

            ),

        )



    finally:



        db.close()



# ==================================================
# USER - REPORT STATUS TIMELINE
# ==================================================

@app.get("/reports/me/{report_id}/timeline")
def get_my_report_timeline(
    report_id: int,
    current_user: User = Depends(get_current_user),
):
    db = SessionLocal()
    try:
        report = (
            db.query(DamageReport)
            .filter(
                DamageReport.id == report_id,
                DamageReport.user_id == current_user.id,
            )
            .first()
        )
        if report is None:
            raise HTTPException(status_code=404, detail="Report not found.")

        history = (
            db.query(ReportStatusHistory)
            .filter(ReportStatusHistory.report_id == report.id)
            .order_by(ReportStatusHistory.changed_at.asc(), ReportStatusHistory.id.asc())
            .all()
        )
        return {
            "report_id": report.id,
            "current_status": report.status,
            "timeline": [report_status_history_to_dict(item) for item in history],
        }
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Unable to retrieve report timeline: {str(e)}")
    finally:
        db.close()


# ==================================================

# ADMIN - GET ALL REPORTS

# ==================================================



@app.get("/admin/reports")

def admin_get_reports(

    admin: User = Depends(

        require_admin

    ),

):



    db = SessionLocal()



    try:



        reports = (

            db.query(DamageReport)
        .order_by(
            DamageReport.priority_score.desc(),
            DamageReport.created_at.desc(),
        )
        .all()

        )



        return [

            report_to_dict(report)

            for report in reports

        ]



    except Exception as e:



        raise HTTPException(

            status_code=500,

            detail=(

                "Unable to retrieve "

                f"reports: {str(e)}"

            ),

        )



    finally:



        db.close()





# ==================================================

# ADMIN - GET SINGLE REPORT

# ==================================================



@app.get(

    "/admin/reports/{report_id}"

)

def admin_get_report(

    report_id: int,



    admin: User = Depends(

        require_admin

    ),

):



    db = SessionLocal()



    try:



        report = (

            db.query(DamageReport)

            .filter(

                DamageReport.id

                == report_id

            )

            .first()

        )



        if report is None:



            raise HTTPException(

                status_code=404,

                detail="Report not found.",

            )



        return report_to_dict(

            report

        )



    except HTTPException:



        raise



    except Exception as e:



        raise HTTPException(

            status_code=500,

            detail=(

                f"Unable to retrieve report: {str(e)}"

            ),

        )



    finally:



        db.close()





# ==================================================

# ADMIN - UPDATE REPORT STATUS

# ==================================================



@app.patch(

    "/admin/reports/{report_id}/status"

)

def admin_update_report_status(



    report_id: int,



    status_update: StatusUpdate,



    admin: User = Depends(

        require_admin

    ),

):



    db = SessionLocal()



    try:



        report = (

            db.query(DamageReport)

            .filter(

                DamageReport.id

                == report_id

            )

            .first()

        )



        if report is None:



            raise HTTPException(

                status_code=404,

                detail="Report not found.",

            )



        requested_status = (

            status_update.status.strip()

        )



        if (

            requested_status

            not in ALLOWED_STATUSES

        ):



            raise HTTPException(

                status_code=400,

                detail=(

                    "Invalid report status. "

                    "Allowed statuses are: "

                    "Pending, Under Review, "

                    "Resolved."

                ),

            )



        current_status = (
            report.status or "Pending"
        ).strip()

        valid_transitions = {
            "Pending": {"Under Review"},
            "Under Review": {"Resolved"},
            "Resolved": set(),
        }

        if requested_status == current_status:
            return {
                "message": "Report status is already up to date.",
                "id": report.id,
                "status": report.status,
            }

        allowed_next = valid_transitions.get(
            current_status,
            set(),
        )

        if requested_status not in allowed_next:
            next_text = (
                ", ".join(sorted(allowed_next))
                if allowed_next
                else "no further status"
            )

            raise HTTPException(
                status_code=400,
                detail=(
                    f"Invalid workflow transition: "
                    f"{current_status} → {requested_status}. "
                    f"Allowed next status: {next_text}."
                ),
            )

        report.status = requested_status

        # Record this valid transition in the same transaction.
        db.add(
            ReportStatusHistory(
                report_id=report.id,
                status=requested_status,
            )
        )

        # Notify the registered owner after a valid status transition.
        if report.user_id is not None:
            if requested_status == "Under Review":
                notification_title = "Report Under Review"
                notification_message = (
                    f"Your damage report #{report.id} is now being reviewed."
                )
            else:
                notification_title = "Report Resolved"
                notification_message = (
                    f"Your damage report #{report.id} has been marked as resolved."
                )

            db.add(
                Notification(
                    user_id=report.user_id,
                    report_id=report.id,
                    title=notification_title,
                    message=notification_message,
                    is_read=0,
                )
            )

        db.commit()



        db.refresh(report)



        return {

            "message": (

                "Report status updated "

                "successfully."

            ),

            "id": report.id,

            "status": report.status,

        }



    except HTTPException:



        db.rollback()

        raise



    except Exception as e:



        db.rollback()



        raise HTTPException(

            status_code=500,

            detail=(

                "Unable to update report "

                f"status: {str(e)}"

            ),

        )



    finally:



        db.close()





# ==================================================
# USER - NOTIFICATIONS
# ==================================================

@app.get("/notifications")
def get_notifications(
    current_user: User = Depends(get_current_user),
):
    db = SessionLocal()
    try:
        notifications = (
            db.query(Notification)
            .filter(Notification.user_id == current_user.id)
            .order_by(Notification.created_at.desc())
            .all()
        )
        return [notification_to_dict(item) for item in notifications]
    finally:
        db.close()


@app.get("/notifications/unread-count")
def get_unread_notification_count(
    current_user: User = Depends(get_current_user),
):
    db = SessionLocal()
    try:
        unread_count = (
            db.query(Notification)
            .filter(
                Notification.user_id == current_user.id,
                Notification.is_read == 0,
            )
            .count()
        )
        return {"unread_count": unread_count}
    finally:
        db.close()


@app.patch("/notifications/{notification_id}/read")
def mark_notification_as_read(
    notification_id: int,
    current_user: User = Depends(get_current_user),
):
    db = SessionLocal()
    try:
        notification = (
            db.query(Notification)
            .filter(
                Notification.id == notification_id,
                Notification.user_id == current_user.id,
            )
            .first()
        )
        if notification is None:
            raise HTTPException(status_code=404, detail="Notification not found.")

        notification.is_read = 1
        db.commit()
        db.refresh(notification)
        return {
            "message": "Notification marked as read.",
            "notification": notification_to_dict(notification),
        }
    except HTTPException:
        db.rollback()
        raise
    except Exception as e:
        db.rollback()
        raise HTTPException(
            status_code=500,
            detail=f"Unable to update notification: {str(e)}",
        )
    finally:
        db.close()


@app.patch("/notifications/read-all")
def mark_all_notifications_as_read(
    current_user: User = Depends(get_current_user),
):
    db = SessionLocal()
    try:
        updated_count = (
            db.query(Notification)
            .filter(
                Notification.user_id == current_user.id,
                Notification.is_read == 0,
            )
            .update({Notification.is_read: 1}, synchronize_session=False)
        )
        db.commit()
        return {
            "message": "All notifications marked as read.",
            "updated_count": updated_count,
        }
    except Exception as e:
        db.rollback()
        raise HTTPException(
            status_code=500,
            detail=f"Unable to update notifications: {str(e)}",
        )
    finally:
        db.close()


# ==================================================

# ADMIN - SYSTEM SUMMARY

# ==================================================



@app.get("/admin/summary")
def admin_summary(
    admin: User = Depends(require_admin),
):
    db = SessionLocal()

    try:
        total_reports = db.query(DamageReport).count()

        pending = (
            db.query(DamageReport)
            .filter(DamageReport.status == "Pending")
            .count()
        )

        under_review = (
            db.query(DamageReport)
            .filter(DamageReport.status == "Under Review")
            .count()
        )

        resolved = (
            db.query(DamageReport)
            .filter(DamageReport.status == "Resolved")
            .count()
        )

        crack_reports = (
            db.query(DamageReport)
            .filter(DamageReport.prediction == "Crack")
            .count()
        )

        no_crack_reports = (
            db.query(DamageReport)
            .filter(DamageReport.prediction == "No Crack")
            .count()
        )

        high_priority = (
            db.query(DamageReport)
            .filter(DamageReport.priority_level == "High")
            .count()
        )

        medium_priority = (
            db.query(DamageReport)
            .filter(DamageReport.priority_level == "Medium")
            .count()
        )

        low_priority = (
            db.query(DamageReport)
            .filter(DamageReport.priority_level == "Low")
            .count()
        )

        users = (
            db.query(User)
            .filter(User.role == "user")
            .count()
        )

        return {
            "total_reports": total_reports,
            "high_priority": high_priority,
            "medium_priority": medium_priority,
            "low_priority": low_priority,
            "pending": pending,
            "under_review": under_review,
            "resolved": resolved,
            "crack_reports": crack_reports,
            "no_crack_reports": no_crack_reports,
            "registered_users": users,
        }

    finally:
        db.close()

# ==================================================
# ADMIN - DASHBOARD ANALYTICS
# ==================================================

@app.get("/admin/dashboard/analytics")
def admin_dashboard_analytics(
    admin: User = Depends(require_admin),
):
    db = SessionLocal()
    try:
        total_reports = db.query(DamageReport).count()
        def count_where(column, value):
            return db.query(DamageReport).filter(column == value).count()

        pending = count_where(DamageReport.status, "Pending")
        under_review = count_where(DamageReport.status, "Under Review")
        resolved = count_where(DamageReport.status, "Resolved")

        high_priority = count_where(DamageReport.priority_level, "High")
        medium_priority = count_where(DamageReport.priority_level, "Medium")
        low_priority = count_where(DamageReport.priority_level, "Low")
        normal_priority = count_where(DamageReport.priority_level, "Normal")

        crack_reports = count_where(DamageReport.prediction, "Crack")
        no_crack_reports = count_where(DamageReport.prediction, "No Crack")

        registered_users = (
            db.query(User)
            .filter(User.role == "user")
            .count()
        )

        recent_reports = (
            db.query(DamageReport)
            .order_by(
                DamageReport.created_at.desc(),
                DamageReport.id.desc(),
            )
            .limit(5)
            .all()
        )

        return {
            "total_reports": total_reports,
            "registered_users": registered_users,
            "status_distribution": {
                "pending": pending,
                "under_review": under_review,
                "resolved": resolved,
            },
            "priority_distribution": {
                "high": high_priority,
                "medium": medium_priority,
                "low": low_priority,
                "normal": normal_priority,
            },
            "prediction_distribution": {
                "crack": crack_reports,
                "no_crack": no_crack_reports,
            },
            "recent_reports": [
                report_to_dict(report)
                for report in recent_reports
            ],
        }
    except Exception as e:
        raise HTTPException(
            status_code=500,
            detail=f"Unable to retrieve dashboard analytics: {str(e)}",
        )
    finally:
        db.close()

