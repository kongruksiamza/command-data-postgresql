SELECT e.emp_name , d.dept_name , u.email , u.passwords
FROM employees AS e
FULL OUTER JOIN departments AS d
ON e.dept_id = d.dept_id
FULL OUTER JOIN employees_accounts AS u
ON e.email = u.email;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)