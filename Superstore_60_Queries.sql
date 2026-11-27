create database superstore;
use superstore;
select * from superstore;
select ship
from superstore;



select region,sales
from superstore
where region = 'south';


select avg(sales),sa
from superstore;

select max(sales),superstore.*
from superstore
group by state;

select superstore.*
from superstore
where sales > 500;


#Display all records from the superstore table.
select *from superstore;


#Display only Category, Sub-Category and Sales.
select category,SubCategory
from superstore;




#Find all unique product categories.

select distinct  category
from superstore;



#Find all unique cities.

select distinct  city
from superstore;




#Display products where Sales is greater than 500.

select sales 
from superstore
where sales >500;




#Find records where Profit is negative.
select profit
from superstore
where profit < 0;




#Display orders where Discount is greater than 0.2.
select discount
from superstore
where discount >0.2;



#Find records where Region is 'West'.
select region,superstore.*
from superstore
where region = 'west' ;


#Display the top 10 highest sales records.

select  rank()over(order by sales desc) ,sales as 'top 10'
from superstore
limit 10;


#Find records where Quantity is between 3 and 7.
select superstore.*,quantity
from superstore
where quantity between 3 and 7 ;


#Find total sales for each category.

select category,sum(sales) as 'total sales '
from superstore
group by category;


#Find total profit for each region.
select region,sum(profit) as 'total profit'
from superstore
group by region;




#Calculate average sales for each segment.

select segment ,avg(sales) as 'avg sales'
from superstore
group by segment;



#Find the total quantity sold in each category.
select category,sum(quantity) as 'total quantity '
from superstore
group by category;



#Find the top 5 cities based on total sales.

select city,sum(sales),rank()over(order by sum(sales) desc) as 'top'
from superstore
group by city
limit 5;


#Find categories where total profit is greater than 10,000.

select category,sum(profit) as 'total profit'
from superstore

group by category
having sum(profit)>10000;


#Find regions where average sales exceed 200.

select region,avg(sales) as ' average sales'
from superstore
group by region
having avg(sales)>200;

#Find the total sales for each category and sub-category.
select category,subcategory,sum(sales) as 'total sales'
from superstore
group by category,subcategory;


#Find the number of records in each shipping mode.
select ship, count(*) as ' No of shipmod'
from superstore
group by ship;




#Find states having total profit below zero.

select state ,sum(profit)
from superstore
group by state
having sum(profit)<0;



#Concepts: CASE WHEN, conditional logic.

/*29. Classify each record's profit:
- Profit greater than 100 = High Profit
- Profit between 0 and 100 = Medium Profit
- Profit below 0 = Loss*/

select *,
case
  when profit > 100 then 'High profit'
  when profit between 0 and 100 then 'medium profit'
  when profit < 0 then 'loss'
  
  end as 'record of profit'
  
  from superstore;
  
 /*30. Classify sales:
- Sales above 500 = High Sales
- Sales between 100 and 500 = Medium Sales
- Otherwise = Low Sales*/

select *,
CASE
 WHEN sales > 500 then 'High Sales'
  WHEN sales between 100 and 500 then 'Medium Sales'
  else 'Low Sales'
  end as 'record of sales'
from superstore;

/*31. Create a new column called Discount_Status:
- Discount = 0 → No Discount
- Discount greater than 0 → Discount Applied*/

select *,
case
when discount = 0 then 'No Discount'
when discount > 0 then 'Discount Applied'
end as 'Discount Details'
from superstore;

#32. Count how many records belong to High Profit, Medium Profit and Loss categories
 with cte as
(select *,
case
  when profit > 100 then 'High profit'
  when profit between 0 and 100 then 'medium profit'
  when profit < 0 then 'loss'
  
  end as 'record_profit'
  
  from superstore) 
  
  select record_profit,count(*) as 'record count'
  from cte
  group by record_profit;
  
  #Concepts: Subqueries, WITH, CTE, nested queries.

#33. Find records where Sales is greater than the average sales.

select *
from superstore
where sales >
(select avg(sales)
from superstore);

#34. Find products whose Profit is greater than the average profit.
select * 
from superstore
where profit >(select avg(profit)
                 from superstore);
#35. Find cities whose total sales are greater than the average city sales.

SELECT city,
       SUM(sales) AS total_sales
FROM superstore
GROUP BY city
HAVING SUM(sales) > (
    SELECT AVG(city_sales)
    FROM (
        SELECT SUM(sales) AS city_sales
        FROM superstore
        GROUP BY city
    ) AS avg_sales
);
                    

 

# 36. Find the category with the highest total sales using a subquery.
SELECT category,
       SUM(sales) AS total_sales
FROM superstore
GROUP BY category
HAVING SUM(sales) = (
    SELECT MAX(total_sales)
    FROM (
        SELECT SUM(sales) AS total_sales
        FROM superstore
        GROUP BY category
    ) AS sub
);
 





#37. Using a CTE, calculate total sales for each region.


with cte as (select region,sum(sales) as 'total sales'
from superstore
group by region)
 select *
 from cte;

#38. Using a CTE, find the top 5 sub-categories based on profit.
 with cte as (select  subcategory,sum(profit) as 'profit'
 from superstore
 group by subcategory)
 select  subcategory,profit
 from cte
 order by profit desc
 limit 5
 ;




#39. Find records where Sales is greater than the average sales of their category.

select *
from superstore s1
where sales > (select avg(sales)
              from superstore s2
              where s1.category = s2.category);
select avg(sales)
from superstore;
#40. Using multiple CTEs, compare total sales and total profit for each region.

with region_sales as( select region, sum(sales)as 'total_sales'
 from superstore
 group by region),
 region_profit as( select region, sum(profit)as 'total_profit'
 from superstore
 group by region)
 
 select rs.region,
    rs.total_sales,
    rp.total_profit
    from region_sales rs join region_profit rp
    on rs.region = rp.region;
    
    
 # 41. Rank all records based on Sales from highest to lowest.
 select *, 
 dense_rank()over (order by sales desc) as 'highest'
 from superstore
 group by region;

#42. Find the highest-selling record in each region using ROW_NUMBER().
WITH cte AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY Region ORDER BY Sales DESC) AS rn
    FROM superstore
)
SELECT *
FROM cte
WHERE rn = 1;
#43. Rank categories based on total profit.
 select dense_rank()over( order by sum(profit) desc) as 'total',category,sum(profit) as 'total profit'
from superstore
group by category;


#44. Calculate total sales for each region using SUM() OVER(PARTITION BY).
SELECT
    Region,
    Sales,
    SUM(Sales) OVER (PARTITION BY Region) AS Total_Region_Sales
FROM superstore;

#45. Calculate the average profit within each category using AVG() OVER().
select region,profit,avg(profit)over(partition by category) as 'average profit'
from superstore;

#46. Find the top 3 highest-sales records in each category.

 with cte as(select row_number()over(partition by category order by sales desc) as 'rnk' ,category,sales
 from superstore)
 select * from cte
 where rnk<= 3;

#47. Use DENSE_RANK() to rank sub-categories based on total sales.

select subcategory,sum(sales) as 'totalsales',dense_rank()over( order by sum(sales) desc) as 'totala sales' 
from superstore
group by subcategory;

#48. Calculate the difference between each record's Sales and the average Sales of its category.

SELECT *,
       Sales - AVG(Sales) OVER (PARTITION BY Category) AS Sales_Difference
FROM Superstore;

#49. Use LAG() to compare the sales of consecutive rows ordered by Sales.

SELECT 
    Sales,
    LAG(Sales) OVER (ORDER BY Sales) AS Previous_Sales,
    Sales - LAG(Sales) OVER (ORDER BY Sales) AS Difference
FROM superstore;


#50. Calculate the cumulative sales using SUM() OVER(ORDER BY Sales).


  SELECT *,
       SUM(Sales) OVER (ORDER BY Sales) AS cumulative_sales
FROM superstore;
#51. Find the most profitable sub-category in each region.

 with cte as (select region, subcategory,sum(profit) as 'total_profit'
  from superstore
  group by region,subcategory),
 rankprofit as(select *, row_number()over(partition by region order by total_profit desc)as 'region_profit'
  from cte)
  
  select region,subcategory,total_profit
  from rankprofit
  where region_profit <= 1;


#52. Find the category with the highest sales but lowest profit.

with cte as (select  category,
sum(sales) as total_sales,
              sum(profit) as 'total_profit'
               from superstore
               group by category
)
 select category,total_sales,total_profit
 from cte
order by total_sales desc,total_profit asc
limit 1;
 


# 53.# Find each region's percentage contribution to overall sales.
SELECT
    Region,
    SUM(Sales) AS total_sales,
    ROUND(
        SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM superstore),
        2
    ) AS sales_percentage
FROM superstore
GROUP BY Region;

#54. Find sub-categories where total sales are above the overall average sub-category sales.

WITH subcategory_sales AS (
    SELECT SubCategory,
           SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY SubCategory
)
SELECT SubCategory,
       total_sales
FROM subcategory_sales
WHERE total_sales >
      (
          SELECT AVG(total_sales)
          FROM subcategory_sales
      );     
	


#55. Find the top 3 cities by profit in each region.

with cte as(select city,region,sum(profit)as total_profit
from superstore
group by city,region),
rank_city as(select *,dense_rank()over(partition by region order by total_profit desc) as rnk
from cte)
select city,region,total_profit
from rank_city
where rnk <=3;



#56. Identify products with negative profit and discounts greater than 30%.

SELECT subcategory,
       Sales,
       Profit,
       Discount
FROM superstore
WHERE Profit < 0
  AND Discount > 0.30;




#57. Calculate the profit-to-sales ratio for each category.

58. Find the second-highest sales record in each region.

59. Divide records into four groups based on Sales using NTILE(4).

60. Find the difference between each region's total sales and the highest regional sales.
  
  















































