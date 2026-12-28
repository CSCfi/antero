USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_kunnan_kokoluokka]    Script Date: 28.12.2026 10.56.57 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE OR ALTER VIEW [dbo].[v_kunnan_kokoluokka] AS

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[kunnan_kokoluokka_koodi]
      ,[kunnan_kokoluokka]
      ,[kunnan_kokoluokka_SV]
      ,[kunnan_kokoluokka_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[kunnan_kokoluokka]

UNION ALL

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[kunnan_kokoluokka_koodi]
      ,[kunnan_kokoluokka]
      ,[kunnan_kokoluokka_SV]
      ,[kunnan_kokoluokka_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
  FROM [VipunenTK_lisatiedot].[dbo].[v_kunnan_kokoluokka]
WHERE virhetilanne = 'K'

GO


