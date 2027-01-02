-- EXPLAIN ANALYZE
SELECT e.emp_name , d.dept_name
FROM employees AS e
INNER JOIN departments AS d
ON e.dept_id = d.dept_id
WHERE d.dept_name='ฝ่ายการตลาด';

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)