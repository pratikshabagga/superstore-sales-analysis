# Superstore Sales Analysis

## Business Problem
A store manager wants to understand their sales, profit and loss by region and category, so they can decide which region or category they need to focus upon to improve their sales and to see their overall performance.

## Data
- Source: Kaggle – Sample Superstore dataset
- Rows: 9,994
- Years: 2014–2017
## Files and how to run:
steps
- ✅Create the database. click on new database -> browse project1->data. Give your Database name Supeerstore
- ✅import the csv as table in database click on file -> import -> table from csv -> browse project1->data and click on the superstore csv file and click open and give name to your table Superstore 
- ✅Open Database (Ctrl+O) → go to project1 and open the .db file.
- ✅Go to the Execute SQL tab → click the folder icon at the top of the editor ("Open SQL file") → go to project1 → sql → open analysis.sql file.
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

 - The top customers in sales is  SM-20320	Sean Miller	25043.05 sales follwed by TC-20980	Tamara Chand	19052.218 and the customer who is at tenth is  CC-12370	Christopher Conant	12129.072
- Out of four Ship mode the Standard Class	has 2994 orders shipped of 1.358M in sales


## Recommendation
Next step: check whether Tables, Supplies and Bookcases are mostly sold at high discounts before changing discount rates.
