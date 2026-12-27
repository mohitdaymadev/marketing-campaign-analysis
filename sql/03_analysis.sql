-- name: kpi
SELECT COUNT(subscribed) AS total, SUM(subscribed) AS events, ROUND(100.0*AVG(subscribed),2) AS rate_pct FROM fact_contacts;

-- name: previous
-- Previous campaign outcome
SELECT previous_outcome AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: month
-- Contact month
SELECT contact_month AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: age
-- Age group
SELECT age_band AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: job
-- Job
SELECT job AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: channel
-- Contact channel
SELECT channel AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: calls
-- Calls in this campaign
SELECT calls_this_campaign AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: history
-- Contact history
SELECT contact_history AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: rate_band
-- Interest rate (Euribor 3m)
SELECT interest_rate_band AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: education
-- Education
SELECT education AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: weekday
-- Day of week
SELECT weekday AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: housing
-- Housing loan
SELECT housing_loan AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: marital
-- Marital status
SELECT marital AS label, COUNT(subscribed) AS total, SUM(subscribed) AS events,
  ROUND(100.0*AVG(subscribed),1) AS rate_pct
FROM fact_contacts 
GROUP BY 1 HAVING COUNT(subscribed) > 0 ORDER BY 1;

-- name: target_ranking
WITH s AS (SELECT job, age_band, COUNT(*) AS contacts, AVG(subscribed) AS rate FROM fact_contacts GROUP BY 1,2 HAVING COUNT(*) >= 200)
SELECT job, age_band, contacts, ROUND(100*rate,1) AS rate_pct, RANK() OVER (ORDER BY rate DESC) AS target_rank FROM s ORDER BY target_rank LIMIT 10;

-- name: risk_combo
SELECT previous_outcome, interest_rate_band, COUNT(subscribed) AS total, SUM(subscribed) AS events, ROUND(100.0*AVG(subscribed),1) AS rate_pct FROM fact_contacts  GROUP BY 1,2 ORDER BY 1,2;
