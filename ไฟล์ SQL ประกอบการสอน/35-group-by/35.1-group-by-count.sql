-- นับจำนวนพนักงานในแต่ละแผนก
SELECT department , COUNT(*) AS total_employees
FROM employees
GROUP BY department
ORDER BY total_employees ASC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)