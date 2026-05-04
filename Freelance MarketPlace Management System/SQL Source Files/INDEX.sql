-- Indexes on foreign keys and commonly filtered columns
CREATE INDEX idx_user_role ON users(role);
CREATE INDEX idx_fp_freelancer_id ON freelancer_profiles(freelancer_id);
CREATE INDEX idx_fs_skill_id ON freelancer_skills(skill_id);
CREATE INDEX idx_fs_freelancer_id ON freelancer_skills(freelancer_id);

CREATE INDEX idx_projects_client ON projects(client_id);
CREATE INDEX idx_proposals_project ON proposals(project_id);
CREATE INDEX idx_proposals_freelancer ON proposals(freelancer_id);

CREATE INDEX idx_contracts_proposal ON contracts(proposal_id);
CREATE INDEX idx_milestones_contract ON milestones(contract_id);

CREATE INDEX idx_payments_contract ON payments(contract_id);
CREATE INDEX idx_payments_milestone ON payments(milestone_id);

CREATE INDEX idx_messages_sender ON messages(sender_id);
CREATE INDEX idx_messages_receiver ON messages(receiver_id);
CREATE INDEX idx_messages_project ON messages(project_id);

CREATE INDEX idx_reviews_reviewer ON reviews(reviewer_id);
CREATE INDEX idx_reviews_reviewee ON reviews(reviewee_id);
CREATE INDEX idx_reviews_contract ON reviews(contract_id);
