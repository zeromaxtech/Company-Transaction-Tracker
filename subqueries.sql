/*
SUBQUERIES
Q1 Which successful payments were larger than the average payment?
*/
USE Company_Transcation_Tracker;

SELECT
  reference_no,
  direction,
  amount AS amount_eur,
  counterparty_name 
from transactions
WHERE status = 'SUCCESS'
  AND amount > ( SELECT AVG(amount) FROM transactions WHERE status = 'SUCCESS') ORDER BY txn_id;

/* 
Q2 Which teams made more payments than the average number of payments per team?
*/

SELECT team_id, COUNT(*) AS payment_count FROM transactions
  WHERE team_id IS NOT NULL
  GROUP BY team_id
  HAVING COUNT(*) > (SELECT COUNT(*) / COUNT(DISTINCT team_id) FROM transactions);

