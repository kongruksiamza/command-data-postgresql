-- พนักงานที่ทำงานอยู่ในอาคารสำนักงานใหญ่
SELECT *
FROM employees
WHERE dept_id IN (
	SELECT dept_id
	FROM departments
	WHERE location='อาคารสำนักงานใหญ่'
)

-- พนักงานที่ทำงานไม่อยู่ในอาคารสำนักงานใหญ่
SELECT *
FROM employees
WHERE dept_id NOT IN (
	SELECT dept_id
	FROM departments
	WHERE location='อาคารสำนักงานใหญ่'
)

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)