## 🧮 Arithmetic Operator
```
SELECT id , firstname , 
	   salary AS เงินเดือนเดิม,
	   salary+5000 AS "บวกเพิ่มห้าพัน",
	   salary-100 AS "ลดลงหนึ่งร้อย",
	   salary*2 AS "สองเท่า",
	   salary^2 AS "ยกกำลังสอง",
	   salary/30 AS "รายได้ต่อวัน"
FROM employees
WHERE id%2=0 -- รหัสประจำตัวเป็นเลขคู่
ORDER BY id
LIMIT 10;
```
## ⚖️ Comparison Operator

### ค้นหาพนักงานที่มีเงินเดือนเท่ากับ 18,000 บาท
```
SELECT *
FROM employees
WHERE salary = 18000;
```

### ค้นหาพนักงานที่มีเงินเดือนตั้งแต่ 30,000 บาทขึ้นไป
```
SELECT *
FROM employees
WHERE salary >= 30000;
```

### ค้นหาพนักงานที่อยู่แผนกฝ่ายบัญชี
```
SELECT *
FROM employees
WHERE department = 'ฝ่ายบัญชี';
```

### ค้นหาพนักงานที่ไม่ได้อยู่แผนกฝ่ายบัญชี
```
SELECT *
FROM employees
WHERE department != 'ฝ่ายบัญชี';
```

## 🧠 Logical Operator
### AND (ค้นหาพนักงานที่อยู่แผนกไอทีและมีเงินเดือนมากกว่า 30,000 บาท)
```
SELECT *
FROM employees
WHERE department = 'ฝ่ายไอที'
AND salary > 30000;
```

### OR (ค้นหาพนักงานที่อยู่แผนกฝ่ายไอที หรือ ฝ่ายบุคคล หรือ ฝ่ายบัญชี)
```
SELECT *
FROM employees
WHERE department = 'ฝ่ายไอที' OR department = 'ฝ่ายบุคคล' 
OR department = 'ฝ่ายบัญชี';
```

### NOT (ค้นหาพนักงานทั้งหมด ยกเว้นฝ่ายไอที)
```
SELECT *
FROM employees
WHERE NOT department = 'ฝ่ายไอที';
```

## ↔️ BETWEEN

### ค้นหาพนักงานที่มีเงินเดือนอยู่ในช่วงที่กำหนด
```
SELECT *
FROM employees
WHERE salary BETWEEN 18000 AND 30000
ORDER BY id;
```


### ค้นหาพนักงานที่มีเงินเดือนไม่อยู่ในช่วงที่กำหนด
```
SELECT *
FROM employees
WHERE salary NOT BETWEEN 18000 AND 30000
ORDER BY id;
```

## 📥 IN & NOT IN
### ค้นหาพนักงานที่อยู่ในแผนกที่กำหนด
```
SELECT *
FROM employees
WHERE department IN ('ฝ่ายไอที', 'ฝ่ายบุคคล', 'ฝ่ายบัญชี');
```

### ค้นหาพนักงานที่ไม่ได้อยู่ในแผนกที่กำหนด
```
SELECT *
FROM employees
WHERE department NOT IN ('ฝ่ายไอที', 'ฝ่ายบุคคล', 'ฝ่ายบัญชี');
```

### ค้นหาพนักงานที่มีรหัสประจำตัว 1, 3 และ 5
```
SELECT *
FROM employees
WHERE id IN (1, 3, 5)
ORDER BY id;
```

## 🚫 จัดการค่า NULL
### ค้นหาพนักงานที่ไม่ได้ระบุอีเมล (IS NULL)
```
SELECT *
FROM employees
WHERE email IS NULL;
```

### ค้นหาพนักงานที่ระบุอีเมล (IS NOT NULL)
```
SELECT *
FROM employees
WHERE email IS NOT NULL;
```

### ถ้าอีเมลเป็นค่า NULL จะให้ทำอะไร (COALESCE)
```
SELECT firstname , COALESCE(email, 'ไม่มีอีเมล') AS email
FROM employees;
```

### ถ้าเบอร์ติดต่อเป็นค่า NULL จะให้ทำอะไร (COALESCE)
```
SELECT firstname , COALESCE(phone, 'ไม่มีเบอร์') AS phone
FROM employees;
```

### ถ้าอีเมลและเบอร์ติดต่อเป็นค่า NULL จะให้ทำอะไร (COALESCE)
```
SELECT firstname , email , phone, COALESCE(phone, email, 'ติดต่อไม่ได้') AS contact
FROM employees;
```

## 🔎 LIKE & NOT LIKE

### ค้นหาเบอร์โทรศัพท์ที่ขึ้นต้นด้วย 06
```
SELECT *
FROM employees
WHERE phone LIKE '06%';
```

### ค้นหานามสกุลที่ขึ้นต้นด้วย ใจ
```
SELECT *
FROM employees
WHERE lastname LIKE 'ใจ%';
```

### ค้นหาอีเมลที่ลงท้ายด้วย @gmail.com
```
SELECT *
FROM employees
WHERE email LIKE '%@gmail.com';
```

### ค้นหาชื่อที่มีคำว่านกอยู่ภายใน (ตำแหน่งใดก็ได้)
```
SELECT *
FROM employees
WHERE firstname LIKE '%นก%';
```

### ค้นหาชื่อที่มีจำนวน 4 ตัวอักษรพอดี
```
SELECT *
FROM employees
WHERE firstname LIKE '____';
```

### ค้นหาชื่อที่ขึ้นต้นด้วย สม ตามด้วยตัวอักษรอีก 3 ตัว
```
SELECT *
FROM employees
WHERE firstname LIKE 'สม___'; -- สมชาย,สมปอง,สมศรี 
```

### ค้นหาเบอร์โทรศัพท์ที่ไม่ได้ขึ้นต้นด้วย 06
```
SELECT *
FROM employees
WHERE phone NOT LIKE '06%';
```

## 🔍 ILIKE & NOT ILIKE

### ค้นหาอีเมลที่ลงท้ายด้วย @email.com
```
SELECT *
FROM employees
WHERE email ILIKE '%@EMAIL.com';
```

### ค้นหาอีเมลที่ไม่ได้ลงท้ายด้วย @email.com
```
SELECT *
FROM employees
WHERE email NOT ILIKE '%@EMAIL.com';
```

## 📝 Aggregate Function

### COUNT 
```
SELECT COUNT(*) AS จำนวนพนักงานทั้งหมด
FROM employees;
```
```
SELECT COUNT(salary) AS จำนวนพนักงานที่มีเงินเดือน
FROM employees;
```
```
SELECT COUNT(department) AS จำนวนแผนกทั้งหมด
FROM employees;
```
```
SELECT COUNT(DISTINCT department) AS จำนวนแผนกแบบไม่ซ้ำ
FROM employees;
```

### ทุกฟังก์ชั่น
```
SELECT
    COUNT(*)        AS จำนวนพนักงาน,
    SUM(salary)     AS เงินเดือนรวม,
    AVG(salary)     AS เงินเดือนเฉลี่ย,
    MIN(salary)     AS เงินเดือนต่ำสุด,
    MAX(salary)     AS เงินเดือนสูงสุด
FROM employees;
```

## 🗂️ GROUP BY

### หาจำนวนพนักงานในแต่ละแผนก
```
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department -- จัดกลุ่มตามชื่อแผนก
ORDER BY total_employees ASC; -- เรียงจากน้อยไปมาก
```

### หาเงินเดือนเฉลี่ยของพนักงานในแต่ละแผนก
```
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department -- จัดกลุ่มตามชื่อแผนก
ORDER BY avg_salary DESC; -- เรียงจากมากไปน้อย
```

### หาเงินเดือนต่ำสุด-สูงสุดของพนักงานในแต่ละแผนก
```
SELECT department,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary
FROM employees
GROUP BY department -- นำชื่อแผนกมาจัดกลุ่ม
ORDER BY department ASC; -- เรียงตามพยัญชนะไปสระ (A-Z)
```

## 🔎 HAVING
### แสดงเฉพาะกลุ่มแผนกที่มีพนักงานมากกว่า 5 คน
```
SELECT department,
       COUNT(department) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(department)>5;
```

<!-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น) -->
