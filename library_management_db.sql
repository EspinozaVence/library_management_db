CREATE DATABASE IF NOT EXISTS library_management_db;
USE library_management_db;

-- 1. ROLES
CREATE TABLE Roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    description VARCHAR(150),
    created_at DATETIME,
    status VARCHAR(20)
);

-- 2. STAFF
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    hire_date DATE
);

-- 3. USERS
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    role_id INT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    staff_id INT,
    FOREIGN KEY (role_id) REFERENCES Roles(role_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);

-- 4. MEMBERS
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    joined_date DATE
);

-- 5. PUBLISHERS
CREATE TABLE Publishers (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    publisher_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    country VARCHAR(50)
);

-- 6. CATEGORIES
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(150),
    parent_category_id INT,
    status VARCHAR(20),
    FOREIGN KEY (parent_category_id)
        REFERENCES Categories(category_id)
);

-- 7. AUTHORS
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    country VARCHAR(50),
    birth_year INT
);

-- 8. BOOKS
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    isbn VARCHAR(30) UNIQUE,
    publisher_id INT,
    category_id INT,
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- 9. BOOK AUTHORS
CREATE TABLE BookAuthors (
    book_author_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    author_id INT,
    contribution VARCHAR(50),
    assigned_at DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- 10. BOOK COPIES
CREATE TABLE BookCopies (
    copy_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    barcode VARCHAR(50) UNIQUE,
    status VARCHAR(30),
    shelf_location VARCHAR(50),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- 11. BORROWINGS
CREATE TABLE Borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    staff_id INT,
    borrow_date DATE,
    due_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);

-- 12. BORROWING DETAILS
CREATE TABLE BorrowingDetails (
    detail_id INT AUTO_INCREMENT PRIMARY KEY,
    borrowing_id INT,
    copy_id INT,
    condition_out VARCHAR(50),
    status VARCHAR(30),
    FOREIGN KEY (borrowing_id) REFERENCES Borrowings(borrowing_id),
    FOREIGN KEY (copy_id) REFERENCES BookCopies(copy_id)
);

-- 13. RETURNS
CREATE TABLE Returns (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    detail_id INT,
    return_date DATE,
    condition_in VARCHAR(50),
    fine_amount DECIMAL(10,2),
    FOREIGN KEY (detail_id) REFERENCES BorrowingDetails(detail_id)
);

-- 14. PAYMENTS
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    return_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    payment_method VARCHAR(30),
    FOREIGN KEY (return_id) REFERENCES Returns(return_id)
);

-- 15. RESERVATIONS
CREATE TABLE Reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    book_id INT,
    reservation_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- =================================
-- SAMPLE DATA: 50 RECORDS TOTAL
-- =================================

-- 1. Roles (2)
INSERT INTO Roles VALUES
(1,'Administrator','Full system access','2026-12-01 08:00:00','Active'),
(2,'Librarian','Library management access','2026-12-01 08:00:00','Active');

-- 2. Staff (3)
INSERT INTO Staff VALUES
(1,'Maria Santos','maria@example.com','09170000001','2024-01-10'),
(2,'Juan Dela Cruz','juan@example.com','09170000002','2024-03-15'),
(3,'Ana Reyes','ana@example.com','09170000003','2025-02-20');

-- 3. Users (3)
INSERT INTO Users VALUES
(1,1,'admin','DEMO_HASH_ADMIN',1),
(2,2,'librarian1','DEMO_HASH_LIB1',2),
(3,2,'librarian2','DEMO_HASH_LIB2',3);

-- 4. Members (5)
INSERT INTO Members VALUES
(1,'Pedro Garcia','pedro@example.com','09200000001','2026-01-05'),
(2,'Sofia Mendoza','sofia@example.com','09200000002','2026-01-10'),
(3,'Carlo Ramos','carlo@example.com','09200000003','2026-02-01'),
(4,'Angela Flores','angela@example.com','09200000004','2026-02-15'),
(5,'Miguel Torres','miguel@example.com','09200000005','2026-03-01');

-- 5. Publishers (3)
INSERT INTO Publishers VALUES
(1,'Pearson Education','info@pearson.com','0200000001','USA'),
(2,'Penguin Books','info@penguin.com','0200000002','UK'),
(3,'McGraw Hill','info@mcgrawhill.com','0200000003','USA');

-- 6. Categories (3)
INSERT INTO Categories VALUES
(1,'Technology','Computer and IT books',NULL,'Active'),
(2,'Literature','Novels and stories',NULL,'Active'),
(3,'Programming','Programming books',1,'Active');

-- 7. Authors (4)
INSERT INTO Authors VALUES
(1,'Robert Martin','robert@example.com','USA',1952),
(2,'George Orwell','george@example.com','UK',1903),
(3,'Joshua Bloch','joshua@example.com','USA',1961),
(4,'Mark Lutz','mark@example.com','USA',1950);

-- 8. Books (5)
INSERT INTO Books VALUES
(1,'Clean Code','9780132350884',1,3),
(2,'1984','9780451524935',2,2),
(3,'Effective Java','9780134685991',1,3),
(4,'Learning Python','9781449355739',3,1),
(5,'The Pragmatic Programmer','9780135957059',1,3);

-- 9. BookAuthors (5)
INSERT INTO BookAuthors VALUES
(1,1,1,'Main Author','2026-01-01'),
(2,2,2,'Main Author','2026-01-01'),
(3,3,3,'Main Author','2026-01-01'),
(4,4,4,'Main Author','2026-01-01'),
(5,5,1,'Contributor','2026-01-01');

-- 10. BookCopies (5)
INSERT INTO BookCopies VALUES
(1,1,'BC001','Available','Shelf A1'),
(2,2,'BC002','Borrowed','Shelf A2'),
(3,3,'BC003','Available','Shelf B1'),
(4,4,'BC004','Borrowed','Shelf B2'),
(5,5,'BC005','Available','Shelf C1');

-- 11. Borrowings (3)
INSERT INTO Borrowings VALUES
(1,1,1,'2026-11-20','2026-11-27'),
(2,2,2,'2026-11-21','2026-11-28'),
(3,3,1,'2026-11-22','2026-11-29');

-- 12. BorrowingDetails (3)
INSERT INTO BorrowingDetails VALUES
(1,1,2,'Good','Returned'),
(2,2,4,'Good','Borrowed'),
(3,3,1,'Good','Returned');

-- 13. Returns (2)
INSERT INTO Returns VALUES
(1,1,'2026-11-26','Good',0.00),
(2,3,'2026-12-01','Damaged',50.00);

-- 14. Payments (2)
INSERT INTO Payments VALUES
(1,2,50.00,'2026-12-01','Cash'),
(2,1,0.00,'2026-11-26','No Payment');

-- 15. Reservations (2)
INSERT INTO Reservations VALUES
(1,4,2,'2026-12-02','Pending'),
(2,5,4,'2026-12-03','Confirmed');

-- =================================
-- CHECK DATABASE RECORDS
-- =================================

SELECT 'Roles' AS table_name, COUNT(*) AS total FROM Roles
UNION ALL SELECT 'Staff', COUNT(*) FROM Staff
UNION ALL SELECT 'Users', COUNT(*) FROM Users
UNION ALL SELECT 'Members', COUNT(*) FROM Members
UNION ALL SELECT 'Publishers', COUNT(*) FROM Publishers
UNION ALL SELECT 'Categories', COUNT(*) FROM Categories
UNION ALL SELECT 'Authors', COUNT(*) FROM Authors
UNION ALL SELECT 'Books', COUNT(*) FROM Books
UNION ALL SELECT 'BookAuthors', COUNT(*) FROM BookAuthors
UNION ALL SELECT 'BookCopies', COUNT(*) FROM BookCopies
UNION ALL SELECT 'Borrowings', COUNT(*) FROM Borrowings
UNION ALL SELECT 'BorrowingDetails', COUNT(*) FROM BorrowingDetails
UNION ALL SELECT 'Returns', COUNT(*) FROM Returns
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL SELECT 'Reservations', COUNT(*) FROM Reservations;TablesauthorsColumns