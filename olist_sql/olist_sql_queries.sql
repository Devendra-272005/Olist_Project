create database oliest;
use oliest;
DROP TABLE IF EXISTS olist_orders_cleaned;

CREATE TABLE olist_dataset(
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME,
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATETIME,
    price DOUBLE,
    freight_value DOUBLE,
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state CHAR(2),
    payment_sequential INT,
    payment_type VARCHAR(20),
    payment_installments INT,
    payment_value DOUBLE,
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state CHAR(2),
    purchase_date DATE,
    purchase_month VARCHAR(7),
    purchase_year INT,
    item_revenue DOUBLE,
    delivery_time INT,
    delay_against_estimated INT
);


USE oliest;
SELECT COUNT(*) FROM olist_orders;
select count(distinct order_id) from olist_orders;
select sum(item_revenue) from olist_orders;
select avg(item_revenue) from olist_orders;
select product_category_name,sum(item_revenue) as revenue from olist_orders group by product_category_name order by revenue desc limit 10;
select product_category_name,count(*) as total_orders from olist_orders group by product_category_name order by total_orders desc limit 10;
select product_category_name,avg(delivery_time) as delivery_time from olist_orders group by product_category_name order by delivery_time ASC limit 10 ;
select purchase_month,sum(item_revenue) as revenue from olist_orders group by purchase_month order by purchase_month;
select purchase_year,sum(item_revenue) as revenue from olist_orders group by purchase_year order by purchase_year;
select purchase_month,sum(item_revenue) as revenue from olist_orders group by purchase_month order by revenue  desc limit 5;
select seller_id,sum(item_revenue) as revenue from olist_orders group by seller_id order by revenue desc limit 10;
select customer_state,sum(item_revenue) as revenue from olist_orders group by customer_state order by revenue desc limit 10;
select  customer_state,avg(delivery_time) as DT from olist_orders group by customer_state order by DT desc limit 10;
select  customer_state,avg(delivery_time) as DT from olist_orders group by customer_state order by DT ASC limit 10;
select case when delay_against_estimated > 0 then "late delivery" when delay_against_estimated < 0 then "Early delivery" else "On Time" end as delay_status,count(*) as total_orders,sum(item_revenue) as revenue from olist_orders group by delay_status order by revenue desc;

