DDL Commands:

--Customers Table:

CREATE TABLE Customers (
    cust_id NUMBER PRIMARY KEY,
    cust_name VARCHAR2(50) NOT NULL,
    dob DATE,
    address VARCHAR2(100),
    phone VARCHAR2(15)
);


--Branches Table:

CREATE TABLE Branches (
    branch_id NUMBER PRIMARY KEY,
    branch_name VARCHAR2(50) NOT NULL,
    location VARCHAR2(50)
);

--Accounts Table:

CREATE TABLE Accounts (
    acc_id NUMBER PRIMARY KEY,
    cust_id NUMBER NOT NULL,
    acc_type VARCHAR2(20) NOT NULL, -- e.g., SAVINGS, CHECKING
    balance NUMBER(12,2) DEFAULT 0,
    branch_id NUMBER NOT NULL,
    CONSTRAINT fk_acc_cust FOREIGN KEY (cust_id) REFERENCES Customers(cust_id),
    CONSTRAINT fk_acc_branch FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);


--Transaction Table:

CREATE TABLE Transactions (
    txn_id NUMBER PRIMARY KEY,
    acc_id NUMBER NOT NULL,
    txn_date DATE DEFAULT SYSDATE,
    txn_type VARCHAR2(10) CHECK (txn_type IN ('DEBIT', 'CREDIT')),
    amount NUMBER(12,2) NOT NULL,
    CONSTRAINT fk_txn_acc FOREIGN KEY (acc_id) REFERENCES Accounts(acc_id)
);


--Loans Table:

CREATE TABLE Loans (
    loan_id NUMBER PRIMARY KEY,
    cust_id NUMBER NOT NULL,
    loan_type VARCHAR2(20), -- e.g., HOME, CAR
    principal NUMBER(12,2) NOT NULL,
    interest_rate NUMBER(5,2), -- in percent
    start_date DATE,
    duration_months NUMBER,
    CONSTRAINT fk_loan_cust FOREIGN KEY (cust_id) REFERENCES Customers(cust_id)	
);

--Loan Payment Table:
CREATE TABLE Loan_Payments (
    payment_id NUMBER PRIMARY KEY,
    loan_id NUMBER NOT NULL,
    pay_date DATE DEFAULT SYSDATE,
    amount NUMBER(12,2) NOT NULL,
    CONSTRAINT fk_payment_loan FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);