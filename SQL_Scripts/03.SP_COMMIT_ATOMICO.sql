/****** Object:  StoredProcedure [dbo].[ETL_COMMIT_ATOMICO]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[ETL_COMMIT_ATOMICO]
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- 1. DESACTIVAR TODAS LAS FOREIGN KEYS TEMPORALMENTE
        -- Esto evita que el DELETE falle por dependencias
        EXEC sp_MSforeachtable 'ALTER TABLE ? NOCHECK CONSTRAINT ALL';

        DECLARE @sql NVARCHAR(MAX) = N'';
        DECLARE @TableName SYSNAME;
        DECLARE @cols NVARCHAR(MAX);
        DECLARE @has_identity BIT;

        DECLARE table_cursor CURSOR FOR
        SELECT t.name
        FROM sys.tables t
        INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
        WHERE s.name = 'dbo'
          AND t.name NOT IN ('sysdiagrams' , 'sysssislog', 'Staging_Transactions')
          AND EXISTS (
              SELECT 1 FROM sys.tables stg_t
              INNER JOIN sys.schemas stg_s ON stg_t.schema_id = stg_s.schema_id
              WHERE stg_s.name = 'stg' AND stg_t.name = t.name
          );

        OPEN table_cursor;
        FETCH NEXT FROM table_cursor INTO @TableName;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SET @cols = N'';
            SET @has_identity = 0;

            IF EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('[dbo].' + QUOTENAME(@TableName)) AND is_identity = 1)
                SET @has_identity = 1;

            SELECT @cols = STRING_AGG(QUOTENAME(c.name), ', ') WITHIN GROUP (ORDER BY c.column_id)
            FROM sys.columns c
            WHERE c.object_id = OBJECT_ID('[dbo].' + QUOTENAME(@TableName));

            -- USAMOS DELETE en lugar de TRUNCATE
            SET @sql = @sql + N'DELETE FROM [dbo].' + QUOTENAME(@TableName) + N';' + CHAR(13);

            IF @has_identity = 1
                SET @sql = @sql + N'SET IDENTITY_INSERT [dbo].' + QUOTENAME(@TableName) + N' ON;' + CHAR(13);

            SET @sql = @sql + N'INSERT INTO [dbo].' + QUOTENAME(@TableName) + N' (' + @cols + N') 
                               SELECT ' + @cols + N' FROM [stg].' + QUOTENAME(@TableName) + N';' + CHAR(13);

            IF @has_identity = 1
                SET @sql = @sql + N'SET IDENTITY_INSERT [dbo].' + QUOTENAME(@TableName) + N' OFF;' + CHAR(13);

            FETCH NEXT FROM table_cursor INTO @TableName;
        END

        CLOSE table_cursor;
        DEALLOCATE table_cursor;

        -- 2. EJECUTAR LA CARGA
        IF @sql <> N''
            EXEC sp_executesql @sql;

        -- 3. REACTIVAR TODAS LAS FOREIGN KEYS Y VALIDARLAS
        EXEC sp_MSforeachtable 'ALTER TABLE ? WITH CHECK CHECK CONSTRAINT ALL';

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        -- IMPORTANTE: Reactivar FKs incluso si hay error para no dejar la BBDD inconsistente
        EXEC sp_MSforeachtable 'ALTER TABLE ? WITH CHECK CHECK CONSTRAINT ALL';

        IF CURSOR_STATUS('global','table_cursor') >= 0
        BEGIN
            CLOSE table_cursor;
            DEALLOCATE table_cursor;
        END

        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR (@ErrorMessage, 16, 1);
    END CATCH
END
GO