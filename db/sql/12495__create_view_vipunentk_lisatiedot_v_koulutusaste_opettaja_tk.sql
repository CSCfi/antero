USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_koulutusaste_opettaja_tk]    Script Date: 29.12.2026 13.15.23 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO







CREATE OR ALTER  VIEW [dbo].[v_koulutusaste_opettaja_tk] AS

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[koulutusaste_koodi]
      ,[koulutusaste]
      ,[koulutusaste_SV]
      ,[koulutusaste_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[koulutusaste_opettaja_tk]

GO


