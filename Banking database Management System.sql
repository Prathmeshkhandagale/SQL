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

