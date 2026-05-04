-- DROP in safe order
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS messages;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS milestones;
DROP TABLE IF EXISTS contracts;
DROP TABLE IF EXISTS proposals;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS freelancer_skills;
DROP TABLE IF EXISTS freelancer_profiles;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS skills;
DROP TABLE IF EXISTS users;

-- 1) USERS (IDs 101..120)
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    user_password VARCHAR(255) NOT NULL,
    role ENUM('client','freelancer','admin') NOT NULL,
    phone VARCHAR(30),
    country VARCHAR(80),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (user_id, full_name, email, user_password, role, phone, country) VALUES
(101,'Talha Ahmad','talha@example.com','talha@123','client','+923001111001','Pakistan'),
(102,'Aisha Khan','aisha@example.com','aisha@123','client','+923001111002','Pakistan'),
(103,'Bilal Raza','bilal@example.com','bilal@123','client','+923001111003','Pakistan'),
(104,'Farah Noor','farah@example.com','farah@123','client','+923001111004','Pakistan'),
(105,'Hamza Ali','hamza@example.com','hamza@123','client','+923001111005','Pakistan'),
(106,'Nadia Iqbal','nadia@example.com','nadia@123','client','+923001111006','Pakistan'),
(107,'Omer Shah','omer@example.com','omer@123','client','+923001111007','Pakistan'),
(108,'Sana Mir','sana@example.com','sana@123','client','+923001111008','Pakistan'),
(109,'Yasir Khan','yasir@example.com','yasir@123','client','+923001111009','Pakistan'),
(110,'Zainab Qureshi','zainab@example.com','zainab@123','client','+923001111010','Pakistan'),
(111,'Abdul Wahid','wahid@example.com','wahid@123','freelancer','+923078141252','Pakistan'),
(112,'Muhammad Saeed','saeed@example.com','saeed@123','freelancer','+923037131832','Pakistan'),
(113,'Adan Kaleem','adan.kaleem@example.com','adan@123','freelancer','+923334127854','Pakistan'),
(114,'Adeel Khan','adeel@example.com','adeel@123','freelancer','+923001111011','Pakistan'),
(115,'Bushra Ali','bushra@example.com','bushra@123','freelancer','+923001111012','Pakistan'),
(116,'Daniyal Badshah','daniyal@example.com','daniyal@123','admin',NULL,'Pakistan'),
(117,'Admin Two','admin2@example.com','admin2@123','admin',NULL,'Pakistan'),
(118,'FreelancerX','fx@example.com','fx@123','freelancer',NULL,'Pakistan'),
(119,'FreelancerY','fy@example.com','fy@123','freelancer',NULL,'Pakistan'),
(120,'FreelancerZ','fz@example.com','fz@123','freelancer',NULL,'Pakistan');

-- 2) SKILLS (IDs 201..210)
CREATE TABLE skills (
    skill_id INT PRIMARY KEY,
    skill_name VARCHAR(120) NOT NULL UNIQUE
);

INSERT INTO skills (skill_id, skill_name) VALUES
(201,'React'),
(202,'Vue'),
(203,'Node.js'),
(204,'PHP'),
(205,'MySQL'),
(206,'UI/UX'),
(207,'Django'),
(208,'Flutter'),
(209,'AWS'),
(210,'Docker');

-- 3) CLIENT_PROFILES (clients 101..110)
CREATE TABLE client_profiles (
    client_id INT PRIMARY KEY,
    company_name VARCHAR(150),
    company_url VARCHAR(255),
    FOREIGN KEY (client_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO client_profiles (client_id, company_name, company_url) VALUES
(101,'Talha Review Co','https://talhareview.example.com'),
(102,'Aisha Designs','https://aisha.example.com'),
(103,'Bilal Logistics','https://bilal.example.com'),
(104,'Farah Media','https://farahmedia.example.com'),
(105,'Hamza Tech','https://hamzatech.example.com'),
(106,'Nadia Foods','https://nadiafoods.example.com'),
(107,'Omer Consulting','https://omerconsult.example.com'),
(108,'Sana Studio','https://sanastudio.example.com'),
(109,'Yasir Ventures','https://yasirv.example.com'),
(110,'Zainab LLC','https://zainabllc.example.com');

-- 4) FREELANCER_PROFILES (freelancers 111..120)
CREATE TABLE freelancer_profiles (
    freelancer_id INT PRIMARY KEY,
    hourly_rate DECIMAL(10,2),
    experience_years INT,
    bio TEXT,
    FOREIGN KEY (freelancer_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO freelancer_profiles (freelancer_id, hourly_rate, experience_years, bio) VALUES
(111,20.00,4,'Frontend developer — React, Vue.'),
(112,25.00,6,'Backend developer — Node.js, PHP.'),
(113,22.00,3,'Mobile dev — Flutter, Android.'),
(114,30.00,7,'Fullstack — Django + React.'),
(115,18.00,2,'Junior frontend — HTML/CSS, JS.'),
(116,35.00,9,'Senior architect, system design.'),
(117,28.00,5,'Cloud engineer — AWS, Docker.'),
(118,24.00,4,'API & Database specialist.'),
(119,26.00,5,'Mobile & backend integration.'),
(120,21.00,3,'UI/UX specialist and prototyping.');

-- 5) FREELANCER_SKILLS (map freelancers → skills)
CREATE TABLE freelancer_skills (
    freelancer_id INT NOT NULL,
    skill_id INT NOT NULL,
    PRIMARY KEY (freelancer_id, skill_id),
    FOREIGN KEY (freelancer_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id) ON DELETE CASCADE
);

INSERT INTO freelancer_skills (freelancer_id, skill_id) VALUES
(111,201),
(111,202),
(112,203),
(112,204),
(113,208),
(114,201),
(114,206),
(115,205),
(116,209),
(117,210);

-- 6) PROJECTS (IDs 301..310) — clients 101..110
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    client_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    budget_min DECIMAL(12,2),
    budget_max DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (client_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO projects (project_id, client_id, title, description, budget_min, budget_max, status) VALUES
(301,101,'Company Website','Build Company Website with CSS & HTML',400.00,1800.00,'open'),
(302,102,'E-commerce Site','Full e-commerce platform with payments',1500.00,5000.00,'closed'),
(303,103,'Mobile App','Create native mobile app',800.00,2500.00,'open'),
(304,104,'API Backend','REST API for mobile app',600.00,2000.00,'pending'),
(305,105,'Landing Page','Marketing landing page',100.00,500.00,'open'),
(306,106,'UI Revamp','Redesign existing dashboard',300.00,1200.00,'submitted'),
(307,107,'Automation','Automation scripts and cron jobs',200.00,900.00,'open'),
(308,108,'Branding','Logo and brand identity',150.00,800.00,'closed'),
(309,109,'Database Optimization','MySQL tuning and indexing',400.00,1500.00,'open'),
(310,110,'Admin Panel','Build admin panel for site',500.00,2200.00,'pending');

-- 7) PROPOSALS (IDs 401..410) — reference projects 301..310 and freelancers 111..120
CREATE TABLE proposals (
    proposal_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    freelancer_id INT NOT NULL,
    cover_letter TEXT,
    bid_amount DECIMAL(12,2),
    estimated_hours INT,
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (freelancer_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO proposals (proposal_id, project_id, freelancer_id, cover_letter, bid_amount, estimated_hours, status) VALUES
(401,301,111,'I can deliver the site in 2 weeks',800.00,80,'pending'),
(402,301,112,'Experienced team; will deliver in 10 days.',900.00,60,'pending'),
(403,302,113,'I will build the mobile app with auth',2000.00,200,'pending'),
(404,303,114,'Fullstack delivery including backend',2500.00,250,'pending'),
(405,304,115,'API with tests and docs',1200.00,120,'pending'),
(406,305,116,'Fast landing page, responsive',350.00,30,'pending'),
(407,306,117,'UI/UX revamp, prototypes',700.00,60,'pending'),
(408,307,118,'Automation via Python',450.00,40,'pending'),
(409,308,119,'Branding and visuals',600.00,50,'pending'),
(410,309,120,'DB optimization and queries',900.00,80,'pending');

-- 8) CONTRACTS (IDs 501..510) — referencing proposals 401..410
CREATE TABLE contracts (
    contract_id INT PRIMARY KEY,
    proposal_id INT NOT NULL UNIQUE,
    start_date DATE,
    end_date DATE,
    payment_type ENUM('fixed','hourly') NOT NULL,
    agreed_amount DECIMAL(14,2),
    user_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (proposal_id) REFERENCES proposals(proposal_id) ON DELETE CASCADE
);

INSERT INTO contracts (contract_id, proposal_id, start_date, end_date, payment_type, agreed_amount, user_status) VALUES
(501,401,'2024-12-21',NULL,'fixed',800.00,'active'),
(502,402,'2023-09-23','2025-11-03','hourly',900.00,'cancelled'),
(503,403,NULL,'2025-06-19','fixed',2000.00,'active'),
(504,404,'2022-12-14',NULL,'hourly',2500.00,'cancelled'),
(505,405,'2023-10-12','2024-11-25','hourly',1200.00,'active'),
(506,406,NULL,NULL,'fixed',350.00,'cancelled'),
(507,407,'2025-01-16',NULL,'hourly',700.00,'active'),
(508,408,NULL,'2021-03-17','fixed',450.00,'active'),
(509,409,'2024-06-13',NULL,'fixed',600.00,'cancelled'),
(510,410,NULL,NULL,'hourly',900.00,'active');

-- 9) MILESTONES (IDs 601..610) — referencing contracts 501..510
CREATE TABLE milestones (
    milestone_id INT PRIMARY KEY,
    contract_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    amount DECIMAL(12,2) NOT NULL,
    due_date DATE,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (contract_id) REFERENCES contracts(contract_id) ON DELETE CASCADE
);

INSERT INTO milestones (milestone_id, contract_id, title, description, amount, due_date, status) VALUES
(601,501,'Design & Mockups','Deliver UI mockups',200.00,'2025-12-26','pending'),
(602,502,'Frontend Implementation','Implement pages',400.00,'2026-01-19','pending'),
(603,503,'API Endpoints','Core API endpoints',800.00,'2026-02-15','pending'),
(604,504,'Mobile Screens','Complete mobile screens',900.00,'2026-03-01','pending'),
(605,505,'Payments Integration','Integrate payment gateway',400.00,'2026-01-05','pending'),
(606,506,'Landing Delivery','Landing page done',150.00,'2025-12-30','pending'),
(607,507,'Prototype','Interactive prototype',250.00,'2026-02-01','pending'),
(608,508,'Automation Script','Deliver automation',200.00,'2026-01-10','pending'),
(609,509,'Brand Guidelines','Branding docs',300.00,'2026-02-20','pending'),
(610,510,'DB Indexing','Optimize and index DB',450.00,'2026-03-10','pending');

-- 10) PAYMENTS (IDs 701..710) — referencing contracts and milestones
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    contract_id INT NOT NULL,
    milestone_id INT,
    amount DECIMAL(14,2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    method VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    transaction_reference VARCHAR(200),
    FOREIGN KEY (contract_id) REFERENCES contracts(contract_id) ON DELETE CASCADE,
    FOREIGN KEY (milestone_id) REFERENCES milestones(milestone_id) ON DELETE SET NULL
);

INSERT INTO payments (payment_id, contract_id, milestone_id, amount, method, status, transaction_reference) VALUES
(701,501,601,200.00,'JAZZ CASH','completed','TXN-100001'),
(702,502,602,400.00,'BANK TRANSFER','pending','TXN-100002'),
(703,503,603,800.00,'CARD','pending','TXN-100003'),
(704,504,604,900.00,'BANK TRANSFER','pending','TXN-100004'),
(705,505,605,400.00,'JAZZ CASH','completed','TXN-100005'),
(706,506,606,150.00,'CARD','completed','TXN-100006'),
(707,507,607,250.00,'BANK TRANSFER','pending','TXN-100007'),
(708,508,608,200.00,'JAZZ CASH','pending','TXN-100008'),
(709,509,609,300.00,'CARD','completed','TXN-100009'),
(710,510,610,450.00,'BANK TRANSFER','pending','TXN-100010');

-- 11) MESSAGES (IDs 801..810)
CREATE TABLE messages (
    message_id INT PRIMARY KEY,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    project_id INT,
    message TEXT NOT NULL,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (receiver_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE SET NULL
);

INSERT INTO messages (message_id, sender_id, receiver_id, project_id, message) VALUES
(801,101,111,301,'Hi Wahid, can you start next Monday?'),
(802,111,101,301,'Yes, I will start and share mockups within 5 days.'),
(803,102,112,302,'Can you handle payments integration?'),
(804,112,102,302,'Yes, will provide secure integration.'),
(805,103,113,303,'Do you support iOS and Android?'),
(806,113,103,303,'Yes, both platforms.'),
(807,104,114,304,'Need API docs with tests.'),
(808,114,104,304,'I will include tests and docs.'),
(809,105,115,305,'Can you deliver a responsive landing page?'),
(810,115,105,305,'Yes, mobile-first and accessible.');

-- 12) REVIEWS (IDs 901..910)
CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    contract_id INT NOT NULL,
    reviewer_id INT NOT NULL,
    reviewee_id INT NOT NULL,
    rating INT NOT NULL,
    comment VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (contract_id) REFERENCES contracts(contract_id) ON DELETE CASCADE,
    FOREIGN KEY (reviewer_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (reviewee_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CHECK (rating BETWEEN 1 AND 5)
);

INSERT INTO reviews (review_id, contract_id, reviewer_id, reviewee_id, rating, comment) VALUES
(901,502,102,112,5,'Excellent work, timely.'),
(902,503,103,113,5,'Great communication.'),
(903,504,104,114,4,'Solid delivery.'),
(904,505,105,115,5,'Very professional.'),
(905,506,106,116,4,'Good job.'),
(906,507,107,117,5,'Expert help.'),
(907,508,108,118,4,'Nice UX work.'),
(908,509,109,119,5,'Reliable automation.'),
(909,510,110,120,4,'Branding looks great.'),
(910,501,101,111,5,'DB improved a lot.');

