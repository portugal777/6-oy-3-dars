
CREATE TABLE Customers (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE Products (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(id),
    FOREIGN KEY (product_id) REFERENCES Products(id)
);

INSERT INTO Customers VALUES
(1,'Ali','998901111111'),(2,'Vali','998902222222'),(3,'Hasan','998903333333'),(4,'Husan','998904444444'),(5,'Akmal','998905555555');

INSERT INTO Products VALUES
(1,'Laptop',1200),(2,'Phone',800),(3,'Tablet',500),(4,'Monitor',300),(5,'Mouse',50);

INSERT INTO Orders VALUES
(1,1,1,1),(2,2,2,2),(3,3,3,1),(4,1,4,2),(5,4,2,1);


SELECT c.name, o.id AS order_id, o.quantity
FROM Customers c
JOIN Orders o ON c.id = o.customer_id;

SELECT c.name, p.name AS product, o.quantity
FROM Orders o
JOIN Customers c ON o.customer_id = c.id
JOIN Products p ON o.product_id = p.id;

SELECT p.name
FROM Products p
LEFT JOIN Orders o ON p.id = o.product_id
WHERE o.id IS NULL;


SELECT c.name, o.id
FROM Customers c
FULL JOIN Orders o ON c.id = o.customer_id;

CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Courses (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE Enrollments (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(id),
    FOREIGN KEY (course_id) REFERENCES Courses(id)
);

INSERT INTO Students VALUES
(1,'Aziz'),(2,'Bekzod'),(3,'Dilshod'),(4,'Madina'),(5,'Sabina');

INSERT INTO Courses VALUES
(1,'SQL'),(2,'Python'),(3,'Java'),(4,'Web'),(5,'AI');

INSERT INTO Enrollments VALUES(1,1),(1,2),(2,1),(3,3),(4,4);


SELECT s.name, c.name AS course
FROM Students s
JOIN Enrollments e ON s.id = e.student_id
JOIN Courses c ON e.course_id = c.id;


SELECT s.name
FROM Students s
LEFT JOIN Enrollments e ON s.id = e.student_id
WHERE e.course_id IS NULL;

SELECT c.name
FROM Courses c
LEFT JOIN Enrollments e ON c.id = e.course_id
WHERE e.student_id IS NULL;

