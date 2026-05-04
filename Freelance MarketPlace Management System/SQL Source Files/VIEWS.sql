-- 1) View: freelancers with their profiles and comma-separated skill list
DROP VIEW IF EXISTS view_freelancers_with_skills;
CREATE VIEW view_freelancers_with_skills AS
SELECT u.user_id AS freelancer_id,
       u.full_name,
       fp.hourly_rate,
       fp.experience_years,
       fp.bio,
       IFNULL(GROUP_CONCAT(s.skill_name ORDER BY s.skill_name SEPARATOR ', '), '') AS skills
FROM users u
JOIN freelancer_profiles fp ON u.user_id = fp.freelancer_id
LEFT JOIN freelancer_skills fs ON fs.freelancer_id = u.user_id
LEFT JOIN skills s ON s.skill_id = fs.skill_id
WHERE u.role = 'freelancer'
GROUP BY u.user_id, u.full_name, fp.hourly_rate, fp.experience_years, fp.bio;

-- 2) View: client projects with number of proposals and highest bid
DROP VIEW IF EXISTS view_client_projects_summary;
CREATE VIEW view_client_projects_summary AS
SELECT p.project_id,
       p.title,
       p.client_id,
       u.full_name AS client_name,
       p.status,
       COUNT(pr.proposal_id) AS proposals_count,
       IFNULL(MAX(pr.bid_amount), 0) AS highest_bid
FROM projects p
LEFT JOIN proposals pr ON pr.project_id = p.project_id
LEFT JOIN users u ON u.user_id = p.client_id
GROUP BY p.project_id, p.title, p.client_id, u.full_name, p.status;

-- 3) View: active contracts with related project + freelancer + client info
DROP VIEW IF EXISTS view_active_contracts;
CREATE VIEW view_active_contracts AS
SELECT c.contract_id,
       c.proposal_id,
       pr.project_id,
       pr.freelancer_id,
       uf.full_name AS freelancer_name,
       p.client_id,
       uc.full_name AS client_name,
       c.payment_type,
       c.agreed_amount,
       c.user_status,
       c.created_at
FROM contracts c
JOIN proposals pr ON pr.proposal_id = c.proposal_id
JOIN projects p ON p.project_id = pr.project_id
JOIN users uf ON uf.user_id = pr.freelancer_id
JOIN users uc ON uc.user_id = p.client_id
WHERE c.user_status <> 'cancelled';

-- 4) View: payment summary per project (sum paid / pending)
DROP VIEW IF EXISTS view_project_payment_summary;
CREATE VIEW view_project_payment_summary AS
SELECT pr.project_id,
       p.title,
       SUM(CASE WHEN pay.status = 'completed' THEN pay.amount ELSE 0 END) AS total_paid,
       SUM(CASE WHEN pay.status <> 'completed' THEN pay.amount ELSE 0 END) AS total_pending
FROM payments pay
JOIN contracts c ON c.contract_id = pay.contract_id
JOIN proposals pr ON pr.proposal_id = c.proposal_id
JOIN projects p ON p.project_id = pr.project_id
GROUP BY pr.project_id, p.title;

-- 5) View: freelancer ratings (average and count)
DROP VIEW IF EXISTS view_freelancer_ratings;
CREATE VIEW view_freelancer_ratings AS
SELECT u.user_id AS freelancer_id,
       u.full_name,
       COUNT(r.review_id) AS reviews_count,
       ROUND(AVG(r.rating),2) AS avg_rating
FROM users u
LEFT JOIN reviews r ON (r.reviewee_id = u.user_id)
WHERE u.role = 'freelancer'
GROUP BY u.user_id, u.full_name;