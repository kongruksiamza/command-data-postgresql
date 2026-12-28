CREATE TABLE departments (
  dept_id   VARCHAR(10) PRIMARY KEY, -- รหัสแผนก
  dept_name VARCHAR(50) NOT NULL UNIQUE, -- ชื่อแผนก
  location  VARCHAR(50) NOT NULL
);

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

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
