DROP PROCEDURE IF EXISTS sp_create_contract_from_proposal;
DELIMITER $$
CREATE PROCEDURE sp_create_contract_from_proposal(
  IN in_proposal_id INT,
  IN in_payment_type VARCHAR(10),
  IN in_agreed_amount DECIMAL(14,2)
)
BEGIN
  DECLARE new_contract_id INT;
  -- determine a safe new ID (max existing + 1)
  SELECT IFNULL(MAX(contract_id), 500) + 1 INTO new_contract_id FROM contracts;

  -- insert contract; note: proposal_id must exist and not be used by another contract (UNIQUE)
  INSERT INTO contracts (contract_id, proposal_id, start_date, end_date, payment_type, agreed_amount, user_status, created_at)
  VALUES (new_contract_id, in_proposal_id, NULL, NULL, in_payment_type, in_agreed_amount, 'active', NOW());

  -- return the new contract id
  SELECT new_contract_id AS created_contract_id;
END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS sp_bulk_assign_skill;
DELIMITER $$
CREATE PROCEDURE sp_bulk_assign_skill(
  IN in_freelancer_id INT,
  IN in_skill_id INT
)
BEGIN
  -- only insert if mapping doesn't already exist
  IF NOT EXISTS (SELECT 1 FROM freelancer_skills WHERE freelancer_id = in_freelancer_id AND skill_id = in_skill_id) THEN
    INSERT INTO freelancer_skills (freelancer_id, skill_id) VALUES (in_freelancer_id, in_skill_id);
  END IF;
  SELECT 'OK' AS status;
END$$
DELIMITER ;