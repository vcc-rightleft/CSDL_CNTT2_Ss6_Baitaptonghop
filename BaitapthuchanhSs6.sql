
create database hotel;
use hotel;

create table Users (
	user_id int auto_increment primary key,
	user_Name varchar(100) not null
);

 create table Hotels(
 hotel_id int auto_increment primary key,
	star_ratting int not null
 );

  create table Booking(
	Booking_id int auto_increment primary key,
    user_id int not null,
    hotel_id int not null,
	total_price decimal(18,2) not null,
    status varchar (100) not null,
    foreign key (user_id) references Users(user_id),
    foreign key (hotel_id) references Hotels(hotel_id)
 );

 INSERT INTO Users (user_name) 
VALUES 
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Thị D');
INSERT INTO Hotels (star_ratting) 
VALUES 
(3),
(4),
(5);
INSERT INTO Booking (user_id, hotel_id, total_price, status) 
VALUES
(1, 1, 20000000, 'COMPLETED'),   
(1, 3, 60000000, 'COMPLETED'), 
(2, 2, 55000000, 'COMPLETED'),  
(3, 3, 70000000, 'COMPLETED'),  
(4, 3, -2000000, 'COMPLETED'),   
(2, 1, 15000000, 'CANCELLED');  

 select * from Booking;
 select * from Hotels;
 select * from Users;

 SELECT 
    u.user_Name AS 'Khách Hàng', 
    h.star_ratting AS 'Hạng Sao', 
    SUM(b.total_price) AS TotalSpent
FROM Users u
JOIN Booking b ON b.user_id = u.user_id
JOIN Hotels h ON h.hotel_id = b.hotel_id
WHERE b.status = 'COMPLETED'
GROUP BY h.star_ratting, u.user_Name
HAVING TotalSpent > 50000000
ORDER BY h.star_ratting DESC, TotalSpent DESC;