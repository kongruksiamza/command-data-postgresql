-- Auto Increment
CREATE TABLE employees(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	firstname VARCHAR(100),
	lastname VARCHAR(100),
	salary DECIMAL(10,2),
	department VARCHAR(100)
);

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)