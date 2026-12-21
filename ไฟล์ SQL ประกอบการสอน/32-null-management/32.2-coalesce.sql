SELECT firstname, 
	COALESCE(email,phone,'ติดต่อไม่ได้') AS contact
FROM employees;