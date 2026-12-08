# 🖥️ DML (Data Manipulation Language)
## ➕ INSERT
### รายการเดียว
```
INSERT INTO employees (firstname, lastname, salary, department, email, phone)
VALUES ('ก้อง', 'รักสยาม', 25000, 'ฝ่ายไอที', 'kong@email.com', '0802345678')
RETURNING id;
```

### หลายรายการ
```
INSERT INTO employees (firstname, lastname, salary, department, email, phone)
VALUES
    ('สมชาย', 'ใจดี', 25000, 'ฝ่ายไอที', 'somchai@email.com', '0812345678'),
    ('สุดา', 'รักงาน', 22000, 'ฝ่ายบัญชี', 'suda@email.com', '0823456789'),
    ('กิตติ', 'ขยันดี', DEFAULT, 'ฝ่ายไอที', 'kitti@email.com', '0834567890'),
    ('มานะ', 'อดทน', 18000, 'ฝ่ายการตลาด', 'mana@email.com', '0845678901'),
    ('วิภา', 'ตั้งใจทำ', DEFAULT, 'ฝ่ายบุคคล', 'wipa@email.com', '0856789012')
RETURNING *;
```

## 	✏️ UPDATE

### แก้ไขเงินเดือนพนักงาน
```
UPDATE employees
SET salary = 27000
WHERE id = 1;
```
### แก้ไขข้อมูลพนักงาน
```
UPDATE employees
SET
    firstname = 'สมหญิง',
    department = 'ฝ่ายพัฒนาระบบ',
    phone = '0899999999'
WHERE id = 2;
```

### เพิ่มเงินเดือนพนักงานไอที
```
UPDATE employees
SET salary = salary + 2000
WHERE department = 'ฝ่ายไอที'
RETURNING firstname , salary;
```
### เพิ่มเงินเดือนให้พนักงานทุกคน
```
UPDATE employees
SET salary = salary + 5000
RETURNING firstname , OLD.salary,NEW.salary;
```

## 🗑️ DELETE

### ลบทีละรายการ
```
DELETE FROM employees
WHERE id = 2;
```

### ลบทีละรายการ (พร้อมดูข้อมูล)
```
DELETE FROM employees
WHERE id = 5
RETURNING id, firstname , salary;
```
### ลบหลายรายการ
```
DELETE FROM employees
WHERE department = 'ฝ่ายไอที';
```

### ลบทั้งหมด
```
DELETE FROM employees;
```

## 🧹 TRUNCATE

### ล้างข้อมูลและรีเซ็ตรหัส
```
TRUNCATE TABLE employees RESTART IDENTITY;
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
