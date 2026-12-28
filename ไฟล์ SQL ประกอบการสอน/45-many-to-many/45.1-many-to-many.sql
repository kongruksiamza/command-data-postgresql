CREATE TABLE projects (
  project_id   VARCHAR(10) PRIMARY KEY,
  project_name VARCHAR(100) NOT NULL,
  start_date   DATE, -- วันเริ่มโครงการ
  end_date     DATE, -- วันสิ้นสุดโครงการ
  -- ให้วันสิ้นสุดโครงการอยู่หลังวันเริ่มต้น หรือเป็นวันเดียวกัน
  CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);

-- ตารางกลาง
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

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
