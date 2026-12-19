USE nexamart_analytics;

INSERT INTO date_dimension (
    date_key,
    calendar_date,
    day_number,
    day_name,
    month_number,
    month_name,
    quarter_number,
    year_number,
    week_number
)
WITH RECURSIVE date_series AS (
    SELECT DATE('2024-01-01') AS calendar_date

    UNION ALL

    SELECT DATE_ADD(calendar_date, INTERVAL 1 DAY)
    FROM date_series
    WHERE calendar_date < '2026-12-31'
)
SELECT
    DATE_FORMAT(calendar_date, '%Y%m%d') + 0,
    calendar_date,
    DAY(calendar_date),
    DAYNAME(calendar_date),
    MONTH(calendar_date),
    MONTHNAME(calendar_date),
    QUARTER(calendar_date),
    YEAR(calendar_date),
    WEEK(calendar_date, 3)
FROM date_series;

SET SESSION cte_max_recursion_depth = 2000;

SELECT
    COUNT(*) AS total_dates,
    MIN(calendar_date) AS first_date,
    MAX(calendar_date) AS last_date
FROM date_dimension;

USE nexamart_analytics;

SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'stores', COUNT(*) FROM stores
UNION ALL
SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'returns', COUNT(*) FROM returns
UNION ALL
SELECT 'inventory_snapshots', COUNT(*) FROM inventory_snapshots
UNION ALL
SELECT 'stock_movements', COUNT(*) FROM stock_movements
UNION ALL
SELECT 'purchase_orders', COUNT(*) FROM purchase_orders
UNION ALL
SELECT 'shipments', COUNT(*) FROM shipments
UNION ALL
SELECT 'date_dimension', COUNT(*) FROM date_dimension;

USE nexamart_analytics;

SELECT
    COUNT(*) AS total_customers,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(customer_id IS NULL) AS missing_customer_ids
FROM customers;


SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_id) AS unique_products,
    SUM(product_id IS NULL) AS missing_product_ids
FROM products;

SELECT
    COUNT(*) AS total_stores,
    COUNT(DISTINCT store_id) AS unique_stores,
    SUM(store_id IS NULL) AS missing_store_ids
FROM stores;

SELECT
    COUNT(*) AS total_orders,
    SUM(c.customer_id IS NULL) AS unmatched_customer_ids
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id;
    
    SELECT
    COUNT(*) AS total_orders,
    SUM(s.store_id IS NULL) AS unmatched_store_ids
FROM orders o
LEFT JOIN stores s
    ON o.store_id = s.store_id;
    SELECT
    COUNT(*) AS total_order_items,
    SUM(o.order_id IS NULL) AS unmatched_order_ids
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id;
    
    SELECT
    COUNT(*) AS total_order_items,
    SUM(p.product_id IS NULL) AS unmatched_product_ids
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id;
    USE nexamart_analytics;

UPDATE shipments
SET shipped_date = NULL
WHERE shipped_date = '';

UPDATE shipments
SET delivered_date = NULL
WHERE delivered_date = '';

ALTER TABLE shipments
MODIFY shipped_date DATE NULL,
MODIFY delivered_date DATE NULL;
DESCRIBE shipments;

SELECT
    SUM(shipped_date = '') AS blank_shipped_dates,
    SUM(delivered_date = '') AS blank_delivered_dates
FROM shipments;
ALTER TABLE shipments
MODIFY shipped_date DATE NULL,
MODIFY delivered_date DATE NULL;

DESCRIBE shipments;
SELECT
    shipment_status,
    COUNT(*) AS total_shipments,
    SUM(shipped_date IS NULL) AS missing_shipped_dates,
    SUM(delivered_date IS NULL) AS missing_delivered_dates
FROM shipments
GROUP BY shipment_status;
SELECT
    COUNT(*) AS total_payments,
    COUNT(DISTINCT payment_id) AS unique_payment_ids,
    SUM(o.order_id IS NULL) AS unmatched_order_ids
FROM payments p
LEFT JOIN orders o
    ON p.order_id = o.order_id;
    SELECT
    o.order_status,
    COUNT(*) AS total_orders,
    COUNT(p.payment_id) AS orders_with_payments
FROM orders o
LEFT JOIN payments p
    ON o.order_id = p.order_id
GROUP BY o.order_status;

USE nexamart_analytics;

SELECT
    COUNT(*) AS orders_without_items
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE oi.order_id IS NULL;
SELECT
    order_id,
    COUNT(*) AS payment_count
FROM payments
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY payment_count DESC
LIMIT 10;

SELECT
    o.order_status,
    p.payment_status,
    COUNT(*) AS record_count
FROM orders o
INNER JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    o.order_status,
    p.payment_status
ORDER BY
    o.order_status,
    p.payment_status;
    
    SELECT
    COUNT(*) AS cancelled_successful_payments
FROM orders o
INNER JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Cancelled'
  AND p.payment_status = 'Successful';
  
  SELECT
    COUNT(DISTINCT o.order_id) AS cancelled_paid_orders,
    COUNT(DISTINCT oi.order_item_id) AS related_order_items,
    COUNT(DISTINCT r.return_id) AS related_returns,
    COALESCE(SUM(r.refund_amount), 0) AS total_refund_amount
FROM orders o
INNER JOIN payments p
    ON o.order_id = p.order_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN returns r
    ON oi.order_item_id = r.order_item_id
WHERE o.order_status = 'Cancelled'
  AND p.payment_status = 'Successful';
  
  SELECT
    COUNT(DISTINCT oi.order_item_id) AS total_order_items,
    COUNT(DISTINCT r.order_item_id) AS items_with_returns,
    COUNT(DISTINCT CASE
        WHEN r.return_id IS NULL THEN oi.order_item_id
    END) AS items_without_returns
FROM orders o
INNER JOIN payments p
    ON o.order_id = p.order_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN returns r
    ON oi.order_item_id = r.order_item_id
WHERE o.order_status = 'Cancelled'
  AND p.payment_status = 'Successful';
  
  SELECT
    COUNT(*) AS total_returns,
    COUNT(DISTINCT r.return_id) AS unique_return_ids,
    SUM(oi.order_item_id IS NULL) AS unmatched_order_item_ids
FROM returns r
LEFT JOIN order_items oi
    ON r.order_item_id = oi.order_item_id;
    
    SELECT
    COUNT(*) AS total_returns,
    SUM(refund_amount IS NULL) AS missing_refund_amounts,
    MIN(refund_amount) AS minimum_refund,
    MAX(refund_amount) AS maximum_refund,
    ROUND(SUM(refund_amount), 2) AS total_refund_amount
FROM returns;

SELECT
    COUNT(*) AS total_returns,
    SUM(r.refund_amount > oi.net_amount) AS refunds_above_item_value,
    MAX(r.refund_amount - oi.net_amount) AS maximum_excess_refund
FROM returns r
JOIN order_items oi
    ON r.order_item_id = oi.order_item_id;
    
    SELECT
    COUNT(*) AS total_inventory_records,
    COUNT(DISTINCT snapshot_id) AS unique_snapshot_ids,
    SUM(snapshot_id IS NULL) AS missing_snapshot_ids,
    SUM(product_id IS NULL) AS missing_product_ids,
    SUM(store_id IS NULL) AS missing_store_ids,
    SUM(stock_qty < 0) AS negative_stock_records
FROM inventory_snapshots;

SELECT
    COUNT(*) AS total_movements,
    COUNT(DISTINCT movement_id) AS unique_movement_ids,
    SUM(movement_id IS NULL) AS missing_movement_ids,
    SUM(product_id IS NULL) AS missing_product_ids,
    SUM(store_id IS NULL) AS missing_store_ids,
    SUM(quantity <= 0) AS non_positive_quantity
FROM stock_movements;

SELECT
    COUNT(*) AS total_purchase_orders,
    COUNT(DISTINCT po_id) AS unique_po_ids,
    SUM(po_id IS NULL) AS missing_po_ids,
    SUM(supplier_id IS NULL) AS missing_supplier_ids,
    SUM(product_id IS NULL) AS missing_product_ids,
    SUM(ordered_qty <= 0) AS invalid_ordered_qty,
    SUM(received_qty < 0) AS negative_received_qty,
    SUM(received_qty > ordered_qty) AS over_received_orders
FROM purchase_orders;

SELECT
    po_status,
    COUNT(*) AS total_orders,
    SUM(actual_delivery_date IS NULL) AS missing_actual_dates,
    SUM(
        actual_delivery_date > expected_delivery_date
    ) AS delayed_orders,
    SUM(
        actual_delivery_date <= expected_delivery_date
    ) AS on_time_or_early_orders
FROM purchase_orders
GROUP BY po_status
ORDER BY total_orders DESC;
SELECT
    po_id,
    po_status,
    expected_delivery_date,
    actual_delivery_date,
    ordered_qty,
    received_qty
FROM purchase_orders
WHERE po_status = 'Pending'
LIMIT 10;
SELECT
    po_status,
    COUNT(*) AS total_records,
    SUM(actual_delivery_date IS NOT NULL) AS has_actual_date,
    SUM(received_qty = 0) AS zero_received,
    SUM(received_qty = ordered_qty) AS fully_received,
    SUM(received_qty < ordered_qty) AS partially_received
FROM purchase_orders
GROUP BY po_status;

SELECT
    po_status,
    COUNT(*) AS total_records,
    MIN(ordered_qty - received_qty) AS minimum_unreceived_qty,
    MAX(ordered_qty - received_qty) AS maximum_unreceived_qty,
    AVG(ordered_qty - received_qty) AS average_unreceived_qty
FROM purchase_orders
GROUP BY po_status;

SELECT
    COUNT(*) AS total_shipments,
    COUNT(DISTINCT shipment_id) AS unique_shipment_ids,
    SUM(o.order_id IS NULL) AS unmatched_order_ids
FROM shipments s
LEFT JOIN orders o
    ON s.order_id = o.order_id;
    
    USE nexamart_analytics;

SHOW TABLES;

SELECT
    COUNT(*) AS total_dates,
    MIN(calendar_date) AS first_date,
    MAX(calendar_date) AS last_date
FROM date_dimension;