                     
import pandas as pd
import numpy as np
import random

from config import *

def generate_locations():

    random.seed(RANDOM_SEED)
    np.random.seed(RANDOM_SEED)

    print("Generating Locations...")

    zones = {
        "Central": [
            "K. Springs",
            "Real Chartered",
            "Nexus",
            "Sign Avenue",
            "Resights"
        ],

        "East": [
            "Sunshine Homes",
            "Green Park",
            "Layfields",
            "Savvy Subcity",
            "Aurora"
        ],

        "West": [
            "Rose Fields",
            "Arama",
            "Luna Street",
            "Rivere",
            "Dim Square"
        ],

        "South": [
            "Neopy Point",
            "Technovia",
            "Smart City",
            "Southlake",
            "Creme Delights"
        ],

        "North": [
            "Rime Garden",
            "Guava Groves",
            "Silver Hub",
            "Almond Street",
            "Market 78"
        ]
    }

    suffixes = [
        "",
        " Heights",
        " Gardens",
        " Residency",
        " Extension",
        " Phase 1",
        " Phase 2",
        " Enclave",
        " Square",
        " Vista"
    ]

    risk_map = {
        "Central": "High",
        "East": "High",
        "West": "Medium",
        "South": "Medium",
        "North": "Low"
    }

    locations = []
    location_id = 1

    locations_per_zone = NUM_LOCATIONS // len(zones)

    for zone, areas in zones.items():

        count = 0

        while count < locations_per_zone:

            area = random.choice(areas)
            suffix = random.choice(suffixes)

            locations.append({

                "Location_ID": f"L{location_id:03}",

                "Area_Name": area + suffix,

                "Zone": zone,

                "Risk_Level": risk_map[zone],

                "Latitude": round(random.uniform(12.80, 12.99), 6),

                "Longitude": round(random.uniform(77.50, 77.75), 6)

            })

            location_id += 1
            count += 1

    locations_df = pd.DataFrame(locations)

    print(locations_df.head())

    locations_df.to_csv(
        "synthetic_data/locations.csv",
        index=False
    )

    print("locations.csv created!")




    