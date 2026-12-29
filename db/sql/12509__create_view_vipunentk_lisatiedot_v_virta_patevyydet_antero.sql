USE [VipunenTK_lisatiedot]
GO

/****** Object:  View [dbo].[v_virta_patevyydet_antero]    Script Date: 29.12.2026 14.32.25 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



CREATE OR ALTER VIEW [dbo].[v_virta_patevyydet_antero] AS
SELECT d1.[id]
      ,d1.[patevyys_koodi]
      ,d1.[patevyys_fi]
	  ,d2.[nimi_sv] as patevyys_sv
	  ,d2.[nimi_en] as patevyys_en
      ,d1.[patevyysryhma1_koodi]
      ,d1.[patevyysryhma1_fi]
      ,d1.[jarjestys_patevyys_koodi]
      ,d1.[jarjestys_patevyysryhma1]
--      ,d1.[loadtime]
--	  ,d2.[loadtime] as koodisto_loadtime
      ,d1.[source]
--      ,d1.[username]
--      ,d1.[patevyysryhma2_fi]
--      ,d1.[jarjestys_patevyysryhma2]
FROM [ANTERO].[dw].[d_virta_patevyydet] d1
LEFT JOIN ANTERO.sa.sa_koodistot d2 ON d1.patevyys_koodi = d2.koodi
WHERE (d1.patevyysryhma1_fi = 'opettajaaineet' OR d1.patevyysryhma1_fi = 'opettaja') AND d2.koodisto LIKE 'virtapatevyys'

GO


