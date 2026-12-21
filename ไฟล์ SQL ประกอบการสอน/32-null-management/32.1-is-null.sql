-- ตรวจสอบค่า NULL
SELECT *
FROM employees
WHERE email IS NULL
ORDER BY id;