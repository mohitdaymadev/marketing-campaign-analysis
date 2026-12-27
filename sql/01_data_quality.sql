SELECT COUNT(*) AS contacts, SUM(CAST(y AS INTEGER)) AS subscriptions FROM contacts;
SELECT SUM(job='unknown') AS unknown_job, SUM(education='unknown') AS unknown_education,
  SUM(pdays='999') AS not_contacted_before FROM contacts;
