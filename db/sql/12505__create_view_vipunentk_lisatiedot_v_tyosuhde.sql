USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_tyosuhde]    Script Date: 29.12.2026 14.11.14 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




CREATE OR ALTER  VIEW [dbo].[v_tyosuhde]
AS
SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[tyosuhde_koodi]
      ,[tyosuhde]
      ,[tyosuhde_SV]
      ,[tyosuhde_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[tyosuhde]

GO


