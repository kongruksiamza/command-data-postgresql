INSERT INTO projects (project_id, project_name, start_date, end_date) VALUES
('PJ001', 'พัฒนาระบบจัดการพนักงาน', '2027-01-01', '2027-06-30'),
('PJ002', 'พัฒนาเว็บไซต์บริษัท', '2027-02-01', '2027-07-31'),
('PJ003', 'ระบบจัดการคลังสินค้า', '2027-03-01', '2027-08-31'),
('PJ004', 'พัฒนาแอพพลิเคชั่นมือถือ', '2027-04-01', '2027-09-30'),
('PJ005', 'ระบบวิเคราะห์ข้อมูลยอดขาย', '2027-05-01', '2027-10-31'),
('PJ006', 'ระบบจัดการเอกสารออนไลน์', '2027-06-01', '2027-11-30'),
('PJ007', 'ระบบจัดการบัญชีและการเงิน', '2027-07-01', '2027-12-31');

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

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
