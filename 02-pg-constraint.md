# 🔒 Constraints
## 🔑 PRIMARY KEY  
### ตั้งค่า Primary Key
```
ALTER TABLE employees
ADD CONSTRAINT pk_employees
PRIMARY KEY (id);
```
### ยกเลิก Primary Key
```
ALTER TABLE employees
DROP CONSTRAINT pk_employees;
```
### AUTO INCREMENT
```
CREATE TABLE employees (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    firstname VARCHAR(100),
    lastname VARCHAR(100),
    salary DECIMAL(10,2),
    department VARCHAR(100),    
    email VARCHAR(50),
    phone VARCHAR(15)
);
```

## 🚫 NOT NULL
### ตั้งค่าชื่อ-นามสกุล 
```
-- ชื่อห้ามเป็นค่า NULL
ALTER TABLE employees
ALTER COLUMN firstname SET NOT NULL;

-- นามสกุลห้ามเป็นค่า NULL
ALTER TABLE employees
ALTER COLUMN lastname SET NOT NULL;
```
### ตั้งค่าแผนก
```
ALTER TABLE employees
ALTER COLUMN department SET NOT NULL;
```
### ยกเลิกการตั้งค่าแผนก
```
ALTER TABLE employees
ALTER COLUMN department DROP NOT NULL;
```

## 💎 UNIQUE
### เพิ่ม UNIQUE
```
ALTER TABLE employees
ADD CONSTRAINT uq_email
UNIQUE (email);
```
### ยกเลิก UNIQUE
```
ALTER TABLE employees
DROP CONSTRAINT uq_email;
```
## ☑️ CHECK
### เพิ่ม CHECK
```
ALTER TABLE employees
ADD CONSTRAINT chk_salary
CHECK (salary > 0);
```
### ยกเลิก CHECK
```
ALTER TABLE employees
DROP CONSTRAINT chk_salary;
```

## 📌 DEFAULT

### เพิ่ม DEFAULT
```
ALTER TABLE employees
ALTER COLUMN salary SET DEFAULT 18000;
```
### ยกเลิก DEFAULT
```
ALTER TABLE employees
ALTER COLUMN salary
DROP DEFAULT;
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
