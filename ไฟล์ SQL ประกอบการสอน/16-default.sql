-- ตั้งค่าเงินเดือนเริ่มต้น 15,000
ALTER TABLE employees
ALTER COLUMN salary SET DEFAULT 15000;

-- ยกเลิกเงินเดือนเริ่มต้น
ALTER TABLE employees
ALTER COLUMN salary DROP DEFAULT;

-- ตั้งค่าแผนกเริ่มต้น
ALTER TABLE employees
ALTER COLUMN department SET DEFAULT 'แผนกทั่วไป';

-- ยกเลิกแผนกเริ่มต้น
ALTER TABLE employees
ALTER COLUMN department DROP DEFAULT;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
