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
(101, 'Database Systems', 'Korth', 'Computer Science', 500),
(102, 'Python Programming', 'Guido', 'Programming', 450),
(103, 'Operating Systems', 'Galvin', 'Computer Science', 600),
(104, 'English Grammar', 'Wren', 'Language', 300);

INSERT INTO MEMBER VALUES
(1, 'Arun', '9876543210'),
(2, 'Priya', '9876543211'),
(3, 'Kumar', '9876543212'),
(4, 'Divya', '9876543213');

INSERT INTO ISSUE VALUES
(201, 101, 1, '2026-12-01'),
(202, 102, 2, '2026-12-02'),
(203, 103, 3, '2026-12-03');

SELECT
    BOOK.Title,
    MEMBER.MemberName,
    ISSUE.IssueDate
FROM BOOK
INNER JOIN ISSUE
ON BOOK.BookID = ISSUE.BookID
INNER JOIN MEMBER
ON ISSUE.MemberID = MEMBER.MemberID;