USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_virta_patevyydet]    Script Date: 29.12.2026 14.38.42 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




CREATE OR ALTER view [dbo].[v_virta_patevyydet]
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
FROM [VipunenTK_lisatiedot].[dbo].[virta_patevyydet]

GO


