SELECT * FROM superstore_db.superstore_sales;

select `Order ID`, Sales
from superstore_sales;

select `Customer Name`, Sales
from superstore_sales
where Sales >100;

select `Order ID`, Region, Sales
from superstore_sales
where Region = 'West';

-- where Region = 'Null';
-- where Region IS NULL; 

--  EXERCISE 9 check for orders with sales between 100 and 500

select `Order ID`,  Sales
from superstore_sales
where Sales between 100 and 500; 

-- EXERCISE 10 check for orders that are NOT from East Region

select `Order ID`, Region
from superstore_sales
where Region <> 'East'; 


-- I AM NOT MARRIED TO A MAN
-- !MARRIED TO A MAN
-- I AM !MARRIED TO A MAN 
-- I AM <>MARRIED TO A MAN

-- EXERCISE 11 check for top 10 highest sales

select `Order ID`, Region, Sales
from superstore_sales
order by Sales desc;

-- AGGREGATES

-- EXERCISE 12  check for total sales

select sum(Sales) as total_sales
from superstore_sales;

-- EXERCISE 13 average profit

select avg(Profit) as avg_profit
from superstore_sales;

-- EXERCISE 14 number of orders made

select count(*) as total_orders
from superstore_sales;

-- EXERCISE 15 total sales by region

-- select * from superstore_sales

select Region, sum(Sales) as total_sales_region
from superstore_sales
group by Region;

-- GO AND READ MORE ABOUT 'SELECT STATEMENTS', GROUP BY, ORDER BY, ALTER, UPDATE

-- EXERCISE 16 total sales by category
-- use superstore_db ;

-- select Category, sum(Sales) as total_sales_category
-- from superstore_sales
-- group by Category;

-- EXERCISE 17 ---aggregates in MYSQL

-- check for maximum or minimum sales in superstore
-- use superstore_db;
select
	max(sales) as max_sale,
    min(sales) as min_sales
from superstore_sales;


-- JOINS IN MYSQL

-- INNER JOIN 

select * from superstore_sales;
describe superstore_sales;

-- orders (orderID, OrderDate, ship_mode, ship_date)
-- customers (customerID, CustomerName, segment, country, city, state, region)
-- products (productID, productName, category, sub-category)
-- sales (sales, quantity, discount, profit)

-- EXERCISE 18 inner joins - show us sales + customers (show order, customer name, sales)

use superstore_db;
describe superstore_sales;

select 
	s.`Order ID`,
    c.`Customer Name`,
    s.Sales
from superstore_sales s 
inner join `Customer Name` c
on s.`Customer ID` = c.`Customer ID`;





