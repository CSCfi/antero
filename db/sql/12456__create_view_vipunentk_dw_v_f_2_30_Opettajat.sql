USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_f_2_30_Opettajat]    Script Date: 28.12.2026 16.45.42 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO















CREATE OR ALTER          VIEW [dbo].[v_f_2_30_Opettajat] AS

SELECT 
      [tilv]
      ,[tilv_date]
      ,[sp]
      ,[ikaryhma]
      ,[koulk]
      ,[koulk_opisk]
      ,[saika]
      ,[svuosi]
      ,[tyonantajasektori]
      ,[oy_maak]
      ,[ptoim_edv]
      ,[ptoim_seurv]
      ,[kokemus]
      ,[ammattikoodi]
      ,[toimiala]
      ,[koko]
      ,[hitu]
      --[hitunimi]
      ,[kelpoinen]
      ,[aineenopettaja_yo]
      ,[pedagogiset_yo]
      ,[erityisopettaja_amk]
      ,[sektori_kaste_tk]
	  ,[ammattiryhma_avain]
	  ,[ammattiryhma_avain_pk]
      --,[sektori_kaste_tk_jarjestys]
      ,[kelpoisuus_kaste_tk]
      ,[rivinro]
	  ,[kaste]
      ,[hitu_kelpoisuudet]
	  ,[hitu_kelpoisuudet_avain]
      ,[ainekelpoisuus] = p1.value
      ,[opepatevyys] = p2.value
      ,[lkm]
      ,[tietolahde]
FROM (

SELECT
       [tilv]
      ,[tilv_date]
      ,[sp]
      ,[ikaryhma]
      ,[koulk]
      ,[koulk_opisk]
      ,[saika]
	  ,[svuosi] = case when isnumeric([saika]) = 1 then cast(left([saika], 4) as int) else -1 end
      ,[tyonantajasektori]
      ,[oy_maak]
      ,[ptoim_edv]
      ,[ptoim_seurv]
      ,[kokemus]
      ,[ammattikoodi]
      ,[toimiala]
      ,[koko] = 
	  case
		when [koko] in ('1', '2') then '6'
		else [koko]
	  end
      ,[hitu]
      --,[hitunimi]
      ,[kelpoinen]

      ,[aineenopettaja_yo]
      ,[pedagogiset_yo]
      ,[erityisopettaja_amk]

      ,[sektori_kaste_tk]
	  --,[sektori_kaste_tk_jarjestys] = coalesce(nullif(trim([sektori_kaste_tk]), '.'), '9')

	  ,[ammattiryhma_avain] = -- luokitukseen ei vielä ole täydennetty korkeakoulutasoja
		case
			when d1.ammattiluokitus_2010_4_taso_koodi = '2342' then '1'  -- Varhaiskasvatuksen opettajat ja esiopettajat
			when d1.ammattiluokitus_2010_5_taso_koodi in ('23412', '23301', '23302', '23303', '23304') then '3' -- Aineenopettajat ja muut opettajat
			WHEN d1.ammattiluokitus_2010_4_taso_koodi = '2320' then '3' -- Aineenopettajat ja muut opettajat
			when d1.ammattiluokitus_2010_5_taso_koodi = '23411' then '2'  -- Luokanopettajat			
			when d1.ammattiluokitus_2010_5_taso_koodi = '23591' then '5'  -- Opinto-ohjaajat
			when d1.ammattiluokitus_2010_4_taso_koodi = '2352' then '4'  -- Erityisopettajat
			else '6'  --Muut
		end

	 ,[ammattiryhma_avain_pk] = -- luokitukseen ei vielä ole täydennetty korkeakoulutasoja
		case
			when d1.ammattiluokitus_2010_4_taso_koodi = '2342' then '1'  -- Esiopettajat
			when d1.ammattiluokitus_2010_5_taso_koodi in ('23412', '23301', '23302', '23303', '23304') then '3' -- Aineenopettajat
			WHEN d1.ammattiluokitus_2010_4_taso_koodi in ('2320', '2353', '2354', '2355') then '3' -- Aineenopettajat
			when d1.ammattiluokitus_2010_5_taso_koodi = '23411' then '2'  -- Luokanopettajat
			when d1.ammattiluokitus_2010_4_taso_koodi = '2359' then '5'  -- Oppilaanohjaajat
			when d1.ammattiluokitus_2010_4_taso_koodi = '2352' then '4'  -- Erityisopettajat  ja erityisluokanopettajat
			else '6'  -- Muut
		end

	  ,[kelpoisuus_kaste_tk] = 
			case [sektori_kaste_tk]
				when '1' then [varhaiskasvatus_kelpoisuus]
				when '2' then [perusaste_alempi_kelpoisuus]
				when '3' then [perusaste_ylempi_kelpoisuus]
				when '4' then [lukio_kelpoisuus]
				when '5' then [ammatillinen_kelpoisuus] -- ammatillisen kalpoisuutta ei pystytä Wittigin mukaan päättelemään nykyisestä opettaja-aineistosta, joten  sieltä tulee vain NULL-arvoja eli kaikille tulee tieto puuttuu
				else '9'
			end

	  ,rivinro = row_number() over(order by tilv) --yhdistelmäavaimien purkamista varten

	  ,[kaste] = 
		case 
			when toimiala in ('85100','88911','88919') and ammattikoodi in ('2342','2352') then '0'  -- Varhaiskasvatus ja esiopetus
			when toimiala in ('85200') and ammattikoodi in ('23411','23412','2352','23591') then '1' -- Perusopetus, vuosiluokat 1-6
			when toimiala in ('85311') and ammattikoodi in ('23301','23302','23303','23304','2352','23591') then '2' -- Perusopetus, vuosiluokat 7-9
			when toimiala in ('85312') and ammattikoodi in ('2320','23301','23302','23303','23304','2352','23591') then '34' -- Lukiokoulutus
			when toimiala in ('85320') and ammattikoodi in ('2320','23301','23302','23303','23304','2352','23591') then '35' -- Ammatillinen koulutus
			when ammattikoodi in ('2342') then '0' -- Varhaiskasvatus ja esiopetus
			when ammattikoodi in ('23411','23412') then '1' -- Perusopetus, vuosiluokat 1-6
			when ammattikoodi in ('2320') then '35' -- Ammatillinen koulutus
			when toimiala in ('85520') then '50' -- Taiteen ja musiikin koulutus
			when toimiala in ('85591') then '60' -- Kansanopistot, kansalaisopistot, työväenopistot yms.
			else '99' -- Muu tai tuntematon
		end

	  ,[hitu_kelpoisuudet] = coalesce(
		nullif(
			CONCAT_WS(', ',
				CASE WHEN [peruskoulu] = '1' THEN 'peruskoulu' END,
				CASE WHEN [lukio] = '1' THEN 'lukio' END,
				CASE WHEN [rehtori] = '1' THEN 'rehtori' END,
				CASE WHEN [lehtori] = '1' THEN 'lehtori' END,
				CASE WHEN [luokanopettaja] = '1' THEN 'luokanopettaja' END,
				CASE WHEN [esiopettaja] = '1' THEN 'esiopettaja' END,
				CASE WHEN [erityisopettaja] = '1' THEN 'erityisopettaja' END,
				CASE WHEN [tuntiopettaja] = '1' THEN 'tuntiopettaja' END,
				CASE WHEN [vakaopettaja] = '1' THEN 'varhaiskasvatuksen opettajat' END,
				CASE WHEN [opo] = '1' THEN 'opo' END,
				CASE WHEN [sairaalaope] = '1' THEN 'sairaalaope' END
			),
			''
		)
		,'ei kelpoisuuksia (hinnoittelutunnus)' --'-1' - luokitus selitteineen myöhemmin
	  )

	  ,[hitu_kelpoisuudet_avain] = coalesce(
		nullif(
			CONCAT_WS('',
				CASE WHEN [peruskoulu] = '1' THEN '10' END,
				CASE WHEN [lukio] = '1' THEN '11' END,
				CASE WHEN [rehtori] = '1' THEN '21' END,
				CASE WHEN [lehtori] = '1' THEN '22' END,
				CASE WHEN [luokanopettaja] = '1' THEN '23' END,
				CASE WHEN [esiopettaja] = '1' THEN '24' END,
				CASE WHEN [erityisopettaja] = '1' THEN '25' END,
				CASE WHEN [tuntiopettaja] = '1' THEN '26' END,
				CASE WHEN [vakaopettaja] = '1' THEN '27' END,
				CASE WHEN [opo] = '1' THEN '28' END,
				CASE WHEN [sairaalaope] = '1' THEN '29' END
			),
			''
		)
		,'99999999' 
	)

	  --unpivotoitavat avaimet

      ,[ainekelpoisuudet] = coalesce(
		nullif(
			CONCAT_WS(',',
				[ainekelpoisuus1],
				[ainekelpoisuus2],
				[ainekelpoisuus3],
				[ainekelpoisuus4],
				[ainekelpoisuus5]
			),
			''
		)
		,'-1'
	  )
      ,[opepatevyydet] = coalesce(
		nullif(
			CONCAT_WS(',',
				CASE WHEN [ik] = 1 THEN 'ik' END,
				CASE WHEN [il] = 1 THEN 'il' END,
				CASE WHEN [im] = 1 THEN 'im' END,
				CASE WHEN [in] = 1 THEN 'in' END,
				CASE WHEN [io] = 1 THEN 'io' END,
				CASE WHEN [ip] = 1 THEN 'ip' END,
				CASE WHEN [iq] = 1 THEN 'iq' END,
				CASE WHEN [ir] = 1 THEN 'ir' END,
				CASE WHEN [is] = 1 THEN 'is' END,
				CASE WHEN [it] = 1 THEN 'it' END,
				CASE WHEN [iu] = 1 THEN 'iu' END,
				CASE WHEN [iv] = 1 THEN 'iv' END,
				CASE WHEN [iw] = 1 THEN 'iw' END,
				CASE WHEN [ix] = 1 THEN 'ix' END,
				CASE WHEN [iy] = 1 THEN 'iy' END,
				CASE WHEN [ja] = 1 THEN 'ja' END,
				CASE WHEN [jb] = 1 THEN 'jb' END,
				CASE WHEN [jc] = 1 THEN 'jc' END,
				CASE WHEN [jd] = 1 THEN 'jd' END,
				CASE WHEN [ke] = 1 THEN 'ke' END,
				CASE WHEN [oa] = 1 THEN 'oa' END,
				CASE WHEN [ob] = 1 THEN 'ob' END,
				CASE WHEN [oe] = 1 THEN 'oe' END,
				CASE WHEN [of] = 1 THEN 'of' END,
				CASE WHEN [og] = 1 THEN 'og' END,
				CASE WHEN [pv] = 1 THEN 'pv' END,
				CASE WHEN [rv] = 1 THEN 'rv' END,
				CASE WHEN [sv] = 1 THEN 'sv' END,
				CASE WHEN [va] = 1 THEN 'va' END,
				CASE WHEN [vo] = 1 THEN 'vo' END,
				CASE WHEN [vs] = 1 THEN 'vs' END
			),
			''
		)
		,'-1'
	  )

      ,[lkm]
      ,a.[tietolahde]
FROM [VipunenTK_DW].[dbo].[sa_2_30_Opettajat] a
LEFT JOIN VipunenTK.dbo.d_ammattiluokitus_2010 d1 ON d1.ammattiluokitus_2010_avain = coalesce(a.ammattikoodi, '-1')

) f


CROSS APPLY STRING_SPLIT(f.ainekelpoisuudet, ',') p1
CROSS APPLY STRING_SPLIT(f.opepatevyydet, ',') p2

GO


