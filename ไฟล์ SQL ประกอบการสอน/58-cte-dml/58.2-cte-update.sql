-- UPDATE
WITH target_employees AS(
	SELECT emp_id
	FROM employees
	WHERE dept_id='DP03'
)
UPDATE employees
SET salary = salary+2000
WHERE emp_id IN (
	SELECT emp_id
	FROM target_employees
)RETURNING emp_id,emp_name,OLD.salary,NEW.salary;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)