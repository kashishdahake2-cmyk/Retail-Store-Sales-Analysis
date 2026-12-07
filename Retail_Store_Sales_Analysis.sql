 -- PROJECT: RETAIL STORE SALES ANALYSIS
 -- TOOL: MySQL WORKBEANCH
 -- DATABASE: retail_analysis
 -- OBJECTIVE: 
 -- To analyze sales, revenue, profit,
 -- customers, products, and payment methods. 
 
 -- 1. OVERALL SALES PERFORMANCE

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * p.selling_price) AS total_revenue,
    SUM(oi.quantity * (p.selling_price - p.cost_price)) AS total_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'; 

-- 2. PRODUCT-WISE REVENUE

SELECT
    p.product_name,
    SUM(oi.quantity * p.selling_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- 3. CATEGORY-WISE REVENUE

SELECT
    p.category,
    SUM(oi.quantity * p.selling_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 4. CITY-WISE REVENUE

SELECT
    c.city,
    SUM(oi.quantity * p.selling_price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY total_revenue DESC;

-- 5 PAYMENT METHOD ANALYSIS
 SELECT
      payment_method,
      COUNT(*) AS total_payments,
      SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_amount DESC;


-- 6. CUSTOMER-WISE SPENDING

SELECT
    c.customer_name,
    SUM(oi.quantity * p.selling_price) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spending DESC;


-- 7. CUSTOMER-WISE ORDER COUNT

SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_orders DESC;

-- 8. MONTHLY SALES ANALYSIS

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * p.selling_price) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY sales_month
ORDER BY sales_month; 

-- 9. MONTHLY PROFIT ANALYSIS

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * (p.selling_price - p.cost_price)) AS monthly_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY sales_month
ORDER BY sales_month;

-- 10. OVERALL PROFIT MARGIN

SELECT
    SUM(oi.quantity * (p.selling_price - p.cost_price)) /
    SUM(oi.quantity * p.selling_price) * 100 AS profit_margin
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered';






