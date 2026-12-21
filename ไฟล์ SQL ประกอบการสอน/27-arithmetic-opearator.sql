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

-- จัดทำโดย ก้องรักสยาม (ใช้ประกอบสื่อการสอนเนื้อหา PostgreSQL เท่านั้น)