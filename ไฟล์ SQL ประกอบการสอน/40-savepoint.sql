-- เริ่มต้น Transaction
BEGIN;

-- เปลี่ยนเงินเดือนพนักงานรหัส 1 ใหม่เป็นหนึ่งแสนบาท
UPDATE employees
SET salary = 100000
WHERE id = 1;

-- ตรวจสอบข้อมูลเงินเดือน
SELECT * 
FROM employees 
WHERE id=1;

-- สร้างจุดย้อนกลับ
SAVEPOINT salary_updated;

-- ย้ายแผนก
UPDATE employees
SET department = 'ฝ่ายบุคคล'
WHERE id = 1;

-- ตรวจสอบข้อมูลแผนก
SELECT * 
FROM employees 
WHERE id=1;

-- ยกเลิกการย้ายแผนกและวิ่งกลับไปที่จุดย้อนกลับ
ROLLBACK TO SAVEPOINT salary_updated;

-- ยืนยันการเปลี่ยนแปลง
COMMIT; 

-- ตรวจสอบข้อมูลล่าสุด
SELECT * 
FROM employees 
WHERE id=1;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
