-- Câu 1. Tạo CSDL và các bảng (10 điểm)
-- Viết lệnh tạo một CSDL mới tên là HotelDB và sử dụng nó.
-- Tạo 3 bảng dưới đây với đầy đủ các cột, kiểu dữ liệu và ràng buộc.

create database HotelDB;
use HotelDB;

create table Guests(
guest_id INT auto_increment primary key,
guest_name VARCHAR(100) not null,
birthday DATE,
gender VARCHAR(10),
phone VARCHAR(15)
);


create table Rooms(
room_id INT auto_increment primary key,
room_number VARCHAR(10),
type VARCHAR(50),
price_per_night DECIMAL(10, 2)
);


create table Bookings(
booking_id INT auto_increment primary key,
guest_id INT, 
foreign key (guest_id) references Guests(guest_id),
room_id INT,
foreign key (room_id) references Rooms(room_id),
check_in_date DATE,
check_out_date DATE
);


-- Câu 2: Thêm dữ liệu (10 điểm)
-- Viết các lệnh để thêm dữ liệu mẫu vào 3 bảng như sau:


 insert into Guests (guest_name,birthday,gender ,phone)
 values
('Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
('Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
('Le Van Cuong', '1988-08-08', 'Nam', '0903333333'),
('Pham Thi Dung', '1992-02-02', 'Nu', '0904444444'),
('Hoang Van Em', '2000-10-10', 'Nam', '0905555555'),
('Do Thi Hoa', '1998-12-12', 'Nu', '0906666666'),
('Vu Van Giang', '1985-03-03', 'Nam', '0907777777'),
('Bui Thi Hang', '1993-07-07', 'Nu', '0908888888'),
('Ngo Van Hung', '1991-09-09', 'Nam', '0909999999'),
('Trinh Thi Khoi', '1996-04-04', 'Nu', '0910000000');


insert into Rooms (room_number,type,price_per_night)
values
('101', 'Standard', 500000),
('102', 'Standard', 500000),
('201', 'Deluxe', 1000000),
('202', 'Deluxe', 1000000),
('301', 'VIP', 2000000),
('302', 'VIP', 2000000),
('401', 'Standard', 550000),
('402', 'Deluxe', 1100000),
('501', 'President', 5000000),
('103', 'Standard', 450000);


insert into Bookings (guest_id,room_id,check_in_date,check_out_date)
values
(1, 1, '2024-02-01', '2024-02-05'),
(2, 2, '2024-02-02', '2024-02-04'),
(3, 3, '2024-02-10', '2024-02-15'),
(4, 4, '2024-02-12', '2024-02-14'),
(5, 5, '2024-03-01', '2024-03-03'),
(6, 6, '2024-03-05', '2024-03-10'),
(7, 7, '2024-03-15', '2024-03-18'),
(8, 8, '2024-04-01', '2024-04-05'),
(9, 9, '2024-04-10', '2024-04-12'),
(10, 10, '2023-12-25', '2023-12-28');


-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) - (15 điểm)
-- Câu 3: Cập nhật dữ liệu (10 điểm)
-- Viết các lệnh để thực hiện các yêu cầu sau:


-- 1 Cập nhật giá phòng (price_per_night) của phòng có loại "VIP" thành 2500000. 
-- (Lưu ý: Có nhiều phòng VIP, lệnh này sẽ update tất cả các phòng VIP).
update rooms 
set price_per_night = '2500000'
where type = 'VIP';

-- 2 Cập nhật số điện thoại (phone) của khách hàng "Nguyen Van An" thành "0999999999".
update guests 
set phone = '0999999999'
where guest_name = 'Nguyen Van An';



-- Câu 4: Cập nhật dữ liệu (5 điểm)
-- Viết các lệnh để thực hiện các yêu cầu sau:


-- 1 Xóa các bản ghi đặt phòng trong bảng Bookings có ngày nhận phòng 
-- (check_in_date) trước ngày '2024-01-01'.
delete from bookings 
where check_in_date < '2024-01-01';


-- 2 Xóa phòng có số phòng (room_number) là "103" khỏi bảng Rooms.
delete from rooms
where room_number = '103';

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản (20 điểm)
-- Hãy viết các câu lệnh để thực hiện yêu cầu sau:


-- 1 Lấy ra danh sách các phòng có loại (type) là "Deluxe".
select * from rooms 
where type = 'Deluxe';

-- 2 Lấy ra danh sách các khách hàng có giới tính (gender) là "Nam".
select * from guests 
where gender = 'Nam';

-- 3 Lấy ra các phòng có giá (price_per_night) từ 1,000,000 trở lên.
select * from rooms
where price_per_night >= '1000000';

-- 4 Tìm kiếm các khách hàng có tên chứa chữ "Hoa".
select * from guests
where guest_name like '%Hoa%';

-- 5 Lấy ra thông tin của 5 lần đặt phòng mới nhất
select * from bookings
order by check_in_date desc
limit 5;

-- Câu 6: Truy vấn nhiều bảng (20 điểm)
-- Hãy viết các câu lệnh để thực hiện yêu cầu sau:


-- 1 Lấy ra danh sách gồm: Tên khách hàng (guest_name), Số phòng (room_number), 
-- Ngày nhận phòng (check_in_date) và Ngày trả phòng (check_out_date).
select distinct G.guest_name`Tên khách hàng`,R.room_number` Số phòng`,B.check_in_date `Ngày nhận phòng`,B.check_out_date `Ngày trả phòng`
from guests G 
join bookings B on G.guest_id = B.guest_id
join rooms R on B.room_id = R.room_id;

-- 2 Lấy ra tên khách hàng và loại phòng (type) mà họ đã đặt cho những đơn đặt phòng 
-- có giá trên 1,500,000.
select distinct G.guest_name `tên khách hàng`,R.type `loại phòng`
from guests G 
join bookings B on G.guest_id = B.guest_id
join rooms R on B.room_id = R.room_id;

-- 3 Hiển thị tên khách hàng và số ngày ở lại của từng lần đặt phòng 
-- (Gợi ý: Dùng hàm DATEDIFF(check_out_date, check_in_date) để tính số ngày, đặt tên cột là TotalDays).
SELECT G.guest_name `tên khách hàng`,DATEDIFF(B.check_out_date, B.check_in_date) `TotalDays`
FROM Bookings B
JOIN Guests G ON B.guest_id = G.guest_id;

-- 4 Hiển thị danh sách các phòng thuộc loại "Standard" và tên khách hàng đang đặt chúng.
SELECT r.room_number `số phòng`,type `loại phòng`,g.guest_name`tên khách hàng`
FROM Rooms r
JOIN Bookings b ON r.room_id = b.room_id
JOIN Guests g ON b.guest_id = g.guest_id
WHERE r.type = 'Standard';

-- Câu 7: Truy vấn gom nhóm (15 điểm)
-- Hãy viết các câu lệnh để thực hiện yêu cầu sau:


-- 1 Thống kê số lượng phòng theo từng loại phòng (type).
SELECT type `loại phòng`,COUNT(*)  `room_count`
FROM Rooms
GROUP BY type;

-- 2 Tính giá phòng trung bình (price_per_night) của từng loại phòng.
SELECT type `loại phòng`,AVG(price_per_night)`avg_price`
FROM Rooms
GROUP BY type;

-- 3 Tìm những loại phòng (type) có số lượng phòng lớn hơn hoặc bằng 2.
SELECT type `loại phòng`,COUNT(*) `room_count`
FROM Rooms
GROUP BY type
HAVING COUNT(*) >= 2;

-- Câu 8: Truy vấn lồng (10 điểm)
-- Hãy viết các câu lệnh để thực hiện yêu cầu sau:


-- Tìm thông tin phòng (room_number, price_per_night) có giá thấp nhất khách sạn.
SELECT room_number `số phòng`,price_per_night `giá thấp nhất khách sạn`
FROM Rooms
WHERE price_per_night = (SELECT MIN(price_per_night) 
FROM Rooms
);

-- Lấy ra danh sách các khách hàng chưa đặt bất cứ phòng nào.
SELECT *
FROM Guests
WHERE guest_id NOT IN (SELECT DISTINCT guest_id 
FROM Bookings
);
