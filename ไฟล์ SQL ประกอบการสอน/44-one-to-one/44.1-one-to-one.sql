CREATE TABLE employees_accounts (
  user_id   VARCHAR(10) PRIMARY KEY,
  email     VARCHAR(100) NOT NULL UNIQUE,
  passwords VARCHAR(255) NOT NULL,
  
  FOREIGN KEY (email) REFERENCES employees(email)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
