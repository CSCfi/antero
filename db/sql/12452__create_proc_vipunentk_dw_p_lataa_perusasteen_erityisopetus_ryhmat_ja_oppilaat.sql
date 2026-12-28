USE [VipunenTK_DW]
GO

/****** Object:  StoredProcedure [dbo].[p_lataa_perusasteen_erityisopetus_ryhmat_ja_oppilaat]    Script Date: 28.12.2026 15.40.58 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




























CREATE OR ALTER      PROCEDURE [dbo].[p_lataa_perusasteen_erityisopetus_ryhmat_ja_oppilaat] AS

TRUNCATE TABLE [VipunenTK].[dbo].[f_Perusasteen_erityisopetus_2_22c_ryhmat_ja_oppilaat]

INSERT INTO [VipunenTK].[dbo].[f_Perusasteen_erityisopetus_2_22c_ryhmat_ja_oppilaat]

SELECT [tilv]
      ,[tilv_date]
      ,[oppilaitos] = [tunn]
	  ,[oppilaitoksen_taustatiedot_id]=ISNULL(d2.id,-1)
      ,[oppilaitoksen_sijainti_id]=ISNULL(d3.id,-1)
      ,[vuosiluokat]
	  ,vuosiluokat_id = ISNULL(d1.id, -1)
	  ,ryhmatyyppi
      ,[oppilaat]
      ,[luokat]
      ,[ryhmakoko_id] = CASE
	  	WHEN ka < 0.0 THEN -1
		WHEN ka < 5.5 then 1
		WHEN ka < 9.5 then 2
		WHEN ka < 14.5 then 3
		WHEN ka < 19.5 then 4
		WHEN ka < 24.5 then 5
		WHEN ka < 28.5 then 6
		ELSE 7
	  END
      ,[kunnan_kokoluokka_id] = CASE
	  	WHEN asukasmaara <= 0 THEN -1
		WHEN asukasmaara < 2000 then 1
		WHEN asukasmaara < 5001 then 2
		WHEN asukasmaara < 10001 then 3
		WHEN asukasmaara < 20001 then 4
		WHEN asukasmaara < 40001 then 5
		WHEN asukasmaara < 100001 then 6
		WHEN asukasmaara > 100000 then 7
		ELSE -1
	  END
FROM [VipunenTK_DW].[dbo].[f_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat] f
LEFT JOIN VipunenTK.dbo.d_perusopetuksen_vuosiluokat d1 ON d1.vuosiluokka_koodi=f.vuosiluokat
LEFT JOIN VipunenTK.dbo.d_oppilaitoksen_taustatiedot d2 ON d2.oppilaitoskoodi=f.tunn
LEFT JOIN VipunenTK.dbo.d_alueluokitus d3 ON d3.alueluokitus_avain=d2.sijaintikuntakoodi

WHERE ryhmatyyppi IN ('ha', 'yl', 'er') OR (ryhmatyyppi = 'pr' AND ka < 14.5)

GO


