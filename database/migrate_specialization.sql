-- Run once against an existing MediHome database before deploying the updated app.
USE medihome;

CREATE TABLE specialization (
  id INT NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL UNIQUE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id)
);

-- Preserve current doctor values so existing profiles keep their specialization.
INSERT IGNORE INTO specialization (name)
SELECT DISTINCT COALESCE(NULLIF(TRIM(specialist), ''), 'General Medicine')
FROM doctor;

ALTER TABLE doctor ADD COLUMN specialization_id INT NULL;

UPDATE doctor d
JOIN specialization s
  ON s.name = COALESCE(NULLIF(TRIM(d.specialist), ''), 'General Medicine')
SET d.specialization_id = s.id;

ALTER TABLE doctor
  MODIFY COLUMN specialization_id INT NOT NULL;

-- TiDB does not allow the same column to be changed twice in one ALTER TABLE.
ALTER TABLE doctor
  ADD CONSTRAINT fk_doctor_specialization
    FOREIGN KEY (specialization_id) REFERENCES specialization (id);

ALTER TABLE doctor DROP COLUMN specialist;

INSERT IGNORE INTO specialization (name) VALUES
  ('Cardiology'),
  ('Dermatology'),
  ('General Medicine'),
  ('Neurology'),
  ('Obstetrics and Gynecology'),
  ('Ophthalmology'),
  ('Orthopedics'),
  ('Pediatrics'),
  ('Psychiatry'),
  ('Urology');
