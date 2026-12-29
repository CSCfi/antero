USE [VipunenTK_DW]
GO

/****** Object:  StoredProcedure [dbo].[p_lataa_f_2_30_opettajat]    Script Date: 29.12.2026 15.39.22 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO








































CREATE OR ALTER                 PROCEDURE [dbo].[p_lataa_f_2_30_opettajat] AS

-- DW-kannan dimensiopäivitykset:

TRUNCATE TABLE VipunenTK_DW..d_ammattiryhma_opettaja;
INSERT INTO VipunenTK_DW..d_ammattiryhma_opettaja
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_ammattiryhma_opettaja] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_hinnoittelutunnus;
INSERT INTO VipunenTK_DW..d_hinnoittelutunnus
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_hinnoittelutunnus] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_kelpoisuusnimike_hitu;
INSERT INTO VipunenTK_DW..d_kelpoisuusnimike_hitu
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_kelpoisuusnimike_hitu] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_kelpoisuus_tehtavaan_hitu;
INSERT INTO VipunenTK_DW..d_kelpoisuus_tehtavaan_hitu
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_kelpoisuus_tehtavaan_hitu] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_kokemus_opettaja;
INSERT INTO VipunenTK_DW..d_kokemus_opettaja
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_kokemus_opettaja] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_koulutusaste_kelpoisuus_tk;
INSERT INTO VipunenTK_DW..d_koulutusaste_kelpoisuus_tk
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_koulutusaste_kelpoisuus_tk] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_koulutusaste_opettaja;
INSERT INTO VipunenTK_DW..d_koulutusaste_opettaja
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_koulutusaste_opettaja] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_koulutusaste_opettaja_tk;
INSERT INTO VipunenTK_DW..d_koulutusaste_opettaja_tk
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_koulutusaste_opettaja_tk] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_paaasiallinen_toiminta_opettaja;
INSERT INTO VipunenTK_DW..d_paaasiallinen_toiminta_opettaja
	SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_paaasiallinen_toiminta_opettaja] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_tyosuhde
INSERT INTO [VipunenTK_DW].[dbo].[d_tyosuhde]
    SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_tyosuhde] WHERE virhetilanne = 'E';

TRUNCATE TABLE VipunenTK_DW..d_virta_patevyydet
INSERT INTO [VipunenTK_DW].[dbo].[d_virta_patevyydet]
    SELECT * FROM VipunenTK_lisatiedot.[dbo].[v_virta_patevyydet] WHERE virhetilanne = 'E';


-- TK-kannan dimensiopäivitykset

TRUNCATE TABLE VipunenTK..d_ammattiryhma_opettaja;
INSERT INTO VipunenTK..d_ammattiryhma_opettaja
	SELECT * FROM VipunenTK_DW.[dbo].[v_ammattiryhma_opettaja];

TRUNCATE TABLE VipunenTK..d_hinnoittelutunnus;
INSERT INTO VipunenTK..d_hinnoittelutunnus
	SELECT * FROM VipunenTK_DW.[dbo].[v_hinnoittelutunnus];

TRUNCATE TABLE VipunenTK..d_kelpoisuus_tehtavaan_hitu;
INSERT INTO VipunenTK..d_kelpoisuus_tehtavaan_hitu
	SELECT * FROM VipunenTK_DW.[dbo].[v_kelpoisuus_tehtavaan_hitu];

TRUNCATE TABLE VipunenTK..d_kelpoisuusnimike_hitu;
INSERT INTO VipunenTK..d_kelpoisuusnimike_hitu
	SELECT * FROM VipunenTK_DW.[dbo].[v_kelpoisuusnimike_hitu];

TRUNCATE TABLE VipunenTK..d_kokemus_opettaja;
INSERT INTO VipunenTK..d_kokemus_opettaja
	SELECT * FROM VipunenTK_DW.[dbo].[v_kokemus_opettaja];

DELETE FROM VipunenTK..d_koulutusaste_kelpoisuus_tk;
INSERT INTO VipunenTK..d_koulutusaste_kelpoisuus_tk
	SELECT * FROM VipunenTK_DW.[dbo].[v_koulutusaste_kelpoisuus_tk];

DELETE FROM VipunenTK..d_koulutusaste_opettaja;
INSERT INTO VipunenTK..d_koulutusaste_opettaja
	SELECT * FROM VipunenTK_DW.[dbo].[v_koulutusaste_opettaja];

DELETE FROM VipunenTK..d_koulutusaste_opettaja_tk;
INSERT INTO VipunenTK..d_koulutusaste_opettaja_tk
	SELECT * FROM VipunenTK_DW.[dbo].[v_koulutusaste_opettaja_tk];

DELETE FROM VipunenTK..d_paaasiallinen_toiminta_opettaja;
INSERT INTO VipunenTK..d_paaasiallinen_toiminta_opettaja
	SELECT * FROM VipunenTK_DW.[dbo].[v_paaasiallinen_toiminta_opettaja];

DELETE FROM VipunenTK..d_tyosuhde;
INSERT INTO VipunenTK..d_tyosuhde
	SELECT * FROM VipunenTK_DW.[dbo].[v_tyosuhde];

DELETE FROM VipunenTK..d_virta_patevyydet;
INSERT INTO VipunenTK..d_virta_patevyydet
	SELECT * FROM VipunenTK_DW.[dbo].[v_virta_patevyydet];

-- Faktalataukset ja muunnokset DW-kannassa

TRUNCATE TABLE vipunentk_dw..sa_2_30_Opettajat;
INSERT INTO vipunentk_dw..sa_2_30_Opettajat SELECT * FROM vipunentk_sa..v_sa_2_30_Opettajat;

TRUNCATE TABLE vipunentk_dw..f_2_30_Opettajat;
INSERT INTO vipunentk_dw..f_2_30_Opettajat SELECT * FROM v_f_2_30_Opettajat;

-- Dataliitokset:

TRUNCATE TABLE [VipunenTK].[dbo].[f_2_30_Opettajat];

INSERT INTO [VipunenTK].[dbo].[f_2_30_Opettajat]
SELECT [tilastointivuosi] = f.tilv
      ,[tilv_date]
      ,[sukupuoli_koodi] = f.sp
	  ,[sukupuoli_id] = coalesce(d6.id, -1)
      ,[ikaryhma]
	  ,[ikaryhma_id] = coalesce(d7.id, -1)
      ,[tutkinnon_koulutuskoodi] = koulk
	  ,[tutkinnon_koulutuskoodi_id] = coalesce(d8.id, -1)
      ,[opiskelun_koulutuskoodi] = [koulk_opisk]
	  ,[opiskelun_koulutuskoodi_id] = coalesce(d9.id, -1)
      ,[svuosi]
      ,[tyonantajasektori] = f.tyonantajasektori
	  ,[työnantajasektori_id] = coalesce(d2.id, -1)
      ,[työnantajan_maakunta_koodi] = [oy_maak]
	  ,[työnantajan_maakunta_id] = coalesce(d5.id, -1)
	  ,[ptoim_edv]
	  ,[ptoim_edv_id] = coalesce(d11.id, -1)
      ,[ptoim_seurv]
	  ,[ptoim_seurv_id] = coalesce(d12.id, -1)
      ,[kokemus] = f.[kokemus]
	  ,[kokemus_id] = coalesce(d23.id, -1)
      ,[ammattikoodi] = f.ammattikoodi
	  ,[ammatti_id] = coalesce(d27.id, -1)
      ,[toimialakoodi] = [toimiala]
	  ,[toimiala_id] = coalesce(d3.id, -1)
	  ,[toimiala_taso1_id] = coalesce(d4.id, -1)
	  ,[tyosuhteen_laatu] = [koko]
	  ,[tyosuhteen_laatu_id] = coalesce(d10.id, -1)
      ,[hitukoodi] = [hitu]
	  ,[hitu_id] = coalesce(d25.id, -1)
      --,f.[hitunimi]
      ,[kelpoinen]
	  ,[kelpoisuus_tehtavaan_hitu_id] = coalesce(d22.id, -1)
      ,[aineenopettaja_yo]
	  ,[aineenopettaja_yo_id] = coalesce(d15.id, 4)
      ,[pedagogiset_yo]
	  ,[pedagogiset_yo_id] = coalesce(d16.id, 4)
      ,[erityisopettaja_amk]
	  ,[erityisopettaja_amk_id] = coalesce(d17.id, 4)
      ,[sektori_kaste_tk]
	  ,[sektori_kaste_tk_id] = coalesce(d13.id, -1)
      ,[kelpoisuus_kaste_tk]
	  ,[kelpoisuus_kaste_tk_id] = coalesce(d14.id, -1)
	  ,[ammattiryhma_id] = coalesce(d18.id, -1)
	  ,[ammattiryhma_pk_id] = coalesce(d19.id, -1)
	  ,[kaste]
	  ,[kaste_id] = coalesce(d24.id, -1)
      ,[rivinro]
      ,[hitu_kelpoisuudet_avain]
	  ,[hitu_kelpoisuudet_id] = coalesce(d26.id, -1)
      ,[ainekelpoisuus]
	  ,[ainekelpoisuus_id] = coalesce(d20.id, 1)
      ,[opepatevyys]
	  ,[opepatevyys_id] = coalesce(d21.id, 2)
      ,[lkm]
FROM [VipunenTK_DW].[dbo].[f_2_30_Opettajat] f
--LEFT JOIN dbo.d_ammattiluokitus_2010 d1 ON d1.ammattiluokitus_2010_avain = coalesce(f.ammattikoodi, '-1')
LEFT JOIN vipunentk.dbo.d_tyonantajasektori2 d2 ON d2.tyonantajasektori2_avain = coalesce(f.tyonantajasektori, '-1')
LEFT JOIN dbo.d_toimiala_2008 d3 ON d3.toimiala_2008_avain = coalesce(f.toimiala, '-1')
LEFT JOIN dbo.d_toimiala_2008 d4 ON d4.toimiala_2008_avain = coalesce(d3.taso1, '-1')
LEFT JOIN Vipunentk.dbo.d_alueluokitus d5 ON d5.alueluokitus_avain = coalesce('MAAK' + nullif(f.oy_maak, '**'), '-1') 
LEFT JOIN vipunentk.dbo.d_sukupuoli d6 ON d6.sukupuoli_koodi = f.sp
LEFT JOIN vipunentk.dbo.d_ika d7 ON  d7.ika_avain = 'ikar5_' + case when f.ikaryhma = '-25' then '1' else left(f.ikaryhma, 1) end
LEFT JOIN vipunentk.dbo.d_koulutusluokitus d8 ON d8.koulutusluokitus_avain = f.koulk
LEFT JOIN vipunentk.dbo.d_koulutusluokitus d9 ON d9.koulutusluokitus_avain = f.koulk_opisk
LEFT JOIN vipunentk.dbo.d_tyosuhde d10 ON d10.tyosuhde_koodi = f.koko
LEFT JOIN vipunentk.dbo.d_paaasiallinen_toiminta_opettaja d11 ON d11.paaasiallinen_toiminta_koodi= f.ptoim_edv
LEFT JOIN vipunentk.dbo.d_paaasiallinen_toiminta_opettaja d12 ON d12.paaasiallinen_toiminta_koodi= f.ptoim_seurv
LEFT JOIN vipunentk.dbo.d_koulutusaste_opettaja_tk d13 ON d13.koulutusaste_koodi = f.sektori_kaste_tk
LEFT JOIN vipunentk.dbo.d_koulutusaste_kelpoisuus_tk d14 ON d14.kaste_kelpoisuus_koodi = f.kelpoisuus_kaste_tk
LEFT JOIN vipunentk.dbo.d_kylla_ei d15 ON d15.kylla_ei_koodi = f.aineenopettaja_yo
LEFT JOIN vipunentk.dbo.d_kylla_ei d16 ON d16.kylla_ei_koodi = f.pedagogiset_yo
LEFT JOIN vipunentk.dbo.d_kylla_ei d17 ON d17.kylla_ei_koodi = f.erityisopettaja_amk
LEFT JOIN vipunentk.dbo.d_ammattiryhma_opettaja d18 ON d18.ammattiryhma_koodi = f.ammattiryhma_avain
LEFT JOIN vipunentk.dbo.d_ammattiryhma_opettaja d19 ON d19.ammattiryhma_koodi = f.ammattiryhma_avain_pk

LEFT JOIN vipunentk.dbo.d_virta_patevyydet d20 ON d20.patevyysryhma = 'opettajaaineet' AND d20.patevyys_koodi = f.ainekelpoisuus
LEFT JOIN vipunentk.dbo.d_virta_patevyydet d21 ON d21.patevyysryhma = 'opettaja' AND d21.patevyys_koodi = f.opepatevyys
LEFT JOIN vipunentk.dbo.d_kelpoisuus_tehtavaan_hitu d22 on d22.kelpoisuus_koodi = f.kelpoinen
LEFT JOIN vipunentk.dbo.d_kokemus_opettaja d23 on d23.kokemus_koodi = f.kokemus

LEFT JOIN vipunentk.dbo.d_koulutusaste_opettaja d24 ON d24.koulutusaste_koodi = f.kaste
LEFT JOIN vipunentk.dbo.d_hinnoittelutunnus d25 ON d25.hitu_koodi = f.hitu
LEFT JOIN vipunentk.dbo.d_kelpoisuusnimike_hitu d26 ON d26.kelpoisuus_koodi = f.hitu_kelpoisuudet_avain

LEFT JOIN vipunentk.dbo.d_ammattiluokitus_2010  d27 ON d27.ammattiluokitus_2010_avain = f.ammattikoodi;

GO


