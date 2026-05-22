-- Khởi tạo DB
CREATE DATABASE HotelDB;

--Khởi tạo Schema
CREATE SCHEMA hotel;

-- Khởi tạo bảng RoomTypes - Quản lý loại phòng
CREATE TABLE hotel.room_types(
                                 room_type_id SERIAL PRIMARY KEY ,
                                 type_name VARCHAR(50) NOT NULL UNIQUE ,
                                 price_per_night NUMERIC(10,2) CHECK ( price_per_night>0 ),
                                 max_capacity INT CHECK ( max_capacity>0 )
);

--  Khởi tạo bảng Rooms - Quán lý phòng khách sạn
CREATE TABLE hotel.rooms(
                            room_id SERIAL PRIMARY KEY ,
                            room_number VARCHAR(10) NOT NULL UNIQUE ,
                            room_type_id INT,
                            FOREIGN KEY (room_type_id) REFERENCES hotel.room_types(room_type_id),
                            status VARCHAR(20) CHECK ( status IN ('Available','Occupied','Maintenance'))
);

-- Khởi tạo bảng Customers - Quản lý thông tin khách hàng
CREATE TABLE hotel.customers(
                                customer_id SERIAL PRIMARY KEY ,
                                full_name VARCHAR(100) NOT NULL ,
                                email VARCHAR(100) UNIQUE NOT NULL ,
                                phone VARCHAR(15) NOT NULL
);

-- Khởi tạo bảng Booking - Quản lý đặt Phòng
CREATE TABLE hotel.bookings(
                               booking_id SERIAL PRIMARY KEY ,
                               customer_id INT,
                               FOREIGN KEY (customer_id) REFERENCES hotel.customers(customer_id),
                               room_id INT,
                               FOREIGN KEY (room_id) REFERENCES hotel.rooms(room_id),
                               check_in DATE NOT NULL ,
                               check_out DATE NOT NULL ,
                               status VARCHAR(20) CHECK ( status IN ('Pending','Confirmed','Cancelled') )
);

-- Khởi to bảng Payments - Quản lý thanh toán
CREATE TABLE hotel.payments(
                               payment_id SERIAL PRIMARY KEY ,
                               booking_id INT,
                               FOREIGN KEY (booking_id) REFERENCES hotel.bookings(booking_id),
                               amount NUMERIC(10,2) CHECK ( amount>0 ),
                               payment_date DATE NOT NULL ,
                               method VARCHAR(20) CHECK ( method IN ('Credit Card','Cash','Bank Transfer') )
);
