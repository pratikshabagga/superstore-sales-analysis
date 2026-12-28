# Superstore Sales Analysis

## Business Problem
A store manager wants to understand their sales, profit and loss by region and category, so they can decide which region or category they need to focus upon to improve their sales and to see their overall performance.

## Data
- Source: Kaggle – Sample Superstore dataset
- Rows: 9,994
- Years: 2014–2017
## Files and how to run:
- data/superstore.csv: raw data (9,994 rows)
- sql/analysis.sql: the 8 analysis queries
- README.md: this file
Execute steps
- Create the database. click on new database -> browse project1->data. Give your Database name Superstore
- import the csv as table in database click on file -> import -> table from csv -> browse project1->data and click on the superstore csv file and click open and give name to your table Superstore and check the checkbox import the CSV with "Column names in first line" ticked and click open
- click Write Changes (Ctrl+S).
- Go to the Execute SQL tab → click the folder icon at the top of the editor ("Open SQL file") → go to project1 → sql → open analysis.sql file.
- click Execute all (F5).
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

- Sean Miller was the top customer with 25.0K in sales, followed by Tamara Chand (19.1K) and Raymond Buch (15.1K).
- Standard Class carried about 60% of orders (2,994 of 5,009) and 1.36M in sales.
## Recommendation
Next step: check whether Tables, Supplies and Bookcases are mostly sold at high discounts before changing discount rates.
