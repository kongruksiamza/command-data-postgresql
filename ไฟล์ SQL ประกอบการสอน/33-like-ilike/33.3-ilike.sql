-- อีเมลลงท้ายด้วย @gmail.com
SELECT *
FROM employees
WHERE email NOT ILIKE '%@gMAIL.com';

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
