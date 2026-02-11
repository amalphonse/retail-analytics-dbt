import pandas as pd
from pathlib import Path

infile = Path("data/online_retail.xlsx")      # rename to your downloaded file
outfile = Path("data/raw/online_retail.csv")
outfile.parent.mkdir(parents=True, exist_ok=True)

df = pd.read_excel(infile)
df.to_csv(outfile, index=False)

print(f"Wrote {len(df):,} rows to {outfile}")
print(df.columns.tolist())
