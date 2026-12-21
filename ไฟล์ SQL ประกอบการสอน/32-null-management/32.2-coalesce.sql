SELECT firstname, 
	COALESCE(email,phone,'ติดต่อไม่ได้') AS contact
FROM employees;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
