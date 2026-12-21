-- พนักงานที่อยู่แผนก ฝ่ายไอที หรือ ฝ่ายบุคคล หรือ ฝ่ายบัญชี
SELECT *
FROM employees
WHERE department NOT IN('ฝ่ายไอที','ฝ่ายบุคคล','ฝ่ายบัญชี')
ORDER BY department DESC;

-- พนักงานที่มีรหัส 1,3,5
SELECT * 
FROM employees
WHERE id IN(1,3,5)
ORDER BY id;

-- พนักงานที่มีเงินเดือน 15,000 กับ 18,000 กับ 30,000
SELECT * 
FROM employees
WHERE salary NOT IN(15000,18000,30000)
ORDER BY salary ASC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)