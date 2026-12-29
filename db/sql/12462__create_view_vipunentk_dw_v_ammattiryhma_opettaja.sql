USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_ammattiryhma_opettaja]    Script Date: 29.12.2026 9.09.55 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



CREATE OR ALTER VIEW [dbo].[v_ammattiryhma_opettaja]
AS
SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[ammattiryhma_koodi]
      ,[ammattiryhma]
      ,[ammattiryhma_SV]
      ,[ammattiryhma_EN]
      ,[ammattiryhma_peruskoulu]
      ,[ammattiryhma_peruskoulu_SV]
      ,[ammattiryhma_peruskoulu_EN]
      ,[jarjestys]
      ,[jarjestys_peruskoulu]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_DW].[dbo].[d_ammattiryhma_opettaja]

UNION ALL

SELECT [id]
      ,[luotu]
      ,[alkaa]
      ,[paattyy]
      ,[ammattiryhma_koodi]
      ,[ammattiryhma]
      ,[ammattiryhma_SV]
      ,[ammattiryhma_EN]
      ,[ammattiryhma_peruskoulu]
      ,[ammattiryhma_peruskoulu_SV]
      ,[ammattiryhma_peruskoulu_EN]
      ,[jarjestys]
      ,[jarjestys_peruskoulu]
      ,[virhetilanne]
      ,[poistettu]
      ,[tietolahde]
      ,[kommentti]
FROM [VipunenTK_lisatiedot].[dbo].[v_ammattiryhma_opettaja]
WHERE virhetilanne = 'K'


GO


