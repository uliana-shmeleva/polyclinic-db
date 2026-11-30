-- ============================================================ --
					-- База данных поликлиники --
					-- СУБД: MySQL 8.0 --
-- ============================================================ --

CREATE DATABASE IF NOT EXISTS polyclinic
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE polyclinic;

-- ============================================================ --

CREATE TABLE med_area (
  area_num     TINYINT      NOT NULL AUTO_INCREMENT PRIMARY KEY,
  area_address VARCHAR(1000)
);

CREATE TABLE patients (
  oms_num    BIGINT       NOT NULL PRIMARY KEY,
  full_name  VARCHAR(100) NOT NULL,
  sex        CHAR(1)      DEFAULT 'м',
  birth_date DATE,
  card_num   INT,
  area_num   TINYINT,
  CONSTRAINT fk_patients_area
    FOREIGN KEY (area_num) REFERENCES med_area(area_num)
);

CREATE TABLE doctors (
  doctor_num  INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
  doctor_name VARCHAR(250) NOT NULL,
  spec        VARCHAR(100),
  cabinet_num TINYINT
);

CREATE TABLE talons (
  doctor_num   INT           NOT NULL,
  oms_num      BIGINT        NOT NULL,
  visit_time   DATETIME      NOT NULL,
  visit_amount DECIMAL(10,2),
  PRIMARY KEY (doctor_num, oms_num, visit_time),
  CONSTRAINT fk_talons_doctor
    FOREIGN KEY (doctor_num) REFERENCES doctors(doctor_num),
  CONSTRAINT fk_talons_patient
    FOREIGN KEY (oms_num)    REFERENCES patients(oms_num)
);