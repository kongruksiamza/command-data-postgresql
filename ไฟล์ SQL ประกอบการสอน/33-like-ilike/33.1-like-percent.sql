-- เบอร์ขึ้นต้นด้วย 06
SELECT *
FROM employees
WHERE phone LIKE '06%';

-- นามสกุลขึ้นต้นด้วยใจ
SELECT *
FROM employees
WHERE lastname LIKE 'ใจ%';

-- อีเมลลงท้ายด้วย @gmail.com
SELECT *
FROM employees
WHERE email LIKE '%@gmail.com';

-- คำว่า นก เป็นส่วนประกอบอยู่ภายในชื่อ
SELECT *
FROM employees
WHERE firstname LIKE '%นก%';

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
