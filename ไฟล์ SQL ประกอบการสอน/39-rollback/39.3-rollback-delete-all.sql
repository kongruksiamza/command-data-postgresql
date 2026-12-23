-- เริ่มต้น Transaction
BEGIN; 

-- ลบข้อมูลทั้งหมด
DELETE FROM employees;

-- ตรวจสอบข้อมูลหลังลบ
SELECT * 
FROM employees;

--ย้อนไปจุดเริ่มต้น (ดึงข้อมูลกลับมา)
ROLLBACK;

-- ตรวจสอบข้อมูลล่าสุด
SELECT * 
FROM employees;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
