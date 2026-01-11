-- use superstore_db;

-- VERIFY IMPORTED DATA

-- select * from superstore_sales
-- limit 10; 

-- describe superstore_sales;

-- select * from superstore_sales;

-- use superstore_db;
-- show tables; 

-- select database();

-- CHECK ROW COUNT (0 means data did not import, >0 data exists but not displaying)

-- select count(*) from superstore_sales;

-- select * from superstore_sales limit 10;

-- commit;

-- EXERCISE 1
-- select * from superstore_sales limit 10;

-- EXERCISE 2 (show order_id, customer name, sales, profit)

-- describe superstore_sales;

-- select Order_ID, Customer_Name, Sales, Profit from superstore_sales;

-- USE BACKTICKS WHEN COLUMN NAMES HAVE SPACES. BACKTICKS IS BELOW YOUR ESC ~`

-- select `Order ID`, `Customer Name`, Sales, Profit from superstore_sales; 

-- EXERCISE 3 FILTER

-- select `Order ID`, Sales 
--  from superstore_sales
--  where Sales >500
--  LIMIT 10; 

-- EXERCISE 4 CHECK ORDERS FROM WEST REGION

select `Order ID`, `Customer Name`, Region
from superstore_sales
where Region = 'West';

-- describe superstore_sales;

-- EXERCISE 5 SORT RESULTS highest sales first

-- select `Order ID`, Sales
-- from superstore_sales
-- order by Sales desc
-- limit 50;

-- -- EXERCISE 6 SORT CUSTOMER NAME highest profit only in the West Region. let's see only 100 rows. 

 -- -- EXERCISE 7 TOTAL SALES
 
--  select sum(Sales) as total_sales
--  from superstore_sales;

-- https://www.kaggle.com/datasets/theworldbank/education-statistics

-- EXERCISE 8 ROUND THE SUM TO 4 decimals

-- select round(sum(Sales), 4) as total_sales
-- from superstore_sales; 

 describe superstore_sales; 






