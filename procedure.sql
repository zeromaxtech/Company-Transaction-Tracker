/* PROCEDURE 
 Q1  Does the account balance update automatically after a successful payment?
 */
 
 USE Company_Transcation_Tracker;

 DELIMITER //
 
 CREATE PROCEDURE add_payment(
  IN p_team_id INT,
  IN p_category_id INT,
  IN p_amount DECIMAL(12,2),
  IN p_counterparty VARCHAR(100),
  IN p_ref_no VARCHAR(30)
)
BEGIN
  INSERT INTO transactions (
    account_id, app_id, bank_id, category_id, team_id,
    txn_time, direction, amount, status, counterparty_name, reference_no
  ) VALUES (
    1, 1, NULL, p_category_id, p_team_id,
    NOW(), 'DEBIT', p_amount, 'SUCCESS', p_counterparty, p_ref_no
  );
END //
DELIMITER ;

/*
Q2 How much did a specific team spend in a given month?
*/
DELIMITER //

CREATE PROCEDURE get_team_spend(
  IN p_team_id INT,
  IN p_month VARCHAR(7)
)
BEGIN
  SELECT SUM(amount) AS total_spent_eur
  FROM transactions
  WHERE team_id = p_team_id
    AND direction = 'DEBIT'
    AND status = 'SUCCESS'
    AND DATE_FORMAT(txn_time, '%Y-%m') = p_month;
END //

DELIMITER ;

CALL get_team_spend(4, '2026-11');
CALL get_team_spend(2, '2026-11');  

CALL add_payment(2, 1, 1000.00, 'CloudHost GmbH', 'REF0016');