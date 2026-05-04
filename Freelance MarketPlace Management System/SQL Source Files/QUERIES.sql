-- 1. List all freelancers
SELECT U.user_id, U.email
FROM USERS U
JOIN FREELANCER_PROFILES F ON U.user_id = F.freelancer_id;

-- 2. List all projects with budget above 10000
SELECT project_id, title, budget_min
FROM PROJECTS
WHERE budget_min > 1500;


/* ==========================
   LAB 02 – BASIC SELECT
   ========================== */

-- 1. Select all users
SELECT * FROM USERS;

-- 2. Select project title + description
SELECT title, description FROM PROJECTS;


/* ==========================
   LAB 03 – WHERE + ORDER BY
   ========================== */

-- 1. Freelancers with hourly rate > 50
SELECT freelancer_id, hourly_rate
FROM FREELANCER_PROFILES
ORDER BY budget DESC;


/* ==========================
   LAB 04 – FUNCTIONS
   ========================== */

-- 1. Count freelancers
SELECT COUNT(*) AS total_freelancers
FROM FREELANCER_PROFILES;

-- 2. Maximum project budget
SELECT MAX(budget) AS max_budget
FROM projects;


/* ==============================
   LAB 05 – GROUP BY + AGGREGATE
   ============================== */

-- 1. Number of projects posted by each client
SELECT client_id, COUNT(*) AS project_count
FROM PROJECTS
GROUP BY client_id;

-- 2. Count proposals per project
SELECT project_id, COUNT(*) AS proposal_count
FROM PROPOSALS
GROUP BY project_id;


/* ==========================
   LAB 06 – JOINS
   ========================== */

-- 1. Proposals with freelancer emails
SELECT P.proposal_id, U.email, P.project_id
FROM PROPOSALS P
JOIN USER U ON P.freelancer_id = U.user_id;

-- 2. Contracts with project titles
SELECT C.contract_id, P.title AS project_title
FROM CONTRACTS C
JOIN PROJECTS P ON C.project_id = P.project_id;


/* ==========================
   LAB 07 – SUBQUERIES
   ========================== */

-- 1. Freelancers who bid above avg amount
SELECT freelancer_id
FROM PROPOSALS
WHERE proposed_amount > (
    SELECT AVG(proposed_amount) FROM PROPOSALS
);

-- 2. Projects receiving more proposals than average
SELECT project_id
FROM PROPOSALS
GROUP BY project_id
HAVING COUNT(*) > (
    SELECT AVG(cnt)
    FROM (SELECT COUNT(*) AS cnt FROM PROPOSALS GROUP BY project_id) X
);


/* ==========================
   LAB 08 – SET OPERATORS
   ========================== */

-- 1. Users who appear in BOTH client and freelancer profiles
SELECT user_id FROM CLIENT_PROFILE
INTERSECT;
SELECT freelancer_id FROM FREELANCER_PROFILE;


/* ==========================
   LAB 09 – DML (INSERT/UPDATE/DELETE)
   ========================== */

-- 1. Insert a new project
INSERT INTO PROJECT (client_id, title, description, budget, status)
VALUES (1, 'Website Redesign', 'Full UI/UX redesign', 2000, 'OPEN');

-- 2. Update a proposal amount
UPDATE PROPOSALS
SET proposed_amount = 1500
WHERE proposal_id = 3;


/* ==========================
   LAB 10 – DDL
   ========================== */

-- 1. Create a backup table for USERS
CREATE TABLE USER_BACKUP AS
SELECT * FROM USERS;

-- 2. Add a column to PROJECT table
ALTER TABLE PROJECTS
ADD COLUMN deadline DATE;


/* ==========================
   LAB 11 – VIEWS + INDEXES
   ========================== */

-- 1. View of all active projects
CREATE VIEW active_projects AS
SELECT project_id, title, budget
FROM PROJECTS
WHERE status = 'OPEN';

-- 2. Create index on proposals(project_id)
CREATE INDEX idx_project_proposals
ON PROPOSALS(project_id);
