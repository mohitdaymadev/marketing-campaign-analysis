![Marketing Campaign Response Analysis](images/banner.png)

**Who is most likely to subscribe to a term deposit, and who should be called first?**

[Problem](#business-problem) · [Insights](#key-insights) · [Dashboards](#dashboards) · [SQL](#sql-highlight) · [Actions](#recommendations) · [Run it](#how-to-reproduce)

## Business problem
- Which customers respond best?
- How many calls are worth making?
- How do timing and channel relate to response?

## Results at a glance
| Contacts analyzed | Subscriptions | Subscription rate |
|---|---|---|
| 41,188 | 4,640 | 11.3% |

## Dataset
Bank Marketing data from a Portuguese bank (Moro, Cortez and Rita, 2014; UCI, CC BY 4.0). Copy used: https://github.com/madmashup/targeted-marketing-predictive-engine

| Table | Rows | Contents |
|---|---|---|
| `contacts` | 41,188 | Customer profile, contact details, economic indicators, outcome |

A subscription means the customer took a term deposit. See the [data dictionary](docs/DATA_DICTIONARY.md).

## Workflow
![Workflow](images/workflow.png)

## Data model
![Data model](images/data_model.png)

## Key insights
![Key insights](images/key_insights.png)

## Where risk combines
![Heatmap](images/risk_heatmap.png)

## Dashboards
> The dashboard images are design previews generated from the project data.

### 1. Campaign Overview
![Campaign Overview](images/dashboard_1.png)

### 2. Customer Profile
![Customer Profile](images/dashboard_2.png)

### 3. Contact Strategy
![Contact Strategy](images/dashboard_3.png)

### 4. History and Economy
![History and Economy](images/dashboard_4.png)

## SQL highlight
```sql
WITH s AS (SELECT job, age_band, COUNT(*) AS contacts, AVG(subscribed) AS rate FROM fact_contacts GROUP BY 1,2 HAVING COUNT(*) >= 200)
SELECT job, age_band, contacts, ROUND(100*rate,1) AS rate_pct, RANK() OVER (ORDER BY rate DESC) AS target_rank FROM s ORDER BY target_rank LIMIT 10;
```

## Recommendations
![Action plan](images/action_plan.png)

1. **Start warm:** Call past subscribers first.
2. **Cap the calls:** Test a limit of three calls per campaign.
3. **Use mobile:** Collect and prefer mobile numbers.
4. **Test fairly:** Run A/B tests to separate timing from customer mix.

## Excel workbook
`excel/marketing-campaign-analysis.xlsx` holds a summary of rate gaps, factor breakdowns with charts, a risk matrix and a what-if scenario with editable assumptions.

## Limitations
- Month and interest rate are tied to the economy and to who was called.
- Call duration is excluded because it is only known after the call.
- One Portuguese bank, 2008-2013.
- Associations only.

## How to reproduce
1. In [DB Browser for SQLite](https://sqlitebrowser.org), import every CSV in `data/` as a table with the same name (column names in first line).
2. Run the files in `sql/` in order, writing changes after script 02.
3. Follow [the Power BI guide](powerbi/BUILD_GUIDE.md) and [the Tableau guide](tableau/BUILD_GUIDE.md).

## Repository structure
```
├── data/        source tables
├── sql/         quality checks, data model, analysis
├── excel/       KPI workbook and scenario
├── powerbi/     model tables, DAX, theme, guide
├── tableau/     extract and guide
├── images/      banner, diagrams, previews
└── docs/        data dictionary
```

## Data credit
Moro, S., Cortez, P., Rita, P. (2014). UCI Bank Marketing data, CC BY 4.0.
