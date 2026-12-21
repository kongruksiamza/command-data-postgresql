-- พนักงานที่อยู่แผนก ฝ่ายไอที หรือ ฝ่ายบุคคล หรือ ฝ่ายบัญชี
SELECT *
FROM employees
WHERE department='ฝ่ายไอที' OR department='ฝ่ายบุคคล' OR 
department='ฝ่ายบัญชี'
ORDER BY department DESC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)