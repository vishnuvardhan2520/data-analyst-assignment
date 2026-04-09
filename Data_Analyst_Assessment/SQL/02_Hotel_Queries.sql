-- 1. Last booked room_no per user [cite: 3]
SELECT user_id, room_no FROM bookings 
WHERE (user_id, booking_date) IN (SELECT user_id, MAX(booking_date) FROM bookings GROUP BY user_id);

-- 2. Nov 2021 Total Billing [cite: 4]
SELECT b.booking_id, SUM(bc.item_quantity * i.item_rate) as total_bill 
FROM bookings b 
JOIN booking_commercials bc ON b.booking_id = bc.booking_id 
JOIN items i ON bc.item_id = i.item_id 
WHERE b.booking_date BETWEEN '2021-11-01' AND '2021-11-30 23:59:59' 
GROUP BY b.booking_id;

-- 3. Oct 2021 Bills > 1000 [cite: 5]
SELECT bill_id, SUM(bc.item_quantity * i.item_rate) as amount 
FROM booking_commercials bc 
JOIN items i ON bc.item_id = i.item_id 
WHERE bc.bill_date BETWEEN '2021-10-01' AND '2021-10-31 23:59:59' 
GROUP BY bill_id HAVING amount > 1000;

-- 4. Most/Least ordered item each month (2021) [cite: 6]
WITH MonthlyStats AS (
    SELECT MONTH(bill_date) as month, item_id, SUM(item_quantity) as qty
    FROM booking_commercials WHERE YEAR(bill_date) = 2021 GROUP BY 1, 2
)
SELECT month, item_id, qty, 
       RANK() OVER(PARTITION BY month ORDER BY qty DESC) as rank_high,
       RANK() OVER(PARTITION BY month ORDER BY qty ASC) as rank_low
FROM MonthlyStats;