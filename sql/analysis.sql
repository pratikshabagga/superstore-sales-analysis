
-- i am using distinct to get  the unique  OrderID  for total i am using
-- Q1: How many unique orders, total sales and total profit?
SELECT count( distinct "Order ID" ) AS total_orders ,sum ("Sales") as total_sales, sum("Profit") as total_profit FROM superstore;
--  finding : unique  orders 5009 and  total sales is 2297200.8603 and total profit is 286397.0217
-- Q2: What are the total sales and profit per Region, highest sales first?
select Sum(sales) as Total_Sales , Sum(Profit) as Total_Profit , Region from Superstore GROUP by Region  order by  Sum(Sales) DESC;
--  Finding : west is highest sale  around 725 k rest are stated below  
--  total_sales Total_Profit Region
--  725457.8245	108418.4489	West
-- 678781.24	91522.78	East
-- 501239.8908	39706.3625	Central
-- 391721.905	46749.4303	South
-- 
-- Q3: Which are the top 5 Sub-Categories by profit?
-- for top Sub-Category I am using  group by  and sum for  total Profit 
select "Sub-Category" , sum(Profit) as Total_Profit from Superstore group by  "Sub-Category" order by  sum(Profit) DESC limit 5 ;

-- these are the top 5 Sub-Category by Profit copiers is the highest around 5 5.6 k 
-- Copiers	55617.8249
-- Phones	44515.7306
-- Accessories	41936.6357
-- Paper	34053.5693
-- Binders	30221.7633
-- 
--Q4: Which Sub-Categories are losing money (total profit below 0)?
-- I am using Sub-Categories  with GROUP by  the sum(Profit) less then 0 that means  its  loss
select "Sub-Category" , sum(Profit) as Total_Profit from Superstore group by  "Sub-Category" having  sum(Profit)< 0 ;
-- Finding : tables are high in loss
-- Bookcases	-3472.556
-- Supplies	-1189.0995
-- Tables	-17725.4811
-- 
--Q5: Who are the top 10 customers by sales?
-- Prediction  10 rows, 3 cols | descending | top < 2.30M | top roughly 5K–50K
SELECT "Customer ID", "Customer Name",  ROUND(SUM(Sales), 2)  as total_sales from Superstore group by "Customer ID", "Customer Name" order by  Sum(sales) DESC LIMIT 10;

-- finding  Sean Miller is the top customer in sales 
-- SM-20320	Sean Miller	25043.05
-- TC-20980	Tamara Chand	19052.218
-- RB-19360	Raymond Buch	15117.339
-- TA-21385	Tom Ashbrook	14595.62
-- AB-10105	Adrian Barton	14473.571
-- KL-16645	Ken Lonsdale	14175.229
-- SC-20095	Sanjit Chand	14142.334
-- HL-15040	Hunter Lopez	12873.298
-- SE-20110	Sanjit Engle	12209.438
-- CC-12370	Christopher Conant	12129.072
--  COMPARE: 10 rows ✓ | 25,043.05 > 19,052.22 > ... ✓ | 25,043.05 < 2.30M ✓ | inside 5K–50K ✓

--Q6: Label each row’s discount as 'None' (0), 'Low' (under 0.2), 'Medium' (under 0.4) or 'High'. What’s the total profit per label?
-- for mulitple condition i am using Case then use the same output  for further groupby
select 
CASE
WHEN Discount = 0  THEN 'None'
WHEN Discount < 0.2 THEN 'Low'
WHEN Discount < 0.4  THEN 'Medium'
ELSE 'High'
END AS discount_level,
Sum(Profit) as total_profit from Superstore GROUP by discount_level;

-- finding : High	-122615.6409 Low	10448.1685 Medium	77576.8909 None	320987.6032
--Q7: How many orders and how much in sales does each Ship Mode have?
-- use count ( distinct  ) for  counting the orders   Sum(Sales) and  group  them  by Ship mode 
-- prediction 4 rows 3 cols anchor First Class	787	351428.4229

Select "Ship Mode", Count(DISTINCT "Order ID") as Total_Orders, Sum(Sales) Total_Sales from Superstore GROUP by "Ship Mode";
--  finding by ship mode
-- First Class	787	351428.4229
-- Same Day	264	128363.125
-- Second Class	964	459193.5694
-- Standard Class	2994	1358215.743
-- 
-- -- predicted 4 rows 3 cols with anchor First Class	787	351428.4229

-- Q8:What are the total sales per year? 
-- use substr("Order Date" , -4) to got the year then use sum(sales) group them by substr("Order Date" , -4) 
select substr("Order Date" , -4) as Year, SUM(Sales) as Total_sales from Superstore GROUP by substr("Order Date" , -4);
-- Finding : 2014: 484247.4981   2015:	470532.509     2016	: 609205.598    2017:	733215.2552

-- Summary 
--Sales were 2297200.8603 and profit was 286397.0217_, and sales grew from 484247.4981  (2014) to733215.2552 (2017), with a dip in 2015.
-- west is the strongest region; centeral  has the lowest profit even though it outsells south.
--The most profitable sub-categories are  Copier ,Phones and  Accessories
-- Tables,Supplies and Bookcases lose money, and orders with high discounts lose -122615.6409 in total, compared with 320987.6032 for orders with no discount.
-- Recommendation:
-- revise the disccount rates according to region and sales of sub Category
-- need to focus on loss subcategories 

--  