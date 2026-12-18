USE Company_Transcation_Tracker;
/*Q1 Show all records in the teams table.
*/
SELECT * from teams;

/*Q2 Show all records in the banks table.
*/
SELECT * from banks;

/*Q3 Show all records in the payment_apps table.
*/
SELECT * from payment_apps;

/*Q4 Show all records in the categories table.
*/
SELECT * from categories;

/*Q5 Show all records in the accounts table.
*/
SELECT * from accounts;

/*Q6 Show all records in the transactions table.
*/
SELECT * from transactions;

/*Q7 Increase Engineering's (team_id = 2) monthly budget to 14000.00.
*/
UPDATE teams SET monthly_budget = 14000.00 WHERE team_id = 2;

SELECT * from teams WHERE team_id = 2;


/*Q8 Delete a single transaction row with reference_no = 'REF0012'.
*/
DELETE from transactions WHERE reference_no = 'REF0012';

SELECT * FROM transactions WHERE reference_no = 'REF0012';


