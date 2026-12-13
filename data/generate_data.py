"""Generate synthetic CRM and ERP extracts, with deliberate quality problems to clean."""
from pathlib import Path
import numpy as np
import pandas as pd

rng = np.random.default_rng(42)
out = Path(__file__).parent / "raw"
out.mkdir(exist_ok=True)

N_CUST, N_PROD, N_ORD = 1500, 60, 14000
ids = np.arange(1, N_CUST + 1)
first = rng.choice(["Aman", "Priya", "Rahul", "Neha", "Karan", "Simran", "Arjun", "Isha"], N_CUST)
last = rng.choice(["Sharma", "Singh", "Gupta", "Verma", "Kaur", "Mehta"], N_CUST)
crm = pd.DataFrame({
    "customer_id": ids,
    "first_name": [f" {n} " if rng.random() < 0.05 else n for n in first],
    "last_name": last,
    "gender": rng.choice(["M", "F", "Male", "Female", ""], N_CUST, p=[.35, .35, .12, .12, .06]),
    "created_date": pd.to_datetime("2022-01-01") + pd.to_timedelta(rng.integers(0, 700, N_CUST), "D"),
})
dupes = crm.sample(60, random_state=1).assign(created_date=lambda d: d.created_date - pd.Timedelta("30D"))
pd.concat([crm, dupes]).to_csv(out / "crm_customers.csv", index=False, date_format="%Y-%m-%d")

pd.DataFrame({
    "customer_id": ids,
    "country": rng.choice(["India", "IN", "Germany", "DE", "United States", "US", ""], N_CUST,
                          p=[.3, .15, .15, .08, .2, .08, .04]),
}).to_csv(out / "erp_locations.csv", index=False)

cats = rng.choice(["Bikes", "Accessories", "Clothing"], N_PROD, p=[.3, .4, .3])
base = {"Bikes": 900, "Accessories": 35, "Clothing": 60}
price = np.array([round(base[c] * rng.uniform(.6, 1.6), 2) for c in cats])
pd.DataFrame({
    "product_id": np.arange(1, N_PROD + 1),
    "product_name": [f"{c[:-1] if c.endswith('s') else c} {i:02d}" for i, c in enumerate(cats, 1)],
    "category": cats,
    "unit_cost": (price * rng.uniform(.5, .75, N_PROD)).round(2),
}).to_csv(out / "erp_products.csv", index=False)

# A few customers buy far more often than the rest
weight = rng.pareto(1.5, N_CUST) + 0.2
prod = rng.integers(1, N_PROD + 1, N_ORD)
qty = rng.integers(1, 5, N_ORD)
sales = pd.DataFrame({
    "order_id": np.arange(100001, 100001 + N_ORD),
    "order_date": pd.to_datetime("2023-01-01") + pd.to_timedelta(rng.integers(0, 730, N_ORD), "D"),
    "customer_id": rng.choice(ids, N_ORD, p=weight / weight.sum()),
    "product_id": prod,
    "quantity": qty,
    "unit_price": price[prod - 1],
})
sales.loc[rng.choice(N_ORD, 80, replace=False), "quantity"] = -1  # bad rows
sales.to_csv(out / "crm_sales.csv", index=False, date_format="%Y-%m-%d")
