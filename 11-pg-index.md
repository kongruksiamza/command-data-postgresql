# ⚡ INDEX

## 🏢 ค้นหาแผนก
### สร้าง index (dept_id)
```
CREATE INDEX idx_employees_dept_id
ON employees (dept_id); -- ระบุคอลัมน์รหัสแผนก
```

### ค้นหาพนักงานที่อยู่แผนกต่างๆ
```
SELECT *
FROM employees
WHERE dept_id = 'DP01'; -- ระบุเงื่อนไขเป็นรหัสแผนก
```

## 💰 ค้นหาเงินเดือน

### สร้าง index (salary)
```
CREATE INDEX idx_employees_salary
ON employees(salary);
```

### ค้นหาพนักงานที่มีเงินเดือนในช่วงที่กำหนด
```
SELECT *
FROM employees
WHERE salary BETWEEN 20000 AND 40000;
```

## 📧 ค้นหาอีเมล
### สร้าง index (email)
```
CREATE INDEX idx_employees_email
ON employees (email); -- ระบุคอลัมน์อีเมล
```
### ค้นหาพนักงานด้วยอีเมล
```
SELECT *
FROM employees
WHERE email = 'employee500@company.com'; -- ระบุอีเมลที่ต้องการค้นหา
```

## 🗂️ ค้นหาโครงการ
### สร้าง index (project_id)
```
CREATE INDEX idx_employees_projects_project_id
ON employees_projects (project_id);
```
### ค้นหาพนักงานที่เข้าร่วมแต่ละโครงการ
```
SELECT *
FROM employees_projects
WHERE project_id = 'PJ002';
```
## 🧩 Composite Index
### สร้าง index (dept_id, salary)
```
CREATE INDEX idx_employees_dept_salary
ON employees (dept_id, salary);
```

### ค้นหาข้อมูลพนักงานตามรหัสแผนก
```
SELECT *
FROM employees
WHERE dept_id = 'DP05';
```

### ค้นหาข้อมูลพนักงานตามรหัสแผนกและเงินเดือน
```
SELECT *
FROM employees
WHERE dept_id = 'DP05'
AND salary > 30000;
```
### ค้นหาข้อมูลพนักงานตามรหัสแผนกและเรียงลำดับเงินเดือน
```
SELECT *
FROM employees
WHERE dept_id = 'DP05'
ORDER BY salary DESC;
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
