-- ============================================================
-- CO-OPERATIVE BANK KENYA SACCO DATABASE
-- ANALYSIS QUESTIONS
-- ============================================================
-- Write all queries yourself - no hints until you ask!
-- ============================================================

USE coop_sacco;

-- ============================================================
-- SECTION 1: BASIC QUERIES
-- ============================================================

-- Q1. Show all members from Nairobi
-- Expected: 5 members
select * from members
where city = "nairobi"


-- Q2. Show members with monthly contribution above KES 10,000
-- Expected: 7 members
select * from members
where monthly_contribution >10000

-- Q3. Show all active loans
-- Expected: 13 loans
select * from loans
where status="active"

-- Q4. Show savings accounts with balance above KES 500,000
-- Expected: 5 accounts
select * from savings_accounts
where balance>500000

-- Q5. Show all members who joined after 2020
-- Expected: 2 members
select * from members
where date_joined> '2020-12-31'


-- ============================================================
-- SECTION 2: AGGREGATE FUNCTIONS
-- ============================================================

-- Q6. What is the total savings balance across all members?
-- Expected: KES 10,280,000
select sum(balance) 
from savings_accounts

-- Q7. How many active and inactive accounts are there?
-- Show account status and count
select status, count(*) as account_count
from savings_accounts
group by status



-- Q8. What is the average loan amount by loan type?
-- Show loan type and average amount
SELECT loan_type,avg(amount) as average_loan
from loans
group by loan_type

-- Q9. Which branch has the most members?
-- Show branch name and member count
select branch_name,max(staff_count)
from branches
group by branch_name

-- Q10. What is the total monthly contribution per city?
-- Show city and total contribution
select city,sum(monthly_contribution) as total_monthly_contribution
from members
group by city


-- ============================================================
-- SECTION 3: JOINS - THE CRITICAL ONES
-- ============================================================

-- Q11. Show each member's name, savings balance and loan amount
-- Join members, savings_accounts and loans tables
-- Hint: members → savings_accounts (one to one)
--       members → loans (one to many - some have multiple loans)
select members.full_name,savings_accounts.balance,loans.amount
from members
join savings_accounts on members.members_id = savings_accounts.members_id
join loans on members.members_id = loans.members_id

-- Q12. Show members with their branch name and savings balance
-- Join members, branches and savings_accounts
select members.full_name,branches.branch_name,savings_accounts.balance
from members
join branches on members.city =branches.city
join savings_accounts on members.members_id = savings_accounts.members_id

-- Q13. Show all active loans with member names and monthly payments
-- Join loans and members
select members.full_name,members.monthly_contribution,loans.status
from members
join loans on members.members_id = loans.members_id
where loans.status = "active"

-- Q14. Show members who have BOTH a savings account AND a loan
-- Use INNER JOIN - these are qualified borrowers
select members.full_name,savings_accounts.status,loans.status
from members
inner join savings_accounts on members.members_id = savings_accounts.members_id
inner join loans on members.members_id = loans.members_id
where savings_accounts.status = "active"
 and loans.status = "active"

-- Q15. Show ALL members including those with NO loans
-- Use LEFT JOIN - find members who haven't borrowed
select members.full_name,loans.status
from members
left join loans on members.members_id= loans.members_id

-- ============================================================
-- SECTION 4: FILTERING & SORTING
-- ============================================================

-- Q16. Show defaulted loans with member names and amounts
-- Sort by loan amount highest to lowest
select members.full_name,loans.amount,loans.status
from members
join loans on members.members_id =loans.members_id
where loans.status = "defaulted"
order by loans.amount desc


-- Q17. Show members from Nairobi or Mombasa with their savings balance
-- Use IN and ORDER BY balance descending
select full_name,city,savings_accounts.balance
from members
join savings_accounts on members.members_id = savings_accounts.members_id
where city in ("nairobi","mombasa")
order by savings_accounts.balance DESC

-- Q18. Show the top 3 members by savings balance
select full_name,savings_accounts.balance
from members
join savings_accounts on members.members_id=savings_accounts.members_id
order by savings_accounts.balance DESC
limit 3

-- Q19. Show members whose phone starts with '077'
-- Use LIKE
select full_name,phone
from members
where phone like '077%'



-- Q20. Show inactive savings accounts with member names
-- Filter by status = 'Inactive'
select full_name,savings_accounts.status
from members
join savings_accounts on members.members_id = savings_accounts.members_id
where savings_accounts.status in ("inactive")


-- ============================================================
-- SECTION 5: GROUP BY & HAVING
-- ============================================================

-- Q21. Show total savings balance per branch
-- Only show branches with total balance above KES 2,000,000
select branches.branch_name, sum(savings_accounts.balance) as total_balance
from branches
join members on branches.branch_id = members.branch_id
join savings_accounts on members.members_id = savings_accounts.members_id
group by branches.branch_name
having sum(savings_accounts.balance) > 2000000

-- Q22. Show number of loans per loan type
-- Only show loan types with 2 or more loans
select loan_type,count(*) as number_of_loans 
from loans
group by loan_type
having number_of_loans = "2"
 or number_of_loans > 2

-- Q23. Show total monthly contribution per occupation
-- Sort by total contribution highest to lowest
select occupation,sum(monthly_contribution)as total_contribution
from members
group by occupation
order by total_contribution desc

-- Q24. Show members with total loan amount above KES 1,000,000
-- Group by member, show name and total borrowed
select members.members_id,members.full_name,sum(loans.amount)
from members
join loans on members.members_id = loans.members_id
group by members.members_id


-- Q25. Show branches with average member savings above KES 500,000
select branches.branch_id,branches.branch_name,avg(savings_accounts.balance) as avg_member_savings
from branches
join members on branches.branch_id = members.branch_id
join savings_accounts on members.members_id = savings_accounts.members_id
group by branches.branch_name,branches.branch_id
having avg_member_savings >500000


-- ============================================================
-- SECTION 6: ADVANCED WITH CTEs
-- ============================================================

-- Q26. Write a CTE called 'high_savers' that shows members
-- with savings balance above KES 500,000
-- Then query it to show only Active accounts


-- Q27. Write a CTE to find members whose monthly contribution
-- exceeds their average monthly loan payment
-- These are financially healthy members


-- Q28. Create a CTE showing loan default risk
-- Members with Defaulted loans that still have Active savings


-- Q29. Write a CTE that ranks members by savings balance
-- Show top 5 richest members


-- Q30. Create a CTE for branch performance showing:
-- - Total members per branch
-- - Total savings per branch
-- - Average savings per member
-- Then find branches above average


-- ============================================================
-- SECTION 7: REAL WORLD SCENARIOS
-- ============================================================

-- Q31. MEMBER 360 VIEW
-- For each member show:
-- - Name, phone, city, occupation
-- - Monthly contribution
-- - Savings balance
-- - Total loans amount
-- - Number of loans
-- - Branch name


-- Q32. LOAN DEFAULT RISK ANALYSIS
-- Find members with:
-- - Defaulted loans
-- - Monthly loan payment > 50% of monthly contribution
-- Show member name, contribution, loan payment, risk percentage


-- Q33. BRANCH LIQUIDITY ANALYSIS
-- Show each branch with:
-- - Total savings available
-- - Total active loans outstanding
-- - Available liquidity (savings - loans)


-- Q34. MEMBER QUALITY SCORING
-- Members are scored by:
-- - Having Active savings account (10 points)
-- - Having Active loan (5 points)
-- - Savings balance > KES 200,000 (15 points)
-- Calculate total score per member


-- Q35. DORMANT MEMBER DETECTION
-- Find members with:
-- - No loans
-- - Inactive savings account
-- - Haven't made a contribution since 2019
-- These need reactivation outreach

