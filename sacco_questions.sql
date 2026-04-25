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


-- Q12. Show members with their branch name and savings balance
-- Join members, branches and savings_accounts


-- Q13. Show all active loans with member names and monthly payments
-- Join loans and members


-- Q14. Show members who have BOTH a savings account AND a loan
-- Use INNER JOIN - these are qualified borrowers


-- Q15. Show ALL members including those with NO loans
-- Use LEFT JOIN - find members who haven't borrowed


-- ============================================================
-- SECTION 4: FILTERING & SORTING
-- ============================================================

-- Q16. Show defaulted loans with member names and amounts
-- Sort by loan amount highest to lowest


-- Q17. Show members from Nairobi or Mombasa with their savings balance
-- Use IN and ORDER BY balance descending


-- Q18. Show the top 3 members by savings balance


-- Q19. Show members whose phone starts with '077'
-- Use LIKE


-- Q20. Show inactive savings accounts with member names
-- Filter by status = 'Inactive'


-- ============================================================
-- SECTION 5: GROUP BY & HAVING
-- ============================================================

-- Q21. Show total savings balance per branch
-- Only show branches with total balance above KES 2,000,000


-- Q22. Show number of loans per loan type
-- Only show loan types with 2 or more loans


-- Q23. Show total monthly contribution per occupation
-- Sort by total contribution highest to lowest


-- Q24. Show members with total loan amount above KES 1,000,000
-- Group by member, show name and total borrowed


-- Q25. Show branches with average member savings above KES 500,000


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

