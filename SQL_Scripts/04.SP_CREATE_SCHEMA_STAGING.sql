/****** Object:  StoredProcedure [dbo].[ETL_CREATE_SCHEMA_STAGING]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

	CREATE    PROCEDURE [dbo].[ETL_CREATE_SCHEMA_STAGING]

	AS
	BEGIN
	



-- Crear el esquema STG si no existe
    IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'stg')
        EXEC('CREATE SCHEMA stg');

    ----------------------------------------------------------
    -- 1. CREACIÓN DE TABLAS EN STG Y COPIA DE DATOS
    ----------------------------------------------------------
    
    DECLARE @sql NVARCHAR(MAX) = N'';

    SELECT @sql = @sql +
        -- Usamos CASE para diferenciar la lógica de copia
        CASE
            -- Lógica para Tablas de Dimensión (DIM%)
            WHEN t.name LIKE 'DIM%' THEN
                N'
                IF OBJECT_ID(''stg.' + t.name + ''', ''U'') IS NOT NULL DROP TABLE stg.' + t.name + '; -- Limpiar si ya existe
                
                -- Copiar solo la primera fila (para pruebas/desarrollo)
                IF EXISTS (SELECT 1 FROM dbo.' + t.name + ')
                    SELECT TOP 1 * INTO stg.' + t.name + ' 
                    FROM dbo.' + t.name + '
                    ORDER BY ' + 
                        -- Intenta usar Card_ID si es DimCard, sino usa el primer ID (o simplemente sin ORDER BY)
                        CASE WHEN t.name = 'DimCard' THEN 'Card_ID' ELSE '(SELECT 1)' END 
                    + ';
                ELSE
                    -- Crear la estructura vacía si no hay datos
                    SELECT * INTO stg.' + t.name + ' FROM dbo.' + t.name + ' WHERE 1=0;
                '
            
            -- Lógica para otras Tablas (Ej. Tablas de Hechos/Transacciones)
            ELSE
                N'
                IF OBJECT_ID(''stg.' + t.name + ''', ''U'') IS NOT NULL DROP TABLE stg.' + t.name + '; -- Limpiar si ya existe

                -- Copiar solo la estructura vacía
                SELECT * INTO stg.' + t.name + ' FROM dbo.' + t.name + ' WHERE 1=0;
                '
        END
    
    FROM sys.tables t
    INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
    WHERE s.name = 'dbo'
      AND t.name NOT IN ('sysdiagrams', 'sysssislog');


    EXEC sp_executesql @sql;

  
    
    PRINT 'El proceso de creación de esquema STAGING ha finalizado.';


	END
	;
GO