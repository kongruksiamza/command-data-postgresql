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

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
