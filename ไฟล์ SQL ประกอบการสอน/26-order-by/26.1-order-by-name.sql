-- เรียงชื่อพนักงานในแผนกฝ่ายไอที
SELECT *
FROM employees
WHERE department='ฝ่ายไอที'
ORDER BY firstname DESC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)