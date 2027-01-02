CREATE OR REPLACE VIEW employees_details AS
SELECT emp_id,emp_name,salary , dept_id
FROM employees;

DROP VIEW employees_details;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)