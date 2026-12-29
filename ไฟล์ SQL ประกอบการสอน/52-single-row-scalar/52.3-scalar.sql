-- พนักงานที่มีเงินเดือนสูงกว่าเงินเดือนเฉลี่ยของพนักงานทั้งหมด
-- subquery : 30333.333333333333
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
); 

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)