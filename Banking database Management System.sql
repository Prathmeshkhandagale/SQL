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


