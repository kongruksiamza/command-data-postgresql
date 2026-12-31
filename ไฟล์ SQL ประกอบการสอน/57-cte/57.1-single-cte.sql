WITH dept_employees AS (
	SELECT *
	FROM employees
	WHERE dept_id='DP05'
)
SELECT *
FROM dept_employees;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
