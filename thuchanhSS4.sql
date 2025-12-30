-- ==============================
-- TẠO CƠ SỞ DỮ LIỆU
-- ==============================
CREATE DATABASE IF NOT EXISTS library_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE library_db;

-- ==============================
-- CÂU 1: CREATE TABLE
-- ==============================

CREATE TABLE reader (
    reader_id INT AUTO_INCREMENT PRIMARY KEY,
    reader_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    register_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE book (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(150) NOT NULL,
    author VARCHAR(100),
    publish_year INT,
    CONSTRAINT chk_publish_year CHECK (publish_year >= 1900)
);

CREATE TABLE borrow (
    reader_id INT,
    book_id INT,
    borrow_date DATE DEFAULT CURRENT_DATE,
    return_date DATE,
    PRIMARY KEY (reader_id, book_id),
    FOREIGN KEY (reader_id) REFERENCES reader(reader_id),
    FOREIGN KEY (book_id) REFERENCES book(book_id)
);

-- ==============================
-- CÂU 2: ALTER TABLE
-- ==============================

ALTER TABLE reader
ADD COLUMN email VARCHAR(100) UNIQUE;

ALTER TABLE book
MODIFY COLUMN author VARCHAR(150);

ALTER TABLE borrow
ADD CONSTRAINT check_return_date
CHECK (return_date >= borrow_date);

-- ==============================
-- CÂU 3: INSERT DATA
-- ==============================

INSERT INTO reader (reader_name, phone, email, register_date)
VALUES
('Nguyễn Văn An', '0901234567', 'an.nguyen@gmail.com', '2024-09-01'),
('Trần Thị Bình', '0912345678', 'binh.tran@gmail.com', '2024-09-05'),
('Lê Minh Châu', '0923456789', 'chau.le@gmail.com', '2024-09-10');

INSERT INTO book (book_id, book_title, author, publish_year)
VALUES
(101, 'Lập trình C căn bản', 'Nguyễn Văn A', 2018),
(102, 'Cơ sở dữ liệu', 'Trần Thị B', 2020),
(103, 'Lập trình Java', 'Lê Minh C', 2019),
(104, 'Hệ quản trị MySQL', 'Phạm Văn D', 2021);

INSERT INTO borrow (reader_id, book_id, borrow_date, return_date)
VALUES
(1, 101, '2024-09-15', NULL),
(1, 102, '2024-09-15', '2024-09-25'),
(2, 103, '2024-09-18', NULL);

-- ==============================
-- UPDATE
-- ==============================

UPDATE borrow
SET return_date = '2024-10-01'
WHERE reader_id = 1 AND book_id = 101;

UPDATE book
SET publish_year = 2023
WHERE publish_year >= 2021;

-- ==============================
-- DELETE
-- ==============================

DELETE FROM borrow
WHERE borrow_date < '2024-09-18';

-- ==============================
-- SELECT
-- ==============================

SELECT * FROM reader;
SELECT * FROM book;
SELECT * FROM borrow;
