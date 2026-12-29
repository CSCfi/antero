USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_kelpoisuusnimike_hitu]    Script Date: 29.12.2026 10.33.33 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




CREATE OR ALTER  VIEW [dbo].[v_kelpoisuusnimike_hitu] AS

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[kelpoisuus_koodi]
      ,[kelpoisuus_nimike]
      ,[kelpoisuus_nimike_SV]
      ,[kelpoisuus_nimike_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_DW].[dbo].[d_kelpoisuusnimike_hitu]

UNION ALL

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[kelpoisuus_koodi]
      ,[kelpoisuus_nimike]
      ,[kelpoisuus_nimike_SV]
      ,[kelpoisuus_nimike_EN]
      ,[jarjestys]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[v_kelpoisuusnimike_hitu]
WHERE virhetilanne='K'

GO


