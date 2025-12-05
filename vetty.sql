CREATE TABLE transactions (
    buyer_id INT,
    purchase_time TIMESTAMP,
    refund_time TIMESTAMP,
    store_id VARCHAR(10),
    item_id VARCHAR(10),
    gross_transaction_value DECIMAL(10,2)
);


CREATE TABLE items (
    store_id VARCHAR(10),
    item_id VARCHAR(10),
    item_category VARCHAR(50),
    item_name VARCHAR(50)
);


INSERT INTO transactions
(buyer_id, purchase_time, refund_time, store_id, item_id, gross_transaction_value)
VALUES
(3, '2019-09-19 21:19:06.544', NULL, 'a', 'a1', 58),
(12, '2019-12-10 20:10:14.324', '2019-12-15 23:19:06.544', 'b', 'b2', 475),
(3, '2020-09-01 23:59:46.561', '2020-09-02 21:22:06.331', 'f', 'f9', 33),
(2, '2020-04-30 21:19:06.544', NULL, 'd', 'd3', 250),
(1, '2020-10-22 20:22:06.531', NULL, 'f', 'f2', 91),
(8, '2020-04-16 11:20:22.214', NULL, 'e', 'e7', 24),
(5, '2019-09-23 12:09:35.542', '2019-09-27 02:55:02.114', 'g', 'g6', 61);



INSERT INTO items
(store_id, item_id, item_category, item_name)
VALUES
('a', 'a1', 'pants', 'denim pants'),
('a', 'a2', 'tops', 'blouse'),
('f', 'f1', 'table', 'coffee table'),
('f', 'f5', 'chair', 'lounge chair'),
('f', 'f6', 'chair', 'armchair'),
('d', 'd2', 'jewelry', 'bracelet'),
('b', 'b4', 'earphone', 'airpods');



/* =========================================================
   Q2. Number of stores with at least 5 orders in Oct 2020
   (here, we count all transactions, refunded or not)
   ========================================================= */
SELECT
    COUNT(*) AS stores_with_5_plus_orders_in_oct_2020
FROM (
    SELECT
        store_id,
        COUNT(*) AS num_orders
    FROM transactions
    WHERE purchase_time >= DATE '2020-10-01'
      AND purchase_time <  DATE '2020-11-01'
    GROUP BY store_id
) t
WHERE num_orders >= 5;

/*
This query calculates how many stores received at least five orders during October 2020. First, the inner query filters the transactions table to include only records where the purchase date falls between October 1 and October 31, 2020. It then groups these filtered transactions by store_id and counts how many orders each store received, producing a result with one row per store and a corresponding order count. The outer query takes this result and applies a condition to keep only those stores whose order count (num_orders) is five or more. Finally, it counts how many such stores exist and returns that number as stores_with_5_plus_orders_in_oct_2020. 
*/

