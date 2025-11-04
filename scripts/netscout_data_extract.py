
import requests
import pandas as pd
from datetime import datetime

url = "https://netscout.company.com/api/v1/metrics"
headers = {"Authorization": "Bearer YOUR_API_TOKEN"}

response = requests.get(url, headers=headers)
data = response.json()

df = pd.DataFrame(data.get('results', []))
df['timestamp'] = datetime.now()

df.to_csv("reports/output/netscout_metrics.csv", index=False)
print(f"✅ Data extracted at {datetime.now()} — {len(df)} records")
