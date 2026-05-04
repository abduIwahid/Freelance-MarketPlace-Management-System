DROP TRIGGER IF EXISTS trigger_reviews_before_insert;
DELIMITER $$
CREATE TRIGGER trigger_reviews_before_insert
BEFORE INSERT ON reviews
FOR EACH ROW
BEGIN
  -- prevent self-review
  IF NEW.reviewer_id = NEW.reviewee_id THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Reviewer and reviewee cannot be the same user.';
  END IF;

  -- enforce rating
  IF NEW.rating < 1 OR NEW.rating > 5 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rating must be between 1 and 5.';
  END IF;
END$$
DELIMITER ;

DROP TRIGGER IF EXISTS trigger_payments_after_insert;
DELIMITER $$
CREATE TRIGGER trigger_payments_after_insert
AFTER INSERT ON payments
FOR EACH ROW
BEGIN
  -- If payment is 'completed' and milestone_id is set, mark milestone status = 'paid' when amount >= milestone.amount
  IF NEW.status = 'completed' AND NEW.milestone_id IS NOT NULL THEN
    UPDATE milestones m
      SET m.status = 'paid'
      WHERE m.milestone_id = NEW.milestone_id
        AND NEW.amount >= m.amount;
  END IF;
END$$
DELIMITER ;
SHOW TRIGGERS;