-- Total Orders & Revenue

SELECT 
    COUNT(*) AS total_orders,
    SUM(delivery_fee) AS total_revenue
FROM orders;


--Delivery Success Rate

SELECT 
    COUNT(CASE WHEN status = 'Delivered' THEN 1 END) * 100.0 / COUNT(*) AS success_rate
FROM orders;

-- Average Delivery Time (minutes)
 
SELECT 
    AVG((julianday(dropoff_time) - julianday(pickup_time)) * 24 * 60) AS avg_delivery_minutes
FROM deliveries
WHERE delivery_status = 'Completed';


-- Top Performing Riders

SELECT 
    r.rider_name,
    COUNT(del.delivery_id) AS total_deliveries
FROM deliveries del
JOIN riders r ON del.rider_id = r.rider_id
WHERE delivery_status = 'Completed'
GROUP BY r.rider_name
ORDER BY total_deliveries DESC;


--Orders by City

SELECT 
    c.city,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city;


--Revenue by City

SELECT 
    c.city,
    SUM(o.delivery_fee) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city;


--Delayed Deliveries

SELECT 
    order_id,
    pickup_time,
    dropoff_time,
    (julianday(dropoff_time) - julianday(pickup_time)) * 24 * 60 AS delivery_minutes
FROM deliveries
WHERE (julianday(dropoff_time) - julianday(pickup_time)) * 24 * 60 > 30;


--Pending Orders

SELECT * 
FROM orders
WHERE status = 'Pending';


--Daily Order Trend

SELECT 
    order_date,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_date
ORDER BY order_date;