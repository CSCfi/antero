USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_virta_patevyydet]    Script Date: 29.12.2026 14.41.32 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO










CREATE OR ALTER       VIEW [dbo].[v_virta_patevyydet]
AS
SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[patevyys_koodi]
      ,[patevyys]
      ,[patevyys_SV]
      ,[patevyys_EN]
      ,[patevyysryhma]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_DW].[dbo].[d_virta_patevyydet]

UNION ALL

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[patevyys_koodi]
      ,[patevyys]
      ,[patevyys_SV]
      ,[patevyys_EN]
      ,[patevyysryhma]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[v_virta_patevyydet]
where virhetilanne = 'K'

GO


