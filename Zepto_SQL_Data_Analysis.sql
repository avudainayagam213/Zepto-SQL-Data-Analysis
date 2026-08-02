
/* Phase 1 - Understanding the dataset */

/*1) how many rows in the table*/

select
count(*) as no_of_rows
from zepto_dataset

/*2) what are the datatypes and name of all column*/
select 
column_name,
DATA_TYPE,
character_maximum_length,
is_nullable
from INFORMATION_SCHEMA.columns
where table_name = 'zepto_dataset'


/*3) how many column in the table*/
select
Count(column_name) as total_no_column
From INFORMATION_SCHEMA.columns

/*4) Does every row have a unique product_id?*/
select
count(product_id) as duplicates
from zepto_dataset
GROUP BY PRODUCT_ID
Having count(product_id) > 1

/*5) Are there any NULL values in any column*/
Select
sum(case when category is null then 1 else 0 END) as category_nulls,
sum(case when name is null then 1 else 0 END) as name_nulls,
sum(case when mrp is null then 1 else 0 END) as mrp_nulls,
sum(case when discountPercent is null then 1 else 0 END) as discountPercent_nulls,
sum(case when availableQuantity is null then 1 else 0 END) as availableQuantity_nulls,
sum(case when discountedSellingPrice is null then 1 else 0 END) as discountedSellingPrice_nulls,
sum(case when weightInGms is null then 1 else 0 END) as weightInGms_nulls,
sum(case when outOfStock is null then 1 else 0 END) as outOfStock_nulls,
sum(case when quantity is null then 1 else 0 END) as quantity_nulls,
sum(case when product_id is null then 1 else 0 END) as product_id_nulls
from zepto_dataset

/*Phase 5 - exploratory data analysiS*/

/*6) Are there duplicate product names? If yes,are they actually different products (for example, different weights)?*/
SELECT
    Category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightInGms,
    outOfStock,
    quantity,
    COUNT(*) AS duplicate_count
FROM zepto_dataset
GROUP BY
    Category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightInGms,
    outOfStock,
    quantity
HAVING COUNT(*) > 1;



/*7) Are there any negative values in:MRP,Selling Price,Weight,Quantity*/

select
*
from zepto_dataset
where mrp < 0 or discountedSellingPrice < 0 or weightingms < 0 or quantity < 0

/*8) Are there products where the selling price is greater than the MRP?*/
select
*
from zepto_dataset
where discountedsellingprice > mrp

/*9) Are there products with a discount percentage outside the expected range (for example, less than 0 or unusually high)?*/
select
*
from zepto_dataset
where discountpercent <0 or discountpercent > 80




/*10) How many distinct categories are there? */
SELECT COUNT(DISTINCT category) as no_of_categories
FROM zepto_dataset;

/*11) How many products belong to each category?*/
select
category,
count(name) as no_of_products
FROM zepto_dataset
group by category

/*12) Which category has the largest product catalog? & Which category has the smallest product catalog?*/
WITH category_count AS (
    SELECT
        category,
        COUNT(*) AS no_of_products
    FROM zepto_dataset
    GROUP BY category
)
SELECT *,
       RANK() OVER (ORDER BY no_of_products DESC) AS ranks
FROM category_count;



/*Phase 4 :Business Analysis*/

/*13) Which categories generate the highest average selling price?*/

SELECT top 1
    Category,
    AVG(discountedSellingPrice) AS avg_selling_price
FROM zepto_dataset
GROUP BY Category
ORDER BY avg_selling_price DESC;


/* 14) Which categories offer the highest average discount?*/

SELECT TOP 1
    Category,
    AVG(discountPercent) AS avg_discount_price,
    AVG(discountedSellingPrice) AS avg_selling_price
FROM zepto_dataset
GROUP BY Category
ORDER BY avg_discount_price DESC;


/*15) Which category contributes the highest total inventory value*/

select top 1
category,
sum(availablequantity * discountedsellingprice/100) as inventory_value
FROM zepto_dataset
Group by category
order by inventory_value desc



/*16) Which products have the biggest price reduction?*/
Select TOP 1
*,
(mrp - discountedsellingprice)/100 as price_reduction
from zepto_dataset
ORDER BY price_reduction DESC


/*17) Which categories have the widest price range?*/

SELECT top 1
category,
(max(discountedsellingprice) - min(discountedsellingprice))/100 as price_range
from zepto_dataset
Group by category
order by price_range desc


/*18) Which categories have the highest percentage of products currently out of stock?*/


Select top 1
category,
sum( case when outofstock = 1 then 1 else 0 end) *100 /count(*)  as percent_outofstock
from zepto_dataset
group by category
order by percent_outofstock desc


/* 19) How many products in each category have no discount?*/

select
category,
count(category) as no_of_products_zero_discount
from zepto_dataset
where discountPercent = 0
group by category


/* 20) Rank all categories by average selling price.*/
with avg_sellingprice as
(
 select
 category,
 avg(discountedsellingprice)/100 as avg_price
 from zepto_dataset
 group by category
)
select
category,
avg_price,
dense_rank()over(order by avg_price desc) as rank_avg_price
from avg_sellingprice

/*21) Find the Top 3 most expensive products within each category */
with expensive_products as
(
select
category,
name,
discountedsellingprice/100 as selling_price,
dense_rank()over(partition by category order by discountedsellingprice desc) as rank_by_price
From zepto_dataset
)

select
e.category,
e.name,
e.selling_price,
e.rank_by_price
From expensive_products as e
where e.rank_by_price < 4

/*22) Find products priced above their category average*/

SELECT
category,
NAME,
discountedsellingprice /100 as selling_price
from zepto_dataset as a
where discountedsellingprice >  (select avg(discountedsellingprice) From zepto_dataset as b where b.category = a.category)
order by category


/*23) Which products contribute to the top 20% of prices in their category?*/

with sellingprice as
(select 
category,
name,
discountedsellingprice,
ntile(5) over(partition by category order by discountedSellingPrice desc) as top_20_percent_sellingprice
from zepto_dataset)
select
a.category,
a.name,
a.discountedSellingPrice /100 as selling_price
from sellingprice as a
where top_20_percent_sellingprice = 1


/*24) Divide products into Premium, Mid-range and Budget based on selling price*/
with new_sellingprice as(
select
category,
name,
discountedsellingprice,
ntile(3) over(partition by category order by discountedSellingPrice desc) as selling_price
from zepto_dataset)

select
a.category,
a.name,
a.discountedsellingprice/100 as sellingprice,
case a.selling_price
when 1 then 'premium'
when 2 then 'mid-range'
else 'budget'
end price_segment
from new_sellingprice as a
order by a.category desc
 

/*25) Generate a category-wise performance report.*/

Select
category,
Count(name) as total_no_of_product,
avg(discountedSellingPrice)/100 as avg_selling_price,
Avg(discountpercent) as avg_discount_percent,
CAST(SUM(CASE WHEN outOfStock = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(5,2)) as out_of_stock_percentage
From zepto_dataset
group by category
order by category












