-- Query 1: Calculate total capital value tied up in inventory per supplier
SELECT 
    Supplier, 
    SUM(QuantityInStock * UnitCost) AS TotalInventory
FROM Inventory
GROUP BY Supplier
ORDER BY TotalInventory DESC;


-- Query 2: Categorise products based on immediate stockout risk
SELECT 
    ProductID, 
    ProductName, 
    QuantityInStock,
    CASE 
        WHEN QuantityInStock >= ReorderPoint THEN 'AvailableInStock' 
        ELSE 'Reorder' 
    END AS ReorderStatus
FROM Inventory;


-- Query 3: Create relational reference data for external suppliers
INSERT INTO Suppliers (SupplierName, HeadOfficeCountry, PerformanceRating) VALUES 
('DirectGoods', 'USA', 4.8),
('WarePlus', 'Canada', 4.2),
('GlobalParts', 'Germany', 3.9),
('SupplyCo', 'UK', 4.5);


-- Query 4: Stitch warehouse records to supplier locations to identify shipping origins
SELECT 
    Inventory.ProductID, 
    Inventory.ProductName, 
    Suppliers.Headofficecountry
FROM Inventory
LEFT JOIN Suppliers ON Inventory.Supplier = Suppliers.SupplierName;


-- Query 5: Identify high-volume international distribution hubs
SELECT 
    Suppliers.Headofficecountry, 
    SUM(Inventory.QuantityInStock) AS TotalQuantityInStock
FROM Inventory
JOIN Suppliers ON Inventory.Supplier = Suppliers.SupplierName
GROUP BY Suppliers.Headofficecountry
HAVING SUM(Inventory.QuantityInStock) > 500;


