/*
=============================================================
Cria banco de dados e esquemas
=============================================================
Objetivo do script:
    Esse script cria um novo banco de dados chamado 'DataWarehouse' depois de checar se ele já existe.
    Se o banco de dados já existir, ele é excluído e recriado. Juntamente, o script adiciona três schemas
    com o banco: 'bronze', 'silver' e 'gold'.

ATENÇÃO:
    Rodar esse script excluirá completamente o banco de dados 'DataWarehouse' se ele existir.
    Todos os dados nele irá ser permanentemente deletado. Rode o script com cuidado e garanta que
    você tem backups depois de rodar o script.
*/
USE master;
GO

-- Exclui e recria o banco de dados 'DataWarehouse'

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Cria a banco de dados 'DataWarehouse'
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Cria os schemas
CREATE SCHEMA bronze;
GO
  
CREATE SCHEMA silver;
GO
  
CREATE SCHEMA gold;
GO
