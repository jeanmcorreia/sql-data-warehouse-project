/*
===============================================================================
Stored Procedure: Carregamento da camada bronze (Source -> Bronze)
===============================================================================
Objetivo do script:
    Essa procedure carrega dados no schema 'bronze' de arquivos CSV externos.
    Ele faz as ações seguintes:
    - Limpa as tabelas bronze antes de carregar dados.
    - Usa o comando `BULK INSERT` para carregar dados de arquivos csv para tabelas bronze.

Parâmetros:
    None.
      Essa procedure não aceita qualquer parâmetro ou retorna algum valor.

Exemplo de uso:
    EXEC bronze.load_bronze;

Nota:
    O BULK INSERT aponta para a pasta 'C:\sql\projeto_dwh\datasets\'.
    Mude para a pasta que você salvou os datasets.
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT '==========================================';
		PRINT 'Carregando Camada Bronze';
		PRINT '==========================================';

		PRINT '------------------------------------------';
		PRINT 'Carregando tabelas do CRM';
		PRINT '------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>> Limpando tabela: bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;

		PRINT '>> Inserindo dados em: bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\sql\projeto_dwh\datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Duração de carregamento: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' segundos';
		PRINT '>> -----------------------';

		SET @start_time = GETDATE();
		PRINT '>> Limpando tabela: bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;

		PRINT '>> Inserindo dados em: bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\sql\projeto_dwh\datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Duração de carregamento: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' segundos';
		PRINT '>> -----------------------';

		SET @start_time = GETDATE();
		PRINT '>> Limpando tabela: bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;

		PRINT '>> Inserindo dados em: bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\sql\projeto_dwh\datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Duração de carregamento: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' segundos';
		PRINT '>> -----------------------';

		PRINT '------------------------------------------';
		PRINT 'Carregando tabelas do ERP';
		PRINT '------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>> Limpando tabela: bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;

		PRINT '>> Inserindo dados em: bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\sql\projeto_dwh\datasets\source_erp\CUST_AZ12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Duração de carregamento: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' segundos';
		PRINT '>> -----------------------';

		SET @start_time = GETDATE();
		PRINT '>> Limpando tabela: bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;

		PRINT '>> Inserindo dados em: bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\sql\projeto_dwh\datasets\source_erp\LOC_A101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Duração de carregamento: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' segundos';
		PRINT '>> -----------------------';

		SET @start_time = GETDATE();
		PRINT '>> Limpando tabela: bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		PRINT '>> Inserindo dados em: bronze.erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\sql\projeto_dwh\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Duração de carregamento: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' segundos';
		PRINT '>> -----------------------';

		SET @batch_end_time = GETDATE();
		PRINT '========================================================';
		PRINT 'Carregamento da camada bronze concluída com sucesso';
		PRINT '   - Duração total do  carregamento: ' + CAST(DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' segundos';
		PRINT '========================================================';
	END TRY
	BEGIN CATCH
		PRINT '========================================================';
		PRINT 'OCORREU UM ERRO DURANTE O CARREGAMENTO DA CAMADA BRONZE';
		PRINT 'Mensagem de erro' + ERROR_MESSAGE();
		PRINT 'Mensagem de erro' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Mensagem de erro' + CAST (ERROR_STATE() AS NVARCHAR);
		PRINT '========================================================';
	END CATCH
END
