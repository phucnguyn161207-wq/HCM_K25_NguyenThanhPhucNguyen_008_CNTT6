CREATE DATABASE hotel_booking;
USE hotel_booking;

-- Phần 1
-- Tạo bảng guests
CREATE TABLE guests(
	guest_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

-- Tạo bảng roomtypes
CREATE TABLE roomtypes(
	type_id VARCHAR(5) PRIMARY KEY NOT NULL,
    type_name VARCHAR(100) NOT NULL UNIQUE
);

-- Tạo bảng rooms
CREATE TABLE rooms(
	room_id VARCHAR(5) PRIMARY KEY NOT NULL,
    room_name VARCHAR(100) NOT NULL UNIQUE,
    type_id VARCHAR(5),
    FOREIGN KEY (type_id) REFERENCES roomtypes(type_id),
    price_per_night DECIMAL(10,2) NOT NULL,
    capacity INT NOT NULL CHECK(capacity > 0)
);

-- Tạo bảng reservations
CREATE TABLE reservations(
	reservation_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    room_id VARCHAR(5),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE CASCADE,
    guest_id VARCHAR(5),
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id) ON DELETE CASCADE,
    rs_status VARCHAR(20) NOT NULL,
    check_in_date DATE NOT NULL
);

-- Nhập dữ liệu của bảng guestsa
INSERT INTO guests VALUES
('G01', 'Lê Văn Tám', 'tam.lv@gmail.com', 0901111111),
('G02', 'Bùi Thị Lan', 'lan.bt@gmail.com', 0902222222),
('G03', 'Đỗ Hữu Trọng', 'trong.dhgmail.com', 0903333333),
('G04', 'Lý Thanh Hà', 'ha.lt@gmail.com', 0904444444),
('G05', 'Trương Vĩnh Kỳ', 'ky.tvgmail.com', 0905555555);

-- Nhập dữ liệu của bảng roomtypes
INSERT INTO roomtypes VALUES
('T01', 'Standard'),
('T02', 'Superior'),
('T03', 'Deluxe'),
('T04', 'Suite');

-- Nhập dữ liệu của bảng rooms
INSERT INTO rooms VALUES
('R01', 'Phòng 101', 'T01', 500000.00, 2),
('R02', 'Phòng 102', 'T01', 500000.00, 2),
('R03', 'Phòng 201', 'T02', 800000.00, 2),
('R04', 'Phòng 301', 'T03', 1200000.00, 3),
('R05', 'Phòng 401', 'T04', 2500000.00, 4);

-- Nhập dữ liệu của bảng reservations
INSERT INTO reservations VALUES
(1, 'R01', 'G01', 'Booked', '2025-10-01'),
(2, 'R03', 'G02', 'Checked-in', '2025-10-02'),
(3, 'R02', 'G03', 'Checked-in', '2025-10-03'),
(4, 'R05', 'G04', 'Cancelled', '2025-10-04'),
(5, 'R01', 'G05', 'Booked', '2025-10-05');

-- Phòng 401 tăng capacity thêm 2 và tăng giá lên 5%
UPDATE rooms
SET capacity = capacity + 2, price_per_night = price_per_night * 1.05
WHERE room_name = 'Phòng 401';

-- Cập nhật sđt của 'G03' thành '09999999999'
UPDATE guests
SET phone = '09999999999'
WHERE guest_id = 'G03';

-- Xóa bản ghi có trạng thái 'Cancelled' và check in trước '2025-10-03'
DELETE FROM reservations
WHERE rs_status = 'Cancelled' AND check_in_date = '2025-10-03';


-- Phần 2
-- Liệt kê các phòng có giá từ 800000 đến 2000000 và capacity > 2
SELECT room_id, room_name, price_per_night
FROM rooms
WHERE price_per_night BETWEEN 800000 AND 2000000 AND capacity > 2;

-- Lấy thông tin của những khách có họ 'Lê'
SELECT full_name, email
FROM guests
WHERE full_name LIKE 'Lê%';

-- Hiển thị và sắp xếp check_in_date giảm dần
SELECT reservation_id, guest_id, check_in_date
FROM reservations
ORDER BY check_in_date DESC;

-- Lấy 3 phòng có giá đắt nhất
SELECT price_per_night
FROM rooms
ORDER BY price_per_night DESC LIMIT 3;

-- Hiển thị danh sách và bỏ qua 2 phòng đầu tiên, lấy 2 phòng tiếp theo(phân trang)
SELECT room_id, room_name, price_per_night
FROM rooms
LIMIT 2 OFFSET 2;


-- Phần 3
-- Hiển thị danh sách và chỉ lấy đơn có trạng thái 'Booked'


-- Liệt kê loại phòng và tên phòng thuộc loại đó; hiển thị những loại phòng chưa có phòng nào
SELECT rt.type_name, r.room_name
FROM roomtypes rt
LEFT JOIN rooms r
ON rt.type_id = r.type_id;

-- Tính tổng số lượt đặt phòng theo trạng thái
SELECT rs_status, COUNT(rs_status) AS total_reservation
FROM reservations
GROUP BY rs_status
HAVING COUNT(rs_status);


-- Lấy thông tin có giá mỗi đêm nhỏ hơn giá trung bình
SELECT room_id, room_name, price_per_night
FROM rooms
WHERE price_per_night < (SELECT AVG (price_per_night) FROM rooms);





























































































