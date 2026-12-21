-- เงินเดือนไม่อยู่ในช่วง 18,000 - 30,000 บาท
SELECT *
FROM employees
-- WHERE salary BETWEEN 18000 AND 30000
WHERE salary NOT BETWEEN 18000 AND 30000
ORDER BY salary ASC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)