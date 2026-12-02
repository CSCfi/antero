ALTER PROCEDURE [sa].[p_lataa_sa_amos_tutkinnot_pohjakoulutus_kaikki_unpivot_uusi] AS

TRUNCATE TABLE sa.sa_amos_tutkinnot_pohjakoulutus_kaikki_unpivot_uusi

INSERT INTO sa.sa_amos_tutkinnot_pohjakoulutus_kaikki_unpivot_uusi (
	rahoituskausi
	,suorituskausi
	,ytunnus
	,tutk_pohjakoul
	,tutk_ei_pohjakoul
	,tutk_yhteensa
	,pk_osuus
	,ei_pk_osuus
	,pk_osuus_kaikki
	,ei_pk_osuus_kaikki
	,source
)

SELECT 
	rahoituskausi
	,suorituskausi
	,ytunnus
	,tutk_pohjakoul = sum(pohjak_lkm)
	,tutk_ei_pohjakoul = sum(ei_pohjak_lkm) 
	,tutk_yhteensa = sum(yhteensa_lkm)
	,pk_osuus = cast(case when sum(yhteensa_lkm) > 0 then 1.0 * sum(pohjak_lkm) / sum(yhteensa_lkm) end as decimal(15,14))
	,ei_pk_osuus = cast(case when sum(yhteensa_lkm) > 0 then 1.0 * sum(ei_pohjak_lkm) / sum(yhteensa_lkm) end as decimal(15,14))
	--järjestäjäkohtaisen tiedon puuttuessa käytetään koko jakaumaa
	,pk_osuus_kaikki = cast(1.0 * sum(sum(pohjak_lkm)) over (partition by rahoituskausi, suorituskausi) / sum(sum(yhteensa_lkm)) over (partition by rahoituskausi, suorituskausi) as decimal(15,14))
	,ei_pk_osuus_kaikki = cast(1.0 * sum(sum(ei_pohjak_lkm)) over (partition by rahoituskausi, suorituskausi) / sum(sum(yhteensa_lkm)) over (partition by rahoituskausi, suorituskausi) as decimal(15,14))
	,source = 'p_lataa_sa_amos_tutkinnot_pohjakoulutus_kaikki_unpivot_uusi'

FROM (

	SELECT 
		rahoituskausi
		,suorituskausi
		,ytunnus = coalesce(ytunnus_amos_spl, jarj_opisk)
		,pohjak_lkm = 
			case
				when [pohjakoulutus] = '3' then lkm else 0
			end
		,ei_pohjak_lkm = 
			case
				when [pohjakoulutus] = '3' then 0 else lkm
			end 
		,yhteensa_lkm = lkm
 
	FROM [dw].[v_TK_K1_12e] v
	LEFT JOIN dw.d_amos_spl_jarjestaja_linkki d on d.ytunnus_avain = v.jarj_opisk
) q

WHERE yhteensa_lkm > 0

GROUP BY 
	rahoituskausi
	,suorituskausi
	,ytunnus

