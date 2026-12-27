# Power BI report build guide

1. Get data > Text/CSV and load every file in `data/`. Apply `theme.json` (View > Themes > Browse).
2. Create the relationships below (one to many, single direction).
   - None needed: single table.
3. Create each measure in `measures.dax`. Format % measures as percentages.
4. Build four pages to match `../images/dashboard_1.png` to `dashboard_4.png`.

## Page 1: Campaign Overview

Cards: Contacts, Subscriptions, Subscription rate, After past success

| Visual | Type | Field |
|---|---|---|
| Rate by month | Clustered column | contact_month |
| Contacts by month | Clustered column | contact_month |
| Rate by channel | Clustered column | channel |
| Contacts by channel | Donut | channel |

## Page 2: Customer Profile

Cards: Age 60+, Age 30-44, Students, Retired

| Visual | Type | Field |
|---|---|---|
| Rate by job | Clustered bar | job |
| Rate by age | Clustered column | age_band |
| Rate by education | Clustered bar | education |
| Rate by marital status | Clustered column | marital |

## Page 3: Contact Strategy

Cards: One call, 7+ calls, Mobile, Landline

| Visual | Type | Field |
|---|---|---|
| Rate by calls made | Clustered column | calls_this_campaign |
| Contacts by calls made | Clustered column | calls_this_campaign |
| Rate by weekday | Clustered column | weekday |
| Rate by contact history | Clustered column | contact_history |

## Page 4: History and Economy

Cards: Contacted before, Never contacted, Low interest rates, High interest rates

| Visual | Type | Field |
|---|---|---|
| Rate by previous outcome | Clustered column | previous_outcome |
| Rate by Euribor level | Clustered column | interest_rate_band |
| Previous outcome x rates (rate %) | Matrix | the two bands in the title |
| Rate by housing loan | Clustered column | housing_loan |

Where a field is written as a SQL expression, create it as a column first. Save as `marketing-campaign-analysis.pbix`.
