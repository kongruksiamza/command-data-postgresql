-- พนักงานทุกคนยกเว้นฝ่ายไอที
SELECT *
FROM employees
WHERE NOT department='ฝ่ายไอที'
ORDER BY department DESC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)