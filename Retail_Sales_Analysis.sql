create database retail_sales;
use retail_sales;

show databases;



CREATE TABLE superstore (
    `Row ID` INT,
    `Order ID` VARCHAR(30),
    `Order Date` DATE,
    `Ship Date` DATE,
    `Ship Mode` VARCHAR(50),
    `Customer ID` VARCHAR(30),
    `Customer Name` VARCHAR(100),
    `Segment` VARCHAR(50),
    `Country/Region` VARCHAR(100),
    `City` VARCHAR(100),
    `State/Province` VARCHAR(100),
    `Postal Code` VARCHAR(20),
    `Region` VARCHAR(50),
    `Product ID` VARCHAR(30),
    `Category` VARCHAR(50),
    `Sub-Category` VARCHAR(50),
    `Product Name` VARCHAR(255),
    `Sales` DECIMAL(12,2),
    `Quantity` INT,
    `Discount` DECIMAL(5,2),
    `Profit` DECIMAL(12,2)
);
show tables;

describe superstore;
use retail_sales;
show tables;

SELECT COUNT(*) AS Total_Records
FROM superstore;

USE retail_sales;
SHOW VARIABLES LIKE 'local_infile';


SHOW VARIABLES LIKE 'secure_file_priv';
USE retail_sales;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Superstore_Cleaned.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

USE retail_sales;

SELECT COUNT(*) AS Total_Records
FROM superstore;

SELECT *
FROM superstore
LIMIT 5;

select sum(sales )as tatal_sales
from superstore;

select sum(profit) as total_profit
from superstore;

select sum(quantity) as total_quatity_sold
from superstore;

select
    Category,
    sum(sales) as total_sales
from superstore
group by category
order by total_sales DESC;

select
    category,
    sum(profit) as total_profit
from superstore
group by category
order by total_profit DESC;

select
    region,
    sum(sales) as total_sales
from superstore
group by Region
order by Total_Sales DESC;

select
    `Product Name`,
    sum(sales) as total_sales
from superstore
group by `Product Name`
order by total_sales DESC
limit 10;

select
    year(`Order Date`) as sales_year,
    month(`Order Date`) as sales_month,
    round(sum(sales), 2) as total_sales
from superstore
group by
    year(`Order Date`),
    month(`Order Date`)
order by
    sales_year,
    sales_month;
    

select
    segment,
    round(sum(sales), 2) as total_sales,
    round(sum(profit), 2) as total_profit
from superstore
group by Segment
order by Total_Sales DESC;


select
    `Product Name`,
    round(sum(profit), 2) as total_profit
from superstore
group by `Product Name`
order by total_profit DESC
limit 10;

select
    Discount,
    round(sum(sales), 2) as total_sales,
    round(sum(profit), 2) as total_profit
from superstore
group by Discount
order by Discount;

select
    `Ship Mode`,
    count(distinct `Order ID`) as total_orders,
    round(sum(sales), 2) as total_sales
from superstore
group by `Ship Mode`
order by total_orders DESC;

select
    `State/Province`,
    round(sum(sales), 2) as total_sales
from superstore
group by `State/Province`
order by total_sales DESC;

select
    `Customer Name`,
    round(sum(sales), 2) as total_sales
from superstore
group by `Customer Name`
order by total_sales DESC
limit 10;


select
    `Product Name`,
    round(sum(profit), 2) as total_profit
from superstore
group by `Product Name`
having sum(Profit) < 0
order by total_profit ASC;


select
    year(`Order Date`) as sales_year,
    round(sum(sales), 2) as total_sales,
    round(sum(profit), 2) as total_trpofit
from superstore
group by year(`Order Date`)
order by sales_year;

select
    round(
        sum(sales) / count(distinct `Order ID`),
        2
    ) as average_order_value
from superstore;


select
    region,
    category,
    round(sum(sales), 2) as total_sales,
    round(sum(profit), 2) as total_profit
from superstore
group by Region, Category
order by region, total_sales DESC;




