# ⚙️ DCL (Data Control Language)
## 👤 การสร้าง User
### รูปแบบที่ 1
```
CREATE ROLE jojo WITH LOGIN PASSWORD '1234';
CREATE ROLE jane WITH LOGIN PASSWORD '1234';
```
### รูปแบบที่ 2
```
CREATE USER ploy WITH PASSWORD '1234';
CREATE USER kong WITH PASSWORD '1234';
CREATE USER somchai WITH PASSWORD '1234';
CREATE USER nut WITH PASSWORD '1234';
CREATE USER pim WITH PASSWORD '1234';
```
## 🗑️ การลบ User
### รูปแบบที่ 1
```
DROP ROLE pim;
```
### รูปแบบที่ 2
```
DROP USER jane;
```

## 🔐 GRANT

### อนุญาตให้ผู้ใช้ชื่อ jojo ดูข้อมูลในตารางได้
```
GRANT SELECT
ON employees
TO jojo;
```

### อนุญาตหลายคนพร้อมกัน
```
GRANT SELECT
ON employees
TO somchai , kong;
```

### อนุญาตให้ผู้ใช้ชื่อ jojo ลบข้อมูลในตารางได้
```
GRANT DELETE
ON employees
TO jojo;
```

### อนุญาตให้ทุกคนมีสิทธิ์ดูข้อมูลในตารางได้
```
GRANT SELECT
ON employees
TO PUBLIC;
```

### อนุญาตให้ผู้ใช้ชื่อ ploy ดู เพิ่ม แก้ไขข้อมูลในตารางได้
```
GRANT SELECT, INSERT, UPDATE
ON employees
TO ploy;
```
### ผู้ใช้ชื่อ nut ได้รับสิทธิ์ทั้งหมดในการจัดการกับตาราง
```
GRANT ALL PRIVILEGES
ON employees
TO nut;
```

## 🚫REVOKE
### ยกเลิกสิทธิ์การดูข้อมูลในตารางจากผู้ใช้ชื่อ jojo 
```
REVOKE SELECT
ON employees
FROM jojo;
```
### ยกเลิกสิทธิ์การดู เพิ่ม แก้ไขข้อมูลในตาราง จากผู้ใช้ชื่อ ploy 
```
REVOKE SELECT, INSERT, UPDATE
ON employees
FROM ploy;
```

### ยกเลิกสิทธิ์การดูข้อมูลในตาราง ที่เคยมอบให้ผู้ใช้งานทุกคน
```
REVOKE SELECT
ON employees
FROM PUBLIC;
```
### ยกเลิกสิทธิ์ทั้งหมดจากผู้ใช้ชื่อ nut ในการจัดการตาราง 
```
REVOKE ALL PRIVILEGES
ON employees
FROM nut;
```

## 🎭 ROLE

### สร้างกลุ่มสิทธิ์ชื่อว่า manager สำหรับรวบรวมสิทธิ์
```
CREATE ROLE manager;
```
### กำหนดสิทธิ์ให้กลุ่ม(ดู เพิ่ม แก้ไขข้อมูลในตาราง)
```
GRANT SELECT, INSERT, UPDATE
ON employees
TO manager;
```
### เพิ่มผู้ใช้เข้าไปเป็นสมาชิกในกลุ่ม (Membership)
```
GRANT manager
TO nut , ploy;
```
### ให้กลุ่ม manager ได้รับสิทธิ์ทั้งหมดในการจัดการกับตาราง 
```
GRANT ALL PRIVILEGES
ON employees
TO manager;
```
### ยกเลิกสิทธิ์ดูข้อมูลในตารางออกจากกลุ่ม
```
REVOKE SELECT
ON employees
FROM manager;
```
### นำผู้ใช้ชื่อว่า nut ออกจากกลุ่ม manager
```
REVOKE manager
FROM nut;
```
### ลบกลุ่มสิทธิ์ออกจากระบบ
```
DROP ROLE manager;
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
