import pandas as pd
import random
from config import *

def generate_infrastructure():

    random.seed(RANDOM_SEED)

    print("Generating Infrastructure...")

    # Read locations
    locations = pd.read_csv("synthetic_data/locations.csv")

    infrastructure = []

    infra_id = 1

    for _, row in locations.iterrows():

        risk = row["Risk_Level"]

        if risk == "High":
            cctv = random.randint(40, 60)
            streetlights = random.randint(150, 220)
            emergency_poles = random.randint(8, 15)
            patrol = "High"

        elif risk == "Medium":
            cctv = random.randint(20, 40)
            streetlights = random.randint(80, 150)
            emergency_poles = random.randint(4, 8)
            patrol = "Medium"

        else:
            cctv = random.randint(5, 20)
            streetlights = random.randint(30, 80)
            emergency_poles = random.randint(1, 4)
            patrol = "Low"

        infrastructure.append({

            "Infrastructure_ID": f"INF{infra_id:03}",

            "Location_ID": row["Location_ID"],

            "CCTV_Count": cctv,

            "Streetlight_Count": streetlights,

            "Emergency_Poles": emergency_poles,

            "Patrol_Frequency": patrol

        })

        infra_id += 1

    infrastructure_df = pd.DataFrame(infrastructure)

    print(infrastructure_df.head())

    infrastructure_df.to_csv(
        "synthetic_data/infrastructure.csv",
        index=False
    )

    print("Infrastructure.csv created!")