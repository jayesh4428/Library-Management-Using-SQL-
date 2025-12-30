Library Branch Management System
This repository contains a complete SQL database schema for a library management system that tracks books, publishers, authors, library branches, book copies, borrowers, and loans across multiple branches. It includes table creation scripts and sample analytical queries for common library operations.
​

Features
Multi-branch library support with book copy tracking per branch

Relational integrity through foreign keys linking books to publishers, authors, branches, and loans

Book loan management with checkout dates and due dates

Complex analytical queries for inventory, borrower activity, and overdue books
Database Schema
The system includes these core tables:
| Table         | Purpose                  | Key Fields                                                                                                                                                    |
| ------------- | ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| publisher     | Stores publisher details | publishername (PK), publisheraddress, publisherphoneppl-ai-file-upload.s3.amazonaws​                                                                          |
| book          | Book catalog             | bookid (PK), booktitle, bookpublishername (FK)ppl-ai-file-upload.s3.amazonaws​                                                                                |
| bookauthors   | Links books to authors   | authorbookid (PK/FK), bookauthorsAuthorNameppl-ai-file-upload.s3.amazonaws​                                                                                   |
| librarybranch | Library locations        | librarybranchBranchID (PK), librarybranchBranchName, librarybranchBranchAddressppl-ai-file-upload.s3.amazonaws​                                               |
| bookcopies    | Copies per branch        | bookcopiesCopiesID (PK), bookcopiesBookID (FK), bookcopiesBranchID (FK), bookcopiesNoOfCopiesppl-ai-file-upload.s3.amazonaws​                                 |
| borrower      | Library card holders     | borrowerCardNo (PK), borrowerBorrowerName, borrowerBorrowerAddressppl-ai-file-upload.s3.amazonaws​                                                            |
| bookloans     | Loan transactions        | bookloansLoansID (PK), bookloansBookID (FK), bookloansBranchID (FK), bookloansCardNo (FK), bookloansDateOut, bookloansDueDateppl-ai-file-upload.s3.amazonaws​ |
Sample Queries
The script demonstrates key queries like:

Copies of specific books per branch

Borrowers without checkouts

Overdue loans from specific branches

Books loaned per branch

High-volume borrowers (>5 books)
​

Setup Instructions
Copy Library-Branch-Project.sql to your SQL client (MySQL/MariaDB recommended)

Execute the full script to create database project and all tables

Add sample data as needed for testing queries
​

Technologies
SQL (MySQL-compatible syntax with AUTO_INCREMENT)

Relational database design with normalization and constraints
​
