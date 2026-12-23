-- เริ่ม Transaction
BEGIN;

-- ดำเนินการแก้ไขข้อมูล
UPDATE employees
SET firstname='ลูฟี่',lastname='หมวกฟาง'
WHERE id = 1;

-- ตรวจสอบข้อมูลหลังอัปเดต
SELECT * 
FROM employees 
WHERE id=1;

-- ยกเลิกการเปลี่ยนแปลง
ROLLBACK;

-- ตรวจสอบข้อมูลล่าสุด
SELECT * 
FROM employees 
WHERE id=1;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
