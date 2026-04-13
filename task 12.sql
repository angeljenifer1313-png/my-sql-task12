CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    department VARCHAR(50),
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO employees VALUES
(1, 'John', 30000, 'HR', NOW()),
(2, 'Alice', 40000, 'IT', NOW()),
(3, 'Bob', 35000, 'Finance', NOW());
DELIMITER //

CREATE TRIGGER prevent_salary_reduction
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    IF NEW.salary < OLD.salary THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be reduced';
    END IF;
END //

DELIMITER ;
CREATE TABLE employees_archive (
    id INT,
    name VARCHAR(50),
    salary INT,
    department VARCHAR(50),
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER //

CREATE TRIGGER archive_employee
AFTER DELETE ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employees_archive (id, name, salary, department)
    VALUES (OLD.id, OLD.name, OLD.salary, OLD.department);
END //

DELIMITER ;
DELIMITER //

CREATE TRIGGER update_last_modified
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    SET NEW.last_modified = NOW();
END //

DELIMITER ;
DELIMITER //

CREATE TRIGGER prevent_nulls
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    IF NEW.name IS NULL OR NEW.salary IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Name and Salary cannot be NULL';
    END IF;
END //

DELIMITER ;
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    stock INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    quantity INT
);

UPDATE employees SET salary = 20000 WHERE id = 1;


DELETE FROM employees WHERE id = 2;


INSERT INTO employees (id, name, salary, department)
VALUES (5, NULL, 20000, 'HR');