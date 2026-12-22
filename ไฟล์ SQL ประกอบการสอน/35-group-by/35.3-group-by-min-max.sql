-- หาเงินเดือนต่ำสุด-สูงสุดของพนักงานในแต่ละแผนก
SELECT 	department , 
		MIN(salary) AS เงินเดือนต่ำสุด ,
		MAX(salary) AS เงินเดือนสูงสุด
FROM employees
GROUP BY department
ORDER BY department ASC;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)