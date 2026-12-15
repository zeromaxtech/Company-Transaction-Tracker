CREATE DATABASE bookstore;
USE bookstore;

CREATE TABLE publisher (
    publisher_id int PRIMARY KEY AUTO_INCREMENT,
    name varchar(60) NOT NULL,
    country varchar(40)
);

CREATE TABLE author (
    author_id int PRIMARY KEY AUTO_INCREMENT,
    name varchar(60) NOT NULL,
    country varchar(40)
);

CREATE TABLE book (
    book_id int PRIMARY KEY AUTO_INCREMENT,
    title varchar(100) NOT NULL,
    genre varchar(30),
    price decimal(6,2) NOT NULL,
    publisher_id int NOT NULL,
    author_id int NOT NULL,
    FOREIGN KEY (publisher_id) REFERENCES publisher(publisher_id),
    FOREIGN KEY (author_id) REFERENCES author(author_id)
);

CREATE TABLE customer (
    customer_id int PRIMARY KEY AUTO_INCREMENT,
    name varchar(60) NOT NULL,
    email varchar(80) UNIQUE
);

-- table is called orders because ORDER is a reserved word in sql
CREATE TABLE orders (
    order_id int PRIMARY KEY AUTO_INCREMENT,
    customer_id int NOT NULL,
    order_date date NOT NULL,
    status varchar(20) DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE order_item (
    item_id int PRIMARY KEY AUTO_INCREMENT,
    order_id int NOT NULL,
    book_id int NOT NULL,
    quantity int NOT NULL,
    unit_price decimal(6,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (book_id) REFERENCES book(book_id)
);

-- order_id is unique here so one order can only have one payment (1:1)
CREATE TABLE payment (
    payment_id int PRIMARY KEY AUTO_INCREMENT,
    order_id int NOT NULL UNIQUE,
    amount decimal(8,2) NOT NULL,
    pay_date date NOT NULL,
    method varchar(20),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

