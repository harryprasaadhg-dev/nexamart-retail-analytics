USE nexamart_analytics;

DELETE FROM shipments;

SELECT COUNT(*) AS total_shipments
FROM shipments ;
USE nexamart_analytics;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT shipment_id) AS unique_shipments,
    SUM(shipped_date = '') AS blank_shipped_dates,
    SUM(delivered_date = '') AS blank_delivered_dates
FROM shipments;

SELECT shipment_status, COUNT(*) AS total
FROM shipments
GROUP BY shipment_status;

SELECT
    shipment_status,
    COUNT(*) AS total_shipments,
    SUM(shipped_date = '') AS blank_shipped_dates,
    SUM(delivered_date = '') AS blank_delivered_dates
FROM shipments
GROUP BY shipment_status;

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
DESCRIBE date_dimension;

USE nexamart_analytics;

SHOW TABLES;