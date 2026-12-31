WITH dept_employees AS (
	SELECT *
	FROM employees
	WHERE dept_id='DP05'
),high_salary AS(
	SELECT *
	FROM dept_employees
	WHERE salary>30000
)
-- คำสั่งหลัก
SELECT *
FROM high_salary;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)