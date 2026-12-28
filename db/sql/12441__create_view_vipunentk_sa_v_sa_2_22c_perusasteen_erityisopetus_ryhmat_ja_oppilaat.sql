USE [VipunenTK_SA]
GO

/****** Object:  View [dbo].[v_sa_2_22c_perusasteen_erityisopetus_ryhmat_ja_oppilaat]    Script Date: 28.12.2026 13.41.15 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO















CREATE OR ALTER  VIEW [dbo].[v_sa_2_22c_perusasteen_erityisopetus_ryhmat_ja_oppilaat] AS

SELECT [tilv] = CAST(tilv as nvarchar(4))
	,[tilv_date] = CAST(tilv+'0101' as date)
	,[jarj] = CAST(jarj as nvarchar(10))
	,[tunn] = CAST(tunn as nvarchar(5))
	,[opoh8m] = CAST(opoh8m as int)
	,[opoh8n] = CAST(opoh8n as int)
	,[opoh9m] = CAST(opoh9m as int)
	,[opoh9n] = CAST(opoh9n as int)
	,[opohy] = CAST(opohy as int)
	,[opet] = CAST(opet as int)
	,[erop] = CAST(erop as int)
	,[elop] = CAST(elop as int)
	,[eropk] = CAST(eropk as int)
	,[elopk] = CAST(elopk as int)
	,[lk16] = CAST(lk16 as int)
	,[lk79] = CAST(lk79 as int)
	,[op16] = CAST(op16 as int)
	,[op79] = CAST(op79 as int)
	,[lkka16] = CAST(lkka16 as int)
	,[lkka79] = CAST(lkka79 as int)
	,[pr16] = CAST(pr16 as int)
	,[pr79] = CAST(pr79 as int)
	,[prop16] = CAST(prop16 as int)
	,[prop79] = CAST(prop79 as int)
	,[prka16] = CAST(prka16 as int)
	,[prka79] = CAST(prka79 as int)
	,[er16] = CAST(er16 as int)
	,[er79] = CAST(er79 as int)
	,[erop16] = CAST(erop16 as int)
	,[erop79] = CAST(erop79 as int)
	,[erka16] = CAST(erka16 as int)
	,[erka79] = CAST(erka79 as int)
	,[luontipvm] = CAST(luontipvm as date)
	,[tietolahde] = CAST(tietolahde as nvarchar(20))

FROM (

SELECT [tilv]
      ,[jarj]
      ,[tunn]
      ,[opoh8m]
      ,[opoh8n]
      ,[opoh9m]
      ,[opoh9n]
      ,[opohy]
      ,[opet]
      ,[erop]
      ,[elop]
      ,[eropk]
      ,[elopk]
      ,[lk16]
      ,[lk79]
      ,[op16]
      ,[op79]
      ,[lkka16]
      ,[lkka79]
      ,[pr16]
      ,[pr79]
      ,[prop16]
      ,[prop79]
      ,[prka16]
      ,[prka79]
      ,[er16]
      ,[er79]
      ,[erop16]
      ,[erop79]
      ,[erka16]
      ,[erka79]
      ,[luontipvm]
	  ,[tietolahde] = 'TK_2_22c_sopv_26'
FROM [TK_H9098_CSC].[dbo].[TK_K2_22c_sopv_26]

-- UNION ALL

) kaikkiVuodet

GO


