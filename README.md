# Company Transaction Tracker

A MySQL project that tracks a company's payments and explains its cash flow. It answers two questions:

- Where does the company's money come from and where does it go, month by month?
- Is every team staying inside its monthly budget?

The project covers schema design, constraints, CRUD, joins, subqueries, an index, a stored procedure, triggers and views.

## Tech

- MySQL 8.0.16 or later (earlier versions do not enforce `CHECK` constraints)
- MySQL Workbench or the `mysql` command-line client

## Database design

The database is called `Company_Transcation_Tracker`. Five small tables feed one central table, `transactions`. The ER diagram is in [`Company Transcation System.drawio`](Company%20Transcation%20System.drawio) (open it at [app.diagrams.net](https://app.diagrams.net)).

| Table | Purpose | Key rules |
|---|---|---|
| `teams` | Company teams and their monthly budget | Unique `team_name`; `monthly_budget >= 0` |
| `banks` | Banks used by the company | Unique `bank_name`; BIC code |
| `payment_apps` | Payment apps and their providers | Unique `app_name` |
| `categories` | Kinds of income and expense | `category_type` must be `INCOME` or `EXPENSE` |
| `accounts` | Company bank accounts and balances | Unique `account_number`; `balance >= 0` |
| `transactions` | One row per payment | See below |

### The `transactions` table

Each row is one payment.

- `txn_id` numbers itself with `AUTO_INCREMENT`.
- `reference_no` is `UNIQUE`, so a payment cannot be entered twice.
- `direction` must be `CREDIT` (money in) or `DEBIT` (money out).
- `amount` must be greater than zero.
- `status` must be `Success`, `Failed` or `Pending`.
- Foreign keys link each payment to its account and category, and optionally to a team, an app and a bank. They use `ON DELETE RESTRICT`, so a record that payments still use cannot be deleted.

## Project files

Run the files in this order:

| # | File | What it does |
|---|---|---|
| 1 | `Creation.sql` | Creates the database and the six tables |
| 2 | `Insertion.sql` | Loads 4 teams, 5 categories, 1 account and 13 sample transactions |
| 3 | `Simple queries.sql` | `SELECT` on every table, an `UPDATE` of a team budget, a `DELETE` of one payment |
| 4 | `index and joins.sql` | An index on `app_id` checked with `EXPLAIN`, a `LEFT JOIN` and an `INNER JOIN` |
| 5 | `subqueries.sql` | Payments above the average payment, and teams with above-average payment counts |
| 6 | `procedure.sql` | Procedures `add_payment` and `get_team_spend` |
| 7 | `triggers.sql` | Triggers that update the balance and block overdrafts |
| 8 | `views.sql` | Views `monthly_cashflow` and `team_spend` |

`triggers.sql` calls `add_payment`, so run `procedure.sql` before it.

## How to run

```bash
git clone https://github.com/zeromaxtech/Company-Transaction-Tracker.git
cd Company-Transaction-Tracker

mysql -u root -p < Creation.sql
mysql -u root -p < Insertion.sql
mysql -u root -p < "Simple queries.sql"
mysql -u root -p < "index and joins.sql"
mysql -u root -p < subqueries.sql
mysql -u root -p < procedure.sql
mysql -u root -p < triggers.sql
mysql -u root -p < views.sql
```

In MySQL Workbench, open each file and run it with the lightning button, in the same order.

To start again, run `DROP DATABASE IF EXISTS Company_Transcation_Tracker;` and repeat the steps.

## Business logic

**Procedures**

- `add_payment(team_id, category_id, amount, counterparty, reference_no)` records a successful debit in one call.
- `get_team_spend(team_id, 'YYYY-MM')` returns what one team spent in one month.

**Triggers**

- `trg_after_txn` runs after every insert and updates the account balance. A successful credit adds to it and a successful debit subtracts from it. Failed and pending payments are ignored.
- `trg_check_debit_balance` runs before every insert and rejects a debit larger than the account balance with the message `Debit amount is greater than account balance`.

```sql
CALL add_payment(2, 1, 1000.00, 'CloudHost GmbH', 'REF0016');   -- balance drops by 1000
CALL add_payment(1, 1, 99999.00, 'Expensive Vendor', 'REF0021'); -- rejected by the trigger
```

**Views**

- `monthly_cashflow` shows money in, money out and net cash flow per month.
- `team_spend` compares each team's November 2026 spending with its budget. `over_by` is positive when a team is over budget.

## Example results

`SELECT * FROM monthly_cashflow;` right after loading the sample data (before the procedure and trigger demos):

| month_ym | money_in | money_out | net_cashflow |
|---|---|---|---|
| 25-09 | 15000.00 | 0.00 | 15000.00 |
| 25-10 | 0.00 | 4000.00 | -4000.00 |
| 26-10 | 22000.00 | 13300.00 | 8700.00 |
| 26-11 | 18000.00 | 19000.00 | -1000.00 |

`SELECT * FROM team_spend;` (Engineering's budget is 14,000 after the update in `Simple queries.sql`):

| team_name | budget | spent | over_by |
|---|---|---|---|
| Engineering | 14000.00 | 10200.00 | -3800.00 |
| Marketing | 6000.00 | 3200.00 | -2800.00 |
| Sales | 5000.00 | 5600.00 | 600.00 |

Sales is the only team over budget in November 2026. Operations does not appear because its only November payment failed.

## Ideas for the future

- A trigger that warns or blocks when a team goes over its monthly budget
- A bank foreign key on `accounts` instead of a plain `bank_name` text column
- Running `add_payment` inside a transaction with row locking
- Window functions and CTEs for running balances and rankings
