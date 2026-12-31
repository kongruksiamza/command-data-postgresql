-- DELETE
WITH target_employees AS(
	SELECT emp_id
	FROM employees
	WHERE dept_id='DP02'
)
DELETE FROM employees
WHERE emp_id IN (
	SELECT emp_id
	FROM target_employees
);

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)