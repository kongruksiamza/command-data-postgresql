SELECT e.emp_id , e.emp_name , a.user_id, a.email , a.passwords
FROM employees AS e
LEFT OUTER JOIN employees_accounts AS a
ON e.email = a.email
ORDER BY e.emp_id;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)