USE [ANTERO]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



CREATE OR ALTER VIEW [dw].[v_koski_amm_opiskelijat_ja_tutkinnot_cultures_TK_1_22] AS

--Karsittu näkymä aineiston K1.22 poiminnan tarpeisiin. Vuosirajaus vaihdettava.

/*
select * 
from [dw].[v_koski_amm_opiskelijat_ja_tutkinnot_cultures_TK_1_22]
order by oppija_oid, opiskeluoikeuden_alkamisajankohta, opiskeluoikeus_oid

select suorituksen_tyyppi, count(distinct oppija_oid)
from [dw].[v_koski_amm_opiskelijat_ja_tutkinnot_cultures_TK_1_22]
group by suorituksen_tyyppi
order by suorituksen_tyyppi
*/

SELECT DISTINCT
	tilv = tilastovuosi
	,oppija_oid = q.master_oid --sisältönä master-oid sopv25-
	,opiskeluoikeus_oid
	,opiskeluoikeuden_alkamisajankohta = oo_alkamisajankohta
	,suorituksen_tyyppi = case when suorituksen_tyyppi_fi = 'Tutkinnon osaa pienempi kokonaisuus' then suorituksen_tyyppi_fi else tutkintotyypin_ryhma_fi end 
	,tyov = case when left(tyovoimakoulutus_fi,2) = 'Ei' or tyovoimakoulutus_fi = 'Tieto puuttuu' then 2 else 1 end
	,syntymaaika 
	,sukupuoli 
	,aidinkieli 
	,kansalaisuus = left(kansalaisuus,3)

FROM (

	SELECT 
		f.tilastovuosi
		,oo_alkamisajankohta
		,[tutkintotyypin_ryhma_fi] = case when d24.kytkin_koodi = 1 then 'Muu ammatillinen koulutus' else d4.tutkintotyypin_ryhma_fi end
		,[suorituksen_tyyppi_fi] = d17.selite_fi
		,[tyovoimakoulutus_fi] = d19b.kytkin_fi 
		,f.master_oid
		,opiskeluoikeus_oid
	
	FROM dw.f_koski_amm_opiskelijat_ja_tutkinnot_yhdistetty f
	LEFT JOIN dw.d_koulutusluokitus d4 ON d4.id = f.d_koulutusluokitus_id
	LEFT JOIN dw.d_suorituksen_tyyppi d17 ON d17.id = f.d_suorituksen_tyyppi_id
	LEFT JOIN dw.d_opintojenrahoitus d19 ON d19.id = f.d_opintojenrahoitus_id
	LEFT JOIN dw.d_kytkin d19b ON d19b.kytkin_koodi = d19.tyovoimakoulutus
	LEFT JOIN dw.d_kytkin d24 ON d24.id = f.d_kytkin_muu_ammatillinen_id

	WHERE 1=1
	AND uudet_opiskelijat = 1 
	AND tilastovuosi = 2025 --HUOM. VAIHDA VUOSI

) q

LEFT JOIN Koski_SA.sa.sa_koski_henkilo_master h on h.master_oid = q.master_oid 

WHERE 1=1
AND (
	[suorituksen_tyyppi_fi] = 'Tutkinnon osaa pienempi kokonaisuus' 
	OR tutkintotyypin_ryhma_fi in ('Muu ammatillinen koulutus', 'Valmentava koulutus')
)

GO
