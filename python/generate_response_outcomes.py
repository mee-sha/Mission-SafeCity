import pandas as pd

def generate_response_outcomes():

    print("Generating Response Outcomes...")

    outcomes = pd.DataFrame({

        "Outcome_ID":[
            "RO001",
            "RO002",
            "RO003"
        ],

        "Response_Outcome":[
            "Resolved",
            "In Progress",
            "Unresolved"
        ]

    })

    print(outcomes)

    outcomes.to_csv(
        "synthetic_data/response_outcomes.csv",
        index=False
    )

    print("Response_outcomes.csv created!")