-- ลบข้อมูลพนักงานรหัส 15 (รายการเดียว)
DELETE FROM employees
WHERE id=15
RETURNING id,firstname,salary; -- ดูข้อมูลหลังลบ

-- ลบพนักงานฝ่ายไอที (หลายรายการ)
DELETE FROM employees
WHERE department = 'ฝ่ายไอที';

-- ลบข้อมูลทั้งหมด
DELETE FROM employees;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)
