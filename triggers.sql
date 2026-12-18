/* TRIGGER 
   Q1  Update account balance automatically after INSERT using a trigger
   */

USE Company_Transcation_Tracker;
DELIMITER //
CREATE TRIGGER trg_after_txn
AFTER INSERT ON transactions
FOR EACH ROW 
BEGIN
    IF NEW.status = 'SUCCESS' THEN
       IF NEW.direction = 'CREDIT' THEN
         UPDATE accounts
          SET balance = balance + NEW.amount
          WHERE account_id = NEW.account_id;
	   ELSEIF NEW.direction = 'DEBIT' THEN
          UPDATE accounts
          SET balance = balance - NEW.AMOUNT 
          WHERE account_id = NEW.account_id ;
          END IF ;
          END IF;
          END //
          
DELIMITER ;

SELECT balance FROM accounts WHERE account_id = 1;
CALL add_payment(2, 1, 1000.00, 'CloudHost GmbH', 'REF0016');
SELECT balance FROM accounts WHERE account_id = 1;


/*
Q2  What happens if a team tries to pay  more than the account holds?
*/

DELIMITER //

CREATE TRIGGER trg_check_debit_balance
BEFORE INSERT ON transactions
FOR EACH ROW
BEGIN
  DECLARE v_balance DECIMAL(14,2);

  IF NEW.direction = 'DEBIT' THEN
    SELECT balance INTO v_balance
    FROM accounts
    WHERE account_id = NEW.account_id;

    IF v_balance < NEW.amount THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Debit amount is greater than account balance';
       END IF;
       END IF;
       END //

DELIMITER ;

        
CALL add_payment(1, 1, 99999.00, 'Expensive Vendor', 'REF0021');

