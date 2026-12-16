-- ตั้งค่าชื่อพนักงาน
ALTER TABLE employees
ALTER COLUMN firstname SET NOT NULL;

-- ตั้งค่านามสกุลพนักงาน
ALTER TABLE employees
ALTER COLUMN lastname SET NOT NULL;

-- ตั้งค่าแผนก
ALTER TABLE employees
ALTER COLUMN department SET NOT NULL;

-- ยกเลิก NOT NULL ในคอลัมน์แผนก
ALTER TABLE employees
ALTER COLUMN department DROP NOT NULL;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)