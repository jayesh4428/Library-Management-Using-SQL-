-- Creating the DataBase
create database project;

-- use database project
use project;


-- 1. Creating the Publisher table
create table if not exists publisher(
publisher_name varchar(200) primary key,
publisher_address text,
publisher_phone varchar(15)
);

-- read the table publisher
select * from publisher;

-- 2. creating the book table
create table if not exists book(
book_id int primary key,
book_title varchar(200),
book_publisher_name varchar(200),
foreign key (book_publisher_name) references publisher (publisher_name)
);

-- read the table book
select * from book;

-- 3. creating table book author
create table if not exists book_authors(
author_book_id int primary key,
book_authors_AuthorName varchar(255), 
foreign key (author_book_id) references book (book_id)
);

-- Read the table book_authors
select * from book_authors;


-- 4. creating table library_branch
create table if not exists library_branch (
library_branch_BranchID INT PRIMARY KEY auto_increment,
library_branch_BranchName VARCHAR(255),
library_branch_BranchAddress TEXT
);

-- read the table library_branch
select * from library_branch;


-- 5. creating tablebook_copies
create table if not exists book_copies (
book_copies_CopiesID INT PRIMARY KEY AUTO_INCREMENT,
book_copies_BookID INT,
book_copies_BranchID INT,
book_copies_No_Of_Copies INT,
FOREIGN KEY (book_copies_BookID) REFERENCES book(book_id),
FOREIGN KEY (book_copies_BranchID) REFERENCES library_branch(library_branch_BranchID)
);

-- read the table book_copies
select * from book_copies;


-- 6. creating table borrower
create table if not exists borrower (
    borrower_CardNo INT PRIMARY KEY,
    borrower_BorrowerName VARCHAR(255),
    borrower_BorrowerAddress TEXT,
    borrower_BorrowerPhone VARCHAR(15)
);

-- read the table borrower
select * from borrower;

-- 7. creating table book_loans
create table if not exists book_loans (
   book_loans_LoansID INT PRIMARY KEY AUTO_INCREMENT,
    book_loans_BookID INT,
    book_loans_BranchID INT,
    book_loans_CardNo INT,
    book_loans_DateOut DATE,
    book_loans_DueDate DATE,
    FOREIGN KEY (book_loans_BookID) REFERENCES book(book_id),
    FOREIGN KEY (book_loans_BranchID) REFERENCES library_branch(library_branch_BranchID),
    FOREIGN KEY (book_loans_CardNo) REFERENCES borrower(borrower_CardNo)
    );

-- read the table book_loans
select * from book_loans;


## Task Questions
/*
1. How many copies of the book titled "The Lost Tribe" are owned by the library branch whose name is "Sharpstown"?
*/

SELECT b.book_title, lb.library_branch_BranchName, bc.book_copies_No_Of_Copies
FROM book_copies as bc
JOIN book as b 
    ON bc.book_copies_BookID = b.book_id
JOIN library_branch as lb 
    ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE b.book_title = 'The Lost Tribe' and lb.library_branch_BranchName = 'Sharpstown';


/*
2. How many copies of the book titled "The Lost Tribe" are owned by each library branch?
*/
SELECT b.book_title, lb.library_branch_BranchName, bc.book_copies_No_Of_Copies
FROM book_copies as bc
JOIN book as b 
    ON bc.book_copies_BookID = b.book_id
JOIN library_branch as lb 
    ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE b.book_title = 'The Lost Tribe';



/*
3. Retrieve the names of all borrowers who do not have any books checked out.
*/
SELECT b.borrower_BorrowerName
from borrower as b
WHERE b.borrower_cardNo NOT IN (
    SELECT bl.book_loans_CardNo 
    FROM book_loans as bl
);



/*
4. For each book that is loaned out from the "Sharpstown" branch and whose DueDate is 2/3/18,
 retrieve the book title, the borrower's name, and the borrower's address. 
*/
select b.book_Title, br.borrower_BorrowerName, br.borrower_BorrowerAddress, bl.book_loans_DueDate
from book as b
inner join book_loans as bl on b.book_id = bl.book_loans_BookID
inner join library_branch as lb on bl.book_loans_BranchID = lb.library_branch_BranchID
inner join borrower as br on bl.book_loans_CardNo = br.borrower_cardNo
where lb.library_branch_BranchName = 'Sharpstown' and bl.book_loans_DueDate = '0002/3/18';


/*
5. For each library branch, retrieve the branch name and the total number of books loaned out from that branch.
*/
select lb.library_branch_BranchName, count(bl.book_loans_BookID) as TotalBooksLoaned
from library_branch as lb
left join book_loans as bl
	on lb.library_branch_BranchID = bl.book_loans_BranchID
GROUP BY lb.library_branch_BranchName;


/*
6. Retrieve the names, addresses, and number of books checked out for all borrowers who have more than five books checked out.
*/
SELECT b.borrower_BorrowerName, b.borrower_BorrowerAddress, COUNT(bl.book_loans_BookID) AS NumberOfBooks
FROM borrower as b
JOIN book_loans as bl
    ON b.borrower_CardNo = bl.book_loans_CardNo
GROUP BY b.borrower_CardNo, b.borrower_BorrowerName, b.borrower_BorrowerAddress
HAVING COUNT(bl.book_loans_BookID) > 5;


/*
7. For each book authored by "Stephen King", 
retrieve the title and the number of copies owned by the library branch whose name is "Central".
*/

SELECT b.book_title, bc.book_copies_No_Of_Copies AS NumberOfCopies, ba.book_authors_AuthorName, lb.library_branch_BranchName
FROM book as b
JOIN book_authors as ba 
    ON b.book_id = ba.author_book_id
JOIN book_copies as bc 
    ON b.book_id = bc.book_copies_BookID
JOIN library_branch as lb 
    ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE ba.book_authors_AuthorName = 'Stephen King'
  AND lb.library_branch_BranchName = 'Central';