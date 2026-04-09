#For every user in the system, get the user_id and last booked room_no 
SELECT user_id, room_no 
FROM (SELECT user_id, room_no,
ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY booking_date DESC) AS rn
FROM bookings) t 
WHERE rn = 1; 

#Get booking_id and total billing amount of every booking created in November, 2021 
SELECT b.booking_id, 
	   SUM(bc.item_quality * i.item_rate) AS total_bill 
FROM bookings b 
JOIN booking_commercials bc ON b.booking_id = bc.booking_id 
JOIN items i ON bc.item_id = i.item_id 
WHERE MONTH(b.booking_date) = 11 AND YEAR(b.booking_date) = 2021
GROUP BY b.booking_id;

#Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT bill_id, 
	   SUM(bc.item_quality * i.item_rate) AS total_bill 
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id 
WHERE MONTH(bc.bill_date) = 10 AND YEAR(bc.bill_date) = 2021
GROUP BY bill_id
HAVING SUM(bc.item_quality * i.item_rate) > 1000;

#Determine the most ordered and least ordered item of each month of year 2021
WITH item_orders AS (
    SELECT 
        MONTH(bc.bill_date) AS month,
        i.item_name,
        SUM(bc.item_quality) AS total_qty,
        RANK() OVER (PARTITION BY MONTH(bc.bill_date) ORDER BY SUM(bc.item_quality) DESC) AS rnk_desc,
        RANK() OVER (PARTITION BY MONTH(bc.bill_date) ORDER BY SUM(bc.item_quality) ASC) AS rnk_asc
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), i.item_name
)
SELECT *
FROM item_orders
WHERE rnk_desc = 1 OR rnk_asc = 1;

#Find the customers with the second highest bill value of each month of year 2021
WITH bill_data AS (
    SELECT 
        MONTH(bc.bill_date) AS month,
        b.user_id,
        bc.bill_id,
        SUM(bc.item_quality * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), b.user_id, bc.bill_id
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS rnk
    FROM bill_data
)
SELECT *
FROM ranked
WHERE rnk = 2;