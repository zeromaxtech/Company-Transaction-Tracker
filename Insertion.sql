USE Company_Transcation_Tracker;

INSERT INTO teams(team_id,team_name,monthy_budget) VALUES
  (1, 'Operations', 8000.00),
  (2, 'Engineering', 12000.00),
  (3, 'Marketing', 6000.00),
  (4, 'Sales', 5000.00);
  
INSERT INTO banks(bank_id,bank_name,BIC) VALUES
  (1, 'Deutsche Bank', 'DBMXXX'),
  (2, 'Commerzbank', 'COBMXXX'),
  (3, 'Sparkasse Berlin', 'BELADEXXX');
  
INSERT INTO payment_apps (app_id, app_name, provider) VALUES
  (1, 'BizPay', 'Partner bank');
  
  INSERT INTO categories (category_id, category_name, category_type, purpose) VALUES
  (1, 'Software Subscriptions', 'EXPENSE', 'Cloud hosting'),
  (2, 'Salaries', 'EXPENSE', 'Monthly staff pay'),
  (3, 'Marketing and Ads', 'EXPENSE', 'Online advertising'),
  (4, 'Client Payments', 'INCOME', 'Customer payments for services delivered'),
  (5, 'Office and Equipment', 'EXPENSE', 'Office expense');
  
INSERT INTO accounts (account_id, bank_name, account_number, balance) VALUES
  (1, 'Deutsche Bank', 'DEMO-ACC-001', 10000.00);
  
INSERT INTO transactions (
  txn_id, account_id, app_id, bank_id, category_id, team_id,
  txn_time, direction, amount, status, counterparty_name, reference_no
) VALUES
(1,1,1,1,4,NULL,'2025-09-12 10:00:00','CREDIT',15000.00,'SUCCESS','Nordlicht GmbH','REF0001'),
(2,1,1,NULL,1,2,'2025-10-03 11:30:00','DEBIT',4000.00,'SUCCESS','CloudHost GmbH','REF0002'),
(3,1,1,2,4,NULL,'2026-10-02 09:15:00','CREDIT',22000.00,'SUCCESS','Berlin Retail AG','REF0003'),
(4,1,1,NULL,2,2,'2026-10-05 08:00:00','DEBIT',9000.00,'SUCCESS','Engineering Payroll','REF0004'),
(5,1,1,NULL,3,3,'2026-10-12 14:20:00','DEBIT',2500.00,'SUCCESS','AdReach Agency','REF0005'),
(6,1,1,NULL,5,1,'2026-10-20 16:45:00','DEBIT',1800.00,'SUCCESS','Office Supplies Berlin','REF0006'),
(7,1,1,3,4,NULL,'2026-11-01 10:10:00','CREDIT',18000.00,'SUCCESS','Spree Logistics','REF0007'),
(8,1,1,NULL,2,2,'2026-11-04 08:00:00','DEBIT',9000.00,'SUCCESS','Engineering Payroll','REF0008'),
(9,1,1,NULL,1,2,'2026-11-10 13:05:00','DEBIT',1200.00,'SUCCESS','CloudHost GmbH','REF0009'),
(10,1,1,NULL,3,3,'2026-11-15 15:30:00','DEBIT',3200.00,'SUCCESS','AdReach Agency','REF0010'),
(11,1,1,NULL,3,4,'2026-11-18 12:00:00','DEBIT',5600.00,'SUCCESS','Trade Fair Berlin','REF0011'),
(12,1,1,NULL,1,1,'2026-11-25 09:40:00','DEBIT',700.00,'FAILED','SaaS Tools Inc','REF0012'),
(13,1,1,1,4,NULL,'2026-11-28 17:00:00','CREDIT',12000.00,'PENDING','Nordlicht GmbH','REF0013');

