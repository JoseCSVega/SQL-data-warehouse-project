/*
========================================
Crear base de datos y esquemas
========================================
Proposito del script:
	Este script crea una nueva base de datos llamada 'DataWarehouse' despues de revisar si existe.
	Si la base de datos existe, es borrada y recreada. Adicionalmente, el script crea 3 esquemas en la base de datos:
	'bronze', 'silver' y 'gold'.


PRECAUSIONES:
	Ejecutar este script borrará la base de datos 'DataWarehouse' si existe.
	Todos los datos de la base de datos serán borrados permanentemente.
	Proceda con cuidado y asegurate de tener los respaldos antes de correr el script
*/

USE master;
GO

-- Eliminar y recrear la base de datos 'DataWarehouse'
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN 
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

-- Crear la base de datos 'DataWarehouse'
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Crear esquemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO