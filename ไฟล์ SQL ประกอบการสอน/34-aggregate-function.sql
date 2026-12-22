SELECT *
FROM employees;

-- นับจำนวนแถวทั้งหมด
SELECT COUNT(salary) AS พนักงานที่มีเงินเดือน
FROM employees;

-- นับจำนวนพนักงานที่มีแผนก
SELECT COUNT(department) AS พนักงานที่มีแผนก
FROM employees;

-- นับเฉพาะจำนวนแผนก ไม่เอาค่า NULL
SELECT COUNT(DISTINCT department) AS จำนวนแผนก
FROM employees;

-- ทุกฟังก์ชั่น
SELECT
    COUNT(*)        AS จำนวนพนักงาน,
    SUM(salary)     AS เงินเดือนรวม,
    AVG(salary)     AS เงินเดือนเฉลี่ย,
    MIN(salary)     AS เงินเดือนต่ำสุด,
    MAX(salary)     AS เงินเดือนสูงสุด
FROM employees;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)