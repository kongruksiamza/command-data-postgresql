-- แผนกที่มีพนักงานมากกว่า 5 คน
SELECT department , COUNT(*) AS total_employees
FROM employees
WHERE department IS NOT NULL -- การกรองข้อมูลก่อนจัดกลุ่ม
GROUP BY department -- จัดกลุ่มตามชื่อแผนก
HAVING COUNT(department)>5; -- เงื่อนไขของกลุ่ม

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
