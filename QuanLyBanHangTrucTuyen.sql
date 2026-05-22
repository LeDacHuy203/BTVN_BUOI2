-- Khởi tạo DB
CREATE DATABASE EcommerceDB;

-- Khởi tạo Schema
CREATE SCHEMA shop;

-- Khởi tạo bảng User
CREATE TABLE shop.users(
                           user_id SERIAL PRIMARY KEY ,
                           username VARCHAR(50) UNIQUE NOT NULL ,
                           email VARCHAR(100) UNIQUE NOT NULL ,
                           password VARCHAR(100) NOT NULL ,
                           role VARCHAR(20) CHECK ( role IN ('Customer','Admin') )
);

-- Khởi tạo bảng Categories
CREATE TABLE shop.category(
                              category_id SERIAL PRIMARY KEY ,
                              category_name VARCHAR(100) UNIQUE NOT NULL
);

-- Khoi tao bang product
CREATE TABLE shop.products(
                              product_id SERIAL PRIMARY KEY ,
                              product_name VARCHAR(100) NOT NULL ,
                              price NUMERIC(10,2) CHECK ( price>0 ),
                              stock INT CHECK ( stock>=0 ),
                              category_id INT,
                              FOREIGN KEY (category_id) REFERENCES shop.category(category_id)
);

-- Khoi tao bang Orders
CREATE TABLE shop.orders(
                            order_id SERIAL PRIMARY KEY ,
                            user_id INT,
                            FOREIGN KEY (user_id) REFERENCES shop.users(user_id),
                            order_date DATE NOT NULL ,
                            status VARCHAR(20) CHECK ( status IN ('Pending','Shipped','Delivered','Cancelled'))
);

-- Khoi tao bang OrderDetail
CREATE TABLE shop.order_details(
                                   order_detail_id SERIAL PRIMARY KEY ,
                                   order_id INT,
                                   FOREIGN KEY (order_id) REFERENCES shop.orders(order_id),
                                   product_id INT,
                                   FOREIGN KEY (product_id) REFERENCES  shop.products(product_id),
                                   quanlity INT CHECK ( quanlity>0 ),
                                   price_each NUMERIC(10,2) CHECK ( price_each>0 )
);

-- Khoi tao bang Payments
CREATE TABLE shop.payments(
                              payment_id SERIAL PRIMARY KEY ,
                              order_id INT,
                              FOREIGN KEY (order_id) REFERENCES shop.orders(order_id),
                              amount NUMERIC(10,2) CHECK ( amount>=0 ),
                              payment_date DATE NOT NULL ,
                              method VARCHAR(30) CHECK ( method IN  ('Credit Card','Momo','Bank Transfer','Cash') )

);
