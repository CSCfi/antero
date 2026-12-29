USE [VipunenTK]
GO

/****** Object:  View [dbo].[v_f_tab_opettajat_2_30]    Script Date: 29.12.2026 15.02.18 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





































CREATE OR ALTER                       VIEW [dbo].[v_f_tab_opettajat_2_30] AS

SELECT --TOP 1000

    rivinro, --yhdistelmäavaimien purkamista varten
	[Tilastovuosi] = [tilastointivuosi],

	[Sukupuoli] = d6.sukupuoli,
	[Ikäryhmä] = d7.ika,

	[Tutkinnon suoritusvuosi] = d1.vuosiselite,

	--[koulk],
	[Tutkinnon koulutusnimike] = d8.koulutus,
	[Tutkinnon koulutusaste, taso 1] = d8.iscle2011,
	[Tutkinnon koulutusaste, taso 2] = d8.Koulutusaste_taso2,
	[Tutkinnon koulutusala, taso 1] = d8.iscfibroad2013,
	[Tutkinnon koulutusala, taso 2] = d8.iscfinarrow2013,
	[Tutkinnon koulutusala, taso 3] = d8.iscfi2013,
	
	--[koulk_opisk],
	[Opiskelun koulutusnimike] = d9.koulutus,
	[Opiskelun koulutusaste, taso 1] = d9.iscle2011,
	[Opiskelun koulutusaste, taso 2] = d9.Koulutusaste_taso2,
	[Opiskelun koulutusala, taso 1] = d9.iscfibroad2013,
	[Opiskelun koulutusala, taso 2] = d9.iscfinarrow2013,
	[Opiskelun koulutusala, taso 3] = d9.iscfi2013,


	--[tyonantajasektori],
	[Työnantajasektori] = d2.tyonantajasektori2,

	--[oy_maak],
	[Työnantajan maakunta] = d5.maakunta,

	--[toimiala],
	[Toimiala, päätaso Koulutus] = 
		case
			when d4.toimiala_2008 = 'Koulutus' then d4.toimiala_2008
			else 'Muu kuin Koulutus'
		end,
	[Toimiala, päätaso] = d4.toimiala_2008_koodi + ' ' + d4.toimiala_2008,
	[Toimiala] = d3.toimiala_2008_koodi + ' ' + d3.toimiala_2008,

	[Koulutusaste (TK)] = d11.[koulutusaste],
	[Kelpoisuus koulutusasteelle (TK)] = d10.[kaste_kelpoisuus],
	[Ammattiryhmä] = d12.[ammattiryhma],
	[Ammattiryhmä, peruskoulu] = d13.[ammattiryhma_peruskoulu],

	[Ammattiryhmä, taso 3] = d27.ammattiluokitus_2010_3_taso_koodi + ' ' + d27.ammattiluokitus_2010_3_taso,
	[Ammattiryhmä, taso 4] = d27.ammattiluokitus_2010_4_taso_koodi + ' ' + d27.ammattiluokitus_2010_4_taso,
	[Ammattiryhmä, taso 5] = 
		case
			when d27.ammattiluokitus_2010_5_taso_koodi = '-1' then d27.ammattiluokitus_2010_4_taso_koodi + ' ' + d27.ammattiluokitus_2010_4_taso
			else d27.ammattiluokitus_2010_5_taso_koodi + ' ' + d27.ammattiluokitus_2010_5_taso
		end,

	[Työsuhteen kokoaikaisuus] = d14.[tyosuhde],
	[Koulutusaste] = d15.[koulutusaste],

	[Opettajana toimitut vuodet] = d16.[kokemus],
	[Pääasiallinen toiminta ed. v.] = d17.[paaasiallinen_toiminta],
	[Pääasiallinen toiminta seur. v.] = d18.[paaasiallinen_toiminta],

	[Kelpoisuus tehtävään (hinnoittelutunnus)] = d19.kelpoisuus,

	[Kelpoisuudet (hinnoittelutunnus)] = d20.[kelpoisuus_nimike],
    [Yliopistossa suoritettu aineenopettajakelpoisuus] = d21.kylla_ei,
    [Yliopistossa suoritettu opettajan pedagogiset opinnot] = d22.kylla_ei,
	[Erityisopettajapätevyys ammattikorkeakoulussa] = d23.kylla_ei,

	[Hinnoittelutunnus] = d24.[hitu_koodi] + ' ' + d24.[hitunimi],

	[Ainekelpoisuus] = d25.patevyys,
	[Opettajapätevyys] = d26.patevyys,


    -- SV versiot

	[Statistikår] = [tilastointivuosi],
	[Kön] = d6.[sukupuoli_SV],
	[Åldersgrupp] = d7.[ika_SV],

	[År då examen avlagts] = d1.[vuosiselite_SV],

	[Examens utbildningsbeteckning] = d8.[koulutus_SV],
	[Examens utbildningsnivå, nivå 1] = d8.[iscle2011_SV],
	[Examens utbildningsnivå, nivå 2] = d8.[Koulutusaste_taso2_SV],
	[Examens utbildningsområde, nivå 1] = d8.[iscfibroad2013_SV],
	[Examens utbildningsområde, nivå 2] = d8.[iscfinarrow2013_SV],
	[Examens utbildningsområde, nivå 3] = d8.[iscfi2013_SV],

	[Studiernas utbildningsbeteckning] = d9.[koulutus_SV],
	[Studiernas utbildningsnivå, nivå 1] = d9.[iscle2011_SV],
	[Studiernas utbildningsnivå, nivå 2] = d9.[Koulutusaste_taso2_SV],
	[Studiernas utbildningsområde, nivå 1] = d9.[iscfibroad2013_SV],
	[Studiernas utbildningsområde, nivå 2] = d9.[iscfinarrow2013_SV],
	[Studiernas utbildningsområde, nivå 3] = d9.[iscfi2013_SV],

	[Arbetsgivarsektor] = d2.[tyonantajasektori2_SV],
    [Arbetsgivarens landskap] = d5.[maakunta_SV],

	[Bransch, huvudnivå Utbildning] = 
		case
			when d4.[toimiala_2008] = 'Koulutus' then d4.[toimiala_2008_SV]
			else 'annat än Utbildning'
		end,
	[Bransch, huvudnivå] = d4.[toimiala_2008_koodi] + ' ' + d4.[toimiala_2008_SV],
	[Bransch] = d3.[toimiala_2008_koodi] + ' ' + d3.[toimiala_2008_SV],

	[Utbildningsnivå (Statistikcentralen)] = d11.[koulutusaste],
	[Behörighet för utbildningsnivån (Statistikcentralen)] = d10.[kaste_kelpoisuus_SV],
	[Yrkesgrupp] = d12.[ammattiryhma_SV],
	[Yrkesgrupp, grundskola] = d13.[ammattiryhma_peruskoulu_SV],

	[Yrkesgrupp, nivå 3] = d27.[ammattiluokitus_2010_3_taso_koodi] + ' ' + d27.[ammattiluokitus_2010_3_taso_SV],
	[Yrkesgrupp, nivå 4] = d27.[ammattiluokitus_2010_4_taso_koodi] + ' ' + d27.[ammattiluokitus_2010_4_taso_SV],
	[Yrkesgrupp, nivå 5] = 
		case
			when d27.[ammattiluokitus_2010_5_taso_koodi] = '-1' then d27.[ammattiluokitus_2010_4_taso_koodi] + ' ' + d27.[ammattiluokitus_2010_4_taso_SV]
			else d27.[ammattiluokitus_2010_5_taso_koodi] + ' ' + d27.[ammattiluokitus_2010_5_taso_SV]
		end,

	[Anställning på heltid eller deltid] = d14.[tyosuhde_SV],
	[Utbildningsnivå] = d15.[koulutusaste_SV],

	[Antal år som lärare] = d16.[kokemus_SV],
	[Huvudsaklig verksamhet föregående år] = d17.[paaasiallinen_toiminta_SV],
	[Huvudsaklig verksamhet följande år] = d18.[paaasiallinen_toiminta_SV],

	[Behörighet för uppgiften (lönepunkt)] = d19.[kelpoisuus_SV],
	[Behörigheter (lönepunkt)] = d20.[kelpoisuus_nimike_SV],
	[Ämneslärarbehörighet som avlagts vid universitet] = d21.[kylla_ei_SV],
	[Pedagogiska studier för lärare som avlagts vid universitet] = d22.[kylla_ei_SV],

	[Speciallärarbehörighet avlagd vid yrkeshögskola] = d23.[kylla_ei_SV],
	[Lönepunkt] = d24.[hitu_koodi] + ' ' + d24.[hitunimi_SV],
	
	[Ämnesbehörighet] = d25.[patevyys_SV],
	[Lärarbehörighet] = d26.[patevyys_SV],

	-- järjestys

	[jarjestys Tutkinnon suoritusvuosi] = d1.jarjestys,
	[jarjestys Työnantajasektori] = d2.jarjestys,
	[jarjestys Työnantajan maakunta] = d5.jarjestys_maakunta,

	[jarjestys Sukupuoli] = d6.jarjestys,
	[jarjestys Ikäryhmä] = d7.jarjestys_ika,

	[jarjestys Tutkinnon koulutusaste, taso 1] = d8.jarjestys_iscle2011,
	[jarjestys Tutkinnon koulutusaste, taso 2] = d8.jarjestys_Koulutusaste_taso2,
	[jarjestys Tutkinnon koulutusala, taso 1] = d8.jarjestys_iscfibroad2013,
	[jarjestys Tutkinnon koulutusala, taso 2] = d8.jarjestys_iscfinarrow2013,
	[jarjestys Tutkinnon koulutusala, taso 3] = d8.jarjestys_iscfi2013,

	[jarjestys Opiskelun koulutusaste, taso 1] = d9.jarjestys_iscle2011,
	[jarjestys Opiskelun koulutusaste, taso 2] = d9.jarjestys_Koulutusaste_taso2,
	[jarjestys Opiskelun koulutusala, taso 1] = d9.jarjestys_iscfibroad2013,
	[jarjestys Opiskelun koulutusala, taso 2] = d9.jarjestys_iscfinarrow2013,
	[jarjestys Opiskelun koulutusala, taso 3] = d9.jarjestys_iscfi2013,

	[jarjestys Koulutusaste (TK)] = d11.jarjestys,
	[jarjestys Kelpoisuus koulutusasteelle (TK)] = d10.[jarjestys],
	[jarjestys Ammattiryhmä] = d12.jarjestys,
	[jarjestys Ammattiryhmä, peruskoulu] = d13.jarjestys_peruskoulu,
	[jarjestys Työsuhteen kokoaikaisuus] = d14.jarjestys,
	[jarjestys Koulutusaste] = d15.jarjestys,
	[jarjestys Opettajana toimitut vuodet] = d16.jarjestys,
	[jarjestys Pääasiallinen toiminta ed. v.] = d17.jarjestys,
	[jarjestys Pääasiallinen toiminta seur. v.] = d18.jarjestys,
	[jarjestys Kelpoisuus tehtävään (hinnoittelutunnus)] = d19.jarjestys,
	[jarjestys Kelpoisuudet (hinnoittelutunnus)] = d20.[jarjestys],
	[jarjestys Yliopistossa suoritettu aineenopettajakelpoisuus] = d21.jarjestys,
    [jarjestys Yliopistossa suoritettu opettajan pedagogiset opinnot] = d22.jarjestys,
	[jarjestys Erityisopettajapätevyys ammattikorkeakoulussa] = d23.jarjestys,
 	[jarjestys Hinnoittelutunnus] = d24.jarjestys,  
	[jarjestys Ainekelpoisuus] = d25.jarjestys,
	[jarjestys Opettajapätevyys] = d26.jarjestys,

	[lkm]

FROM [dbo].[f_2_30_Opettajat] f

LEFT JOIN vipunentk.dbo.d_kausi d1 ON d1.kausi_id = f.svuosi
LEFT JOIN vipunentk.dbo.d_tyonantajasektori2 d2 ON d2.id = f.työnantajasektori_id
LEFT JOIN vipunentk.dbo.d_toimiala_2008 d3 ON d3.id = f.toimiala_id
LEFT JOIN vipunentk.dbo.d_toimiala_2008 d4 ON d4.id = f.toimiala_taso1_id
LEFT JOIN vipunentk.dbo.d_alueluokitus d5 ON d5.id = f.[työnantajan_maakunta_id]
LEFT JOIN vipunentk.dbo.d_sukupuoli d6 ON d6.id = f.sukupuoli_id
LEFT JOIN vipunentk.dbo.d_ika d7 ON  d7.id = f.ikaryhma_id 
LEFT JOIN vipunentk.dbo.d_koulutusluokitus d8 ON d8.id = f.tutkinnon_koulutuskoodi_id
LEFT JOIN vipunentk.dbo.d_koulutusluokitus d9 ON d9.id = f.opiskelun_koulutuskoodi_id

LEFT JOIN vipunentk.dbo.d_koulutusaste_kelpoisuus_tk d10 ON d10.id = f.kelpoisuus_kaste_tk_id
LEFT JOIN vipunentk.dbo.d_koulutusaste_opettaja_tk d11 ON d11.id = f.sektori_kaste_tk_id
LEFT JOIN vipunentk.dbo.d_ammattiryhma_opettaja d12 ON d12.id = f.ammattiryhma_id
LEFT JOIN vipunentk.dbo.d_ammattiryhma_opettaja d13 ON d13.id = f.ammattiryhma_pk_id
LEFT JOIN vipunentk.dbo.d_tyosuhde d14 ON d14.id = f.tyosuhteen_laatu_id
LEFT JOIN vipunentk.dbo.d_koulutusaste_opettaja d15 ON d15.id = f.kaste_id
LEFT JOIN vipunentk.dbo.d_kokemus_opettaja d16 on d16.id = f.kokemus_id

LEFT JOIN vipunentk.dbo.d_paaasiallinen_toiminta_opettaja d17 ON d17.id= f.ptoim_edv_id
LEFT JOIN vipunentk.dbo.d_paaasiallinen_toiminta_opettaja d18 ON d18.id= f.ptoim_seurv_id

LEFT JOIN vipunentk.dbo.d_kelpoisuus_tehtavaan_hitu d19 on d19.id = f.kelpoisuus_tehtavaan_hitu_id
LEFT JOIN vipunentk.dbo.d_kelpoisuusnimike_hitu d20 ON d20.id = f.hitu_kelpoisuudet_id

LEFT JOIN vipunentk.dbo.d_kylla_ei d21 ON d21.id = f.aineenopettaja_yo_id
LEFT JOIN vipunentk.dbo.d_kylla_ei d22 ON d22.id = f.pedagogiset_yo_id
LEFT JOIN vipunentk.dbo.d_kylla_ei d23 ON d23.id = f.erityisopettaja_amk_id

LEFT JOIN vipunentk.dbo.d_hinnoittelutunnus d24 ON d24.id = f.hitu_id
LEFT JOIN vipunentk.dbo.d_virta_patevyydet d25 ON d25.id = f.ainekelpoisuus_id
LEFT JOIN vipunentk.dbo.d_virta_patevyydet d26 ON d26.id = f.opepatevyys_id

LEFT JOIN vipunentk.dbo.d_ammattiluokitus_2010 d27 ON d27.id = f.ammatti_id;


GO


