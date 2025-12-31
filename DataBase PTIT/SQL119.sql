-- ALTER TABLE Employees ALTER COLUMN employee_id INT;
-- ALTER TABLE Employees ALTER COLUMN hire_date DATE;
-- ALTER TABLE Employees ALTER COLUMN salary DECIMAL(10,2);

ALTER TABLE Employees 
MODIFY employee_id INT,
MODIFY hire_date DATE,
MODIFY salary DECIMAL(10,2);