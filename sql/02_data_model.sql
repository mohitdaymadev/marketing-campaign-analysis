-- Call duration is deliberately left out: it is only known after the call, so it cannot guide who to call.
DROP TABLE IF EXISTS fact_contacts;
CREATE TABLE fact_contacts AS
SELECT ROW_NUMBER() OVER () AS contact_id, CAST(age AS INTEGER) AS age,
  CASE WHEN CAST(age AS INTEGER) < 30 THEN '29 and under' WHEN CAST(age AS INTEGER) < 45 THEN '30-44'
       WHEN CAST(age AS INTEGER) < 60 THEN '45-59' ELSE '60+' END AS age_band,
  job, marital, REPLACE(education,'.',' ') AS education, housing AS housing_loan, loan AS personal_loan,
  contact AS channel,
  CASE month WHEN 'jan' THEN '01' WHEN 'feb' THEN '02' WHEN 'mar' THEN '03' WHEN 'apr' THEN '04' WHEN 'may' THEN '05'
    WHEN 'jun' THEN '06' WHEN 'jul' THEN '07' WHEN 'aug' THEN '08' WHEN 'sep' THEN '09' WHEN 'oct' THEN '10'
    WHEN 'nov' THEN '11' ELSE '12' END AS contact_month,
  CASE day_of_week WHEN 'mon' THEN '1. Mon' WHEN 'tue' THEN '2. Tue' WHEN 'wed' THEN '3. Wed' WHEN 'thu' THEN '4. Thu' ELSE '5. Fri' END AS weekday,
  CASE WHEN campaign='1' THEN '1. 1 call' WHEN CAST(campaign AS INTEGER) <= 3 THEN '2. 2-3 calls'
       WHEN CAST(campaign AS INTEGER) <= 6 THEN '3. 4-6 calls' ELSE '4. 7+ calls' END AS calls_this_campaign,
  poutcome AS previous_outcome,
  CASE WHEN previous='0' THEN 'Never contacted' ELSE 'Contacted before' END AS contact_history,
  CASE WHEN CAST(euribor3m AS REAL) < 1.5 THEN '1. Below 1.5%' WHEN CAST(euribor3m AS REAL) < 4 THEN '2. 1.5-4%' ELSE '3. 4% and above' END AS interest_rate_band,
  CAST(y AS INTEGER) AS subscribed
FROM contacts;
