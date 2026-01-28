-- create database sales_data;
USE sales_data;
-- select * from sales_data;

-- Total sales by Region
-- SELECT SUM(sales_Amount) as Total_sales, Region FROM  sales_data
-- GROUP BY Region;

-- who is Best Sales Representative
-- SELECT Sales_Rep, SUM(Sales_Amount) AS Total_sales, MAX(Sales_Amount) FROM sales_data
-- GROUP BY Sales_Rep
-- ORDER BY Total_sales;
-- SELECT MAX(Sales_Amount) AS Total_sales FROM Sales_data

-- Highest selling Product Category
-- SELECT Product_Category, SUM(Sales_Amount) AS Highest_selling FROM sales_data
-- GROUP BY Product_Category
-- ORDER BY Highest_selling DESC;

-- Calculate the profit for each sale using unit price, unit cost, and quantity sold.
-- Profit = (Unit_Price – Unit_Cost) × Quantity
-- select Product_id, (Unit_Price - Unit_Cost) * Quantity_Sold AS Profit FROM Sales_data; 

-- Effect of discount on sales(Discount का sales पर effect)
-- SELECT (AVG(Discount * Sales_Amount) - AVG(Discount) * AVG(Sales_Amount)) /
-- (STDDEV(Discount) * STDDEV(Sales_Amount)) AS Effect_of_Discount FROM sales_data
-- WHERE Discount IS NOT NULL
-- AND Sales_Amount IS NOT NULL;

-- Online vs Retail comparison 
-- SELECT Sales_Channel, COUNT(Sales_Channel) AS Online_vs_Retail FROM sales_data
-- GROUP BY Sales_Channel;

-- What was the total quantity sold?(Total kitne quantity sold hui)
-- SELECT SUM(Quantity_Sold) AS Total_quantity_sold FROM sales_data;

-- what was the Total quantity sold per year
-- select Year(Sale_Date) AS Sale_year, SUM(Quantity_Sold) AS Quantity_Sold FROM sales_data
-- GROUP BY Year(Sale_Date);

-- How many unique products are there in the dataset?(Dataset me kitne unique product hai)
-- SELECT COUNT(DISTINCT(Product_ID)) AS Unique_Product FROM sales_data;

-- How many regions are there?(kitne regions hai)
-- SELECT COUNT(DISTINCT(Region)) FROM sales_data;

-- What is region-wise total sales?(Region-wise total sales क्या है?)
-- SELECT Region, SUM(Sales_Amount) AS Total_Amount FROM sales_data
-- GROUP BY Region;

-- What are the top 5 highest sales transactions?(Top 5 highest sales transaction)
-- SELECT Product_ID, Sale_Date, Sales_Amount, Region FROM sales_data
-- ORDER BY Sales_Amount DESC
-- LIMIT 5;

-- Which month had the highest sales?(kis month me sbse jada sales hui)
-- SELECT MONTHNAME(Sale_Date), SUM(Sales_Amount) AS Total_sales FROM sales_data
-- GROUP BY MONTHNAME(Sale_Date)
-- ORDER BY Total_sales DESC;

-- On which day do maximum sales happen?(kis day pr  maximum sales hoti hai)
-- SELECT DAYNAME(Sale_Date) AS DAY, SUM(Sales_Amount) AS Total_amount FROM sales_data
-- GROUP BY DAYNAME(Sale_Date)
-- ORDER BY Total_amount DESC
-- LIMIT 1;

-- Which product category sells the most?(kaun si Product Category sbse jada bikti hai)
-- SELECT Product_Category, SUM(Sales_Amount) AS Total_sales FROM sales_data
-- GROUP BY Product_Category
-- ORDER BY Total_sales DESC
-- LIMIT 1;

-- Electronics vs Furniture vs Food sales comparison
-- SELECT Product_Category, SUM(Quantity_Sold) AS Total_Quantity_Sold FROM sales_data
-- GROUP BY Product_Category
-- ORDER BY Total_Quantity_Sold; 

-- Category-wise average sales amount
-- SELECT Product_Category, AVG(Sales_Amount) AS Avg_Sales_Amount FROM sales_data
-- GROUP BY Product_Category; 

-- Category-wise quantity sold
-- SELECT Product_Category, SUM(Quantity_Sold) FROM sales_data
-- GROUP BY Product_Category;

-- Which category brought the maximum profit?(sbse jada profit kis category se aaya hai)
-- SELECT Product_Category, SUM((Unit_price - unit_Cost)*Quantity_Sold) AS Total_Profit FROM sales_data
-- GROUP BY Product_Category
-- ORDER BY Total_Profit
-- LIMIT 1;

-- Sales rep-wise total revenue
-- SELECT Sales_Rep, SUM(Sales_Amount) AS Total_Amount FROM Sales_data
-- GROUP BY Sales_Rep
-- ORDER BY Total_Amount DESC;

-- Sales rep-wise average order value
-- SELECT Sales_Rep, AVG(Quantity_Sold) AS Avg_Order_Value FROM sales_data
-- GROUP BY Sales_Rep
-- ORDER BY Avg_Order_Value DESC;

-- Which sales rep offered the biggest discount?(kis sales rep ne sbse jada discount diya)
-- SELECT Sales_Rep, SUM(Discount) AS Biggest_discount FROM sales_data
-- GROUP BY Sales_Rep
-- ORDER BY Biggest_discount DESC
-- LIMIT 1;

-- Which is the most profitable sale?(sbse jada profit wali sale kaun si hai?)
-- SELECT (Unit_Price - Unit_Cost) * Quantity_Sold AS Profitable_sale FROM sales_data
-- ORDER BY Profitable_sale DESC
-- LIMIT 1;

-- Region-wise total profit
-- SELECT Region, SUM((Unit_Price - Unit_Cost) * Quantity_Sold) AS Total_profit FROM sales_data
-- GROUP BY Region
-- ORDER BY Total_profit DESC;