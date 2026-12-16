-- ตั้งค่า Primary Key
ALTER TABLE employees
ADD CONSTRAINT pk_employees
PRIMARY KEY(id);

-- ยกเลิก Primary Key
ALTER TABLE employees
DROP CONSTRAINT pk_employees;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)