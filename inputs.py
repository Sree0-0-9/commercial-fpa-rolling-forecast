"""Illustrative monthly orders and cost assumptions for a delivery business."""
import csv
from pathlib import Path

root = Path(__file__).resolve().parent
season = [90,95,100,98,101,100,102,101,103,108,116,128]
with (root/'monthly.csv').open('w',newline='') as f:
    w = csv.writer(f)
    w.writerow(['Month','Season','PlanUnits','PlanPrice','PlanCost','PlanFixed','ActualUnits','ActualPrice','ActualCost','ActualFixed','Growth','PriceChange','CostChange','FixedChange'])
    for n in range(24):
        actual = [] if n>=6 else [ [8880,9310,10150,9970,10480,10400][n], [25,25,25.2,25.2,25.4,25.4][n], [15.3,15.4,15.8,15.9,16,16.1][n], 76800+200*n ]
        w.writerow([f'{2026+n//12}-{1+n%12:02}-01',season[n%12]/100,season[n%12]*(100 if n<12 else 105),25,15,76000,*(actual or ['']*4),.01,.015,.028,.01])
