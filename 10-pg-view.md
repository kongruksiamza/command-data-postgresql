# 📑 วิว (VIEW)

## 1️⃣ สร้างวิวจากตารางเดียว
### สร้างวิวสำหรับดูข้อมูลพนักงานทั้งหมด
```
CREATE VIEW employees_details AS
SELECT
    emp_id,
    emp_name,
    salary
FROM employees;
```
### สร้างและแทนที่วิวสำหรับดูข้อมูลพนักงาน
```
CREATE OR REPLACE VIEW employees_details AS
SELECT
    emp_id,
    emp_name,
    salary,
    dept_id
FROM employees;
```
## 🗑️ ลบวิว
```
DROP VIEW employees_details;
```
## 🎯 สร้างวิวแบบกำหนดเงื่อนไข
### สร้างวิวสำหรับดูข้อมูลพนักงานเฉพาะแผนก DP05
```
CREATE VIEW dp05_employees_details AS
SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE dept_id = 'DP05';
```
### ดึงข้อมูลทั้งหมดมาใช้งาน
```
SELECT *
FROM dp05_employees_details;
```

### ดึงข้อมูลเฉพาะคอลัมน์ที่สนใจมาใช้งาน
```
SELECT emp_name,salary
FROM dp05_employees_details;
```

## 📚 สร้างวิวจากหลายตาราง

### เชื่อมโยงข้อมูลจากตารางพนักงานและตารางแผนก
```
CREATE VIEW employees_details AS
SELECT
    e.emp_id,
    e.emp_name,
    e.salary,
    d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;
```
### ดึงข้อมูลทั้งหมดมาใช้งาน
```
SELECT *
FROM employees_details;
```
### ดึงข้อมูลเฉพาะคอลัมน์ที่สนใจมาใช้งาน
```
SELECT emp_name,dept_name
FROM employees_details;
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
