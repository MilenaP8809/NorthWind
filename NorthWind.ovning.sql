SELECT 
    FirstName + ' ' + LastName AS FullName, 
    Country,
    COUNT(*) OVER(PARTITION BY Country) AS EmployeesInCountry
FROM Employees;

SELECT 
    ProductId, 
    ProductName, 
    CategoryId, 
    UnitPrice,
    RANK() OVER(PARTITION BY CategoryId ORDER BY UnitPrice DESC) AS PriceRank
FROM Products;