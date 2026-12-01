/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    Ce script crée une nouvelle base de données nommée « DataWarehouse » après avoir vérifié si elle existe déjà. 
    Si la base de données existe, elle est supprimée puis recréée. Par ailleurs, le script met en place trois schémas 
    au sein de cette base de données : « bronze », « silver » et « gold ».
	
WARNING:
    L'exécution de ce script supprimera la base de données « DataWarehouse » dans son intégralité, si elle existe. 
    Toutes les données contenues dans cette base de données seront définitivement effacées. Procédez avec prudence 
    et assurez-vous de disposer de sauvegardes appropriées avant d'exécuter ce script.
*/

USE master;
GO

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
