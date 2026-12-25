# Superstore Sales Analysis

## Business Problem
A store manager wants to understand their sales, profit and loss by region and category, so they can decide which region or category they need to focus upon to improve their sales and to see their overall performance.

## Data
- Source: Kaggle – Sample Superstore dataset
- Rows: 9,994
- Years: 2014–2017
## Files and how to run:
steps
- create the database. click on the file-> new database 
- import the csv from data folder file -> import csv
- open the sql.pro in the analysis folder click on execute button.  file-> open project(browse to data folder find sql.pro file)
## Questions Answered
1. How many unique orders, total sales and total profit?
2. What are the total sales and profit per Region, highest sales first?
3. Which are the top 5 Sub-Categories by profit?
4. Which Sub-Categories are losing money (total profit below 0)?
5. Who are the top 10 customers by sales?
6. Label each row’s discount as 'None' (0), 'Low' (under 0.2), 'Medium' (under 0.4) or 'High'. What’s the total profit per label?
7. How many orders and how much in sales does each Ship Mode have?
8. What are the total sales per year? 

## Key Findings
- Total sales were 2.30M, and total profit was 286K.
- There were 5,009 unique orders.
- Sales increased from 484K (2014) to 733K (2017), with a dip in 2015.
- West is the strongest-performing region, while Central has the lowest profit despite generating higher sales than South.
- The most profitable sub-categories are Copiers, Phones, and Accessories.
- Tables, Supplies, and Bookcases operate at a loss. Orders with high discounts generated a loss of 123K, compared with a profit of 321K from orders with no discount.
- Pending Q5,Q7 needs to be rerun. 

## Recommendation
Next step: check whether Tables, Supplies and Bookcases are mostly sold at high discounts before changing discount rates.
