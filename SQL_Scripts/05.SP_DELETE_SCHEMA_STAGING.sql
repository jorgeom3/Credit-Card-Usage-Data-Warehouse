/****** Object:  StoredProcedure [dbo].[ETL_DELETE_STAGING_SCHEMA_STAGING]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

	CREATE     PROCEDURE [dbo].[ETL_DELETE_STAGING_SCHEMA_STAGING]

	AS
	BEGIN
	

	BEGIN TRY
			-- Paso 1: Generar y ejecutar DROP TABLE para todas las tablas del esquema 'stg'
			DECLARE @sql NVARCHAR(MAX) = N'';

			SELECT @sql += 'DROP TABLE [' + s.name + '].[' + t.name + '];' + CHAR(13)
			FROM sys.tables t
			INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
			WHERE s.name = 'stg';

			-- Ejecutar los DROP TABLE si hay tablas
			IF @sql <> ''
			BEGIN
				PRINT 'Eliminando tablas del esquema stg...';
				EXEC sp_executesql @sql;
			END

			-- Paso 2: Eliminar el esquema 'stg'
			PRINT 'Eliminando esquema stg...';
			DROP SCHEMA [stg];
		END TRY
		BEGIN CATCH
			PRINT 'Error: ' + ERROR_MESSAGE();
		END CATCH
	END
GO
