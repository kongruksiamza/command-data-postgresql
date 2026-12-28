DELETE FROM employees
WHERE emp_id = 'EMP011';

DELETE FROM projects
WHERE project_id = 'PJ006';

UPDATE employees
SET emp_id = 'EMP200'
WHERE emp_id = 'EMP002';

UPDATE projects
SET project_id = 'PJABC'
WHERE project_id = 'PJ001';

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
