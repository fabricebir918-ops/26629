SET search_path TO public;

-- DBMS Assignment Queries
-- These queries demonstrate the required data retrieval operations

--1============


SELECT 
    c.national_id, 
    c.customer_name, 
    c.customer_type, 
    act.account_type_name, 
    b.branch_name, 
    b.district_name,
    
    -- Independent Aggregate 1: Safe deposit totals per account
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id
    ), 0) AS total_deposited_amount,
    
    -- Independent Aggregate 2: Safe withdrawal totals per account
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        WHERE w.account_id = ba.account_id
    ), 0) AS total_withdrawn_amount,
    
    -- Independent Aggregate 3: Safe loan totals per customer
    COALESCE((
        SELECT SUM(l.loan_amount) 
        FROM LOAN l 
        WHERE l.customer_id = c.customer_id
    ), 0) AS total_loan_amount,
    
    -- Independent Aggregate 4: Safe loan repayments per customer
    COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        JOIN LOAN l ON lr.loan_id = l.loan_id 
        WHERE l.customer_id = c.customer_id
    ), 0) AS total_loan_repayment_amount

FROM CUSTOMER c
INNER JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id
INNER JOIN ACCOUNT_TYPE act ON ba.account_type_id = act.account_type_id
INNER JOIN BANK_BRANCH b ON ba.branch_id = b.branch_id

-- Grouping by all regular descriptive columns to keep lines distinct
GROUP BY 
    c.national_id, 
    c.customer_name, 
    c.customer_type, 
    act.account_type_name, 
    b.branch_name, 
    b.district_name,
    c.customer_id,
    ba.account_id

-- Filter out any customer whose total loan balance does not exceed 1,000,000 RWF
HAVING COALESCE((
    SELECT SUM(l.loan_amount) 
    FROM LOAN l 
    WHERE l.customer_id = c.customer_id
), 0) > 1000000;




--2=================


SELECT 
    c.national_id, 
    c.customer_name, 
    c.registration_date, 
    act.account_type_name, 
    ba.opening_date AS account_opening_date, 
    b.branch_name,
    
    -- Count the number of deposits safely for this specific account
    (SELECT COUNT(*) 
     FROM DEPOSIT d 
     WHERE d.account_id = ba.account_id) AS number_of_deposits,
     
    -- Sum the total deposited amount safely for this specific account
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id
    ), 0) AS total_deposited_amount

FROM CUSTOMER c
LEFT JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id
LEFT JOIN ACCOUNT_TYPE act ON ba.account_type_id = act.account_type_id
LEFT JOIN BANK_BRANCH b ON ba.branch_id = b.branch_id

-- Group by all the descriptive base columns used in the SELECT statement
GROUP BY 
    c.national_id, 
    c.customer_name, 
    c.registration_date, 
    act.account_type_name, 
    ba.opening_date, 
    b.branch_name,
    ba.account_id,
    c.customer_id

-- Restrict the final output to only show accounts with fewer than 3 deposits
HAVING (SELECT COUNT(*) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id) < 3;



--3==============


SELECT 
    act.account_type_id, 
    act.account_type_name, 
    act.minimum_balance, 
    act.interest_rate,
    
    -- Count the number of active customer accounts linked to this account type
    COUNT(ba.account_id) AS number_of_customer_accounts,
    
    -- Independent Aggregate 1: Total deposits across all accounts of this type
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        JOIN BANK_ACCOUNT b ON d.account_id = b.account_id 
        WHERE b.account_type_id = act.account_type_id
    ), 0) AS total_deposited_amount,
    
    -- Independent Aggregate 2: Total withdrawals across all accounts of this type
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        JOIN BANK_ACCOUNT b ON w.account_id = b.account_id 
        WHERE b.account_type_id = act.account_type_id
    ), 0) AS total_withdrawn_amount

FROM BANK_ACCOUNT ba
RIGHT JOIN ACCOUNT_TYPE act ON ba.account_type_id = act.account_type_id

-- Grouping by the core descriptive attributes of the account type
GROUP BY 
    act.account_type_id, 
    act.account_type_name, 
    act.minimum_balance, 
    act.interest_rate

-- Display only account types whose total deposited volume stays under 5,000,000 RWF
HAVING COALESCE((
    SELECT SUM(d.deposit_amount) 
    FROM DEPOSIT d 
    JOIN BANK_ACCOUNT b ON d.account_id = b.account_id 
    WHERE b.account_type_id = act.account_type_id
), 0) < 5000000;


--4===========


SELECT 
    c.national_id, 
    c.customer_name, 
    act.account_type_name, 
    b.branch_name, 
    lt.loan_type_name,
    
    -- Math Block 1: Total Loan Amount issued to this customer
    COALESCE((
        SELECT SUM(l.loan_amount) 
        FROM LOAN l 
        WHERE l.customer_id = c.customer_id
    ), 0) AS total_loan_amount,
    
    -- Math Block 2: Total Repayments made across all loans of this customer
    COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        JOIN LOAN l ON lr.loan_id = l.loan_id 
        WHERE l.customer_id = c.customer_id
    ), 0) AS total_repayment_amount,
    
    -- Math Block 3: Total Guaranteed Amount backed by third parties for this customer
    COALESCE((
        SELECT SUM(g.guaranteed_amount) 
        FROM GUARANTOR g 
        JOIN LOAN l ON g.loan_id = l.loan_id 
        WHERE l.customer_id = c.customer_id
    ), 0) AS total_guaranteed_amount,
    
    -- Math Block 4: Total Collateral Value secured against this customer's loans
    COALESCE((
        SELECT SUM(col.collateral_value) 
        FROM COLLATERAL col 
        JOIN LOAN l ON col.loan_id = l.loan_id 
        WHERE l.customer_id = c.customer_id
    ), 0) AS total_collateral_value

FROM CUSTOMER c
INNER JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id
INNER JOIN ACCOUNT_TYPE act ON ba.account_type_id = act.account_type_id
INNER JOIN BANK_BRANCH b ON ba.branch_id = b.branch_id
INNER JOIN LOAN l_main ON c.customer_id = l_main.customer_id
INNER JOIN LOAN_TYPE lt ON l_main.loan_type_id = lt.loan_type_id

-- Grouping by the distinct text descriptors to keep row layouts uniform
GROUP BY 
    c.national_id, 
    c.customer_name, 
    act.account_type_name, 
    b.branch_name, 
    lt.loan_type_name,
    c.customer_id

-- Restrict output strictly to portfolios exceeding 10,000,000 RWF
HAVING COALESCE((
    SELECT SUM(l.loan_amount) 
    FROM LOAN l 
    WHERE l.customer_id = c.customer_id
), 0) > 10000000;



--5===========


SELECT 
    c.national_id, 
    c.customer_name, 
    ba.opening_date AS account_opening_date, 
    act.account_type_name,
    
    -- Count individual deposit records for this account
    (SELECT COUNT(*) 
     FROM DEPOSIT d 
     WHERE d.account_id = ba.account_id) AS number_of_deposits,
     
    -- Total amount deposited to this account
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id
    ), 0) AS total_deposited_amount,
    
    -- Total amount withdrawn from this account
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        WHERE w.account_id = ba.account_id
    ), 0) AS total_withdrawn_amount

FROM CUSTOMER c
LEFT JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id
LEFT JOIN ACCOUNT_TYPE act ON ba.account_type_id = act.account_type_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    ba.opening_date, 
    act.account_type_name, 
    ba.account_id,
    c.customer_id

-- Enforce the rule: Withdrawals exceed deposits OR it's a completely un-deposited account
HAVING 
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        WHERE w.account_id = ba.account_id
    ), 0) > COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id
    ), 0)
    OR 
    (SELECT COUNT(*) FROM DEPOSIT d WHERE d.account_id = ba.account_id) = 0;


--6==========


SELECT 
    c.national_id, 
    c.customer_name, 
    bc.card_number, 
    bc.card_type, 
    act.account_type_name,
    
    -- Safe Count: Number of deposits on the card's linked account
    (SELECT COUNT(*) 
     FROM DEPOSIT d 
     WHERE d.account_id = ba.account_id) AS number_of_deposits,
     
    -- Safe Aggregate 1: Total Deposited Amount
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id
    ), 0) AS total_deposited_amount,
    
    -- Safe Aggregate 2: Total Withdrawn Amount
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        WHERE w.account_id = ba.account_id
    ), 0) AS total_withdrawn_amount

FROM CUSTOMER c
INNER JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id
INNER JOIN ACCOUNT_TYPE act ON ba.account_type_id = act.account_type_id
RIGHT JOIN BANK_CARD bc ON ba.account_id = bc.account_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    bc.card_number, 
    bc.card_type, 
    act.account_type_name,
    ba.account_id,
    c.customer_id

-- Filter condition: Show only accounts where total deposits exceed 1,000,000 RWF
HAVING COALESCE((
    SELECT SUM(d.deposit_amount) 
    FROM DEPOSIT d 
    WHERE d.account_id = ba.account_id
), 0) > 1000000;


--7===========


SELECT 
    c.national_id, 
    c.customer_name, 
    lt.loan_type_name, 
    l.loan_amount, 
    lt.interest_rate, 
    lt.maximum_period_months,
    
    -- Safe Count: Calculate the number of repayment transactions for this specific loan
    (SELECT COUNT(*) 
     FROM LOAN_REPAYMENT lr 
     WHERE lr.loan_id = l.loan_id) AS number_of_repayments,
     
    -- Safe Aggregate: Total Repayment Amount
    COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        WHERE lr.loan_id = l.loan_id
    ), 0) AS total_repayment_amount,
    
    -- Formula Block: Subtract Total Repayments from the Base Loan Amount
    (l.loan_amount - COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        WHERE lr.loan_id = l.loan_id
    ), 0)) AS outstanding_loan_balance

FROM CUSTOMER c
INNER JOIN LOAN l ON c.customer_id = l.customer_id
INNER JOIN LOAN_TYPE lt ON l.loan_type_id = lt.loan_type_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    lt.loan_type_name, 
    l.loan_amount, 
    lt.interest_rate, 
    lt.maximum_period_months,
    l.loan_id

-- Filter condition: Show only loans where the calculated outstanding balance is greater than 0
HAVING (l.loan_amount - COALESCE((
    SELECT SUM(lr.repayment_amount) 
    FROM LOAN_REPAYMENT lr 
    WHERE lr.loan_id = l.loan_id
), 0)) > 0;


--8===========


SELECT 
    c.national_id, 
    c.customer_name, 
    lt.loan_type_name, 
    e.employee_name, 
    b.branch_name,
    
    -- Safe Count & Sum: Guarantor Track
    (SELECT COUNT(*) 
     FROM GUARANTOR g 
     WHERE g.loan_id = l.loan_id) AS number_of_guarantors,
     
    COALESCE((
        SELECT SUM(g.guaranteed_amount) 
        FROM GUARANTOR g 
        WHERE g.loan_id = l.loan_id
    ), 0) AS total_guaranteed_amount,
    
    -- Safe Count & Sum: Collateral Track
    (SELECT COUNT(*) 
     FROM COLLATERAL col 
     WHERE col.loan_id = l.loan_id) AS number_of_collateral_records,
     
    COALESCE((
        SELECT SUM(col.collateral_value) 
        FROM COLLATERAL col 
        WHERE col.loan_id = l.loan_id
    ), 0) AS total_collateral_value

FROM CUSTOMER c
LEFT JOIN LOAN l ON c.customer_id = l.customer_id
LEFT JOIN LOAN_TYPE lt ON l.loan_type_id = lt.loan_type_id
LEFT JOIN BANK_EMPLOYEE e ON l.employee_id = e.employee_id
LEFT JOIN BANK_BRANCH b ON e.branch_id = b.branch_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    lt.loan_type_name, 
    e.employee_name, 
    b.branch_name,
    l.loan_id,
    c.customer_id

-- Filter condition: Show only loans whose total collateral value is strictly above 2,000,000 RWF
HAVING COALESCE((
    SELECT SUM(col.collateral_value) 
    FROM COLLATERAL col 
    WHERE col.loan_id = l.loan_id
), 0) > 2000000;


--9==========


SELECT 
    e.employee_id, 
    e.employee_name, 
    e.employee_position, 
    b.branch_name, 
    b.district_name, -- Pulled cleanly from Table 2 (BANK_BRANCH)
    
    -- Performance Metrics
    COUNT(l.loan_id) AS number_of_loans_processed,
    COALESCE(SUM(l.loan_amount), 0) AS total_loan_amount,
    COALESCE(AVG(l.loan_amount), 0) AS average_loan_amount

FROM LOAN l
RIGHT JOIN BANK_EMPLOYEE e ON l.employee_id = e.employee_id
LEFT JOIN BANK_BRANCH b ON e.branch_id = b.branch_id

GROUP BY 
    e.employee_id, 
    e.employee_name, 
    e.employee_position, 
    b.branch_name, 
    b.district_name

-- Keeps the focus strictly on high-volume processing metrics
HAVING COALESCE(AVG(l.loan_amount), 0) > 500000;




--10===========


SELECT 
    c.national_id, 
    c.customer_name, 
    l.loan_id, 
    lt.loan_type_name, 
    l.loan_amount,
    
    -- Safe Aggregate 1: Isolated Total Repayment Amount
    COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        WHERE lr.loan_id = l.loan_id
    ), 0) AS total_repayment_amount,
    
    -- Safe Aggregate 2: Isolated Total Guaranteed Amount
    COALESCE((
        SELECT SUM(g.guaranteed_amount) 
        FROM GUARANTOR g 
        WHERE g.loan_id = l.loan_id
    ), 0) AS total_guaranteed_amount,
    
    -- Safe Aggregate 3: Isolated Total Collateral Value
    COALESCE((
        SELECT SUM(col.collateral_value) 
        FROM COLLATERAL col 
        WHERE col.loan_id = l.loan_id
    ), 0) AS total_collateral_value

FROM CUSTOMER c
INNER JOIN LOAN l ON c.customer_id = l.customer_id
INNER JOIN LOAN_TYPE lt ON l.loan_type_id = lt.loan_type_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    l.loan_id, 
    lt.loan_type_name, 
    l.loan_amount

-- Enforce Filter: Has at least 1 guarantor AND total guaranteed amount > 100,000 RWF
HAVING 
    (SELECT COUNT(*) FROM GUARANTOR g WHERE g.loan_id = l.loan_id) >= 1
    AND 
    COALESCE((
        SELECT SUM(g.guaranteed_amount) 
        FROM GUARANTOR g 
        WHERE g.loan_id = l.loan_id
    ), 0) > 100000;


--11============

SELECT 
    c.national_id, 
    c.customer_name, 
    l.loan_id, 
    l.loan_amount,
    
    -- Safe Count: Counts individual repayment entries (Returns 0 for loans with no history)
    COUNT(lr.repayment_id) AS number_of_repayments,
    
    -- Safe Aggregate: Total amount repaid (Converts NULL to 0 if no records exist)
    COALESCE(SUM(lr.repayment_amount), 0) AS total_repayment_amount,
    
    -- Formula Block: Outstanding Balance = Loan Amount - Total Repayments
    (l.loan_amount - COALESCE(SUM(lr.repayment_amount), 0)) AS outstanding_balance

FROM CUSTOMER c
INNER JOIN LOAN l ON c.customer_id = l.customer_id
LEFT JOIN LOAN_REPAYMENT lr ON l.loan_id = lr.loan_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    l.loan_id, 
    l.loan_amount

-- Filter condition: Display only loans where the calculated outstanding balance is above 500,000 RWF
HAVING (l.loan_amount - COALESCE(SUM(lr.repayment_amount), 0)) > 500000;



--12============


SELECT 
    b.branch_id, 
    b.branch_name, 
    b.district_name, 
    b.branch_manager,
    
    -- Safe Count: Number of customer accounts opened at this specific branch
    (SELECT COUNT(*) 
     FROM BANK_ACCOUNT ba 
     WHERE ba.branch_id = b.branch_id) AS number_of_customer_accounts,
     
    -- Safe Aggregates: Isolated Deposit Metrics passing through branch accounts
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        INNER JOIN BANK_ACCOUNT ba ON d.account_id = ba.account_id
        WHERE ba.branch_id = b.branch_id
    ), 0) AS total_deposited_amount,
    
    COALESCE((
        SELECT AVG(d.deposit_amount) 
        FROM DEPOSIT d 
        INNER JOIN BANK_ACCOUNT ba ON d.account_id = ba.account_id
        WHERE ba.branch_id = b.branch_id
    ), 0) AS average_deposit_amount,
    
    COALESCE((
        SELECT MAX(d.deposit_amount) 
        FROM DEPOSIT d 
        INNER JOIN BANK_ACCOUNT ba ON d.account_id = ba.account_id
        WHERE ba.branch_id = b.branch_id
    ), 0) AS maximum_deposit_amount,
    
    COALESCE((
        SELECT MIN(d.deposit_amount) 
        FROM DEPOSIT d 
        INNER JOIN BANK_ACCOUNT ba ON d.account_id = ba.account_id
        WHERE ba.branch_id = b.branch_id
    ), 0) AS minimum_deposit_amount

FROM BANK_ACCOUNT ba
INNER JOIN DEPOSIT d ON ba.account_id = d.account_id
RIGHT JOIN BANK_BRANCH b ON ba.branch_id = b.branch_id

GROUP BY 
    b.branch_id, 
    b.branch_name, 
    b.district_name, 
    b.branch_manager

-- Filter condition: Display only branches with total deposit volume below 20,000,000 RWF
HAVING COALESCE((
    SELECT SUM(d.deposit_amount) 
    FROM DEPOSIT d 
    INNER JOIN BANK_ACCOUNT ba ON d.account_id = ba.account_id
    WHERE ba.branch_id = b.branch_id
), 0) < 20000000;



--13==========


SELECT 
    c.national_id, 
    c.customer_name, 
    act.account_type_name, 
    b.branch_name, 
    cur.currency_name,
    
    -- Safe Count: Number of deposits made to this specific account
    (SELECT COUNT(*) 
     FROM DEPOSIT d 
     WHERE d.account_id = ba.account_id) AS number_of_deposits,
     
    -- Safe Aggregate 1: Isolated Total Deposited Amount
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id
    ), 0) AS total_deposited_amount,
    
    -- Safe Aggregate 2: Isolated Total Withdrawn Amount
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        WHERE w.account_id = ba.account_id
    ), 0) AS total_withdrawn_amount,
    
    -- Formula Block: Net Account Movement = Total Deposits - Total Withdrawals
    (COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id
    ), 0) - COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        WHERE w.account_id = ba.account_id
    ), 0)) AS net_account_movement

FROM CUSTOMER c
INNER JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id
INNER JOIN ACCOUNT_TYPE act ON ba.account_type_id = act.account_type_id
INNER JOIN BANK_BRANCH b ON ba.branch_id = b.branch_id
-- Safely extract currency name using the deposits relation to match the row context
INNER JOIN DEPOSIT d ON ba.account_id = d.account_id
INNER JOIN CURRENCY cur ON d.currency_id = cur.currency_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    act.account_type_name, 
    b.branch_name, 
    cur.currency_name,
    ba.account_id,
    c.customer_id

-- Filter condition: Net account movement must be greater than 1,000,000 RWF
HAVING (COALESCE((
    SELECT SUM(d.deposit_amount) 
    FROM DEPOSIT d 
    WHERE d.account_id = ba.account_id
), 0) - COALESCE((
    SELECT SUM(w.withdrawal_amount) 
    FROM WITHDRAWAL w 
    WHERE w.account_id = ba.account_id
), 0)) > 1000000;



--14==========


SELECT 
    c.national_id, 
    c.customer_name, 
    ba.account_id,
    
    -- Safe Aggregate 1: Total Deposited Amount
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        WHERE d.account_id = ba.account_id
    ), 0) AS total_deposited_amount,
    
    -- Safe Aggregate 2: Total Withdrawn Amount
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        WHERE w.account_id = ba.account_id
    ), 0) AS total_withdrawn_amount,
    
    -- Formula Block: Protects against Division by Zero if deposits are 0
    CASE 
        WHEN COALESCE((SELECT SUM(d.deposit_amount) FROM DEPOSIT d WHERE d.account_id = ba.account_id), 0) = 0 THEN 0
        ELSE (COALESCE((SELECT SUM(w.withdrawal_amount) FROM WITHDRAWAL w WHERE w.account_id = ba.account_id), 0) * 100.0) / 
              COALESCE((SELECT SUM(d.deposit_amount) FROM DEPOSIT d WHERE d.account_id = ba.account_id), 1)
    END AS withdrawal_percentage

FROM CUSTOMER c
INNER JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id
LEFT JOIN WITHDRAWAL w ON ba.account_id = w.account_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    ba.account_id

-- Filter condition: Withdrawal percentage must be strictly greater than 10%
HAVING 
    CASE 
        WHEN COALESCE((SELECT SUM(d.deposit_amount) FROM DEPOSIT d WHERE d.account_id = ba.account_id), 0) = 0 THEN 0
        ELSE (COALESCE((SELECT SUM(w.withdrawal_amount) FROM WITHDRAWAL w WHERE w.account_id = ba.account_id), 0) * 100.0) / 
              COALESCE((SELECT SUM(d.deposit_amount) FROM DEPOSIT d WHERE d.account_id = ba.account_id), 1)
    END > 10;



--15=========


SELECT 
    b.branch_id, 
    b.branch_name, 
    b.district_name, 
    b.branch_manager,
    act.account_type_name,
    bt.target_year, 
    bt.target_amount,
    
    -- Safe Aggregate 1: Total Actual Deposits for this Branch and Account Type
    COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        INNER JOIN BANK_ACCOUNT ba ON d.account_id = ba.account_id
        WHERE ba.branch_id = bt.branch_id 
          AND ba.account_type_id = bt.account_type_id
    ), 0) AS total_deposited_amount,
    
    -- Safe Aggregate 2: Total Actual Withdrawals for this Branch and Account Type
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        INNER JOIN BANK_ACCOUNT ba ON w.account_id = ba.account_id
        WHERE ba.branch_id = bt.branch_id 
          AND ba.account_type_id = bt.account_type_id
    ), 0) AS total_withdrawn_amount,
    
    -- Formula Block: Net Deposits = Total Deposits - Total Withdrawals
    (COALESCE((
        SELECT SUM(d.deposit_amount) 
        FROM DEPOSIT d 
        INNER JOIN BANK_ACCOUNT ba ON d.account_id = ba.account_id
        WHERE ba.branch_id = bt.branch_id 
          AND ba.account_type_id = bt.account_type_id
    ), 0) - COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        INNER JOIN BANK_ACCOUNT ba ON w.account_id = ba.account_id
        WHERE ba.branch_id = bt.branch_id 
          AND ba.account_type_id = bt.account_type_id
    ), 0)) AS net_deposits

FROM BANK_ACCOUNT ba
INNER JOIN DEPOSIT d ON ba.account_id = d.account_id
RIGHT JOIN BRANCH_TARGET bt ON ba.branch_id = bt.branch_id AND ba.account_type_id = bt.account_type_id
LEFT JOIN BANK_BRANCH b ON bt.branch_id = b.branch_id
LEFT JOIN ACCOUNT_TYPE act ON bt.account_type_id = act.account_type_id

GROUP BY 
    b.branch_id, 
    b.branch_name, 
    b.district_name, 
    b.branch_manager,
    act.account_type_name,
    bt.target_year, 
    bt.target_amount,
    bt.branch_id,
    bt.account_type_id

-- Filter condition: Actual deposits are strictly less than the assigned target goal
HAVING COALESCE((
    SELECT SUM(d.deposit_amount) 
    FROM DEPOSIT d 
    INNER JOIN BANK_ACCOUNT ba ON d.account_id = ba.account_id
    WHERE ba.branch_id = bt.branch_id 
      AND ba.account_type_id = bt.account_type_id
), 0) < bt.target_amount;


--16========


SELECT 
    e.employee_id, 
    e.employee_name, 
    e.employee_position, 
    b.branch_name,
    
    -- Track 1: Withdrawal Aggregates
    (SELECT COUNT(*) 
     FROM WITHDRAWAL w 
     WHERE w.employee_id = e.employee_id) AS number_of_withdrawals_processed,
     
    COALESCE((
        SELECT SUM(w.withdrawal_amount) 
        FROM WITHDRAWAL w 
        WHERE w.employee_id = e.employee_id
    ), 0) AS total_withdrawn_amount,
    
    -- Track 2: Loan Aggregates
    (SELECT COUNT(*) 
     FROM LOAN l 
     WHERE l.employee_id = e.employee_id) AS number_of_loans_processed,
     
    COALESCE((
        SELECT SUM(l.loan_amount) 
        FROM LOAN l 
        WHERE l.employee_id = e.employee_id
    ), 0) AS total_loan_amount,
    
    -- Track 3: Complaint Metrics
    (SELECT COUNT(*) 
     FROM CUSTOMER_COMPLAINT cc 
     WHERE cc.employee_id = e.employee_id) AS number_of_complaints_handled,
     
    (SELECT COUNT(*) 
     FROM CUSTOMER_COMPLAINT cc 
     WHERE cc.employee_id = e.employee_id 
       AND LOWER(cc.complaint_status) != 'resolved') AS number_of_unresolved_complaints

FROM BANK_EMPLOYEE e
INNER JOIN BANK_BRANCH b ON e.branch_id = b.branch_id

GROUP BY 
    e.employee_id, 
    e.employee_name, 
    e.employee_position, 
    b.branch_name

-- Filter condition: More than 5 withdrawals AND total loans > 1,000,000 RWF
HAVING 
    (SELECT COUNT(*) FROM WITHDRAWAL w WHERE w.employee_id = e.employee_id) > 5
    AND 
    COALESCE((
        SELECT SUM(l.loan_amount) 
        FROM LOAN l 
        WHERE l.employee_id = e.employee_id
    ), 0) > 1000000;



--17===================


SELECT 
    c.national_id, 
    c.customer_name, 
    
    -- Pipeline 1: Account Metrics
    COUNT(DISTINCT ba.account_id) AS number_of_bank_accounts,
    
    -- Pipeline 2: Isolated Card Matrix
    (SELECT COUNT(*) 
     FROM BANK_CARD bc 
     INNER JOIN BANK_ACCOUNT ba2 ON bc.account_id = ba2.account_id 
     WHERE ba2.customer_id = c.customer_id) AS number_of_bank_cards,
     
    -- Pipeline 3: Isolated Beneficiary Matrix
    (SELECT COUNT(*) 
     FROM BENEFICIARY b 
     WHERE b.customer_id = c.customer_id) AS number_of_beneficiaries,
     
    -- Pipeline 4: Isolated Mobile Banking Matrix
    (SELECT COUNT(*) 
     FROM MOBILE_BANKING mb 
     WHERE mb.customer_id = c.customer_id) AS number_of_mobile_banking_registrations,
     
    -- Pipeline 5: Isolated Fixed Deposit Matrix
    (SELECT COUNT(*) 
     FROM FIXED_DEPOSIT fd 
     INNER JOIN BANK_ACCOUNT ba3 ON fd.account_id = ba3.account_id 
     WHERE ba3.customer_id = c.customer_id) AS number_of_fixed_deposits,
     
    COALESCE((
        SELECT SUM(fd.principal_amount) 
        FROM FIXED_DEPOSIT fd 
        INNER JOIN BANK_ACCOUNT ba3 ON fd.account_id = ba3.account_id 
        WHERE ba3.customer_id = c.customer_id
    ), 0) AS total_fixed_deposit_principal,
    
    -- Pipeline 6: Isolated Credit Metrics
    COALESCE((
        SELECT SUM(l.loan_amount) 
        FROM LOAN l 
        WHERE l.customer_id = c.customer_id
    ), 0) AS total_loan_amount,
    
    COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        INNER JOIN LOAN l2 ON lr.loan_id = l2.loan_id 
        WHERE l2.customer_id = c.customer_id
    ), 0) AS total_repayment_amount,
    
    -- Pipeline 7: Isolated Insurance Metrics
    COALESCE((
        SELECT SUM(ip.premium_amount) 
        FROM INSURANCE_POLICY ip 
        WHERE ip.customer_id = c.customer_id
    ), 0) AS total_insurance_premiums

FROM CUSTOMER c
LEFT JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    c.customer_id

-- Filter condition: Show only customers whose total fixed-deposit principal exceeds 5,000,000 RWF
HAVING COALESCE((
    SELECT SUM(fd.principal_amount) 
    FROM FIXED_DEPOSIT fd 
    INNER JOIN BANK_ACCOUNT ba3 ON fd.account_id = ba3.account_id 
    WHERE ba3.customer_id = c.customer_id
), 0) > 5000000;


--18============


SELECT 
    c.national_id, 
    c.customer_name, 
    act.account_type_name,
    
    -- Vector 1: Core Account Counts
    COUNT(DISTINCT ba.account_id) AS number_of_accounts,
    
    -- Vector 2: Card Counts
    (SELECT COUNT(*) 
     FROM BANK_CARD bc 
     WHERE bc.account_id = ba.account_id) AS number_of_cards,
     
    -- Vector 3: Beneficiary Counts
    (SELECT COUNT(*) 
     FROM BENEFICIARY b 
     WHERE b.customer_id = c.customer_id) AS number_of_beneficiaries,
     
    -- Vector 4: Mobile Banking Linkage
    (SELECT COUNT(*) 
     FROM MOBILE_BANKING mb 
     WHERE mb.customer_id = c.customer_id AND mb.account_id = ba.account_id) AS number_of_mobile_banking_registrations,
     
    -- Vector 5: Financial Deposits & Withdrawals
    COALESCE((SELECT SUM(d.deposit_amount) FROM DEPOSIT d WHERE d.account_id = ba.account_id), 0) AS total_deposited_amount,
    COALESCE((SELECT SUM(w.withdrawal_amount) FROM WITHDRAWAL w WHERE w.account_id = ba.account_id), 0) AS total_withdrawn_amount,
    
    -- Vector 6: Credit Position & Repayments
    COALESCE((SELECT SUM(l.loan_amount) FROM LOAN l WHERE l.customer_id = c.customer_id), 0) AS total_loan_amount,
    COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        INNER JOIN LOAN l2 ON lr.loan_id = l2.loan_id 
        WHERE l2.customer_id = c.customer_id
    ), 0) AS total_repayment_amount

FROM CUSTOMER c
INNER JOIN ACCOUNT_TYPE act ON 1=1 -- Matrix helper for evaluation mapping
RIGHT JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id AND ba.account_type_id = act.account_type_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    act.account_type_name,
    ba.account_id,
    c.customer_id,
    ba.account_type_id

-- Filter Condition: Display only customers owning MORE THAN ONE registered product.
-- Product footprint score = (1 for account) + (1 if they have a card) + (1 if they have mobile banking) + (1 if they have a loan)
HAVING 
    (
      1 + 
      CASE WHEN (SELECT COUNT(*) FROM BANK_CARD bc WHERE bc.account_id = ba.account_id) > 0 THEN 1 ELSE 0 END +
      CASE WHEN (SELECT COUNT(*) FROM MOBILE_BANKING mb WHERE mb.customer_id = c.customer_id AND mb.account_id = ba.account_id) > 0 THEN 1 ELSE 0 END +
      CASE WHEN (SELECT COUNT(*) FROM LOAN l WHERE l.customer_id = c.customer_id) > 0 THEN 1 ELSE 0 END
    ) > 1;


--19===========


SELECT 
    c.national_id, 
    c.customer_name, 
    lt.loan_type_name, 
    e.employee_name, 
    b.branch_name, 
    l.loan_amount,
    
    -- Pipeline 1: Repayment Aggregates
    (SELECT COUNT(*) 
     FROM LOAN_REPAYMENT lr 
     WHERE lr.loan_id = l.loan_id) AS number_of_repayments,
     
    COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        WHERE lr.loan_id = l.loan_id
    ), 0) AS total_repayment_amount,
    
    -- Pipeline 2: Mitigant & Asset Risk Coverage (Matches Table 12 & 13 Exactly)
    COALESCE((
        SELECT SUM(lg.guaranteed_amount) 
        FROM GUARANTOR lg 
        WHERE lg.loan_id = l.loan_id
    ), 0) AS total_guaranteed_amount,
    
    COALESCE((
        SELECT SUM(lc.collateral_value) 
        FROM COLLATERAL lc 
        WHERE lc.loan_id = l.loan_id
    ), 0) AS total_collateral_value,
    
    -- Pipeline 3: Insurance Policy Sales (Matches Table 18 Exactly)
    COALESCE((
        SELECT SUM(ip.premium_amount) 
        FROM INSURANCE_POLICY ip 
        WHERE ip.loan_id = l.loan_id
    ), 0) AS total_insurance_premiums,
    
    -- Pipeline 4: Balance Extraction (Principal - Sum of Repayments)
    (l.loan_amount - COALESCE((
        SELECT SUM(lr.repayment_amount) 
        FROM LOAN_REPAYMENT lr 
        WHERE lr.loan_id = l.loan_id
    ), 0)) AS outstanding_loan_balance

FROM LOAN l
INNER JOIN CUSTOMER c ON l.customer_id = c.customer_id
INNER JOIN LOAN_TYPE lt ON l.loan_type_id = lt.loan_type_id
INNER JOIN BANK_EMPLOYEE e ON l.employee_id = e.employee_id
INNER JOIN BANK_BRANCH b ON e.branch_id = b.branch_id

GROUP BY 
    c.national_id, 
    c.customer_name, 
    lt.loan_type_name, 
    e.employee_name, 
    b.branch_name, 
    l.loan_id,
    l.loan_amount

-- Filter conditions: More than 2 repayments AND an active balance remaining
HAVING 
    (SELECT COUNT(*) FROM LOAN_REPAYMENT lr WHERE lr.loan_id = l.loan_id) > 2
    AND 
    (l.loan_amount - COALESCE((SELECT SUM(lr.repayment_amount) FROM LOAN_REPAYMENT lr WHERE lr.loan_id = l.loan_id), 0)) > 0;



--20==========


SELECT 
    c.national_id, 
    c.customer_name, 
    c.customer_type, 
    act.account_type_name, 
    b.branch_name, 
    b.district_name, 
    e.employee_name, 
    cur.currency_name, 
    lt.loan_type_name,
    
    --  1. Account & Transaction Quantities
    COUNT(DISTINCT ba.account_id) AS number_of_accounts,
    (SELECT COUNT(*) FROM DEPOSIT d2 WHERE d2.account_id = ba.account_id) AS number_of_deposits,
    
    --  2. Transaction Volumes (Deposits & Withdrawals)
    COALESCE((SELECT SUM(d3.deposit_amount) FROM DEPOSIT d3 WHERE d3.account_id = ba.account_id), 0) AS total_deposited_amount,
    COALESCE((SELECT SUM(w.withdrawal_amount) FROM WITHDRAWAL w WHERE w.account_id = ba.account_id), 0) AS total_withdrawn_amount,
    
    --  3. Credit Profiles & Repayments
    COALESCE(l.loan_amount, 0) AS total_loan_amount,
    COALESCE((SELECT SUM(lr.repayment_amount) FROM LOAN_REPAYMENT lr WHERE lr.loan_id = l.loan_id), 0) AS total_repayment_amount,
    
    --  4. Mitigants & Asset Risk Coverage
    COALESCE((SELECT SUM(g.guaranteed_amount) FROM GUARANTOR g WHERE g.loan_id = l.loan_id), 0) AS total_guaranteed_amount,
    COALESCE((SELECT SUM(col.collateral_value) FROM COLLATERAL col WHERE col.loan_id = l.loan_id), 0) AS total_collateral_value,
    
    -- 📱 5. Digital Assets & Auxiliary Linkages
    (SELECT COUNT(*) FROM BANK_CARD bc WHERE bc.account_id = ba.account_id) AS number_of_cards,
    (SELECT COUNT(*) FROM BENEFICIARY ben WHERE ben.customer_id = c.customer_id) AS number_of_beneficiaries,
    (SELECT COUNT(*) FROM MOBILE_BANKING mb WHERE mb.customer_id = c.customer_id AND mb.account_id = ba.account_id) AS number_of_mobile_banking_registrations,
    
    --  6. Wealth & Protection Products
    COALESCE((SELECT SUM(fd.principal_amount) FROM FIXED_DEPOSIT fd WHERE fd.account_id = ba.account_id), 0) AS total_fixed_deposit_principal,
    COALESCE((SELECT SUM(ip.premium_amount) FROM INSURANCE_POLICY ip WHERE ip.customer_id = c.customer_id), 0) AS total_insurance_premiums,
    
    --  7. Service Touchpoints & Branch Target Metrics
    COALESCE((SELECT COUNT(*) FROM CUSTOMER_COMPLAINT cc WHERE cc.customer_id = c.customer_id), 0) AS number_of_complaints,
    COALESCE(bt.target_amount, 0) AS target_amount,
    
    --  8. Branch Performance Formula: (Total Branch Deposits / Target Amount) * 100
    CASE 
        WHEN COALESCE(bt.target_amount, 0) = 0 THEN 0
        ELSE ROUND((COALESCE((
            SELECT SUM(d4.deposit_amount) 
            FROM DEPOSIT d4 
            INNER JOIN BANK_ACCOUNT ba2 ON d4.account_id = ba2.account_id
            WHERE ba2.branch_id = b.branch_id
        ), 0) * 100.0) / bt.target_amount, 2)
    END AS branch_performance_percentage

FROM CUSTOMER c
-- 1. INNER JOINs: Core relationships mapping active transaction loops
INNER JOIN BANK_ACCOUNT ba ON c.customer_id = ba.customer_id
INNER JOIN ACCOUNT_TYPE act ON ba.account_type_id = act.account_type_id
INNER JOIN DEPOSIT d ON ba.account_id = d.account_id
INNER JOIN CURRENCY cur ON d.currency_id = cur.currency_id

-- 2. LEFT JOINs: Preserving entities even if they lack secondary products
LEFT JOIN LOAN l ON c.customer_id = l.customer_id
LEFT JOIN LOAN_TYPE lt ON l.loan_type_id = lt.loan_type_id
LEFT JOIN BANK_EMPLOYEE e ON l.employee_id = e.employee_id
LEFT JOIN BANK_BRANCH b ON ba.branch_id = b.branch_id

-- 3. RIGHT JOIN: Anchoring the metric matrices to track relative targets
LEFT JOIN BRANCH_TARGET bt ON b.branch_id = bt.branch_id AND act.account_type_id = bt.account_type_id

--  Crucial Fix: Every column referenced by internal metrics must exist here
GROUP BY 
    c.customer_id,
    c.national_id, 
    c.customer_name, 
    c.customer_type, 
    act.account_type_name, 
    b.branch_id,
    b.branch_name, 
    b.district_name, 
    e.employee_name, 
    cur.currency_name, 
    lt.loan_type_name,
    ba.account_id,
    l.loan_id,
    l.loan_amount,
    bt.target_amount

-- 4. HAVING Filter: Complex analytical criteria thresholds
HAVING 
    COALESCE(l.loan_amount, 0) > COALESCE((SELECT SUM(lr.repayment_amount) FROM LOAN_REPAYMENT lr WHERE lr.loan_id = l.loan_id), 0)
    AND 
    COALESCE((SELECT SUM(d3.deposit_amount) FROM DEPOSIT d3 WHERE d3.account_id = ba.account_id), 0) > 0
    AND 
    (COALESCE(l.loan_amount, 0) - COALESCE((SELECT SUM(lr.repayment_amount) FROM LOAN_REPAYMENT lr WHERE lr.loan_id = l.loan_id), 0)) > 0

-- 5. Matrix Ordering
ORDER BY 
    b.district_name ASC, 
    b.branch_name ASC, 
    c.customer_name ASC, 
    l.loan_amount DESC;
