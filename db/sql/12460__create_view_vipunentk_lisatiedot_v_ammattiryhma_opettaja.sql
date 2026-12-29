USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_ammattiryhma_opettaja]    Script Date: 29.12.2026 9.08.08 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





CREATE OR ALTER view [dbo].[v_ammattiryhma_opettaja]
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
  FROM [VipunenTK_lisatiedot].[dbo].[ammattiryhma_opettaja]

GO


