# Tableau Public build guide

Connect to `tableau_extract.csv`.

Calculated field **Subscription rate**: `SUM([subscribed]) / COUNT([subscribed])`

## Dashboard 1: Overview

- Bar sheet: `previous_outcome` against Subscription rate. Title it "Previous campaign outcome".
- Bar sheet: `contact_month` against Subscription rate. Title it "Contact month".
- Bar sheet: `age_band` against Subscription rate. Title it "Age group".
- KPI sheet: record count, event count and the rate.

## Dashboard 2: Risk drivers

- Highlight table: the two factors in `images/risk_heatmap.png`, colored by Subscription rate.
- Bar sheet: Job.
- Bar sheet: Contact channel.
- Bar sheet: Calls in this campaign.

Add filter actions between sheets, then File > Save to Tableau Public and put the link in the main README.
