USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_paaasiallinen_toiminta_opettaja]    Script Date: 29.12.2026 13.35.44 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO






CREATE OR ALTER   VIEW [dbo].[v_paaasiallinen_toiminta_opettaja]
AS 

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[paaasiallinen_toiminta_koodi]
      ,[paaasiallinen_toiminta]
      ,[paaasiallinen_toiminta_SV]
      ,[paaasiallinen_toiminta_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_DW].[dbo].[d_paaasiallinen_toiminta_opettaja]

UNION ALL

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[paaasiallinen_toiminta_koodi]
      ,[paaasiallinen_toiminta]
      ,[paaasiallinen_toiminta_SV]
      ,[paaasiallinen_toiminta_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[v_paaasiallinen_toiminta_opettaja] WHERE virhetilanne = 'K'


GO


