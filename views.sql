/* Views 
Q1 What was the company's money in, money out and net cash flow in each month?
*/


CREATE VIEW monthly_cashflow AS
SELECT
  DATE_FORMAT(txn_time, '%y-%m') AS month_ym,
  SUM(IF(direction = 'CREDIT', amount, 0)) AS money_in,
  SUM(IF(direction = 'DEBIT', amount, 0)) AS money_out,
  SUM(IF(direction = 'CREDIT', amount, 0)) - SUM(IF(direction = 'DEBIT', amount, 0)) AS net_cashflow
from transactions WHERE status = 'SUCCESS' GROUP BY month_ym ORDER BY month_ym;

SELECT * FROM monthly_cashflow;

/* 2nd example
 Q2  Which teams spent more than their monthly budget in November 2026?
 */
 
 CREATE VIEW team_spend AS
  SELECT 
    t.team_name,t.monthly_budget AS budget,
	SUM(tr.amount) AS spent,
    SUM(tr.amount) - t.monthly_budget AS over_by
    from  teams t
    JOIN transactions tr ON t.team_id = tr.team_id
    WHERE tr.direction = 'DEBIT'
       AND tr.status = 'SUCCESS'
       AND DATE_FORMAT(tr.txn_time,'%Y-%m') = '2026-11'
       GROUP BY t.team_name, t.monthly_budget;


 