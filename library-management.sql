--Question one

CREATE DATABASE library_management;
USE library_management;

-- Table: Authors
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    biography TEXT,
    birth_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: Genres
CREATE TABLE Genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- Table: Books
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(13) UNIQUE NOT NULL,
    publication_year YEAR,
    author_id INT NOT NULL,
    genre_id INT,
    total_copies INT DEFAULT 1 CHECK (total_copies >= 0),
    available_copies INT DEFAULT 1 CHECK (available_copies >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id) ON DELETE CASCADE,
    FOREIGN KEY (genre_id) REFERENCES Genres(genre_id) ON DELETE SET NULL
);

-- Table: Members
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    membership_date DATE NOT NULL,
    active BOOLEAN DEFAULT TRUE
);

-- Table: Librarians (One-to-One with Users or Admins)
CREATE TABLE Librarians (
    librarian_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    employee_id VARCHAR(20) UNIQUE NOT NULL,
    hire_date DATE NOT NULL
);

-- Table: Loans (One-to-Many: Member -> Loans)
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    fine_amount DECIMAL(6,2) DEFAULT 0.00,
    status ENUM('borrowed', 'returned', 'overdue') DEFAULT 'borrowed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    CONSTRAINT unique_active_loan UNIQUE (book_id, member_id, status) 
);



-- Insert sample data
INSERT INTO Genres (name) VALUES 
('Fiction'), ('Science Fiction'), ('Mystery'), ('Biography'), ('Fantasy');

INSERT INTO Authors (name, biography, birth_date) VALUES 
('George Orwell', 'Renowned novelist and journalist.', '1903-06-25'),
('J.K. Rowling', 'Author of the Harry Potter series.', '1965-07-31');

INSERT INTO Books (title, isbn, publication_year, author_id, genre_id, total_copies, available_copies) VALUES
('1984', '9780451524935', 1949, 1, 1, 5, 5),
('Harry Potter and the Philosopher''s Stone', '9780439708187', 1997, 2, 5, 3, 3);

INSERT INTO Members (first_name, last_name, email, phone, membership_date) VALUES
('Alice', 'Johnson', 'alice@example.com', '+1234567890', '2024-01-15'),
('Bob', 'Smith', 'bob@example.com', '+1987654321', '2024-02-20');

INSERT INTO Librarians (name, employee_id, hire_date) VALUES
('Carol White', 'EMP001', '2020-03-10');