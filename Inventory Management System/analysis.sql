--Total Revenue Per Product--

SELECT 
    p.product_name,
    SUM(s.quantity_sold * p.selling_price) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;


--Profit Per Product

SELECT 
    p.product_name,
    SUM((p.selling_price - p.cost_price) * s.quantity_sold) AS total_profit
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_profit DESC;


--Low Stock Alert (Reorder Needed)

SELECT 
    p.product_name,
    i.stock_quantity,
    i.reorder_level
FROM inventory i
JOIN products p ON i.product_id = p.product_id
WHERE i.stock_quantity <= i.reorder_level;


--Top Selling Products

SELECT 
    p.product_name,
    SUM(s.quantity_sold) AS total_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 5;

--Inventory Value (Current Stock Worth)

SELECT 
    p.product_name,
    i.stock_quantity,
    (i.stock_quantity * p.cost_price) AS inventory_value
FROM inventory i
JOIN products p ON i.product_id = p.product_id;

--Sales Trend (Daily)

SELECT 
    DATE(sale_date) AS sale_day,
    SUM(quantity_sold) AS total_units_sold
FROM sales
GROUP BY sale_day
ORDER BY sale_day;

--Supplier Performance (Revenue Contribution)

SELECT 
    s.supplier_name,
    SUM(sa.quantity_sold * p.selling_price) AS revenue_generated
FROM sales sa
JOIN products p ON sa.product_id = p.product_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
GROUP BY s.supplier_name
ORDER BY revenue_generated DESC;

--Category Performance

SELECT 
    c.category_name,
    SUM(sa.quantity_sold * p.selling_price) AS total_revenue
FROM sales sa
JOIN products p ON sa.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name;