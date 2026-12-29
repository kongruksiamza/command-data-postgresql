# 🛠️ CTE (Common Table Expression)
## 1️⃣ Single CTE
### สร้าง CTE
```
WITH dept_employees AS(
    SELECT *
    FROM employees
    WHERE dept_id = 'DP05'
)
```
### เรียกใช้งาน CTE
```
SELECT *
FROM dept_employees;
```

## 🔗 Multiple CTE
### ดึงข้อมูลพนักงานในแผนก DP05
```
WITH dept_employees AS(
    SELECT *
    FROM employees
    WHERE dept_id = 'DP05'
),
```
### กรองเอาเฉพาะคนที่มีเงินเดือนมากกว่า 30,000 บาท
```
high_salary AS(
    SELECT *
    FROM dept_employees -- นำข้อมูลจาก dept_employees มากรองเพิ่ม
    WHERE salary > 30000
)
```
### เรียกใช้งาน CTE
```
SELECT *
FROM high_salary;
```

## ➕ CTE & INSERT
### เตรียมข้อมูลพนักงานที่ต้องการเพิ่ม
```
WITH new_employee AS (
    SELECT
	'EMP055' AS emp_id,
    	'สมศรี' AS emp_name,
    	25000 AS salary,
	'somsri@email.com' AS email,
    	'DP03' AS dept_id
)
```
### นำข้อมูลจาก CTE ไปเพิ่มลงในตาราง
```
INSERT INTO employees (emp_id,emp_name, email,salary, dept_id)
SELECT emp_id,emp_name, email,salary, dept_id
FROM new_employee;
```

## ✏️ CTE & UPDATE

### เตรียมข้อมูลพนักงานในแผนก DP03
```
WITH target_employees AS (
    SELECT emp_id
    FROM employees
    WHERE dept_id = 'DP03'
)
```
### ปรับเงินเดือนพนักงานในแผนก DP03 เพิ่มขึ้น 2,000 บาท
```
UPDATE employees
SET salary = salary + 2000
WHERE emp_id IN (
    SELECT emp_id
    FROM target_employees
);
```

## 🗑️ CTE & DELETE
### เตรียมข้อมูลพนักงานในแผนก DP02
```
WITH target_employees AS(
    SELECT emp_id
    FROM employees
    WHERE dept_id = 'DP02'
)
```
### ลบข้อมูลพนักงานที่อยู่ในแผนก DP02
```
DELETE FROM employees
WHERE emp_id IN (
    SELECT emp_id
    FROM target_employees
);
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
