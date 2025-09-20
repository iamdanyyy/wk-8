-- Create Database
CREATE DATABASE LibraryDB;

USE LibraryDB;

-- Table: Members
CREATE TABLE
    Members (
        member_id INT AUTO_INCREMENT PRIMARY KEY,
        first_name VARCHAR(50) NOT NULL,
        last_name VARCHAR(50) NOT NULL,
        email VARCHAR(100) UNIQUE NOT NULL,
        phone VARCHAR(15) UNIQUE,
        address VARCHAR(200),
        membership_type ENUM ('Student', 'Teacher', 'External') NOT NULL DEFAULT 'Student',
        join_date DATE NOT NULL DEFAULT (CURRENT_DATE),
        status ENUM ('Active', 'Suspended', 'Expired') NOT NULL DEFAULT 'Active'
    );

-- Table: Categories (Book classification)
CREATE TABLE
    Categories (
        category_id INT AUTO_INCREMENT PRIMARY KEY,
        category_name VARCHAR(100) UNIQUE NOT NULL
    );

-- Table: Publishers
CREATE TABLE
    Publishers (
        publisher_id INT AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(150) UNIQUE NOT NULL,
        address VARCHAR(200),
        contact_email VARCHAR(100)
    );

-- Table: Authors
CREATE TABLE
    Authors (
        author_id INT AUTO_INCREMENT PRIMARY KEY,
        first_name VARCHAR(50) NOT NULL,
        last_name VARCHAR(50) NOT NULL,
        UNIQUE (first_name, last_name)
    );

-- Table: Books
CREATE TABLE
    Books (
        book_id INT AUTO_INCREMENT PRIMARY KEY,
        title VARCHAR(200) NOT NULL,
        isbn VARCHAR(20) UNIQUE NOT NULL,
        publish_year YEAR,
        copies_total INT NOT NULL DEFAULT 1,
        copies_available INT NOT NULL DEFAULT 1,
        category_id INT,
        publisher_id INT,
        FOREIGN KEY (category_id) REFERENCES Categories (category_id) ON DELETE SET NULL,
        FOREIGN KEY (publisher_id) REFERENCES Publishers (publisher_id) ON DELETE SET NULL
    );

-- Junction Table: BookAuthors (Many-to-Many: Books <-> Authors)
CREATE TABLE
    BookAuthors (
        book_id INT NOT NULL,
        author_id INT NOT NULL,
        PRIMARY KEY (book_id, author_id),
        FOREIGN KEY (book_id) REFERENCES Books (book_id) ON DELETE CASCADE,
        FOREIGN KEY (author_id) REFERENCES Authors (author_id) ON DELETE CASCADE
    );

-- Table: Loans
CREATE TABLE
    Loans (
        loan_id INT AUTO_INCREMENT PRIMARY KEY,
        member_id INT NOT NULL,
        book_id INT NOT NULL,
        loan_date DATE NOT NULL DEFAULT (CURRENT_DATE),
        due_date DATE NOT NULL,
        return_date DATE,
        status ENUM ('OnLoan', 'Returned', 'Overdue') DEFAULT 'OnLoan',
        FOREIGN KEY (member_id) REFERENCES Members (member_id) ON DELETE CASCADE,
        FOREIGN KEY (book_id) REFERENCES Books (book_id) ON DELETE CASCADE
    );

-- Table: Reservations (Members reserve books if unavailable)
CREATE TABLE
    Reservations (
        reservation_id INT AUTO_INCREMENT PRIMARY KEY,
        member_id INT NOT NULL,
        book_id INT NOT NULL,
        reservation_date DATE NOT NULL DEFAULT (CURRENT_DATE),
        status ENUM ('Pending', 'Fulfilled', 'Cancelled') DEFAULT 'Pending',
        FOREIGN KEY (member_id) REFERENCES Members (member_id) ON DELETE CASCADE,
        FOREIGN KEY (book_id) REFERENCES Books (book_id) ON DELETE CASCADE
    );

-- Table: Fines (Issued for overdue loans)
CREATE TABLE
    Fines (
        fine_id INT AUTO_INCREMENT PRIMARY KEY,
        loan_id INT NOT NULL,
        amount DECIMAL(6, 2) NOT NULL,
        issued_date DATE NOT NULL DEFAULT (CURRENT_DATE),
        paid ENUM ('Yes', 'No') DEFAULT 'No',
        FOREIGN KEY (loan_id) REFERENCES Loans (loan_id) ON DELETE CASCADE
    );

-- Table: Payments (Members pay fines)
CREATE TABLE
    Payments (
        payment_id INT AUTO_INCREMENT PRIMARY KEY,
        fine_id INT NOT NULL,
        member_id INT NOT NULL,
        amount DECIMAL(6, 2) NOT NULL,
        payment_method ENUM ('Cash', 'Card', 'MobileMoney') NOT NULL,
        payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (fine_id) REFERENCES Fines (fine_id) ON DELETE CASCADE,
        FOREIGN KEY (member_id) REFERENCES Members (member_id) ON DELETE CASCADE
    );

-- Table: Staff
CREATE TABLE
    Staff (
        staff_id INT AUTO_INCREMENT PRIMARY KEY,
        first_name VARCHAR(50) NOT NULL,
        last_name VARCHAR(50) NOT NULL,
        role ENUM ('Librarian', 'Assistant', 'Admin') NOT NULL,
        email VARCHAR(100) UNIQUE NOT NULL
    );

-- Table: Transactions (Loan/Return Processing)
CREATE TABLE
    Transactions (
        transaction_id INT AUTO_INCREMENT PRIMARY KEY,
        loan_id INT NOT NULL,
        staff_id INT NOT NULL,
        action ENUM ('Loan', 'Return') NOT NULL,
        action_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (loan_id) REFERENCES Loans (loan_id) ON DELETE CASCADE,
        FOREIGN KEY (staff_id) REFERENCES Staff (staff_id) ON DELETE CASCADE
    );

-- Table: AuditLog (Tracks all system activities)
CREATE TABLE
    AuditLog (
        log_id INT AUTO_INCREMENT PRIMARY KEY,
        staff_id INT,
        member_id INT,
        action VARCHAR(200) NOT NULL,
        log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (staff_id) REFERENCES Staff (staff_id) ON DELETE SET NULL,
        FOREIGN KEY (member_id) REFERENCES Members (member_id) ON DELETE SET NULL
    );