USE [ANTERO]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



ALTER VIEW [dw].[v_TK_K1_16] AS 

--lähdenäkymä muodostettu erillisraporttia varten, tätä käytetään vain opiskelijavuosien painotukseen

SELECT 
	[generoitu]
    ,[varainhoitovuosi]
    ,[rahoituskausi]
    ,[tarkastelukausi]
    ,[tilv]
    ,[ikar8]
    ,[ikar20]
    ,[maksuttomuuden_piirissa]
    ,[aikielir1]
    ,[jarj]
    ,[jarjnim]
    ,[tutktyyp]
    ,[koulk]
    ,[alvv]
    ,[rahoitus]
    ,[pohjakoulutus]
    ,[kustannusryhma]
    ,[suorituksen_tyyppi]
    ,[kaste_t2_e]
    ,[kaste_t2ni_e]
    ,[kala_t2_e]
    ,[kala_t2ni_e]
    ,[pohjakoulutus_ulkom]
    ,[kaste_t2_e_ulkom]
    ,[kaste_t2ni_e_ulkom]
    ,[kala_t2_e_ulkom]
    ,[kala_t2ni_e_ulkom]
    ,[opiskelijavuodet]
    ,[pohjakoulutus_lahtotaso]
    ,[pohjakoulutus_lahtotaso_kerroin]

FROM [dw].[v_TK_K1_16_sis_estimaatti]

WHERE generoitu = 0

GO
