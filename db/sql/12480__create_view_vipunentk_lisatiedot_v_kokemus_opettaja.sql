USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_kokemus_opettaja]    Script Date: 29.12.2026 12.03.30 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



CREATE OR ALTER VIEW [dbo].[v_kokemus_opettaja] AS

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
FROM [VipunenTK_lisatiedot].[dbo].[kokemus_opettaja]

GO


