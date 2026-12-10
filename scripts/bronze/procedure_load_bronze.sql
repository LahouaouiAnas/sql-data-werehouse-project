

/*
===============================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================
Script Purpose:
	This Stored procedure loads data from from external CSV files into the 'bronze' schema.
	It performs the actions:
		- truncating tables if they exists
		- Uses the 'BULD INSERT' to load the full data from csv files to bronze tables

*/

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN 
	DECLARE @bronze_start_date DATETIME, @bronze_end_date DATETIME, @start_time DATETIME, @end_time DATETIME;
	SET @bronze_start_date = GETDATE();
	BEGIN TRY
		PRINT('============================================');
		PRINT('Loading the bronze layer');
		PRINT('============================================');
	
		PRINT('--------------------------------------------');
		PRINT('Loading CRM Tables');
		PRINT('--------------------------------------------');

		SET @start_time = GETDATE();
		PRINT('>> Truncating Table: bronze.crm_cust_info');
		TRUNCATE TABLE bronze.crm_cust_info;

		PRINT('>> Inserting Data into: bronze.crm_cust_info');
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\User\Documents\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',' ,
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT('----- DURATION: '+ CAST( DATEDIFF(second, @start_time, @end_time) AS NVARCHAR ) +' seconds -----');

		PRINT('>> -------------------------------- <<');

		SET @start_time = GETDATE();
		PRINT('>> Truncating Table: bronze.crm_prd_info');
		TRUNCATE TABLE bronze.crm_prd_info;
		PRINT('>> Inserting Data into: bronze.crm_prd_info');
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\User\Documents\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT('----- DURATION: '+ CAST( DATEDIFF(second, @start_time, @end_time) AS NVARCHAR ) +' seconds -----');
		
		PRINT('>> -------------------------------- <<');

		SET @start_time = GETDATE();
		PRINT('>> Truncating Table: bronze.crm_sales_details');
		TRUNCATE TABLE bronze.crm_sales_details;
		PRINT('>> Inserting Data into: bronze.crm_sales_details');
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\User\Documents\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT('----- DURATION: '+ CAST( DATEDIFF(second, @start_time, @end_time) AS NVARCHAR ) +' seconds -----');

		PRINT('--------------------------------------------');
		PRINT('Loading ERP Tables');
		PRINT('--------------------------------------------');

		SET @start_time = GETDATE();
		PRINT('>> Truncating Table: bronze.erp_cust_az12');
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT('>> Inserting Data into: bronze.erp_cust_az12');
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\User\Documents\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT('----- DURATION: '+ CAST( DATEDIFF(second, @start_time, @end_time) AS NVARCHAR ) +' seconds -----');

		PRINT('>> -------------------------------- <<');

		SET @start_time = GETDATE();
		PRINT('>> Truncating Table: bronze.erp_loc_a101');
		TRUNCATE TABLE bronze.erp_loc_a101;
		PRINT('>> Inserting Data into: bronze.erp_loc_a101');
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\User\Documents\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT('----- DURATION: '+ CAST( DATEDIFF(second, @start_time, @end_time) AS NVARCHAR ) +' seconds -----');

		PRINT('>> -------------------------------- <<');

		SET @start_time = GETDATE();
		PRINT('>> Truncating Table: bronze.erp_px_cat_g1v2');
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;
		PRINT('>> Inserting Data into: bronze.erp_px_cat_g1v2');
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\User\Documents\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		)
		SET @end_time = GETDATE();
		PRINT('----- DURATION: ' + CAST( DATEDIFF(second, @start_time, @end_time) AS NVARCHAR ) + ' seconds -----');
	
		PRINT('>> -------------------------------- <<');

		PRINT('==================================================');
		SET @bronze_end_date = GETDATE();
		PRINT('Bronze Layer Loaded In:' + CAST(DATEDIFF(second, @bronze_start_date, @bronze_end_date) AS NVARCHAR ) + ' seconds');
		PRINT('==================================================');
	END TRY
	BEGIN CATCH
		PRINT('========================================');
		PRINT('EROOR OCCURED DURING LOADING BRONZE LAYER');
		PRINT('ERROR MESSAGE'+ERROR_MESSAGE());
		PRINT('ERROR MESSAGE'+CAST (ERROR_NUMBER() AS NVARCHAR));
		PRINT('ERROR MESSAGE'+CAST (ERROR_STATE() AS NVARCHAR));
		PRINT('========================================')
	END CATCH
END
