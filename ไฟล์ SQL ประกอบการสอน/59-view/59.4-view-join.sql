CREATE VIEW employees_details AS
SELECT e.emp_id , e.emp_name , e.salary , d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)