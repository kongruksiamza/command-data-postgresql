-- มากกว่าทุกค่า (22,000 , 38,000)
SELECT *
FROM employees
WHERE salary > ALL (
	SELECT salary
	FROM employees
	WHERE dept_id='DP05'
)

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)