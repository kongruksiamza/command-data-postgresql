-- สร้างฐานข้อมูล
CREATE DATABASE mydatabase;-- mydatabase คือ ชื่อฐานข้อมูล 

/*
แก้ไขชื่อฐานข้อมูลใหม่
โดยเปลี่ยนจาก mydatabase เป็น mydb
*/
ALTER DATABASE mydatabase
RENAME TO mydb;

-- ลบฐานข้อมูล
DROP DATABASE mydb;

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)