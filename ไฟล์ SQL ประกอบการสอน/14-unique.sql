-- ตั้งค่าอีเมล
ALTER TABLE employees
ADD CONSTRAINT uq_email
UNIQUE(email);

-- ตั้งค่าเบอร์โทรศัพท์
ALTER TABLE employees
ADD CONSTRAINT uq_phone
UNIQUE(phone);

-- ยกเลิก
ALTER TABLE employees
DROP CONSTRAINT uq_phone;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)