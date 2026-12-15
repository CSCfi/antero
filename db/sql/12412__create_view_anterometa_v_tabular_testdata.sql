USE [AnteroMeta]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



CREATE OR ALTER VIEW [dbo].[v_tabular_testdata] AS

WITH bits AS (
    SELECT v AS b
    FROM (VALUES (0), (1)) t(v)
),

calcs AS (
    SELECT
        CONCAT('var1_', v1.b)  AS var1,
        CONCAT('var2_', v2.b)  AS var2,
        CONCAT('var3_', v3.b)  AS var3,
        CONCAT('var4_', v4.b)  AS var4,
        CONCAT('var5_', v5.b)  AS var5,
        CONCAT('var6_', v6.b)  AS var6,
        CONCAT('var7_', v7.b)  AS var7,
        CONCAT('var8_', v8.b)  AS var8,
        CONCAT('var9_', v9.b)  AS var9,
        CONCAT('var10_', v10.b) AS var10,

        CAST(
              v1.b  * POWER(2,  1)
            + v2.b  * POWER(2,  2)
            + v3.b  * POWER(2,  3)
            + v4.b  * POWER(2,  4)
            + v5.b  * POWER(2,  5)
            + v6.b  * POWER(2,  6)
            + v7.b  * POWER(2,  7)
            + v8.b  * POWER(2,  8)
            + v9.b  * POWER(2,  9)
            + v10.b * POWER(2, 10)
            AS INT
        )
		/2 
		AS v_int,

          v1.b  * POWER(CAST(2 AS DECIMAL(38,20)), -1)
        + v2.b  * POWER(CAST(2 AS DECIMAL(38,20)), -2)
        + v3.b  * POWER(CAST(2 AS DECIMAL(38,20)), -3)
        + v4.b  * POWER(CAST(2 AS DECIMAL(38,20)), -4)
        + v5.b  * POWER(CAST(2 AS DECIMAL(38,20)), -5)
        + v6.b  * POWER(CAST(2 AS DECIMAL(38,20)), -6)
        + v7.b  * POWER(CAST(2 AS DECIMAL(38,20)), -7)
        + v8.b  * POWER(CAST(2 AS DECIMAL(38,20)), -8)
        + v9.b  * POWER(CAST(2 AS DECIMAL(38,20)), -9)
        + v10.b * POWER(CAST(2 AS DECIMAL(38,20)), -10)
        AS v_float

    FROM bits v1
    CROSS JOIN bits v2
    CROSS JOIN bits v3
    CROSS JOIN bits v4
    CROSS JOIN bits v5
    CROSS JOIN bits v6
    CROSS JOIN bits v7
    CROSS JOIN bits v8
    CROSS JOIN bits v9
    CROSS JOIN bits v10
)

SELECT
    ROW_NUMBER() OVER (ORDER BY v_int) AS rn,
    calcs.*,
	loadtime = getdate()
FROM calcs

GO
