SELECT e.emp_name , d.dept_name
FROM employees as e
RIGHT JOIN departments as d
ON e.dept_id = d.dept_id;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)