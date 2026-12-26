# 🔀 JOIN
## 🔗 INNER JOIN
### แสดงข้อมูลพนักงานที่มีแผนกครบถ้วน
```
SELECT e.emp_name, d.dept_name
FROM employees AS e
INNER JOIN departments AS d 
ON e.dept_id = d.dept_id;
```

### แสดงพนักงาน โครงการ และหน้าที่
```
SELECT
    e.emp_id,
    e.emp_name,
    p.project_name,
    ep.positions
FROM employees AS e
JOIN employees_projects AS ep
ON e.emp_id = ep.emp_id
JOIN projects AS p
ON ep.project_id = p.project_id
ORDER BY e.emp_id, p.project_id;
```
## ⬅️ LEFT JOIN
### แสดงข้อมูลพนักงานครบทุกคน
```
SELECT e.emp_id, e.emp_name , d.dept_name
FROM employees AS e
LEFT JOIN departments AS d 
ON e.dept_id = d.dept_id;
```

### แสดงข้อมูลพนักงานที่มีบัญชีผู้ใช้
```
SELECT
    e.emp_id,
    e.emp_name,
    e.email,
    a.user_id,
	a.passwords
FROM employees AS e
LEFT JOIN employees_accounts AS a
ON e.email = a.email
ORDER BY e.emp_id;
```
## ➡️ RIGHT JOIN
### แสดงข้อมูลแผนกครบทุกแผนก
```
SELECT e.emp_id , e.emp_name , d.dept_name
FROM employees AS e
RIGHT JOIN departments AS d
ON e.dept_id = d.dept_id;
```

## ↔️ FULL OUTER JOIN
### แสดงข้อมูลพนักงานและแผนกทั้งหมด 
```
SELECT e.emp_id , e.emp_name , d.dept_name
FROM employees AS e
FULL OUTER JOIN departments AS d 
ON e.dept_id = d.dept_id;
```

### แสดงพนักงานทุกคนและทุกโครงการ 
```
SELECT e.emp_id, e.emp_name, p.project_id, p.project_name
FROM employees AS e
FULL JOIN employees_projects AS ep
ON e.emp_id = ep.emp_id
FULL JOIN projects AS p
ON ep.project_id = p.project_id;
```
## 🧩 JOIN หลายตาราง
### ตารางพนักงาน + แผนก + บัญชีผู้ใช้
```
SELECT e.emp_name, d.dept_name, u.email
FROM employees AS e
LEFT JOIN departments  AS d 
ON d.dept_id = e.dept_id
LEFT JOIN employees_accounts AS u 
ON u.email = e.email
ORDER BY e.emp_id;
```
### ดูว่าพนักงานแต่ละคนอยู่โครงการใดและมีหน้าที่อะไรบ้าง 
```
SELECT e.emp_name, 
p.project_name, positions
FROM employees AS e
LEFT JOIN employees_projects AS ep 
ON ep.emp_id = e.emp_id
LEFT JOIN projects AS p 
ON p.project_id  = ep.project_id
ORDER BY e.emp_id, p.project_id;
```
### แสดงจำนวนสมาชิกในแต่ละโครงการ
```
SELECT p.project_id, p.project_name, 
  COUNT(ep.emp_id) AS members
FROM projects AS p
LEFT JOIN employees_projects AS ep 
ON ep.project_id = p.project_id
GROUP BY p.project_id, p.project_name
ORDER BY p.project_id;
```

# 📋 Subquery
## 1️⃣ Single Row Subquery
### ค้นหาพนักงานที่ทำงานอยู่แผนกฝ่ายไอที
```
SELECT *
FROM employees
WHERE dept_id = (
    SELECT dept_id
    FROM departments
    WHERE dept_name = 'ฝ่ายไอที'
);
```
### พนักงานที่มีเงินเดือนสูงสุดในแผนก
```
SELECT *
FROM employees
WHERE (dept_id, salary) = (
    SELECT dept_id, MAX(salary)
    FROM employees
    GROUP BY dept_id
    HAVING dept_id = 'DP01'
);
```
## 🔢 Scalar Subquery
### พนักงานที่มีเงินเดือนมากกว่าค่าเฉลี่ย
```
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
); 
```
## 📚 Multiple Row Subquery
### พนักงานที่ทำงานอยู่ในอาคารการเงิน
```
SELECT *
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM departments
    WHERE location = 'อาคารการเงิน'
);
```
### กรณีต้องการข้อมูลตรงข้าม
```
SELECT *
FROM employees
WHERE dept_id NOT IN (
    SELECT dept_id
    FROM departments
    WHERE location = 'อาคารการเงิน'
);
```
## 🎯 ANY
### ค้นหาพนักงานที่มีเงินเดือนมากกว่าเงินเดือนของพนักงานในแผนกอย่างน้อยหนึ่งคน
```
SELECT *
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE dept_id = 'DP01'
);
```
## 🌐 ALL 
###  ค้นหาพนักงานที่มีเงินเดือนมากกว่าเงินเดือนของ พนักงานทุกคน ในแผนก
```
SELECT *
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE dept_id = 'DP01'
);
```
## 👁️ EXISTS
### ค้นหาแผนกที่มีพนักงาน
```
SELECT *
FROM departments AS d
WHERE EXISTS (
    SELECT e.emp_id
    FROM employees e
    WHERE e.dept_id = d.dept_id
);
```
## 🚫 NOT EXISTS
### ค้นหาแผนกที่ไม่มีพนักงานเลย
```
SELECT *
FROM departments AS d
WHERE NOT EXISTS (
    SELECT e.emp_id
    FROM employees e
    WHERE e.dept_id = d.dept_id
);
```
## 📋 Table Subquery
### ดูข้อมูลพนักงานเฉพาะแผนกที่มีเงินเดือนเฉลี่ยมากกว่า 30,000 บาท
```
SELECT *
FROM (
    SELECT dept_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY dept_id
) AS dept_salary
WHERE avg_salary > 30000;
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
