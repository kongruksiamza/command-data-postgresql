WITH all_dept_employees AS (
	SELECT e.emp_name, e.salary , d.dept_name
	FROM employees AS e
	INNER JOIN departments AS d 
	ON e.dept_id = d.dept_id
),dept_accounting AS(
	SELECT *
	FROM all_dept_employees
	WHERE dept_name='ฝ่ายบัญชี'
),high_salary AS(
	SELECT *
	FROM dept_accounting
	WHERE salary>30000
)
-- คำสั่งหลัก
SELECT *
FROM dept_accounting;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)