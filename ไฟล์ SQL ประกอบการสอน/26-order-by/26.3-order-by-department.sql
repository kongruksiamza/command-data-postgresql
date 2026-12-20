-- เรียงตามชื่อแผนกก่อน (ASC) จากนั้นเรียงตามเงินเดือน (DESC)
SELECT firstname , department , salary
FROM employees
ORDER BY department ASC , salary DESC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)