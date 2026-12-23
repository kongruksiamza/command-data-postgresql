-- เริ่ม Transaction
BEGIN;

-- เพิ่มเงินเดือนให้พนักงานรหัส 1
UPDATE employees
SET salary = salary+10000
WHERE id = 1;

-- ตรวจสอบข้อมูลก่อนยืนยัน
SELECT * 
FROM employees 
WHERE id=1;

-- ยืนยันการเปลี่ยนแปลง
COMMIT;

-- ตรวจสอบข้อมูลหลังยืนยัน
SELECT * 
FROM employees 
WHERE id=1;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
