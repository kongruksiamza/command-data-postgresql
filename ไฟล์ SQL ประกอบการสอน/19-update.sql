-- แก้ไขข้อมูลเงินเดือนให้มีผลเฉพาะพนักงานรหัส 14 เท่านั้น
UPDATE employees
SET salary=30000
WHERE id=14
RETURNING firstname,OLD.salary,NEW.salary;

-- แก้ไขข้อมูลแผนกให้กับพนักงานที่มีเงินเดือน 20,000 
UPDATE employees
SET department='ฝ่ายไอที'
WHERE salary=20000;

-- แก้ไขเงินเดือนพนักงานไอที
UPDATE employees
SET salary = salary+25000 -- 20,000 + 25,000 = 45,000
WHERE department = 'ฝ่ายไอที'
RETURNING *;

-- แก้ไขข้อมูลหลายคอลัมน์
UPDATE employees
SET firstname='สมหญิง',
	department='ฝ่ายบุคคล',
	phone='0999999999'
WHERE id=17;

-- ปรับเงินเดือนขึ้นให้ทุกคนอีก 5000 บาท
UPDATE employees
SET salary = salary+5000
RETURNING firstname,department,OLD.salary,NEW.salary;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
