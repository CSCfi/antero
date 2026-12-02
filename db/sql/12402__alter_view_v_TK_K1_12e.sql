USE [ANTERO]
GO

/****** Object:  View [dw].[v_TK_K1_12e]    Script Date: 12.11.2026 11.59.48 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





ALTER VIEW [dw].[v_TK_K1_12e] AS 

--Huom. Tarkista ikar-luokitus ja sisältö aineiston saapuessa. Luotu kaksiportainen ikar20_max takautuvasti jäädytyksiin. JS 7.10.2026


SELECT 
	varainhoitovuosi = right([rahoituskausi],4)+1
	,suoritusvuosi = [Tutkinnon_suoritusvuosi]
	,suorituskausi = [Tutkinnon_suorituskausi]
	,[rahoituskausi]
	,[ikar20_max] = case when [ikar21] = '1' then '1' when [ikar21] in ('2','3') then '2' end -- sama luokitus kuin sopv_26_2025
	--,[ikar20_max] = case when [ikar21] in ('1','2') then '1' when [ikar21] = '3' then '2' end --sopv_26_2026 alkaen ikar20 mukainen (korvaa tarvittaessa ikar21 -> ikar20)
	,[aikielir1]
	,[maksuton_koulutus]
	,[jarj_opisk]
	,[jarj_tutk] = nullif([jarj_tutk], 'NULL')
	,[tutk]
    ,[pohjakoulutus]
    ,[korkein_pohjakoulutus]
	,[lkm]
FROM [TK_H9098_CSC].[dbo].[TK_K1_12e_sopv_26_2026] t

UNION ALL

SELECT 
	varainhoitovuosi = right([rahoituskausi],4)+1
	,suoritusvuosi = [Tutkinnon_suoritusvuosi]
	,suorituskausi = [Tutkinnon_suorituskausi]
	,[rahoituskausi]
	,[ikar20_max] = case when [ikar21] = '1' then '1' when [ikar21] in ('2','3') then '2' end --sopv_26_2025 eri luokitus
	,[aikielir1]
	,[maksuton_koulutus]
	,[jarj_opisk]
	,[jarj_tutk] = nullif([jarj_tutk], 'NULL')
	,[tutk]
    ,[pohjakoulutus]
    ,[korkein_pohjakoulutus]
	,[lkm]
FROM [TK_H9098_CSC].[dbo].[TK_K1_12e_sopv_26_2025] t


