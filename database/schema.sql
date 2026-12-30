CREATE DATABASE IF NOT EXISTS medihome
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE medihome;

CREATE TABLE IF NOT EXISTS `user` (
  id INT NOT NULL AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS specialization (
  id INT NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL UNIQUE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id)
);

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

CREATE TABLE IF NOT EXISTS doctor (
  id INT NOT NULL AUTO_INCREMENT,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  specialization_id INT NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_doctor_specialization FOREIGN KEY (specialization_id) REFERENCES specialization (id)
);

CREATE TABLE IF NOT EXISTS admin (
  id INT NOT NULL AUTO_INCREMENT,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS appointment (
  id INT NOT NULL AUTO_INCREMENT,
  user_id INT NOT NULL,
  doctor_id INT NOT NULL,
  full_name VARCHAR(100) NOT NULL,
  gender VARCHAR(30),
  age VARCHAR(10),
  appointment_date VARCHAR(30),
  email VARCHAR(255),
  phone VARCHAR(30),
  diseases TEXT,
  address TEXT,
  status VARCHAR(30) NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (id),
  CONSTRAINT fk_appointment_user FOREIGN KEY (user_id) REFERENCES `user` (id),
  CONSTRAINT fk_appointment_doctor FOREIGN KEY (doctor_id) REFERENCES doctor (id)
);
