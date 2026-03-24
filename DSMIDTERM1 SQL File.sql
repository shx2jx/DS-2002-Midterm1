CREATE DATABASE hospitality_dw;
USE hospitality_dw;
CREATE TABLE dim_customer (
    customer_key INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100)
);
CREATE TABLE dim_hotel (
    hotel_key INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    city VARCHAR(100),
    country VARCHAR(100),
    rating INT
);
CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE,
    year INT,
    month INT,
    day INT
);
CREATE TABLE fact_bookings (
    booking_id INT PRIMARY KEY,
    customer_key INT,
    hotel_key INT,
    booking_date_key INT,
    checkin_date_key INT,
    checkout_date_key INT,
    total_price DECIMAL(10,2),
    nights INT,

    FOREIGN KEY (customer_key) REFERENCES dim_customer(customer_key),
    FOREIGN KEY (hotel_key) REFERENCES dim_hotel(hotel_key),
    FOREIGN KEY (booking_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (checkin_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (checkout_date_key) REFERENCES dim_date(date_key)
);
INSERT INTO dim_customer VALUES
(101, 'John', 'Doe', 'john@example.com', 'NYC'),
(102, 'Jane', 'Smith', 'jane@example.com', 'LA'),
(103, 'Alice', 'Brown', 'alice@example.com', 'Chicago'),
(104, 'Bob', 'Lee', 'bob@example.com', 'Houston'),
(105, 'Emma', 'Davis', 'emma@example.com', 'Miami');

SELECT 
    h.hotel_name,
    SUM(f.total_price) AS total_revenue,
    SUM(f.nights) AS total_nights
FROM fact_bookings f
JOIN dim_hotel h ON f.hotel_key = h.hotel_key
GROUP BY h.hotel_name
ORDER BY total_revenue DESC;