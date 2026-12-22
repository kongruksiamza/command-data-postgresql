# 🔄 TCL (Transaction Control Language)
## ▶️ COMMIT
```
-- เริ่มต้น Transaction
BEGIN; 

-- ดำเนินการแก้ไขข้อมูล
UPDATE employees
SET salary = salary+10000
WHERE id = 1;

-- ตรวจสอบข้อมูล
SELECT * 
FROM employees 
WHERE id=1;

-- ยืนยันการเปลี่ยนแปลง
COMMIT; 

-- ตรวจสอบอีกรอบ
SELECT * 
FROM employees 
WHERE id=1;
```

## ↩️ ROLLBACK 

### พื้นฐานการใช้งาน
```
-- เริ่มต้น Transaction
BEGIN; 

-- ดำเนินการแก้ไขข้อมูล
UPDATE employees
SET firstname='ลูฟี่',lastname='หมวกฟาง'
WHERE id = 1;

-- ตรวจสอบข้อมูลหลังอัปเดต
SELECT * 
FROM employees 
WHERE id=1;
```
```
--ย้อนไปจุดเริ่มต้น
ROLLBACK;

-- ตรวจสอบข้อมูลล่าสุด
SELECT * 
FROM employees 
WHERE id=1;
```
### ยกเลิกอัปเดตข้อมูลทั้งหมด (UPDATE)
```
-- เริ่มต้น Transaction
BEGIN; 

-- ดำเนินการแก้ไขข้อมูล
UPDATE employees
SET firstname='Test',lastname='Test';

-- ตรวจสอบข้อมูลหลังอัปเดต
SELECT * 
FROM employees;

--ย้อนไปจุดเริ่มต้น (ดึงข้อมูลกลับมา)
ROLLBACK;

-- ตรวจสอบข้อมูลล่าสุด
SELECT * 
FROM employees;
```

### ยกเลิกลบข้อมูลทั้งหมด (DELETE)
```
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
```

## 📍 SAVEPOINT

### สร้างจุดย้อนกลับ
```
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
```
## ⏪ROLLBACK TO SAVEPOINT
```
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
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
