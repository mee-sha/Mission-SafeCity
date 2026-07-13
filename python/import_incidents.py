import pandas as pd
from sqlalchemy import create_engine
from urllib.parse import quote_plus

password = quote_plus("R@cca11")                 
            
engine = create_engine(
    f"mysql+pymysql://root:{password}@localhost/mission_safecity"
)

df = pd.read_csv(
    r"C:\Users\Admin\Desktop\WOMEN_SAFETY\synthetic_data\incidents.csv"
)

df["Date"] = pd.to_datetime(df["Date"])
df["Time"] = pd.to_datetime(df["Time"]).dt.time
        
df = df.rename(columns={
    "Date": "Incident_Date",
    "Time": "Incident_Time"
})

df.to_sql(
    "incidents",
    engine,
    if_exists="append",
    index=False
)

print("Import completed successfully!")