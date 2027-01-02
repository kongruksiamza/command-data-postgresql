-- เอาไว้ค้นรหัสแผนก
CREATE INDEX idx_employees_dept_id
ON employees(dept_id);

-- ลบ index
DROP INDEX idx_employees_dept_id;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)