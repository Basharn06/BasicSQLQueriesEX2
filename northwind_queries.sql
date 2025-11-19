-- 1. How many suppliers are there?
SELECT COUNT(*) AS totalSuppliers FROM Suppliers;

-- 2. What is the sum of all the employee’s salaries?
SELECT SUM(Salary) AS sumOfSalaries FROM Employees;

-- 3. What is the price of the cheapest item that Northwind sells?
SELECT MIN(UnitPrice) AS minProductPrice FROM Products;

-- 4. What is the average price of items that Northwind sells?
SELECT AVG(UnitPrice) AS avgProductPrice FROM Products;

-- 5. What is the price of the most expensive item that Northwind sells?
SELECT MAX(UnitPrice) AS maxProductPrice FROM Products;

-- 6. What is the supplier ID of each supplier and the number of items they supply?
SELECT SupplierID, COUNT(*) AS itemCount FROM Products GROUP BY SupplierID;

-- 7. What is the category ID of each category and the average price of each item in the category?
SELECT CategoryID, AVG(UnitPrice) AS avgPrice FROM Products GROUP BY CategoryID;

-- 8. For suppliers that provide at least 5 items, what is the supplier ID and the number of items they supply?
SELECT SupplierID, COUNT(*) AS itemCount FROM Products GROUP BY SupplierID HAVING COUNT(*) >= 5;

-- 9. List product id, product name, and inventory value, sorted by value descending then name.
SELECT ProductID, ProductName, UnitPrice * UnitsInStock AS inventoryValue
FROM Products
ORDER BY inventoryValue DESC, ProductName ASC;
