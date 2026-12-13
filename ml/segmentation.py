"""Customer segmentation: K-Means on Recency, Frequency and Monetary value."""
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from sklearn.cluster import KMeans
from sklearn.metrics import silhouette_score
from sklearn.preprocessing import StandardScaler

root = Path(__file__).parent.parent
sales = pd.read_csv(root / "reports/gold.fact_sales.csv", parse_dates=["order_date"]).dropna(subset=["order_date"])
today = sales.order_date.max() + pd.Timedelta("1D")
rfm = sales.groupby("customer_key").agg(
    recency=("order_date", lambda d: (today - d.max()).days),
    frequency=("order_number", "nunique"),
    monetary=("sales_amount", "sum"),
)
X = StandardScaler().fit_transform(np.log1p(rfm))  # log reduces skew

scores = {}
for k in range(2, 8):
    labels = KMeans(k, n_init=10, random_state=42).fit_predict(X)
    scores[k] = silhouette_score(X, labels)
    print(f"k={k}: silhouette={scores[k]:.3f}")
# Business choice: k=4 gives actionable groups. Compare with the scores above.
K = 4
rfm["cluster"] = KMeans(K, n_init=10, random_state=42).fit_predict(X)
order = rfm.groupby("cluster").monetary.mean().sort_values(ascending=False).index
names = dict(zip(order, ["High value", "Upper middle", "Lower middle", "Low value"]))
rfm["segment"] = rfm.cluster.map(names)

summary = rfm.groupby("segment")[["recency", "frequency", "monetary"]].mean().round(1)
summary["customers"] = rfm.segment.value_counts()
print(summary.sort_values("monetary", ascending=False))
rfm.drop(columns="cluster").to_csv(root / "reports/ml_customer_segments.csv")

fig, ax = plt.subplots(figsize=(7, 5))
for name in names.values():
    part = rfm[rfm.segment == name]
    ax.scatter(part.frequency, part.monetary, s=10, label=name)
ax.set(xscale="log", yscale="log", xlabel="Orders", ylabel="Total spend", title="Customer segments")
ax.legend()
fig.savefig(root / "images/segments.png", dpi=130, bbox_inches="tight")
