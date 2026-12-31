-- INSERT
WITH new_employee AS (
    SELECT
		'EMP055' AS new_id,
    	'สมศรี' AS new_name,
    	25000 AS new_salary,
		'somsri@email.com' AS new_email,
    	'DP03' AS new_dept_id
)
INSERT INTO employees(emp_id,emp_name,salary,email,dept_id)
SELECT new_id,new_name,new_salary,new_email,new_dept_id
FROM new_employee;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)