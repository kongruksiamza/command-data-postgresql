-- เริ่มต้น Transaction
BEGIN; 

-- แก้ไขข้อมูลทั้งหมด
UPDATE employees
SET firstname='Test',lastname='Test';

-- ตรวจสอบข้อมูลหลังอัปเดต
SELECT * 
FROM employees;

--ย้อนไปจุดเริ่มต้น (ดึงข้อมูลกลับมา)
ROLLBACK;

-- ตรวจสอบข้อมูลล่าสุด
SELECT * 
FROM employees
ORDER BY id;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
