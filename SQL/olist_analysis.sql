-- 1. Menampilkan seluruh tabel dalam database

SELECT
    name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;

-- 2. Melihat struktur tabel orders

PRAGMA table_info(orders);

-- 3. Menampilkan 10 data pertama dari tabel orders

SELECT *
FROM orders
LIMIT 10;

-- 4. Menghitung jumlah seluruh pesanan

SELECT
    COUNT(*) AS total_orders
FROM orders;

-- 5. Menghitung jumlah pesanan berdasarkan status

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 6. Menghitung jumlah pelanggan unik

-- customer_id dibuat baru untuk tiap order, jadi pakai customer_unique_id

SELECT
    COUNT(DISTINCT c.customer_unique_id) AS total_customers
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id;

-- 7. Menghitung total nilai pembayaran

SELECT
    SUM(payment_value) AS total_payment_value
FROM order_payments;

-- 8. Menghitung jumlah transaksi berdasarkan metode pembayaran

SELECT
    payment_type,
    COUNT(*) AS total_transactions
FROM order_payments
GROUP BY payment_type
ORDER BY total_transactions DESC;

-- 9. Menghitung rata-rata nilai pembayaran per pesanan

SELECT
    SUM(payment_value) / COUNT(DISTINCT order_id) AS average_order_value
FROM order_payments;

-- 10. Menampilkan 10 produk dengan penjualan terbanyak

SELECT
    product_id,
    COUNT(*) AS total_items
FROM order_items
GROUP BY product_id
ORDER BY total_items DESC
LIMIT 10;

-- 11. Menghitung nilai penjualan berdasarkan kategori produk

SELECT
    p.product_category_name,
    SUM(oi.price) AS total_sales
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_sales DESC
LIMIT 10;

-- 12. Menghitung jumlah pesanan setiap bulan

SELECT
    strftime('%Y-%m', order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;

-- 13. Menghitung rata-rata jumlah item per pesanan

SELECT
    COUNT(*) * 1.0 / COUNT(DISTINCT order_id) AS avg_items_per_order
FROM order_items;

-- 14. Menghitung rata-rata waktu pengiriman

SELECT
    ROUND(
        AVG(
            julianday(order_delivered_customer_date) -
            julianday(order_purchase_timestamp)
        ), 2
    ) AS avg_delivery_days
FROM orders
WHERE
    order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL;

-- 15. Menganalisis ketepatan waktu pengiriman

SELECT
    CASE
        -- Dibandingkan per tanggal, karena estimasi tercatat jam 00:00:00
        WHEN date(order_delivered_customer_date) <= date(order_estimated_delivery_date)
            THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_orders
FROM orders
WHERE
    order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
    AND order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_status;

-- 16. Sepuluh pelanggan dengan pesanan terbanyak

SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC
LIMIT 10;

-- 17. Distribusi pelanggan berdasarkan negara bagian

SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC
LIMIT 10;

-- 18. Sepuluh penjual dengan jumlah item terbanyak

SELECT
    seller_id,
    COUNT(*) AS total_items
FROM order_items
GROUP BY seller_id
ORDER BY total_items DESC
LIMIT 10;

-- 19. Distribusi penjual berdasarkan negara bagian

SELECT
    seller_state,
    COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC
LIMIT 10;

-- 20. Distribusi skor ulasan pelanggan

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;

-- 21. Menghitung rata-rata skor ulasan

SELECT
    ROUND(AVG(review_score), 2) AS average_review_score
FROM order_reviews;

-- 22. Memeriksa tanggal pembelian yang kosong

SELECT
    COUNT(*) AS missing_purchase_date
FROM orders
WHERE order_purchase_timestamp IS NULL;

-- 23. Memeriksa duplikasi order_id

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 24. Membandingkan skor ulasan pesanan tepat waktu dan terlambat
-- Definisi terlambat disamakan dengan query 15 (dibandingkan per tanggal)

SELECT
    CASE
        WHEN date(o.order_delivered_customer_date) <= date(o.order_estimated_delivery_date)
            THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_reviews,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM orders o
JOIN order_reviews r
    ON o.order_id = r.order_id
WHERE
    o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
    AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY delivery_status;
