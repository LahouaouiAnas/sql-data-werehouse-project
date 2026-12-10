

/*

Creating Database and Schemas
This script create database named 'DataWerehouse' after checking if it exists. If it exists it is dropped and recreated.
This script sets up three schemas withing the database: 'bronze', 'silver' and 'gold'.

*/


USE master ;

Go

-- Drop and recreate the 'Datawerehouse' database

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWerehouse')
BEGIN
	ALTER DATABASE DataWerehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWerehouse
END;
GO

-- Create the 'Datawerehouse' Database

CREATE DATABASE DataWerehouse;
GO

USE DataWerehouse;
GO

-- Create Schemas

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
