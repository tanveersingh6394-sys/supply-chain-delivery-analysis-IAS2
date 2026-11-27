-- Data Analytics for Managers: SQL Assignment
-- Dataset: DataCo Smart Supply Chain
-- Assumed imported table name: Order_Data
-- Run the queries in order. If your table has a different name, replace Order_Data.
-- Original DataCo column names are used below.

-- QUERY 1: Display the first 10 records
SELECT * FROM Order_Data LIMIT 10;

-- QUERY 2: Find orders with the longest actual shipping duration
SELECT "Order Id", "Shipping Mode", "Days for shipping (real)"
FROM Order_Data
ORDER BY "Days for shipping (real)" DESC
LIMIT 10;

-- QUERY 3: Filter using AND and IN
SELECT "Order Id", "Shipping Mode", "Days for shipping (real)", "Market"
FROM Order_Data
WHERE "Days for shipping (real)" > 3
AND "Shipping Mode" IN ('Standard Class', 'Second Class')
LIMIT 20;

-- QUERY 4: Filter using OR and BETWEEN
SELECT "Order Id", "Shipping Mode", "Days for shipping (real)"
FROM Order_Data
WHERE "Days for shipping (real)" BETWEEN 2 AND 5
OR "Shipping Mode" = 'Same Day'
LIMIT 20;

-- QUERY 5: Filter using LIKE
SELECT DISTINCT "Order Region"
FROM Order_Data
WHERE "Order Region" LIKE '%Africa%';

-- QUERY 6: Count missing customer zipcodes using IS NULL
SELECT COUNT(*) AS Missing_Zipcodes
FROM Order_Data
WHERE "Customer Zipcode" IS NULL;

-- QUERY 7: Replace missing customer zipcodes using COALESCE
SELECT "Order Id", COALESCE("Customer Zipcode", 0) AS Customer_Zipcode
FROM Order_Data
LIMIT 20;

-- QUERY 8: Calculate average shipping days by shipping mode
SELECT "Shipping Mode",
ROUND(AVG("Days for shipping (real)"), 2) AS Average_Shipping_Days
FROM Order_Data
GROUP BY "Shipping Mode";

-- QUERY 9: Classify orders using CASE WHEN
SELECT "Order Id", "Days for shipping (real)", "Days for shipment (scheduled)",
CASE
    WHEN "Days for shipping (real)" > "Days for shipment (scheduled)" THEN 'Late'
    ELSE 'On Time or Early'
END AS Delivery_Status
FROM Order_Data
LIMIT 20;

-- QUERY 10: Calculate COUNT, SUM, AVG, MIN and MAX
SELECT COUNT(*) AS Total_Records,
SUM("Order Item Quantity") AS Total_Quantity,
ROUND(AVG("Days for shipping (real)"), 2) AS Average_Shipping_Days,
MIN("Days for shipping (real)") AS Minimum_Shipping_Days,
MAX("Days for shipping (real)") AS Maximum_Shipping_Days
FROM Order_Data;

-- QUERY 11: Use GROUP BY and HAVING
SELECT "Shipping Mode", COUNT(*) AS Total_Records,
ROUND(AVG("Days for shipping (real)"), 2) AS Average_Shipping_Days
FROM Order_Data
GROUP BY "Shipping Mode"
HAVING COUNT(*) > 1000;

-- QUERY 12: Which market has the highest average shipping duration?
SELECT "Market",
ROUND(AVG("Days for shipping (real)"), 2) AS Average_Shipping_Days
FROM Order_Data
GROUP BY "Market"
ORDER BY Average_Shipping_Days DESC;

-- QUERY 13: Create one row per order with shipping details
DROP TABLE IF EXISTS Order_Summary;
CREATE TABLE Order_Summary AS
SELECT "Order Id",
MAX("Days for shipping (real)") AS Actual_Shipping_Days,
MAX("Days for shipment (scheduled)") AS Scheduled_Shipping_Days,
MAX("Shipping Mode") AS Shipping_Mode,
MAX("Market") AS Market
FROM Order_Data
GROUP BY "Order Id";

-- QUERY 14: Create one row per order with item totals
DROP TABLE IF EXISTS Item_Summary;
CREATE TABLE Item_Summary AS
SELECT "Order Id",
SUM("Order Item Quantity") AS Total_Quantity,
SUM("Order Item Total") AS Total_Order_Value
FROM Order_Data
GROUP BY "Order Id";

-- QUERY 15: INNER JOIN the two related summary tables
SELECT o."Order Id", o.Shipping_Mode, o.Actual_Shipping_Days,
i.Total_Quantity, i.Total_Order_Value
FROM Order_Summary o
INNER JOIN Item_Summary i ON o."Order Id" = i."Order Id"
LIMIT 20;

-- QUERY 16: LEFT JOIN the two related summary tables
SELECT o."Order Id", o.Shipping_Mode, o.Actual_Shipping_Days,
i.Total_Quantity, i.Total_Order_Value
FROM Order_Summary o
LEFT JOIN Item_Summary i ON o."Order Id" = i."Order Id"
LIMIT 20;

-- QUERY 17: Which orders have the longest shipping duration and what quantity do they contain?
SELECT o."Order Id", o.Shipping_Mode, o.Actual_Shipping_Days, i.Total_Quantity
FROM Order_Summary o
INNER JOIN Item_Summary i ON o."Order Id" = i."Order Id"
ORDER BY o.Actual_Shipping_Days DESC
LIMIT 10;

-- QUERY 18: Export this result as CSV and load it into Python
SELECT "Shipping Mode",
ROUND(AVG("Days for shipping (real)"), 2) AS Average_Shipping_Days
FROM Order_Data
GROUP BY "Shipping Mode";
