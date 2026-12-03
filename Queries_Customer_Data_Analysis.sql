use project_customer_segmentation;
select * from customer;
-- 1.How is the shopping distribution according to gender?
select gender, count(*) as Total_transactions from customer group by gender;
-- 2.Which gender did we sell more products to?
select gender,sum(quantity) as total_products from customer group by gender order by total_products desc;
-- 3.Which gender generated more revenue?
select gender,sum(quantity*price) as revenue from customer group by gender order by revenue desc;
-- 4.Distribution of purchase categories relative to other columns?
select gender,age,category,payment_method,sum(quantity) as products_sold from customer group by gender,age,category,payment_method;
-- 5.How is the shopping distribution according to age?
SELECT
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END AS age_group,
COUNT(*) AS total_purchases
FROM customer
GROUP BY age_group;
-- 6.Which age cat did we sell more products to?
SELECT
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END AS age_group,
sum(quantity) AS products_sold
FROM customer
GROUP BY age_group order by products_sold desc;
-- 7.Which age cat generated more revenue?
SELECT
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END AS age_group,
sum(price*quantity)  AS revenue
FROM customer
GROUP BY age_group order by revenue desc;
-- 8.Distribution of purchase categories relative to other columns?
SELECT
CASE
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END AS age_group,
category,
COUNT(*) AS total_purchases
FROM customer
GROUP BY age_group, category;
-- 9.Does the payment method have a relation with other columns?
select payment_method,gender,count(*) as total_purchase from customer group by payment_method,gender; -- payment_method according to gender.
select payment_method,age,count(*) as total_purchase from customer group by payment_method,age; -- payment_method according to age.
select payment_method,category,count(*) as total_purchase from customer group by payment_method,category; -- payment_method according to category.
-- 10.How is the distribution of the payment method?
select payment_method,count(*) as total_purchase from customer group by payment_method;

