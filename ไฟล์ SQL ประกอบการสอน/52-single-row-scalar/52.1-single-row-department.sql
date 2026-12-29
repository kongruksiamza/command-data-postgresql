-- ค้นหาพนักงานในแผนกฝ่ายไอที
SELECT *
FROM employees
WHERE dept_id=(
	SELECT dept_id
	FROM departments
	WHERE dept_name='ฝ่ายไอที'
);

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)