CREATE VIEW dp05_employees_details AS
SELECT emp_id , emp_name , salary
FROM employees
WHERE dept_id='DP05';

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)