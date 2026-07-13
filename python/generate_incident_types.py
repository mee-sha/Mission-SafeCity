import pandas as pd

def generate_incident_types():

    print("Generating Incident Types...")

    incident_types = pd.DataFrame({

        "Incident_Type_ID":[
            "IT001",
            "IT002",
            "IT003",
            "IT004",
            "IT005",
            "IT006",
            "IT007",
            "IT008"
        ],

        "Incident_Type":[
            "Assault",
            "Harassment",
            "Stalking",
            "Eve Teasing",
            "Domestic Violence",
            "SOS Alert",
            "Suspicious Activity",
            "Public Transport Harassment"
        ],

        "Severity":[
            "High",
            "Medium",
            "High",
            "Medium",
            "High",
            "Critical",
            "Low",
            "High"
        ]

    })

    print(incident_types.head())

    incident_types.to_csv(
        "synthetic_data/incident_types.csv",
        index=False
    )

    print("Incident_types.csv created!")