-- ============================================================ --
					-- Примеры SQL-запросов: 
					-- SELECT,
					-- фильтрация,
					-- сортировка,
					-- агрегация,
					-- группировка.
-- ============================================================ --

-- ------------------------------------------------------------ --
					-- 1. Базовые выборки --
-- ------------------------------------------------------------ --
SELECT * FROM doctors;
SELECT doctor_num, doctor_name FROM doctors;
SELECT DISTINCT visit_time FROM talons;

-- ------------------------------------------------------------ --
					-- 2. Фильтрация (WHERE) --
-- ------------------------------------------------------------ --
-- Пациенты, родившиеся после 1980 года
SELECT * FROM patients WHERE birth_date > '1980-01-01';

-- Врачи с кабинетом в диапазоне 10–20
SELECT * FROM doctors WHERE cabinet_num BETWEEN 10 AND 20;

-- Врачи нужных специальностей
SELECT doctor_name FROM doctors
WHERE spec IN ('терапевт', 'кардиолог', 'окулист');

-- Врачи, чья фамилия начинается на А, В или М
SELECT * FROM doctors
WHERE doctor_name LIKE 'А%' OR doctor_name LIKE 'В%' OR doctor_name LIKE 'М%';

-- Возраст пациента
SELECT full_name, oms_num,
       YEAR(CURDATE()) - YEAR(birth_date) AS age
FROM patients;

-- Замена NULL на текстовое значение
SELECT doctor_num, doctor_name,
       IF(spec IS NULL, 'Не заполнена', spec) AS spec
FROM doctors;

-- ------------------------------------------------------------ --
	-- 3. Сортировка и ограничение (ORDER BY, LIMIT) --
-- ------------------------------------------------------------ --
SELECT * FROM patients ORDER BY sex ASC;
SELECT spec FROM doctors ORDER BY spec;
SELECT * FROM patients ORDER BY area_num ASC, birth_date DESC;
SELECT * FROM doctors LIMIT 2;
SELECT * FROM patients ORDER BY birth_date DESC LIMIT 3;

-- ------------------------------------------------------------ --
					-- 4. Агрегатные функции --
-- ------------------------------------------------------------ -- 
SELECT AVG(visit_amount) AS avg_amount FROM talons;
SELECT MAX(cabinet_num)  AS max_cabinet FROM doctors;

-- ------------------------------------------------------------ --
			-- 5. Группировка (GROUP BY, HAVING) --
-- ------------------------------------------------------------
-- Сумма оплат по каждому врачу
SELECT doctor_num, SUM(visit_amount) AS sum_amount
FROM talons
GROUP BY doctor_num;

-- Количество врачей по специальностям
SELECT spec, COUNT(*) AS count_docs
FROM doctors
GROUP BY spec;

-- Количество пациентов по полу
SELECT sex, COUNT(oms_num) AS count_pacient
FROM patients
GROUP BY sex;

-- Количество пациентов по полу, родившихся после 1970 года
SELECT sex, COUNT(oms_num)
FROM patients
WHERE YEAR(birth_date) >= 1970
GROUP BY sex;

-- Врачи с суммой оплат больше 2000
SELECT doctor_num, SUM(visit_amount) AS sum_amount
FROM talons
GROUP BY doctor_num
HAVING SUM(visit_amount) > 2000;

-- Врачи, у которых больше одного талона
SELECT doctor_num
FROM talons
GROUP BY doctor_num
HAVING COUNT(visit_amount) > 1;

-- ------------------------------------------------------------ --
		-- 6. Примеры изменения данных (UPDATE) --
-- ------------------------------------------------------------ --
-- SET SQL_SAFE_UPDATES = 0;   -- для MySQL Workbench
-- UPDATE doctors SET spec = 'невролог' WHERE doctor_num = 2;
-- UPDATE doctors SET cabinet_num = 14 WHERE doctor_num = 3;
-- UPDATE med_area SET area_address = CONCAT('г. Москва, ', area_address);
-- UPDATE talons SET visit_amount = 1500;
-- UPDATE talons SET visit_amount = visit_amount * 0.9 WHERE doctor_num = 3;
-- SET SQL_SAFE_UPDATES = 1;