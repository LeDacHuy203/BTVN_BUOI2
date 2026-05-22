CREATE DATABASE salesdb;

CREATE SCHEMA sales;

CREATE TABLE sales.customers(
    customer_id SERIAL PRIMARY KEY ,
    first_name VARCHAR(50) NOT NULL ,
    last_name VARCHAR(50) NOT NULL ,
    email TEXT UNIQUE NOT NULL ,
    phone TEXT
);

CREATE TABLE sales.products(
    product_id SERIAL PRIMARY KEY ,
    product_name VARCHAR(100) NOT NULL ,
    price BIGINT NOT NULL ,
    stock_quantily BIGINT NOT NULL
);

CREATE TABLE sales.orders(
    order_id SERIAL PRIMARY KEY ,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES sales.customers(customer_id),
    order_date DATE NOT NULL
);

CREATE TABLE sales.order_items(
    order_item_id SERIAL PRIMARY KEY ,
    order_id INT,
    FOREIGN KEY (order_id) REFERENCES sales.orders(order_id),
    product_id INT,
    FOREIGN KEY (product_id) REFERENCES sales.products(product_id),
    quantity INT CHECK ( quantity>1 )
);
