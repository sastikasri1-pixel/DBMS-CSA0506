
CREATE TABLE BOOK (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);


CREATE TABLE MEMBER (
    MemberID INT PRIMARY KEY,
    MemberName VARCHAR(100),
    Phone VARCHAR(15)
);


CREATE TABLE ISSUE (
    IssueID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    IssueDate DATE,
    FOREIGN KEY (BookID) REFERENCES BOOK(BookID),
    FOREIGN KEY (MemberID) REFERENCES MEMBER(MemberID)
);


INSERT INTO BOOK VALUES
(101, 'Wings of Fire', 'APJ Abdul Kalam', 'Biography', 250.00),
(102, 'The Alchemist', 'Paulo Coelho', 'Fiction', 300.00),
(103, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 400.00);


INSERT INTO MEMBER VALUES
(1, 'Arun', '9876543210'),
(2, 'Priya', '9876543211'),
(3, 'Kumar', '9876543212');


INSERT INTO ISSUE VALUES
(201, 101, 1, '2026-12-20'),
(202, 102, 2, '2026-12-21'),
(203, 103, 3, '2026-12-22');


SELECT
    BOOK.BookID,
    BOOK.Title,
    BOOK.Author,
    BOOK.Category,
    BOOK.Price,
    MEMBER.MemberID,
    MEMBER.MemberName,
    MEMBER.Phone,
    ISSUE.IssueDate
FROM BOOK
INNER JOIN ISSUE
    ON BOOK.BookID = ISSUE.BookID
INNER JOIN MEMBER
    ON ISSUE.MemberID = MEMBER.MemberID;