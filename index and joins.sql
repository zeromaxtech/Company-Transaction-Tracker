/* ADVANCE QUERRIES
*/
/*
Q1 How can we make lookups by app_id faster in transactions?
*/
USE Company_Transcation_Tracker;

CREATE INDEX idx_transactions_app_id
ON transactions (app_id);

EXPLAIN SELECT txn_id, reference_no, amount FROM transactions WHERE app_id = 1;

/*
Q1 Which transactions belong to each team, including teams that have no transactions yet?
*/
SELECT
  t.team_name,
  tr.reference_no,
  tr.direction,
  tr.amount
from  teams t
LEFT JOIN transactions tr ON t.team_id = tr.team_id;
  
  
  /*
  Q2  Which successful debit transactions have a team and a category assigned, and what are their details?
 */
 
SELECT
  tr.reference_no,
  t.team_name,
  c.category_name,
  tr.amount,
  tr.txn_time
from transactions tr INNER JOIN teams t ON tr.team_id = t.team_id
                     INNER JOIN categories c ON tr.category_id = c.category_id
WHERE tr.direction = 'DEBIT' AND tr.status = 'SUCCESS' ORDER BY tr.txn_time DESC;

