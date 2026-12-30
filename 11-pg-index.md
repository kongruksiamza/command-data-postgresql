# ⚡ INDEX

## 👨‍💼 เตรียมข้อมูล
### บันทึกข้อมูลพนักงานเพิ่ม 100 รายการ (รหัส 300 - 399)
```
INSERT INTO employees (emp_id, emp_name, salary, email, dept_id) VALUES
('EMP300', 'สมชาย', 25000.00, 'somchai@company.com', 'DP07'),
('EMP301', 'สมหญิง', 32000.00, 'somying@company.com', 'DP02'),
('EMP302', 'กิตติพงษ์', 45000.00, 'kittipong@company.com', 'DP03'),
('EMP303', 'วราภรณ์', 28000.00, 'waraporn@company.com', 'DP04'),
('EMP304', 'สมร', 55000.00, 'somron@company.com', 'DP05'),
('EMP305', 'ปรีชา', 35000.00, 'preecha@company.com', 'DP07'),
('EMP306', 'นภัสสร', 42000.00, 'napatsorn@company.com', 'DP02'),
('EMP307', 'อนุชา', 30000.00, 'anucha@company.com', 'DP03'),
('EMP308', 'สุภาวดี', 38000.00, 'supawadee@company.com', 'DP04'),
('EMP309', 'สมรักษ์', 60000.00, 'somrak@company.com', 'DP05'),

('EMP310', 'พงศกร', 27000.00, 'pongsakorn@company.com', 'DP07'),
('EMP311', 'อรทัย', 48000.00, 'orathai@company.com', 'DP02'),
('EMP312', 'จักรพันธ์', 52000.00, 'jakrapan@company.com', 'DP03'),
('EMP313', 'ปวีณา', 33000.00, 'paweena@company.com', 'DP04'),
('EMP314', 'ธีรภัทร', 41000.00, 'teerapat@company.com', 'DP05'),
('EMP315', 'วรวิทย์', 29000.00, 'worawit@company.com', 'DP07'),
('EMP316', 'สมฤดี', 65000.00, 'somruedee@company.com', 'DP02'),
('EMP317', 'ภาณุวัฒน์', 37000.00, 'phanuwat@company.com', 'DP03'),
('EMP318', 'กาญจนา', 44000.00, 'kanjana@company.com', 'DP04'),
('EMP319', 'อาทิตย์', 70000.00, 'athit@company.com', 'DP05'),

('EMP320', 'ธนวัฒน์', 31000.00, 'thanawat@company.com', 'DP07'),
('EMP321', 'พิมพ์ชนก', 39000.00, 'pimchanok@company.com', 'DP02'),
('EMP322', 'ศุภชัย', 58000.00, 'supachai@company.com', 'DP03'),
('EMP323', 'เบญจมาศ', 26000.00, 'benjamas@company.com', 'DP04'),
('EMP324', 'รัตนพล', 47000.00, 'rattanapon@company.com', 'DP05'),
('EMP325', 'อภิชาติ', 36000.00, 'apichat@company.com', 'DP07'),
('EMP326', 'สมภพ', 49000.00, 'somphop@company.com', 'DP02'),
('EMP327', 'ณัฐวุฒิ', 54000.00, 'nattawut@company.com', 'DP03'),
('EMP328', 'มานพ', 34000.00, 'manop@company.com', 'DP04'),
('EMP329', 'วาสนา', 62000.00, 'wasana@company.com', 'DP05'),

('EMP330', 'กฤษณะ', 23000.00, 'krisana@company.com', 'DP07'),
('EMP331', 'อัญชลี', 43000.00, 'anchalee@company.com', 'DP02'),
('EMP332', 'ธีรเดช', 57000.00, 'teeradech@company.com', 'DP03'),
('EMP333', 'นริศรา', 31000.00, 'narisara@company.com', 'DP04'),
('EMP334', 'พีรพัฒน์', 68000.00, 'peerapat@company.com', 'DP05'),
('EMP335', 'จิรายุส', 39000.00, 'jirayus@company.com', 'DP07'),
('EMP336', 'สุภัสสรา', 46000.00, 'supatsara@company.com', 'DP02'),
('EMP337', 'วชิรวิทย์', 52000.00, 'wachirawit@company.com', 'DP03'),
('EMP338', 'พัชรินทร์', 27000.00, 'patcharin@company.com', 'DP04'),
('EMP339', 'ภาคิน', 75000.00, 'phakhin@company.com', 'DP05'),

('EMP340', 'ศักดิ์ชัย', 28000.00, 'sakchai@company.com', 'DP07'),
('EMP341', 'อรอนงค์', 51000.00, 'oranong@company.com', 'DP02'),
('EMP342', 'ณัฐพงษ์', 63000.00, 'nattapong@company.com', 'DP03'),
('EMP343', 'ชุติมา', 35000.00, 'chutima@company.com', 'DP04'),
('EMP344', 'พงษ์เทพ', 59000.00, 'pongthep@company.com', 'DP05'),
('EMP345', 'ธนภัทร', 40000.00, 'thanapat@company.com', 'DP07'),
('EMP346', 'กมลวรรณ', 47000.00, 'kamonwan@company.com', 'DP02'),
('EMP347', 'จักรกฤษณ์', 55000.00, 'jakkrit@company.com', 'DP03'),
('EMP348', 'วรัญญา', 30000.00, 'waranya@company.com', 'DP04'),
('EMP349', 'ปกรณ์', 72000.00, 'pakorn@company.com', 'DP05'),

('EMP350', 'สิทธิชัย', 33000.00, 'sittichai@company.com', 'DP07'),
('EMP351', 'ปิยะพร', 44000.00, 'piyaporn@company.com', 'DP02'),
('EMP352', 'กิตติศักดิ์', 61000.00, 'kittisak@company.com', 'DP03'),
('EMP353', 'รัชนีกร', 29000.00, 'ratchaneekorn@company.com', 'DP04'),
('EMP354', 'อัครพล', 67000.00, 'akkaraphon@company.com', 'DP05'),
('EMP355', 'ปภังกร', 38000.00, 'paphangkorn@company.com', 'DP07'),
('EMP356', 'สุรีย์พร', 53000.00, 'sureeporn@company.com', 'DP02'),
('EMP357', 'วรเมธ', 56000.00, 'woramet@company.com', 'DP03'),
('EMP358', 'จันทร์จิรา', 24000.00, 'chanjira@company.com', 'DP04'),
('EMP359', 'ธีรวัฒน์', 80000.00, 'teerawat@company.com', 'DP05'),

('EMP360', 'ชาญณรงค์', 37000.00, 'channarong@company.com', 'DP07'),
('EMP361', 'พิมพ์ใจ', 49000.00, 'pimjai@company.com', 'DP02'),
('EMP362', 'อิทธิพล', 58000.00, 'itthiphon@company.com', 'DP03'),
('EMP363', 'วรรณวิสา', 32000.00, 'wanwisa@company.com', 'DP04'),
('EMP364', 'ศุภกร', 64000.00, 'supakorn@company.com', 'DP05'),
('EMP365', 'ก้องภพ', 41000.00, 'kongphop@company.com', 'DP07'),
('EMP366', 'ธัญญารัตน์', 45000.00, 'thanyarat@company.com', 'DP02'),
('EMP367', 'รณชัย', 69000.00, 'ronachai@company.com', 'DP03'),
('EMP368', 'ชลธิชา', 26000.00, 'chonlathicha2@company.com', 'DP04'),
('EMP369', 'ปริญญา', 73000.00, 'parinya@company.com', 'DP05'),

('EMP370', 'สุเมธ', 34000.00, 'sumet@company.com', 'DP07'),
('EMP371', 'เบญจพร', 52000.00, 'benjaporn@company.com', 'DP02'),
('EMP372', 'ณรงค์ฤทธิ์', 60000.00, 'narongrit@company.com', 'DP03'),
('EMP373', 'กัลยา', 31000.00, 'kanlaya@company.com', 'DP04'),
('EMP374', 'พิชิต', 77000.00, 'phichit@company.com', 'DP05'),
('EMP375', 'สมคิด', 43000.00, 'somkit@company.com', 'DP07'),
('EMP376', 'สุชาดา', 48000.00, 'suchada@company.com', 'DP02'),
('EMP377', 'อานนท์', 56000.00, 'anon@company.com', 'DP03'),
('EMP378', 'มยุรี', 25000.00, 'mayuree@company.com', 'DP04'),
('EMP379', 'ศราวุธ', 71000.00, 'sarawut@company.com', 'DP05'),

('EMP380', 'วิโรจน์', 36000.00, 'wirot@company.com', 'DP07'),
('EMP381', 'ปาริชาติ', 54000.00, 'parichat@company.com', 'DP02'),
('EMP382', 'ธีรพงษ์', 62000.00, 'teerapong@company.com', 'DP03'),
('EMP383', 'นฤมล', 28000.00, 'naruemon@company.com', 'DP04'),
('EMP384', 'ภาณุพงศ์', 66000.00, 'phanupong@company.com', 'DP05'),
('EMP385', 'จิรภัทร', 39000.00, 'jiraphat@company.com', 'DP07'),
('EMP386', 'รัตนา', 50000.00, 'rattana@company.com', 'DP02'),
('EMP387', 'วุฒิชัย', 57000.00, 'wutthichai@company.com', 'DP03'),
('EMP388', 'ศิริกานต์', 22000.00, 'sirikarn@company.com', 'DP04'),
('EMP389', 'กิตติพงษ์', 79000.00, 'kittipong2@company.com', 'DP05'),

('EMP390', 'อุดมศักดิ์', 42000.00, 'udomsak@company.com', 'DP07'),
('EMP391', 'พัชรี', 46000.00, 'patcharee@company.com', 'DP02'),
('EMP392', 'ธนาธิป', 65000.00, 'thanathip@company.com', 'DP03'),
('EMP393', 'อรพรรณ', 30000.00, 'oraphan@company.com', 'DP04'),
('EMP394', 'ภาสกร', 74000.00, 'phasakorn@company.com', 'DP05'),
('EMP395', 'ชยพล', 35000.00, 'chayaphon@company.com', 'DP07'),
('EMP396', 'สุพัตรา', 51000.00, 'supattra@company.com', 'DP02'),
('EMP397', 'ณัฐดนัย', 59000.00, 'nattadanai@company.com', 'DP03'),
('EMP398', 'กาญจนา', 27000.00, 'kanjana2@company.com', 'DP04'),
('EMP399', 'ธีรภัทร', 78000.00, 'teerapat2@company.com', 'DP05');
```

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
WHERE dept_id = 'DP07'; -- ระบุเงื่อนไขเป็นรหัสแผนก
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
