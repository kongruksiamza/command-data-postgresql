-- พนักงานในแผนกฝ่ายการตลาด
SELECT *
FROM employees
WHERE department='ฝ่ายการตลาด';

-- พนักงานที่มีเงินเดือนเท่ากับ 15,000 บาท
SELECT * 
FROM employees
WHERE salary=15000;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)