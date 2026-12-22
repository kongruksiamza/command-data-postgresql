-- หาเงินเดือนเฉลี่ยของพนักงานในแต่ละแผนก
SELECT department , AVG(salary) AS avg_employees
FROM employees
GROUP BY department
ORDER BY avg_employees DESC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)