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

select*from Customers;

select FirstName, Email, Email, Phone from Customers;

select*from accounts;

select AccountID, AccountType, Balance from Accounts;

select*from accounts
Where AccountType = "Savings";

select*from accounts
Where Balance>25000;

select*from transactions
where Amount between 5000 and 20000;

select*from customers
where CustomerID in (101,102,103);

select*from customers
where FirstName like "R%";

select*from accounts;

select*from accounts
where AccountType = "Current";

select*from accounts
where Balance<15000;

select*from transactions;

select*from transactions
where Amount between 1000 and 10000; 

select*from customers
Where CustomerID in (104,105);

select*from customers
where LastName like "S%";

select*from customers
order by FirstName Asc;

select*from accounts
order by Balance desc;

select distinct AccountType
From accounts;

select*from accounts
order by Balance desc limit 3;

select*from Transactions
limit 5 offset 2;

select*from customers
order by Lastname asc;

select*from transactions
order by Amount desc limit 5;

select*from transactions;

select distinct transactionType
from transactions; 

select*from transactions
limit 4 offset 3;

select*from Customers
where  Phone is null;

select*from customers
where Email is not null;

select*from Accounts
where balance is not null;

select AccountID, Balance, 
case
when Balance>=50000 then "Premium Account"
when Balance>=25000 then "Standard Account"
else "Basic Account"
end as AccountCategory
from Accounts;

select*from transactions;

select TransactionID, Amount,
case
when Amount>=7000 then "High Transaction"
when Amount>=4000 then "Medium Transacton"
else "Low Transction"
end as TransactionCategory
from transactions;

select AccountID,Balance, rank() over (order by Balance Desc) as BalanceRank from Accounts;

select TransactionID,Amount, sum(Amount) over (order by transactionDate) as Running_Total_ from transactions;

select TransactionID,Amount, avg(Amount) over() as Avg_Amount from transactions;

select AccountID,Balance, sum(Balance) over (order by AccountID) as Running_Total from accounts; 

select*from Customers 
where FirstName like "A%";

select*from Customers
where Email like "%gmail%";

select*from Customers
where LastName like "%kar";

select*from customers
where FirstName like "R%";

select*from customers
where Email like "%yahoo%";

select*from customers
where LastName like "P%";

select*from Customers
where Phone like "%99";

select*from Accounts
where AccountType in ("Savings", "Current");

select*from transactions
where TransactionType in ("Deposite","Withdrawal");

select*from Customers
where CustomerID in (101,102,105);

select*from accounts
where AccountType in ("Saving");

select*from transactions;

select*from transactions
where TransactionType in ("Payment","Deposit");

select*from customers
where CustomerID in (103,104);

select*from accounts
where CustomerID in (101,102,103,104,105);

select*from accounts
where AccountID in (201,202,203,204,205);

select*From customers
ORDER BY LastName ASC;

select*from accounts
order by Balance desc;

select*from transactions
order by TransactionDate desc;

select*from customers
order by FirstName Asc;

select*from accounts
order by AccountType asc;

select*from transactions
order by Amount desc;

select*from customers
order by DateOfBirth asc;

select*from accounts
order by Balance desc
limit 5;

select*from customers
limit 3;

select*from transactions
limit 5 offset 3;

select*from transactions
order by Amount desc
limit 3;

select*from customers
limit 4;

select*from accounts
limit 3 offset 2;

select*from transactions
order by TransactionDate desc
limit 5;

select*from accounts
where AccountType = "Savings"
order by Balance desc;

select*from Customers
where FirstName like 'S%'
limit 5;

select*from Transactions
where TransactionType in ('Deposit','Withdrawal')
order by TransactionDate desc;

select*from customers;

select firstName, upper(FirstName) as UpperCaseName from customers;

select firstName, lower(FirstName) as lowerCaseName from customers;

select FirstName, length(FirstName) as NameLength from customers;

select FirstName, left(FirstName , 3) as initials from customers;

select FirstName,LastName, concat(FirstName,"-",Lastname) as FullName from customers;

select ROUND(1256.75) as Rounded_Value;

select CEIL(1256.25) as Ceiling_Value;

select FLOOR(1256.75) as Floor_Value;

select ABS(-2500) as Absolute_Value;

select mod(25,4) as Remainder;

select * from customers;

select CURDATE();

select NOW();

select CustomerID,year(DateOfBirth) as BirthYear from customers;
 
select CustomerID, month(DateOfBirth) as BirthMonth from customers;

select CustomerID, DATEDIFF(CURDATE(),DateOfBirth) as Days
from customers;

select
    FirstName,
    DateOfBirth,
    if(year(DateOfBirth) <= 1995,
       "Adult",
       "Young") as Category
from Customers;

select
    FirstName,
    IFNULL(Phone, 'Not Available') as PhoneNumber
from Customers;

select greatest(
"2000-09-20",
"1995-06-18",
"1997-09-12",
"1993-11-25"
) as LatestBirthDate;

select least(
"2000-09-20",
"1995-06-18",
"1997-09-12",
"1993-11-25"
) as EarliestBirthDate;

select FirstName,
NULLIF(FirstName,'Priya') as Result
from Customers;

select sum(Balance) as total_balance from Accounts;

select avg(Balance) as avgBalance from accounts;

select max(Balance) as Heighest_Balance from accounts;

select min(Balance) as Minimum_BAlance from accounts;

select count(*) as Total_Accounts from accounts;

select AccountType,sum(Balance) as Total_Balance from accounts group by AccountType;

select AccountType,sum(Balance) as Total_Balance from Accounts group by AccountType having sum(Balance) > 25000;

select*from Loans;


select*from customers;
insert into Loans values
(301, 50000.00,8.50,"2024-01-15","2027-01-15",101),
(302, 75000.00,9.00,"2024-02-10","2028-02-10",102),
(303, 100000.00,7.50,"2024-03-05","2029-03-05",103),
(304, 60000.00,8.75,"2024-04-20","2027-04-20",104),
(305, 90000.00,9.25,"2024-05-12","2029-05-12",105);

select LoanID,customerID,LoanAmount, rank() over (order by LoanAmount desc) as Loan_rank from Loans;

select LoanID,CustomerID,LoanAmount, dense_rank() over (order by LoanAmount desc) as DenseRank from Loans;

select LoanID,CustomerID,LoanAmount, row_number() over (order by LoanAmount desc) as Row_Numbers from Loans; 

select LoanID,customerID,LoanAmount, row_number() over (partition by customerID order by LoanAmount desc) as Row_Num from Loans;

select LoanID,customerID,LoanAmount, sum(LoanAmount) over (order by LoanAmount desc ) as Running_Total from loans;

select LoanID,customerID,LoanAmount, lag(LoanAmount) over (order by LoanAmount desc) as previous_loan_Amount from loans;

select LoanID,customerID,LoanAmount, lead(LoanAmount) over (order by LoanAmount desc) as Next_loan_Amount from loans;

select a.AccountID, a.AccountType, a.Balance,
t.TransactionID, t.TransactionDate, t.TransactionType, t.Amount
from Accounts a inner join Transactions t
on a.AccountID = t.AccountID;

select a.AccountID, a.AccountType, a.Balance,
t.TransactionID, t.TransactionDate, t.TransactionType, t.Amount
from Accounts a left join Transactions t
on a.AccountID = t.AccountID;

select a.AccountID, a.AccountType, a.Balance,
t.TransactionID, t.TransactionDate, t.TransactionType, t.Amount
from Accounts a inner join Transactions t
on a.AccountID = t.AccountID
where t.TransactionType = "Deposite";

select a.AccountID, a.AccountType, a.Balance,
t.TransactionID, t.TransactionDate, t.TransactionType, t.Amount
from Accounts a inner join Transactions t 
on a.AccountID = t.AccountID
where a.Balance > 30000
order by a.Balance desc; 

select avg(Amount) from transactions;

select*from transactions where Amount> (select avg(Amount) from transactions);

select AccountID,AccountType,Balance,CustomerID from Accounts where Balance> (select avg(Balance) From accounts) order by Balance desc;

select AccountID,AccountType,Balance,CustomerID from accounts where AccountID in ( select AccountID from transactions where TransactionType = "Deposit");

select AccountID,AccountType,Balance,CustomerID from Accounts where Balance = (  select max(Balance) from Accounts);
