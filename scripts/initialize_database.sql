USE master;

GO

-- Dropping the DataWarehouse db if it exists, before that we are setting it in single user mode by kicking out existing users,so the transactions of currently connected users will be rolled back
IF EXISTS(SELECT 1 FROM sys.databases WHERE name = "DataWarehouse")
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;

GO

-- Creating the database
CREATE DATABASE DataWarehouse;

GO

-- Create 3 schemas for bronze, silver and gold
CREATE SCHEMA bronze;

GO

CREATE SCHEMA silver;

GO

CREATE SCHEMA gold;
