# 🔗 One-to-Many (1 : N)
## 🏢 สร้างตารางแผนก (departments)
```
CREATE TABLE departments (
  dept_id   VARCHAR(10) PRIMARY KEY, -- รหัสแผนก
  dept_name VARCHAR(50) NOT NULL UNIQUE, -- ชื่อแผนก
  location  VARCHAR(50) NOT NULL
);
```
## 👨‍💼 สร้างตารางพนักงาน (employees)
```
CREATE TABLE employees (
  emp_id   VARCHAR(10) PRIMARY KEY,
  emp_name VARCHAR(50) NOT NULL,
  salary   DECIMAL(10,2) CHECK (salary >= 0), -- ป้องกันเงินเดือนติดลบ
  email    VARCHAR(100) NOT NULL UNIQUE,
  dept_id  VARCHAR(10) NOT NULL,

  FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);
```

## 💾 บันทึกข้อมูล (1 : N)
### ตารางแผนก (departments)
```
INSERT INTO departments (dept_id, dept_name, location) VALUES
('DP01', 'ฝ่ายไอที', 'อาคารเทคโนโลยีสารสนเทศ'),
('DP02', 'ฝ่ายบัญชี', 'อาคารการเงิน'),
('DP03', 'ฝ่ายทรัพยากรบุคคล', 'อาคารบุคลากร'),
('DP04', 'ฝ่ายการตลาด', 'อาคารพาณิชย์'),
('DP05', 'ฝ่ายบริหาร', 'อาคารสำนักงานใหญ่'),
('DP06', 'ฝ่ายจัดซื้อ', 'อาคารจัดซื้อ'),
('DP07', 'ฝ่ายครีเอทีฟ', 'อาคารเทคโนโลยีสารสนเทศ'),
('DP08', 'ฝ่ายวิจัยและพัฒนา', 'อาคารเทคโนโลยีสารสนเทศ'),
('DP09', 'ฝ่ายปฏิบัติการ', 'อาคารสำนักงานใหญ่'),
('DP10', 'ฝ่ายบริการลูกค้า', 'อาคารสำนักงานใหญ่');
```
### ตารางพนักงาน (employees)
```
INSERT INTO employees (emp_id, emp_name, salary, email, dept_id) VALUES
('EMP001', 'กิตติพงษ์', 35000, 'kittipong@company.com', 'DP01'),
('EMP002', 'ณัฐพล', 28000, 'nattapon@company.com', 'DP01'),
('EMP003', 'วราภรณ์', 32000, 'waraporn@company.com', 'DP02'),
('EMP004', 'สุภาวดี', 27000, 'supawadee@company.com', 'DP02'),
('EMP005', 'ธนกร', 30000, 'thanakorn@company.com', 'DP03'),
('EMP006', 'ปรียา', 25000, 'preeya@company.com', 'DP03'),
('EMP007', 'อภิสิทธิ์', 26000, 'apisit@company.com', 'DP04'),
('EMP008', 'ชลธิชา', 45000, 'chon@company.com', 'DP04'),
('EMP009', 'ภัทรพล', 22000, 'pattharapol@company.com', 'DP05'),
('EMP010', 'ศิริพร', 38000, 'siriporn@company.com', 'DP05'),
('EMP011', 'ก้องรักสยาม', 28000, 'kong@company.com', 'DP05');
```

## 🔀 ทดสอบ Constraints (1 : N)
### ตรวจสอบข้อมูล
```
SELECT * FROM employees;
```
### ลบแผนกที่มีพนักงานอยู่
```
DELETE FROM departments
WHERE dept_id = 'DP01';
```
### ลบแผนกที่ไม่มีพนักงานอยู่
```
DELETE FROM departments
WHERE dept_id = 'DP06';
```
### เปลี่ยนรหัสแผนก
```
UPDATE departments
SET dept_id = 'DP0A'
WHERE dept_id = 'DP01';
```
# 🔗 One-to-One (1 : 1)
## 👤 สร้างตารางบัญชีผู้ใช้ (employees_accounts)
```
CREATE TABLE employees_accounts (
  user_id   VARCHAR(10) PRIMARY KEY,
  email     VARCHAR(100) NOT NULL UNIQUE,
  passwords VARCHAR(255) NOT NULL,
  
  FOREIGN KEY (email) REFERENCES employees(email)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);
```
## 💾 บันทึกข้อมูล (1 : 1)
```
INSERT INTO employees_accounts (user_id, email, passwords) VALUES
('U01', 'kittipong@company.com', 'pass_001'),
('U02', 'nattapon@company.com', 'pass_002'),
('U03', 'waraporn@company.com', 'pass_003'),
('U04', 'supawadee@company.com', 'pass_004'),
('U05', 'thanakorn@company.com', 'pass_005'),
('U06', 'preeya@company.com', 'pass_006'),
('U07', 'apisit@company.com', 'pass_007'),
('U08', 'chon@company.com', 'pass_008'),
('U11', 'kong@company.com', 'pass_011');
```
## ↔️ ทดสอบ Constraints (1 : 1)
### ตรวจสอบข้อมูล
```
SELECT * FROM employees_accounts;
```
### ลบพนักงานที่มีบัญชีผู้ใช้
```
DELETE FROM employees
WHERE emp_id = 'EMP001';
```
### เปลี่ยนอีเมลของพนักงาน
```
UPDATE employees
SET email = 'nattapon_new@company.com'
WHERE emp_id = 'EMP002';
```
# 🔗 Many-to-Many (M : N)
## 📁 สร้างตารางโครงการ (projects)
```
CREATE TABLE projects (
  project_id   VARCHAR(10) PRIMARY KEY,
  project_name VARCHAR(100) NOT NULL,
  start_date   DATE, -- วันเริ่มโครงการ
  end_date     DATE, -- วันสิ้นสุดโครงการ
  -- ให้วันสิ้นสุดโครงการอยู่หลังวันเริ่มต้น หรือเป็นวันเดียวกัน
  CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);
```
## 🗂️ สร้างตารางกลาง (employees_projects)
```
CREATE TABLE employees_projects (
  emp_id     VARCHAR(10) NOT NULL,
  project_id VARCHAR(10) NOT NULL,
  positions  VARCHAR(50), -- หน้าที่ของพนักงานในแต่ละโครงการ

  PRIMARY KEY (emp_id, project_id),

  FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,

  FOREIGN KEY (project_id) REFERENCES projects(project_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);
```

## 💾 บันทึกข้อมูล (M : N)
### ตารางโครงการ (projects)
``` 
INSERT INTO projects (project_id, project_name, start_date, end_date) VALUES
('PJ001', 'พัฒนาระบบจัดการพนักงาน', '2027-01-01', '2027-06-30'),
('PJ002', 'พัฒนาเว็บไซต์บริษัท', '2027-02-01', '2027-07-31'),
('PJ003', 'ระบบจัดการคลังสินค้า', '2027-03-01', '2027-08-31'),
('PJ004', 'พัฒนาแอพพลิเคชั่นมือถือ', '2027-04-01', '2027-09-30'),
('PJ005', 'ระบบวิเคราะห์ข้อมูลยอดขาย', '2027-05-01', '2027-10-31'),
('PJ006', 'ระบบจัดการเอกสารออนไลน์', '2027-06-01', '2027-11-30'),
('PJ007', 'ระบบจัดการบัญชีและการเงิน', '2027-07-01', '2027-12-31');
```
### ตารางกลาง (employees_projects)
```
INSERT INTO employees_projects (emp_id, project_id, positions) VALUES
('EMP002', 'PJ001', 'Programmer'),
('EMP002', 'PJ002', 'Web Developer'),
('EMP003', 'PJ001', 'Database Designer'),
('EMP003', 'PJ003', 'Database Administrator'),
('EMP004', 'PJ003', 'Business Analyst'),
('EMP005', 'PJ003', 'Tester'),
('EMP006', 'PJ004', 'UX/UI Designer'),
('EMP007', 'PJ002', 'Graphic Designer'),
('EMP007', 'PJ004', 'Graphic Designer'),
('EMP008', 'PJ005', 'Project Manager'),
('EMP009', 'PJ005', 'Data Analyst'),
('EMP010', 'PJ004', 'Programmer'),
('EMP010', 'PJ005', 'Data Engineer'),
('EMP011', 'PJ001', 'Project Manager'),
('EMP011', 'PJ002', 'System Analyst');
```
## 🧩 ทดสอบ Constraints (M : N)
### ดึงข้อมูล
```
SELECT * FROM projects;
SELECT * FROM employees_projects;
```
### ลบพนักงานที่เข้าร่วมโครงการ
```
DELETE FROM employees
WHERE emp_id = 'EMP011';
```
### ลบโครงการที่มีพนักงานเข้าร่วม
```
DELETE FROM projects
WHERE project_id = 'PJ001';
```
### ลบโครงการที่ไม่มีพนักงานเข้าร่วม
```
DELETE FROM projects
WHERE project_id = 'PJ006';
```
### เปลี่ยนรหัสพนักงาน
```
UPDATE employees
SET emp_id = 'EMP200'
WHERE emp_id = 'EMP002';
```
### เปลี่ยนรหัสโครงการ
```
UPDATE projects
SET project_id = 'PJABC'
WHERE project_id = 'PJ001';
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
