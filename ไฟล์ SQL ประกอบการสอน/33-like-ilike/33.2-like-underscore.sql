-- ชื่อมี 4 ตัวอักษรพอดี
SELECT *
FROM employees
WHERE firstname LIKE '____';

-- ชื่อขึ้นต้นด้วย สม ด้วยตามตัวอักษร 3 ตัว
SELECT *
FROM employees
WHERE firstname LIKE 'สม___';

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
