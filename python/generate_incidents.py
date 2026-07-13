import pandas as pd
import numpy as np
import random

from datetime import datetime, timedelta

from config import *

def generate_incidents():

    random.seed(RANDOM_SEED)
    np.random.seed(RANDOM_SEED)

    print("Generating Incidents...")

    locations = pd.read_csv("synthetic_data/locations.csv")
    devices = pd.read_csv("synthetic_data/devices.csv")
    incident_types = pd.read_csv("synthetic_data/incident_types.csv")
    response_outcomes = pd.read_csv("synthetic_data/response_outcomes.csv")

    print("\nDatasets Loaded Successfully!\n")

    print("Locations:", len(locations))
    print("Devices:", len(devices))
    print("Incident Types:", len(incident_types))
    print("Response Outcomes:", len(response_outcomes))

    print("\nRisk Level Counts:")
    print(locations["Risk_Level"].value_counts())    


    incidents = []

    start_date = datetime(START_YEAR, 1, 1)
    end_date = datetime(END_YEAR, 12, 31)

    weather_options = [
        "Sunny",
        "Cloudy",
        "Rainy",
        "Foggy"
    ]

    for i in range(NUM_INCIDENTS):

        # Select location based on risk
        # Select a random location
        location = locations.sample(1).iloc[0]
        risk = location["Risk_Level"]


        # Random Date
        random_days = random.randint(
            0,
            (end_date - start_date).days
        )

        incident_date = start_date + timedelta(days=random_days)

        # Random Time
        hour = random.randint(0, 23)
        minute = random.randint(0, 59)

        incident_time = f"{hour:02}:{minute:02}"

        # Shift
        if 6 <= hour < 12:
            shift = "Morning"
        elif 12 <= hour < 17:
            shift = "Afternoon"
        elif 17 <= hour < 21:
            shift = "Evening"
        else:
            shift = "Night"

        # Random Device
        device = devices.sample(1).iloc[0]

        # Random Incident Type
        incident_type = incident_types.sample(1).iloc[0]

        # Victim Age
        age = random.randint(18, 60)

        # Panic Button
        if incident_type["Incident_Type"] == "SOS Alert":
            panic = random.choices(["Yes", "No"], weights=[95, 5])[0]
        elif incident_type["Incident_Type"] == "Assault":
            panic = random.choices(["Yes", "No"], weights=[70, 30])[0]
        elif incident_type["Incident_Type"] == "Harassment":
            panic = random.choices(["Yes", "No"], weights=[40, 60])[0]
        else:
            panic = random.choice(["Yes", "No"])

        # Response Time

        if risk == "High":
           response_time = random.randint(8, 25)
        elif  risk == "Medium":
            response_time = random.randint(5, 18)
        else:
             response_time = random.randint(2, 10)

        # Outcome
        if response_time <= 10:
            outcome = "Resolved"
        elif response_time <= 20:
            outcome = random.choice(["Resolved", "In Progress"])
        else:
            outcome = random.choice(["In Progress", "Unresolved"])

        outcome_id = response_outcomes[
            response_outcomes["Response_Outcome"] == outcome
        ].iloc[0]["Outcome_ID"]

        weather = random.choice(weather_options)
        witnesses = random.randint(0, 5)

        incidents.append({

            "Incident_ID": f"INC{i+1:05}",

            "Date": incident_date.strftime("%Y-%m-%d"),

            "Time": incident_time,

            "Location_ID": location["Location_ID"],

            "Device_ID": device["Device_ID"],

            "Incident_Type_ID": incident_type["Incident_Type_ID"],

            "Outcome_ID": outcome_id,

            "Victim_Age": age,

            "Panic_Button_Used": panic,

            "Response_Time_Minutes": response_time,

            "Weather": weather,

            "Witness_Count": witnesses,

            "Shift": shift

        })

    incidents_df = pd.DataFrame(incidents)

    print(incidents_df.head())

    incidents_df.to_csv(
        "synthetic_data/incidents.csv",
        index=False
    )

    print(f"\n incidents.csv created successfully!")
    print(f"Total Records: {len(incidents_df)}")
    