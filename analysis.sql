-- E-commerce Supply Chain Analysis Queries (PostgreSQL)

-- Q1: Which products are currently out of stock?
SELECT p.product_name, w.warehouse_name
FROM inventory i
JOIN products p ON i.product_id = p.product_id
JOIN warehouses w ON i.warehouse_id = w.warehouse_id
WHERE i.quantity_on_hand = 0;

-- Q2: Which products are below their "reorder level"?
SELECT p.product_name, i.quantity_on_hand, p.reorder_level, s.supplier_name
FROM inventory i
JOIN products p ON i.product_id = p.product_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
WHERE i.quantity_on_hand < p.reorder_level;

-- Q3: Top 5 most profitable products based on total sales value
SELECT p.product_name, SUM(o.quantity * p.unit_price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

-- Q4: Average delivery time (in days) per shipping carrier
SELECT shipping_carrier, 
       ROUND(AVG(delivery_date - shipment_date), 2) AS avg_delivery_days
FROM shipments
WHERE delivery_date IS NOT NULL
GROUP BY shipping_carrier;

-- Q5: Which supplier provides the most products (by unique product count)?
SELECT s.supplier_name, COUNT(p.product_id) AS product_count
FROM suppliers s
JOIN products p ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_name
ORDER BY product_count DESC;

-- Q6: Warehouse Utilization (Percentage of capacity used)
-- Note: Assuming each product unit takes 1 capacity unit for simplicity
SELECT w.warehouse_name, 
       SUM(i.quantity_on_hand) AS total_items, 
       w.capacity,
       ROUND((SUM(i.quantity_on_hand)::DECIMAL / w.capacity) * 100, 2) AS utilization_pct
FROM warehouses w
JOIN inventory i ON w.warehouse_id = i.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name, w.capacity;

-- Q7: Slow-moving inventory (Products with no orders in the last 30 days)
SELECT p.product_name
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id AND o.order_date > CURRENT_DATE - INTERVAL '30 days'
WHERE o.order_id IS NULL;

-- Q8: Supplier Performance (Avg time from Order to Shipment)
SELECT s.supplier_name, 
       ROUND(AVG(sh.shipment_date - o.order_date), 2) AS avg_days_to_ship
FROM suppliers s
JOIN products p ON s.supplier_id = p.supplier_id
JOIN orders o ON p.product_id = o.product_id
JOIN shipments sh ON o.order_id = sh.order_id
GROUP BY s.supplier_name
ORDER BY avg_days_to_ship ASC;
