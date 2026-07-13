create database cab_booking;
CREATE TABLE drivers (
 driver_id INT PRIMARY KEY,
 name VARCHAR(50),
 city VARCHAR(50),
 rating DECIMAL(2,1),
 total_trips INT,
 status VARCHAR(20)
);
CREATE TABLE customers (
 customer_id INT PRIMARY KEY,
 name VARCHAR(50),
 city VARCHAR(50)
);
use cab_booking;
CREATE TABLE rides (
 ride_id INT PRIMARY KEY,
 customer_id INT,
 driver_id INT,
 pickup_location VARCHAR(100),
 drop_location VARCHAR(100),
 ride_date DATETIME,
 fare DECIMAL(10,2),
 distance_km DECIMAL(5,2),
 duration_min INT,
 status VARCHAR(20),
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);
show tables;
desc customers;
INSERT INTO drivers VALUES
(1, 'Amit', 'Delhi', 4.8, 120, 'active'),
(2, 'Ravi', 'Delhi', 4.2, 90, 'active'),
(3, 'Suresh', 'Noida', 3.9, 60, 'inactive');
insert into drivers values (4,'Anil Yadav', 'Delhi', 4.2, 600, 'Active'),
(7, 'Manoj Patel', 'Ahmedabad', 4.6, 980, 'Active'),
(8, 'Deepak Jain', 'Jaipur', 4.4, 720, 'Inactive'),
(9, 'Karan Mehta', 'Hyderabad', 4.8, 1300, 'Active'),
(10, 'Nitin Arora', 'Kolkata', 4.1, 500, 'Active');
INSERT INTO customers VALUES
(101, 'Neha', 'Delhi'),
(102, 'Rahul', 'Noida'),
(103, 'Priya', 'Delhi');
insert into customers value(104, 'Ankit Jain', 'Pune'),
(105, 'Pooja Singh', 'Chennai'),
(106, 'Ritika Mehta', 'Delhi'),
(107, 'Mohit Kumar', 'Ahmedabad'),
(108, 'Sneha Patel', 'Jaipur'),
(109, 'Aman Yadav', 'Hyderabad'),
(110, 'Kavita Arora', 'Kolkata');
INSERT INTO rides VALUES
(1001, 101, 1, 'CP', 'Karol Bagh', '2026-05-01 10:00:00', 250, 8.5, 25, 'completed'),
(1002, 102, 2, 'Noida 18', 'Noida 62', '2026-05-01 11:00:00', 180, 6.0, 20, 'completed'),
(1003, 103, 1, 'Dwarka', 'Airport', '2026-05-02 09:00:00', 350, 12.0, 30, 'completed'),
(1004, 101, 3, 'CP', 'Gurgaon', '2026-05-02 12:00:00', 400, 15.0, 40, 'cancelled');
insert into rides values 
(1006, 106, 6, 'Dwarka', 'Saket',
 '2025-06-06 16:10:00', 300.00, 12.00, 35, 'Completed'),

(1007, 107, 7, 'SG Highway', 'Maninagar',
 '2025-06-07 12:30:00', 270.00, 10.50, 28, 'Completed'),

(1008, 108, 8, 'Malviya Nagar', 'Vaishali Nagar',
 '2025-06-08 15:00:00', 200.00, 7.80, 22, 'Completed'),

(1009, 109, 9, 'Hitech City', 'Gachibowli',
 '2025-06-09 18:15:00', 320.00, 11.50, 32, 'Completed'),

(1010, 110, 10, 'Salt Lake', 'Howrah',
 '2025-06-10 07:50:00', 400.00, 16.00, 45, 'Pending');

drop table rides;
INSERT INTO rides VALUES
(1001, 101, 1, 'Connaught Place', 'Karol Bagh',
 '2025-06-01 09:15:00', 250.00, 8.50, 25, 'Completed'),

(1002, 102, 2, 'Andheri', 'Bandra',
 '2025-06-02 10:30:00', 180.00, 6.20, 20, 'Completed'),

(1003, 103, 3, 'MG Road', 'Whitefield',
 '2025-06-03 08:45:00', 350.00, 14.50, 40, 'Completed'),

(1004, 104, 4, 'Hinjewadi', 'Kothrud',
 '2025-06-04 11:00:00', 220.00, 9.00, 30, 'Cancelled'),


(1007, 107, 7, 'SG Highway', 'Maninagar',
 '2025-06-07 12:30:00', 270.00, 10.50, 28, 'Completed'),

(1008, 108, 8, 'Malviya Nagar', 'Vaishali Nagar',
 '2025-06-08 15:00:00', 200.00, 7.80, 22, 'Completed'),

(1009, 109, 9, 'Hitech City', 'Gachibowli',
 '2025-06-09 18:15:00', 320.00, 11.50, 32, 'Completed'),

(1010, 110, 10, 'Salt Lake', 'Howrah',
 '2025-06-10 07:50:00', 400.00, 16.00, 45, 'Pending');
select * from customers;
select * from drivers;
select * from rides;
-- total rides per driver.. we will use group by because we have to find the total count of each driver
select driver_id, count(*) from rides where status="completed" group by driver_id;
select driver_id, sum(fare) from rides where status= "completed" group by driver_id;
select driver_id , sum(fare) as total_earning from rides where status= "completed" group by driver_id order by sum(fare) desc limit 3;
-- operational performance status
select status, count(*) from rides group by status;
use cab_booking;
select driver_id, count(*) from rides where status="completed" group by driver_id;
select * from drivers where status <>"active";
select name , rating from drivers where rating > 4.5;
select * from customers where city= "delhi";  
select*from customers;
select * from rides where fare > 300;
select * from rides where fare < 300;
select  max(fare)  from rides ;
select avg(rating) from drivers;
desc drivers;
select * from rides where status="Completed";
select count(customer_id), city  from customers  group by city;
select* from drivers order by rating desc limit 1 ;