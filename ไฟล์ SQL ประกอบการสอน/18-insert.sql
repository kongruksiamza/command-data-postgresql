-- รายการเดียว
INSERT INTO employees(firstname,lastname,salary,email,department)
VALUES ('นัท','รวยมาก',150000,'nut@email.com','ผู้จัดการ');

-- รายการเดียวแล้วแสดงผลออกมา
INSERT INTO employees(firstname,lastname,salary)
VALUES ('สมพร','อดทน',20000)
RETURNING id,firstname;--แสดงรหัสกับชื่อพนักงาน

-- บันทึกหลายรายการ
INSERT INTO employees(firstname,lastname,salary)
VALUES 
('มานะ','อดทน',20000),
('มานี','อดกลั้น',20000),
('แก้ว','น่ารัก',20000),
('กล้า','สุดหล่อ',20000)
RETURNING *;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
