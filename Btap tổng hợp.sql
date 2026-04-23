CREATE DATABASE IF NOT EXISTS stb_ss02;
USE stb_ss02;

DROP TABLE IF EXISTS borrow_books;
DROP TABLE IF EXISTS books;

CREATE TABLE books(
    book_id CHAR(5) PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0),
    total_price DECIMAL(10,2) DEFAULT 5000
);

ALTER TABLE books
ADD COLUMN date_input DATE NOT NULL DEFAULT CURRENT_DATE;

CREATE TABLE borrow_books(
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id CHAR(5) NOT NULL,
    borrow_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_book_id
        FOREIGN KEY (book_id) REFERENCES books(book_id)
);