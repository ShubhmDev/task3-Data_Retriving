
--data retriving in one table by using select command 
-- Get all members
SELECT * FROM Member;
-- Get all books
SELECT * FROM Book;

-- Get only member names and phone numbers
SELECT Name, Phone FROM Member;

-- Get book titles and ISBNs
SELECT Title, ISBN FROM Book;

-- Find books in the 'Science' category (CategoryID = 2)
SELECT Title FROM Book
WHERE CategoryID = 2;

-- Find members who joined after Feb 1, 2025
SELECT * FROM Member
WHERE JoinDate > '2025-02-01';

-- Members who joined in 2025 AND have a phone number starting with '9'
SELECT * FROM Member
WHERE JoinDate BETWEEN '2025-01-01' AND '2025-12-31'
  AND Phone LIKE '9%';

-- Find books that are in Fiction OR Technology categories (IDs 1 and 4)
SELECT Title FROM Book
WHERE CategoryID = 1 OR CategoryID = 4;

-- Members whose names start with 'A'
SELECT * FROM Member
WHERE Name LIKE 'A%';

-- Books with 'History' in the title
SELECT * FROM Book
WHERE Title LIKE '%History%';

-- Books with IDs between 1 and 3
SELECT * FROM Book
WHERE BookID BETWEEN 1 AND 3;

-- Members who joined between Jan and March 2025
SELECT * FROM Member
WHERE JoinDate BETWEEN '2025-01-01' AND '2025-03-31';
-- List all members ordered by JoinDate (oldest first)
SELECT * FROM Member
ORDER BY JoinDate ASC;

-- List books alphabetically
SELECT * FROM Book
ORDER BY Title ASC;
-- Show only the first 2 books
SELECT * FROM Book
LIMIT 2;

-- Get top 3 latest members (most recent joiners)
SELECT * FROM Member
ORDER BY JoinDate DESC
LIMIT 3;

-- retriving data from multiple tables(here we have used oracle join syntax)
--1. Books with Their Categories
SELECT Book.Title, Book.ISBN, Category.CategoryName
FROM Book
INNER JOIN Category ON Book.CategoryID = Category.CategoryID;

-- Loans with Librarian, Member, and Book Info
SELECT Loan.LoanID, Book.Title, Member.Name AS MemberName, Librarian.Name AS LibrarianName, Loan.LoanDate, Loan.ReturnDate
FROM Loan
INNER JOIN Book ON Loan.BookID = Book.BookID
INNER JOIN Member ON Loan.MemberID = Member.MemberID
INNER JOIN Librarian ON Loan.LibrarianID = Librarian.LibrarianID;

--it will gives like that output
-- +--------+---------------------------------------+----------------+---------------+------------+------------+
-- | LoanID | Title                                 | MemberName     | LibrarianName | LoanDate   | ReturnDate |
-- +--------+---------------------------------------+----------------+---------------+------------+------------+
-- |      1 | 1984                                  | Shyam patil    | Narayan Swami | 2025-06-01 | 2025-05-15 |
-- |      2 | A Brief History of Time               | Shyam patil    | Narayan Swami | 2025-08-01 | 2025-04-15 |
-- |      3 | Sapiens: A Brief History of Humankind | Baburao Apate  | Ramesh Dube   | 2025-06-05 | NULL       |
-- +--------+---------------------------------------+----------------+---------------+------------+------------+

-- List All Books and Their Authors (Even If No Author Assigned)
SELECT Book.Title, Author.Name AS AuthorName
FROM Book
LEFT JOIN BAuthor ON Book.BookID = BAuthor.BookID
LEFT JOIN Author ON BAuthor.AuthorID = Author.AuthorID;