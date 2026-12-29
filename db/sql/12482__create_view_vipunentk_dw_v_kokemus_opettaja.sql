USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_kokemus_opettaja]    Script Date: 29.12.2026 12.05.02 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO












CREATE OR ALTER      VIEW [dbo].[v_kokemus_opettaja]
AS

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[kokemus_koodi]
      ,[kokemus]
      ,[kokemus_SV]
      ,[kokemus_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_DW].[dbo].[d_kokemus_opettaja]

UNION ALL

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[kokemus_koodi]
      ,[kokemus]
      ,[kokemus_SV]
      ,[kokemus_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[v_kokemus_opettaja]
WHERE virhetilanne = 'K'

GO


