-- กรองข้อมูลแผนก
SELECT DISTINCT department 
FROM employees;

-- กรองข้อมูลเงินเดือน
SELECT DISTINCT salary
FROM employees;

-- กรองข้อมูลแผนกกับเงินเดือน
SELECT DISTINCT department , salary
FROM employees;