SELECT *
FROM employees
WHERE dept_id='DP05';

SELECT *
FROM employees
WHERE dept_id='DP05' AND salary>30000;

SELECT *
FROM employees
WHERE dept_id='DP05'
ORDER BY salary DESC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)