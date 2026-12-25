CREATE DATABASE supply_chain_analytics;

USE supply_chain_analytics;

SHOW DATABASES;

SHOW TABLES;


SELECT *
FROM supply_chain
LIMIT 10;


DESCRIBE supply_chain;

SELECT COUNT(*) AS total_records
FROM supply_chain;


SELECT
    SKU,
    `Stock levels`,
    `Daily Demand`,
    `Days of Stock`,
    `Safety Stock`,
    `Reorder Point`,
    `Stock Status`,
    `Stock Risk`
FROM supply_chain
LIMIT 10;


SELECT
    `Stock Status`,
    COUNT(*) AS total_products
FROM supply_chain
GROUP BY `Stock Status`;


SELECT
    `Stock Risk`,
    COUNT(*) AS total_products
FROM supply_chain
GROUP BY `Stock Risk`
ORDER BY total_products DESC;


SELECT
    SKU,
    `Stock levels`,
    `Daily Demand`,
    `Days of Stock`,
    `Lead times`,
    `Stock Risk`
FROM supply_chain
ORDER BY `Days of Stock` ASC
LIMIT 10;


SELECT
    `Supplier name`,
    ROUND(AVG(`Lead times`), 2) AS avg_lead_time,
    ROUND(AVG(`Defect rates`), 2) AS avg_defect_rate,
    ROUND(AVG(`Manufacturing costs`), 2) AS avg_manufacturing_cost
FROM supply_chain
GROUP BY `Supplier name`
ORDER BY avg_defect_rate ASC;


SELECT
    `Shipping carriers`,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_time
FROM supply_chain
GROUP BY `Shipping carriers`
ORDER BY avg_shipping_time ASC;


ALTER TABLE supply_chain
RENAME COLUMN `ï»¿Product type` TO `Product type`;


SELECT
    `Product type`,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    SUM(`Number of products sold`) AS total_products_sold
FROM supply_chain
GROUP BY `Product type`
ORDER BY total_revenue DESC;


SELECT
    `Supplier name`,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue
FROM supply_chain
GROUP BY `Supplier name`
ORDER BY total_revenue DESC;


SELECT
    `Supplier name`,
    SUM(`Production volumes`) AS total_production
FROM supply_chain
GROUP BY `Supplier name`
ORDER BY total_production DESC;


SELECT
    `Supplier name`,
    `Inspection results`,
    COUNT(*) AS total_products
FROM supply_chain
GROUP BY
    `Supplier name`,
    `Inspection results`
ORDER BY
    `Supplier name`,
    `Inspection results`;
    
    
    SELECT
    `Transportation modes`,
    ROUND(AVG(`Costs`), 2) AS avg_transportation_cost,
    COUNT(*) AS total_shipments
FROM supply_chain
GROUP BY `Transportation modes`
ORDER BY avg_transportation_cost ASC;


SELECT
    `Transportation modes`,
    ROUND(AVG(`Shipping costs`), 2) AS avg_shipping_cost,
    ROUND(AVG(`Shipping times`), 2) AS avg_shipping_time
FROM supply_chain
GROUP BY `Transportation modes`;


SELECT
    `Product type`,
    `Revenue generated`,
    `Manufacturing costs`,
    `Production volumes`,
    `Shipping costs`,
    `Costs`
FROM supply_chain
LIMIT 10;


SELECT
    `Product type`,
    ROUND(SUM(`Revenue generated`), 2) AS total_revenue,
    ROUND(SUM(`Manufacturing costs` * `Production volumes`), 2)
        AS total_manufacturing_cost,
    ROUND(SUM(`Shipping costs`), 2) AS total_shipping_cost,
    ROUND(
        SUM(`Revenue generated`)
        - SUM(`Manufacturing costs` * `Production volumes`)
        - SUM(`Shipping costs`),
        2
    ) AS estimated_profit
FROM supply_chain
GROUP BY `Product type`
ORDER BY estimated_profit DESC;


SELECT
    SKU,
    `Product type`,
    `Stock levels`,
    `Daily Demand`,
    `Days of Stock`,
    `Lead times`,
    `Reorder Point`,
    `Stock Status`
FROM supply_chain
WHERE `Stock Status` = 'Reorder Required'
ORDER BY `Days of Stock` ASC;


SELECT
    `Supplier name`,
    COUNT(*) AS total_products,
    SUM(CASE
        WHEN `Inspection results` = 'Fail' THEN 1
        ELSE 0
    END) AS failed_products,
    ROUND(
        SUM(CASE
            WHEN `Inspection results` = 'Fail' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS failed_inspection_rate
FROM supply_chain
GROUP BY `Supplier name`
ORDER BY failed_inspection_rate DESC;