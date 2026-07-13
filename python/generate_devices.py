import pandas as pd

def generate_devices():

    print("Generating Devices...")

    devices = pd.DataFrame({

        "Device_ID": ["D001", "D002", "D003"],

        "Device_Type": [
            "Mobile",
            "Smartwatch",
            "Panic Button"
        ]

    })

    print(devices)

    devices.to_csv(
        "synthetic_data/devices.csv",
        index=False
    )

    print ("Devices.csv created!") 