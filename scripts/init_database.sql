/*
=============================================================
Create Database and Schemas
=============================================================
Purpose:
    Drops and recreates the 'DataWarehouse' database, then 
    creates the 'bronze', 'silver', and 'gold' schemas for 
    the Medallion architecture.

WARNING:
    Running this script will permanently delete the existing 
    'DataWarehouse' database and all of its data.
*/

USE master
GO

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse
GO

-- Create Schema
USE DataWarehouse;
GO
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO 
CREATE SCHEMA gold;
GO
