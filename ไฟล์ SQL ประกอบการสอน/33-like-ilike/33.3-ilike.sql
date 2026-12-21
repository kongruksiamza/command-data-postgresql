-- อีเมลลงท้ายด้วย @gmail.com
SELECT *
FROM employees
WHERE email NOT ILIKE '%@gMAIL.com';