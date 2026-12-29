USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_koulutusaste_kelpoisuus_tk]    Script Date: 29.12.2026 12.28.22 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





CREATE OR ALTER  VIEW [dbo].[v_koulutusaste_kelpoisuus_tk] AS

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[kaste_kelpoisuus_koodi]
      ,[kaste_kelpoisuus]
      ,[kaste_kelpoisuus_SV]
      ,[kaste_kelpoisuus_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[koulutusaste_kelpoisuus_tk]

GO


