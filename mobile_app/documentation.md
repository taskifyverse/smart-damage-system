                                                            Part 1

[ Mobile App (Flutter) ]
        |
        |  Image + GPS + Address
        ↓
[ FastAPI Backend ]
        |
        |----> [ TensorFlow CNN Model ]
        |
        |----> [ Duplicate Detection Module ]
        |
        |----> [ Priority Algorithm Engine ]
        |
        ↓
[ Database ]
        |
        ↓
[ Admin Dashboard (Web) ]


                                                               PART 2 — DEFINE DATA FLOW (Critical)

Now write this in documentation:

Step-by-step Flow

User captures damage image

GPS auto-detected

User enters flat number & address

Data sent to backend

Image passed to CNN model

Model outputs crack probability

Embedding extracted

Similarity check performed

Priority score computed

Stored in database

Displayed on dashboard



                                                            PART 3 — DEFINE DATABASE STRUCTURE (30 mins)

Inside documentation, define this table:

Table: damage_reports
Field	Type
id	Integer
user_id	Integer
image_path	Text
latitude	Float
longitude	Float
flat_number	Text
street_address	Text
building_type	Text
crack_detected	Boolean
confidence	Float
similarity_score	Float
priority_score	Integer
priority_level	Text
status	Text
created_at	DateTime

                                                            PART 4 — MOBILE APP WIREFRAMES (30–40 mins)

Design these 5 screens:

Login Screen

Home Screen (Report + View Reports)

Report Screen

Camera button

Flat number input

Address input

Building type dropdown

Map Screen

Report Status Screen

Do NOT design colors.
Just layout boxes.

Focus on:

Input flow

Button placement

Data entry logic


                                                                PART 5 — PRIORITY ALGORITHM DESIGN (Important)

Define this formula in document:

Priority Score =
(0.5 × Crack Confidence × 100)
+ (0.2 × Building Risk Value)
+ (0.2 × Repeat Report Factor)
+ (0.1 × Location Sensitivity)

Then define:

70–100 → High

40–69 → Medium

0–39 → Low

Now you are not “just coding” — you are building a system.