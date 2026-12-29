USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_kelpoisuus_tehtavaan_hitu]    Script Date: 29.12.2026 10.57.23 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO






CREATE OR ALTER  VIEW [dbo].[v_kelpoisuus_tehtavaan_hitu] AS

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[kelpoisuus_koodi]
      ,[kelpoisuus]
      ,[kelpoisuus_SV]
      ,[kelpoisuus_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[kelpoisuus_tehtavaan_hitu]

GO


