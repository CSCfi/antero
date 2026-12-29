USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_hinnoittelutunnus]    Script Date: 29.12.2026 10.08.58 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE OR ALTER VIEW [dbo].[v_hinnoittelutunnus]
AS
SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[hitu_koodi]
      ,[hitunimi]
      ,[hitunimi_SV]
      ,[hitunimi_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[v_hinnoittelutunnus]
WHERE virhetilanne = 'K'

UNION ALL

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[hitu_koodi]
      ,[hitunimi]
      ,[hitunimi_SV]
      ,[hitunimi_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_DW].[dbo].[d_hinnoittelutunnus]

GO


