# 🛢️ DDL (Data Definition Language)
## 🗄️ จัดการฐานข้อมูล

### สร้างฐานข้อมูล
```
CREATE DATABASE mydatabase;
```


### แก้ไขชื่อฐานข้อมูล
```
ALTER DATABASE mydatabase
RENAME TO mydb;
```

### ลบฐานข้อมูล
```
DROP DATABASE mydb;
```

## 📦 จัดการตาราง

### สร้างตาราง
```
CREATE TABLE employees (
    id INT,
    firstname VARCHAR(100),
    lastname VARCHAR(100),
    salary DECIMAL(10,2),
    department VARCHAR(100)
);
```
### เพิ่มคอลัมน์
```
ALTER TABLE employees
ADD email VARCHAR(10);
```

### แก้ไขชนิดข้อมูล
```
ALTER TABLE employees
ALTER COLUMN email TYPE VARCHAR(50);
```

### แก้ไขชื่อคอลัมน์
```
ALTER TABLE employees
RENAME COLUMN email TO employee_email;
```

### ลบคอลัมน์
```
ALTER TABLE employees
DROP COLUMN employee_email;
```

### ลบตาราง
```
DROP TABLE employees;
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
