USE [VipunenTK_DW]
GO

/****** Object:  View [dbo].[v_f_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]    Script Date: 28.12.2026 13.52.06 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO














CREATE  OR ALTER    VIEW [dbo].[v_f_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat] AS

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat,
  ryhmatyyppi, -- vain mittarisuodatuksia varten DAX-mittareissa

  oppilaat = CASE WHEN oppilaat = 0 THEN NULL ELSE oppilaat END,
  luokat = CASE WHEN luokat = 0 THEN NULL ELSE luokat END,
  ka, -- vain ryhmien tai luokkien kokoluokittelua varten
  asukasmaara = ISNULL(a.lkm, 0)
FROM (

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat,
  ryhmatyyppi,

  oppilaat = CASE WHEN oppilaat <= 0 THEN NULL ELSE oppilaat END,
  luokat = CASE WHEN luokat <= 0 THEN NULL ELSE luokat END,
  ka = CASE
       WHEN oppilaat <= 0 or oppilaat is null or luokat <= 0 or luokat is null THEN -1
	   ELSE cast((cast(dbo.mround(oppilaat, 3) as decimal(9,2)) / luokat) as decimal(9,1))
	   --ELSE cast(round(cast(ROUND(CAST(oppilaat AS FLOAT) / 3, 0) * 3 as decimal(9,2)) / luokat, 0) as int)  -- ROUND(CAST(oppilaat AS FLOAT) / 3, 0) * 3 tekee saman suojauksen kuin DAXin MROUND(muuttuja, 3)
	   --ELSE cast(round(cast(oppilaat as decimal(9,2)) / luokat, 0) as int)
       END

FROM (

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat='lk1_6',
  ryhmatyyppi='ha',

  oppilaat = op16,
  luokat = lk16

FROM [VipunenTK_DW].[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]
WHERE op16 != 0 OR lk16 != 0

UNION ALL

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat='lk1_6',
  ryhmatyyppi='yl',

  oppilaat = op16 - erop16,
  luokat = lk16 - er16

FROM [VipunenTK_DW].[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]
WHERE op16 != 0 OR lk16 != 0

UNION ALL

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat='lk1_6',
  ryhmatyyppi='pr',

  oppilaat = prop16,
  luokat = pr16

FROM [VipunenTK_DW].[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]
WHERE prop16 != 0 OR pr16 != 0

UNION ALL

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat='lk1_6',
  ryhmatyyppi='er',

  oppilaat = erop16,
  luokat = er16

FROM [VipunenTK_DW].[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]
WHERE erop16 != 0 OR er16 != 0

UNION ALL

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat='lk7_9',
  ryhmatyyppi='ha',

  oppilaat = op79,
  luokat = lk79

FROM [VipunenTK_DW].[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]
WHERE op79 != 0 OR lk79 != 0

UNION ALL

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat='lk7_9',
  ryhmatyyppi='yl',

  oppilaat = op79 - erop79,
  luokat = lk79 -  er79

FROM [VipunenTK_DW].[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]
WHERE op79 != 0 OR lk79 != 0

UNION ALL

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat='lk7_9',
  ryhmatyyppi='pr',

  oppilaat = prop79,
  luokat = pr79

FROM [VipunenTK_DW].[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]
WHERE prop79 != 0 OR pr79 != 0

UNION ALL

SELECT 
  tilv,
  tilv_date,
  tunn,
  vuosiluokat='lk7_9',
  ryhmatyyppi='er',

  oppilaat = erop79,
  luokat = er79

FROM [VipunenTK_DW].[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]
WHERE er79 != 0 OR erka79 != 0
) a
) b

LEFT JOIN VipunenTK.dbo.d_oppilaitoksen_taustatiedot op ON op.oppilaitoskoodi=tunn
LEFT JOIN VipunenTK.dbo.d_alueluokitus al ON al.alueluokitus_avain=op.sijaintikuntakoodi
LEFT JOIN v_kuntien_asukasmaara a ON a.tilastovuosi = tilv and a.kunta = COALESCE(al.liitoskunta_koodi, al.kunta_koodi)

GO


