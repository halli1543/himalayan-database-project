import pandas as pd
import sqlite3

df = pd.read_csv("peaks.csv", low_memory=False)
df.columns = [c.split(",")[0].strip().lower() for c in df.columns]
df = df.rename(columns={"restrict": "restrictions"})  
with sqlite3.connect("himalayas.db") as conn:
    df.to_sql("peaks", conn, if_exists="replace", index=False)   