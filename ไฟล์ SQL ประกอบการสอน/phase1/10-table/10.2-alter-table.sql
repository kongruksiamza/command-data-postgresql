-- เพิ่มคอลัมน์ใหม่
ALTER TABLE employees
ADD email VARCHAR(10);

-- แก้ไขขนาดข้อมูล
ALTER TABLE employees
ALTER COLUMN email TYPE VARCHAR(50);

-- เปลี่ยนชื่อคอลัมน์
ALTER TABLE employees
RENAME COLUMN email TO phone;

-- ลบคอลัมน์
ALTER TABLE employees
DROP COLUMN phone;

-- ลบตาราง
DROP TABLE employees;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)