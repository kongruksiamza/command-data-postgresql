-- Composite Index
CREATE INDEX idx_employees_dept_salary
ON employees(dept_id,salary);

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)