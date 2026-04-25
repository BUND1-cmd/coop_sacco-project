DROP DATABASE IF EXISTS coop_sacco;
create database coop_sacco;
use coop_sacco;

drop table if exists branches;
create table branches (
    branch_id varchar(10) primary key,
    branch_name varchar(50),
    city varchar(50),
    manager varchar(50),
    staff_count INT,
    date_opened DATE

);
INSERT INTO branches (branch_id, branch_name, city, manager, staff_count, date_opened) VALUES
('BRN-001', 'Nairobi Main', 'Nairobi', 'Alice Wangari', 45, '2010-03-15'),
('BRN-002', 'Mombasa Branch', 'Mombasa', 'Bob Kamau', 30, '2012-07-20'),
('BRN-003', 'Kisumu Branch', 'Kisumu', 'Carol Auma', 25, '2015-04-10'),
('BRN-004', 'Nakuru Branch', 'Nakuru', 'Dan Ochieng', 20, '2014-11-05'),
('BRN-005', 'Eldoret Branch', 'Eldoret', 'Eve Chebet', 18, '2016-09-18'),
('BRN-006', 'Thika Branch', 'Thika', 'Frank Mwenda', 22, '2013-02-28');
drop table if exists members;
create table members(
    members_id varchar(10) NOT NULL primary key,
    full_name varchar(50),
    phone varchar(50),
    city varchar(50),
    occupation varchar(50),
    monthly_contribution decimal(15,2),
    date_joined date,
    branch_id varchar(10),
    foreign key (branch_id) REFERENCES branches(branch_id)

);
INSERT INTO members (members_id, full_name, phone, city, occupation, monthly_contribution, date_joined, branch_id) VALUES
('MEM-001', 'James Mwangi', '0712345678', 'Nairobi', 'Teacher', 5000.00, '2018-01-15', 'BRN-001'),
('MEM-002', 'Aisha Kamau', '0723456789', 'Mombasa', 'Business Owner', 15000.00, '2017-03-22', 'BRN-002'),
('MEM-003', 'Peter Ochieng', '0734567890', 'Kisumu', 'Engineer', 12000.00, '2019-06-10', 'BRN-003'),
('MEM-004', 'Grace Wanjiru', '0745678901', 'Nairobi', 'Doctor', 20000.00, '2016-11-05', 'BRN-001'),
('MEM-005', 'David Otieno', '0756789012', 'Nakuru', 'Farmer', 3000.00, '2020-02-28', 'BRN-004'),
('MEM-006', 'Mary Njeri', '0767890123', 'Nairobi', 'Accountant', 8000.00, '2018-07-14', 'BRN-001'),
('MEM-007', 'John Kipchoge', '0778901234', 'Eldoret', 'Athlete', 10000.00, '2019-09-30', 'BRN-005'),
('MEM-008', 'Fatuma Hassan', '0789012345', 'Mombasa', 'Trader', 12000.00, '2017-05-18', 'BRN-002'),
('MEM-009', 'Samuel Mutua', '0790123456', 'Nairobi', 'IT Manager', 9000.00, '2021-01-07', 'BRN-001'),
('MEM-010', 'Lucy Chebet', '0701234567', 'Eldoret', 'Nurse', 6000.00, '2016-08-25', 'BRN-005'),
('MEM-011', 'Michael Otieno', '0711223344', 'Nairobi', 'Lawyer', 18000.00, '2017-04-12', 'BRN-001'),
('MEM-012', 'Sarah Wambui', '0722334455', 'Nakuru', 'Teacher', 5500.00, '2019-08-20', 'BRN-004'),
('MEM-013', 'Hassan Omar', '0733445566', 'Mombasa', 'Business Owner', 16000.00, '2018-02-14', 'BRN-002'),
('MEM-014', 'Agnes Akinyi', '0744556677', 'Kisumu', 'Nurse', 4500.00, '2020-05-30', 'BRN-003'),
('MEM-015', 'Robert Kiprotich', '0755667788', 'Eldoret', 'Farmer', 2500.00, '2017-11-08', 'BRN-005');


create table savings_accounts(
    account_id varchar(10) NOT NULL primary key,
    members_id varchar(10),
    balance decimal(15,2),
    status text,
    date_opened date,
    foreign key (members_id) REFERENCES members(members_id)
);
INSERT INTO savings_accounts (account_id, members_id, balance, status, date_opened) VALUES
('ACC-001', 'MEM-001', 125000.00, 'Active', '2018-01-15'),
('ACC-002', 'MEM-002', 890000.00, 'Active', '2017-03-22'),
('ACC-003', 'MEM-003', 450000.00, 'Active', '2019-06-10'),
('ACC-004', 'MEM-004', 2500000.00, 'Active', '2016-11-05'),
('ACC-005', 'MEM-005', 45000.00, 'Inactive', '2020-02-28'),
('ACC-006', 'MEM-006', 340000.00, 'Active', '2018-07-14'),
('ACC-007', 'MEM-007', 520000.00, 'Active', '2019-09-30'),
('ACC-008', 'MEM-008', 1200000.00, 'Active', '2017-05-18'),
('ACC-009', 'MEM-009', 280000.00, 'Active', '2021-01-07'),
('ACC-010', 'MEM-010', 180000.00, 'Active', '2016-08-25'),
('ACC-011', 'MEM-011', 1500000.00, 'Active', '2017-04-12'),
('ACC-012', 'MEM-012', 220000.00, 'Active', '2019-08-20'),
('ACC-013', 'MEM-013', 950000.00, 'Active', '2018-02-14'),
('ACC-014', 'MEM-014', 125000.00, 'Inactive', '2020-05-30'),
('ACC-015', 'MEM-015', 78000.00, 'Active', '2017-11-08');

drop table if exists loans;
create table loans(
    loan_id varchar(10) NOT NULL primary key,
    members_id varchar(10),
    loan_type varchar(50),
    amount decimal(15,2),
    interest_rate decimal(15,2),
    monthly_payment decimal(15,2),
    start_date date,
    end_date date,
    status text,
    foreign key (members_id) references members(members_id)
);
INSERT INTO loans (loan_id, members_id, loan_type, amount, interest_rate, monthly_payment, start_date, end_date, status) VALUES
('LON-001', 'MEM-001', 'Personal Loan', 500000.00, 14.00, 17100.00, '2022-01-15', '2025-01-15', 'Active'),
('LON-002', 'MEM-002', 'Business Loan', 2000000.00, 12.00, 52700.00, '2021-06-01', '2025-06-01', 'Active'),
('LON-003', 'MEM-003', 'Personal Loan', 300000.00, 14.00, 14400.00, '2022-03-10', '2024-03-10', 'Closed'),
('LON-004', 'MEM-004', 'Mortgage', 8000000.00, 13.00, 94500.00, '2020-11-05', '2040-11-05', 'Active'),
('LON-005', 'MEM-005', 'Personal Loan', 100000.00, 14.00, 4800.00, '2022-02-28', '2024-02-28', 'Defaulted'),
('LON-006', 'MEM-006', 'Business Loan', 800000.00, 12.00, 26600.00, '2021-07-14', '2024-07-14', 'Active'),
('LON-007', 'MEM-007', 'Personal Loan', 600000.00, 14.00, 20500.00, '2022-09-30', '2025-09-30', 'Active'),
('LON-008', 'MEM-008', 'Business Loan', 3000000.00, 11.00, 65200.00, '2021-05-18', '2026-05-18', 'Active'),
('LON-009', 'MEM-009', 'Personal Loan', 400000.00, 14.00, 13700.00, '2023-01-07', '2026-01-07', 'Active'),
('LON-010', 'MEM-010', 'Personal Loan', 200000.00, 14.00, 9600.00, '2022-08-25', '2024-08-25', 'Active'),
('LON-011', 'MEM-011', 'Mortgage', 5000000.00, 13.00, 59000.00, '2019-04-12', '2039-04-12', 'Active'),
('LON-012', 'MEM-012', 'Personal Loan', 150000.00, 14.00, 5700.00, '2022-08-20', '2025-08-20', 'Active'),
('LON-013', 'MEM-013', 'Business Loan', 1500000.00, 12.00, 39500.00, '2021-02-14', '2025-02-14', 'Active'),
('LON-014', 'MEM-014', 'Personal Loan', 120000.00, 14.00, 5760.00, '2022-05-30', '2024-05-30', 'Defaulted'),
('LON-015', 'MEM-015', 'Personal Loan', 80000.00, 14.00, 3840.00, '2023-04-18', '2024-04-18', 'Active');
