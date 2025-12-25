DROP TABLE IF EXISTS Zepto;

CREATE TABLE Zepto(
Id SERIAL PRIMARY KEY,
Category VARCHAR(100),
name VARCHAR(100),
mrp NUMERIC(10,2),
discountPercent NUMERIC(5,2),
availableQuantity INT,
discountedSellingPrice NUMERIC(10,2),
weightInGms INT,
outOfStock BOOLEAN,
quantity INT
);


-- DATA EXPLORATION
-- Viewing Data
SELECT * FROM zepto;

-- Count of Rows
SELECT COUNT(*) FROM Zepto; 

-- Sample Data
SELECT * FROM Zepto
LIMIT 10;

-- Checking for Null Values
SELECT * FROM Zepto
WHERE Category IS NULL
OR
name IS NULL
OR
mrp IS NULL
OR
discountPercent IS NULL
OR
availableQuantity IS NULL
OR
discountedSellingPrice IS NULL
OR
weightInGms IS NULL
OR
outOfStock IS NULL
OR
quantity IS NULL;

-- Different Product Category
SELECT DISTINCT Category
FROM Zepto
ORDER BY Category;

-- Products InStock VS OutOfStock
SELECT outofstock, COUNT(id)
FROM Zepto
GROUP BY outofstock;

-- Product names present multiple times
SELECT name, COUNT(id)
FROM Zepto
GROUP BY name
HAVING COUNT(ID)>1
ORDER BY COUNT(ID) DESC;



-- Data Cleaning
-- Products with price = 0
SELECT * FROM Zepto
WHERE mrp = 0;

DELETE FROM Zepto
WHERE mrp = 0 AND 

-- Converting mrp & discountedSellingPrice from Paise to Rupees
UPDATE Zepto
SET mrp = mrp/100,
discountedSellingPrice = discountedSellingPrice/100;

SELECT mrp, discountedSellingPrice FROM Zepto;



-- Business Questions to find valuable insights

-- Q1. Find the top 10 best value Products based on the discount percentage.
SELECT DISTINCT name, mrp, discountpercent
FROM Zepto
ORDER BY discountpercent DESC
LIMIT 10;

-- Q2. What are the Products with High MRP but Out of Stock
SELECT DISTINCT name, mrp, outofstock
FROM Zepto
WHERE outofstock = true 
ORDER BY mrp DESC LIMIT 10; 

-- Q3. Calculate Estimated Revenue for each Category
SELECT Category, SUM(discountedSellingPrice * availableQuantity) AS Total_Revenue
FROM Zepto
GROUP BY Category
ORDER BY Total_Revenue;

-- Q4.Find all Products where Mrp is greater than 500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountpercent
FROM Zepto
WHERE mrp>500 AND discountpercent<10
ORDER BY mrp DESC, discountpercent DESC;

-- Q5. Identify the top 5 Categories offering the Highest Average Discount Percentage.
SELECT Category, AVG(discountpercent) AS Avg_Discount_Percent
FROM Zepto
GROUP BY Category
ORDER BY Avg_Discount_Percent DESC 
LIMIT 5;

-- Q6. Find the price per gram for Products above 100g and sort by best value.
SELECT DISTINCT name, discountedSellingPrice, weightInGms, discountedSellingPrice/weightInGms AS Price_per_gram
FROM Zepto
WHERE weightInGms > 100
ORDER BY Price_per_gram DESC;

-- Q7. Group the Products into Categories like Low, Medium, Bulk based on weight
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms > 5000 THEN 'Bulk'
     WHEN weightInGms > 1000 THEN 'Moderate'
	 ELSE 'Low'
	 END AS weight_category
FROM Zepto;

-- Q8. What is the total Inventory Weight Per Category
SELECT Category, 
SUM(weightInGms * availableQuantity) AS total_weight
FROM Zepto
GROUP BY Category
ORDER BY total_weight;

