create database BankingDB;
use BankingDB;

show databases;

create table Customers(
CustomerID int,
FirstName varchar(50),
LastName varchar(50),
Email varchar(100),
Phone varchar(15)
);

describe Customers;

create table Accounts (
AccountID int,
AccountType varchar(20),
Balance decimal(10,2)
);

create table Transactions (
TransactionID int,
TransactionDate date,
Amount decimal(10,2),
TransactionType varchar(20)
);

create table Branches (
BranchID int,
BranchName varchar(100),
BranchAddress varchar(200),
BranchPhone varchar(15)
);

create table AccountBranches ( 
AssignmentDate date
);

create table Loans (
LoanID int,
LoanAmount decimal(10,2),
InterestRate decimal(5,2),
StartDate date,
EndDate date	
);

alter table Customers
add DateOfBirth date;

alter table Customers
modify Phone varchar(20);

alter table Accounts
add constraint chk_MinBalance
check (Balance >= 1000);

drop table AccountBranches;

alter table Customers
add primary key (CustomerID);

alter table Accounts
add CustomerID int;

alter table Accounts
add constraint FK_Accounts_Customers
foreign key (CustomerID)
references Customers(CustomerID);

alter table Customers
modify FirstName varchar(50) not null;

alter table Customers
add constraint uq_Email unique (Email);

alter table Branches
add primary key (BranchID);

alter table Accounts
add BranchID int;

alter table Accounts
add constraint FK_Accounts_Branches
foreign key (BranchID)
references Branches(BranchID);

alter table Accounts
add primary key (AccountID);

alter table Transactions
add AccountID int;

alter table Transactions
add constraint FK_Transactions_Accounts
foreign key (AccountID)
references Accounts(AccountID);

alter table Loans
add CustomerID int;

alter table Loans
add constraint FK_Loans_Customers
foreign key (CustomerID)
references Customers(CustomerID);

insert into Customers (CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
values
(101,"Rahul","Sharma","rahul@gmail.com","9876543210","1998-04-15");

insert into Accounts (AccountID, CustomerID, AccountType, Balance)
values
(201,101,"Savings",25000);

insert into Customers (CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
value
(102,"Amit","Patel","amit@gmail.com",9876543211,"1999-05-20"),
(103,"Priya","Sharma","priya@gmail.com",9876543212,"2000-08-15"),
(104,"Neha","Verma", "neha@gmail.com",9876543213,"1997-11-10"),
(105,"Rohan","Kumar","rohan@gmail.com",9876543214,"2001-02-25");

insert into Accounts (AccountID, CustomerID, AccountType, Balance)
values
(202,102,"Savings",30000),
(203,103,"Current",45000),
(204,104,"Savings",20000),
(205,105,"Current",50000);

insert into Transactions (TransactionID, TransactionDate, Amount, TransactionType, AccountID)
values
(301,"2024-05-01",5000,"Deposit",201),
(302,"2024-05-02",2000,"Withdrawal",202),
(303,"2024-05-03",7000,"Deposit",203),
(304,"2024-05-04",3000,"Withdrawal",204),
(305,"2024-05-05",10000,"Deposit",205);

insert into Branches (BranchID, BranchName, BranchAddress, BranchPhone)
value
(1,"Pune Main Branch","FC Road Pune",9876543210),
(2,"Mumbai Branch","Andheri Mumbai",9876543211),
(3,"Delhi Branch","Connaught Place Delhi",9876543212),
(4,"Nashik Branch","College Road Nashik",9876543213),
(5,"Nagpur Branch","Dharampeth Nagpur",9876543214);

set SQL_SAFE_UPDATES=0;

update Customers
set Phone=9999999999
where CustomerID=101;

select*from Customers
where CustomerID = 101;

update Customers
set Email="rahul.sharma@gmail.com"
where CustomerID = 101;

select*from customers
where CustomerID =101;

update accounts
set balance = 30000
where AccountID = 201;

select*from accounts
where AccountID = 201;

delete from  Transactions
Where TransactionID = 302;

select*from transactions;

delete from accounts
where AccountID = 202;

select*from accounts;


