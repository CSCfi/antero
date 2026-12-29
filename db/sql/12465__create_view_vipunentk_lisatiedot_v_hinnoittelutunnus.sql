USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_hinnoittelutunnus]    Script Date: 29.12.2026 10.07.20 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



CREATE OR ALTER  view [dbo].[v_hinnoittelutunnus]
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
FROM [VipunenTK_lisatiedot].[dbo].[hinnoittelutunnus]

GO


