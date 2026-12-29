-- อย่างน้อยหนึ่งค่า
SELECT *
FROM employees
WHERE salary > SOME (
	SELECT salary
	FROM employees
	WHERE dept_id='DP05'
)

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)