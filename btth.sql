CREATE DATABASE library_management;
USE library_management;

CREATE TABLE BOOK (
   book_id char(5) PRIMARY KEY,
   book_name varchar(200) NOT NULL,
   quantity int check ( quantity >= 0 ),
   price decimal(10,2) default 5000
);

ALTER TABLE BOOK 
add column NgayNhap date;

CREATE TABLE BORROW_BOOKS (
    borrow_id int AUTO_INCREMENT PRIMARY KEY,
    borrow_date dateTime default (current_timestamp()),
    book_id char(5) NOT NULL,
    FOREIGN KEY (book_id) REFERENCES BOOK ( book_id)
);