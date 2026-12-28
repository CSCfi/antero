USE [VipunenTK_SA]
GO

/****** Object:  View [dbo].[v_sa_2_30_Opettajat]    Script Date: 28.12.2026 16.42.42 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO















CREATE  OR ALTER    VIEW [dbo].[v_sa_2_30_Opettajat] AS
SELECT [tilv] = cast(kaikkivuodet.tilv as nvarchar(4))
      ,[tilv_date] = cast(kaikkivuodet.tilv+'0101' as date)
	  ,[sp] = cast(kaikkivuodet.sp as nvarchar(1))
	  ,[ikaryhma] = cast(kaikkivuodet.ikaryhma as nvarchar(10))
	  ,[koulk] = cast(kaikkivuodet.koulk as nvarchar(6))
	  ,[koulk_opisk] = cast(kaikkivuodet.koulk_opisk as nvarchar(6))
	  ,[saika] = cast(kaikkivuodet.saika as nvarchar(6))
	  ,[tyonantajasektori] = cast(kaikkivuodet.tyonantajasektori as nvarchar(1))
	  ,[oy_maak] = cast(kaikkivuodet.oy_maak as nvarchar(2))
	  ,[ptoim_edv] = cast(kaikkivuodet.ptoim_edv as nvarchar(2))
	  ,[ptoim_seurv] = cast(kaikkivuodet.ptoim_seurv as nvarchar(2))
	  ,[kokemus] = cast(kaikkivuodet.kokemus as nvarchar(3))
	  ,[ammattikoodi] = cast(kaikkivuodet.ammattikoodi as nvarchar(5))
	  ,[toimiala] = cast(kaikkivuodet.toimiala as nvarchar(5))
	  ,[koko] = cast(kaikkivuodet.koko as nvarchar(1))
	  ,[hitu] = cast(kaikkivuodet.hitu as nvarchar(8))
	  ,[hitunimi] = cast(kaikkivuodet.hitunimi as nvarchar(250))
	  ,[kelpoinen] = cast(kaikkivuodet.kelpoinen as nvarchar(1))
	  ,[peruskoulu] = cast(kaikkivuodet.peruskoulu as nvarchar(1))
	  ,[lukio] = cast(kaikkivuodet.lukio as nvarchar(1))
	  ,[rehtori] = cast(kaikkivuodet.rehtori as nvarchar(1))
	  ,[lehtori] = cast(kaikkivuodet.lehtori as nvarchar(1))
	  ,[luokanopettaja] = cast(kaikkivuodet.luokanopettaja as nvarchar(1))
	  ,[esiopettaja] = cast(kaikkivuodet.esiopettaja as nvarchar(1))
	  ,[erityisopettaja] = cast(kaikkivuodet.erityisopettaja as nvarchar(1))
	  ,[tuntiopettaja] = cast(kaikkivuodet.tuntiopettaja as nvarchar(1))
	  ,[vakaopettaja] = cast(kaikkivuodet.vakaopettaja as nvarchar(1))
	  ,[opo] = cast(kaikkivuodet.opo as nvarchar(1))
	  ,[sairaalaope] = cast(kaikkivuodet.sairaalaope as nvarchar(1))
	  ,[aineenopettaja_yo] = cast(kaikkivuodet.aineenopettaja_yo as nvarchar(1))
	  ,[pedagogiset_yo] = cast(kaikkivuodet.pedagogiset_yo as nvarchar(1))
	  ,[erityisopettaja_amk] = cast(kaikkivuodet.erityisopettaja_amk as nvarchar(1))

	  ,[ainekelpoisuus1] = cast(kaikkivuodet.ainekelpoisuus1 as nvarchar(2))
	  ,[ainekelpoisuus2] = cast(kaikkivuodet.ainekelpoisuus2 as nvarchar(2))
	  ,[ainekelpoisuus3] = cast(kaikkivuodet.ainekelpoisuus3 as nvarchar(2))
	  ,[ainekelpoisuus4] = cast(kaikkivuodet.ainekelpoisuus4 as nvarchar(2))
	  ,[ainekelpoisuus5] = cast(kaikkivuodet.ainekelpoisuus5 as nvarchar(2))

	  ,[ik] = cast(kaikkivuodet.ik as nvarchar(2))
	  ,[il] = cast(kaikkivuodet.il as nvarchar(2))
	  ,[im] = cast(kaikkivuodet.im as nvarchar(2))
	  ,[in] = cast(kaikkivuodet.[in] as nvarchar(2))
	  ,[io] = cast(kaikkivuodet.io as nvarchar(2))
	  ,[ip] = cast(kaikkivuodet.ip as nvarchar(2))
	  ,[iq] = cast(kaikkivuodet.iq as nvarchar(2))
	  ,[ir] = cast(kaikkivuodet.ir as nvarchar(2))
	  ,[is] = cast(kaikkivuodet.[is] as nvarchar(2))
	  ,[it] = cast(kaikkivuodet.it as nvarchar(2))
	  ,[iu] = cast(kaikkivuodet.iu as nvarchar(2))
	  ,[iv] = cast(kaikkivuodet.iv as nvarchar(2))
	  ,[iw] = cast(kaikkivuodet.iw as nvarchar(2))
	  ,[ix] = cast(kaikkivuodet.ix as nvarchar(2))
	  ,[iy] = cast(kaikkivuodet.iy as nvarchar(2))
	  ,[ja] = cast(kaikkivuodet.ja as nvarchar(2))
	  ,[jb] = cast(kaikkivuodet.jb as nvarchar(2))
	  ,[jc] = cast(kaikkivuodet.jc as nvarchar(2))
	  ,[jd] = cast(kaikkivuodet.jd as nvarchar(2))
	  ,[ke] = cast(kaikkivuodet.ke as nvarchar(2))
	  ,[oa] = cast(kaikkivuodet.oa as nvarchar(2))
	  ,[ob] = cast(kaikkivuodet.ob as nvarchar(2))
	  ,[oe] = cast(kaikkivuodet.oe as nvarchar(2))
	  ,[of] = cast(kaikkivuodet.[of] as nvarchar(2))
	  ,[og] = cast(kaikkivuodet.og as nvarchar(2))
	  ,[pv] = cast(kaikkivuodet.pv as nvarchar(2))
	  ,[rv] = cast(kaikkivuodet.rv as nvarchar(2))
	  ,[sv] = cast(kaikkivuodet.sv as nvarchar(2))
	  ,[va] = cast(kaikkivuodet.va as nvarchar(2))
	  ,[vo] = cast(kaikkivuodet.vo as nvarchar(2))
	  ,[vs] = cast(kaikkivuodet.vs as nvarchar(2))

	  ,[sektori_kaste_tk] = 
		case
			when [varhaiskasvatus] = '1' then '1'
			when [alempi_perusaste] = '1' then '2'
			when [ylempi_perusaste] = '1' then '3'
			when [lukio_opettaja] = '1' then '4'
			when [ammatillinen] = '1' then '5'
			else '9'
		end
	  ,[varhaiskasvatus_kelpoisuus] = cast(kaikkivuodet.varhaiskasvatus_kelpoisuus as nvarchar(1))
	  ,[perusaste_alempi_kelpoisuus] = cast(kaikkivuodet.perusaste_alempi_kelpoisuus as nvarchar(1))
	  ,[perusaste_ylempi_kelpoisuus] = cast(kaikkivuodet.perusaste_ylempi_kelpoisuus as nvarchar(1))
	  ,[lukio_kelpoisuus] = cast(kaikkivuodet.lukio_kelpoisuus as nvarchar(1))
	  ,[ammatillinen_kelpoisuus] = cast(kaikkivuodet.ammatillinen_kelpoisuus as nvarchar(1))

	  ,[varhaiskasvatus] = cast(kaikkivuodet.varhaiskasvatus as nvarchar(1))
	  ,[alemp_perusaste] = cast(kaikkivuodet.alempi_perusaste as nvarchar(1))
	  ,[ylempi_perusaste] = cast(kaikkivuodet.ylempi_perusaste as nvarchar(1))
	  ,[lukio_opettaja] = cast(kaikkivuodet.lukio as nvarchar(1))
	  ,[ammatillinen] = cast(kaikkivuodet.ammatillinen as nvarchar(1))

	  ,[lkm] = cast(kaikkivuodet.lkm as int)
   	  ,tietolahde = cast(kaikkivuodet.tietolahde as nvarchar(50))
	  ,rivinumero = cast(kaikkivuodet.rivinumero as int)

FROM (

SELECT [tilv]
      ,[sp]
      ,[ikaryhma]
      ,[koulk]
      ,[koulk_opisk]
      ,[saika]
      ,[tyonantajasektori]
      ,[oy_maak]
      ,[ptoim_edv]
      ,[ptoim_seurv]
      ,[kokemus]
      ,[ammattikoodi]
      ,[toimiala]
      ,[koko]
      ,[hitu]
      ,[hitunimi]
      ,[kelpoinen]
      ,[peruskoulu]
      ,[lukio]
      ,[rehtori]
      ,[lehtori]
      ,[luokanopettaja]
      ,[esiopettaja]
      ,[erityisopettaja]
      ,[tuntiopettaja]
      ,[vakaopettaja]
      ,[opo]
      ,[sairaalaope]
      ,[aineenopettaja_yo]
      ,[pedagogiset_yo]
      ,[erityisopettaja_amk]
      ,[ainekelpoisuus1]
      ,[ainekelpoisuus2]
      ,[ainekelpoisuus3]
      ,[ainekelpoisuus4]
      ,[ainekelpoisuus5]
      ,[ik]
      ,[il]
      ,[im]
      ,[in]
      ,[io]
      ,[ip]
      ,[iq]
      ,[ir]
      ,[is]
      ,[it]
      ,[iu]
      ,[iv]
      ,[iw]
      ,[ix]
      ,[iy]
      ,[ja]
      ,[jb]
      ,[jc]
      ,[jd]
      ,[ke]
      ,[oa]
      ,[ob]
      ,[oe]
      ,[of]
      ,[og]
      ,[pv]
      ,[rv]
      ,[sv]
      ,[va]
      ,[vo]
      ,[vs]
      ,[varhaiskasvatus_kelpoisuus]
      ,[perusaste_alempi_kelpoisuus]
      ,[perusaste_ylempi_kelpoisuus]
      ,[lukio_kelpoisuus]
      ,[ammatillinen_kelpoisuus]
      ,[varhaiskasvatus]
      ,[alempi_perusaste]
      ,[ylempi_perusaste]
      ,[lukio_opettaja]
      ,[ammatillinen]
      ,[lkm]
	  ,[tietolahde]='2_30_sopv_26_2023'
      ,[rivinumero] = ROW_NUMBER() OVER(ORDER BY tilv)
FROM [TK_H9098_CSC].[dbo].[TK_K2_30_sopv_26_2023]
WHERE tilv = '2023'

UNION ALL

SELECT [tilv]
      ,[sp]
      ,[ikaryhma]
      ,[koulk]
      ,[koulk_opisk]
      ,[saika]
      ,[tyonantajasektori]
      ,[oy_maak]
      ,[ptoim_edv]
      ,[ptoim_seurv]
      ,[kokemus]
      ,[ammattikoodi]
      ,[toimiala]
      ,[koko]
      ,[hitu]
      ,[hitunimi]
      ,[kelpoinen]
      ,[peruskoulu]
      ,[lukio]
      ,[rehtori]
      ,[lehtori]
      ,[luokanopettaja]
      ,[esiopettaja]
      ,[erityisopettaja]
      ,[tuntiopettaja]
      ,[vakaopettaja]
      ,[opo]
      ,[sairaalaope]
      ,[aineenopettaja_yo]
      ,[pedagogiset_yo]
      ,[erityisopettaja_amk]
      ,[ainekelpoisuus1]
      ,[ainekelpoisuus2]
      ,[ainekelpoisuus3]
      ,[ainekelpoisuus4]
      ,[ainekelpoisuus5]
      ,[ik]
      ,[il]
      ,[im]
      ,[in]
      ,[io]
      ,[ip]
      ,[iq]
      ,[ir]
      ,[is]
      ,[it]
      ,[iu]
      ,[iv]
      ,[iw]
      ,[ix]
      ,[iy]
      ,[ja]
      ,[jb]
      ,[jc]
      ,[jd]
      ,[ke]
      ,[oa]
      ,[ob]
      ,[oe]
      ,[of]
      ,[og]
      ,[pv]
      ,[rv]
      ,[sv]
      ,[va]
      ,[vo]
      ,[vs]
      ,[varhaiskasvatus_kelpoisuus]
      ,[perusaste_alempi_kelpoisuus]
      ,[perusaste_ylempi_kelpoisuus]
      ,[lukio_kelpoisuus]
      ,[ammatillinen_kelpoisuus]
      ,[varhaiskasvatus]
      ,[alempi_perusaste]
      ,[ylempi_perusaste]
      ,[lukio_opettaja]
      ,[ammatillinen]
      ,[lkm]
	  ,[tietolahde]='2_30_sopv_26_2024'
      ,[rivinumero] = ROW_NUMBER() OVER(ORDER BY tilv)
FROM [TK_H9098_CSC].[dbo].[TK_K2_30_sopv_26_2024]

) as kaikkivuodet






GO


