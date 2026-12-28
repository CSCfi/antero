USE [VipunenTK_DW]
GO

/****** Object:  Table [dbo].[sa_2_30_Opettajat]    Script Date: 28.12.2026 16.44.06 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sa_2_30_Opettajat]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[sa_2_30_Opettajat](
	[tilv] [nvarchar](4) NULL,
	[tilv_date] [date] NULL,
	[sp] [nvarchar](1) NULL,
	[ikaryhma] [nvarchar](10) NULL,
	[koulk] [nvarchar](6) NULL,
	[koulk_opisk] [nvarchar](6) NULL,
	[saika] [nvarchar](6) NULL,
	[tyonantajasektori] [nvarchar](1) NULL,
	[oy_maak] [nvarchar](2) NULL,
	[ptoim_edv] [nvarchar](2) NULL,
	[ptoim_seurv] [nvarchar](2) NULL,
	[kokemus] [nvarchar](3) NULL,
	[ammattikoodi] [nvarchar](5) NULL,
	[toimiala] [nvarchar](5) NULL,
	[koko] [nvarchar](1) NULL,
	[hitu] [nvarchar](8) NULL,
	[hitunimi] [nvarchar](250) NULL,
	[kelpoinen] [nvarchar](1) NULL,
	[peruskoulu] [nvarchar](1) NULL,
	[lukio] [nvarchar](1) NULL,
	[rehtori] [nvarchar](1) NULL,
	[lehtori] [nvarchar](1) NULL,
	[luokanopettaja] [nvarchar](1) NULL,
	[esiopettaja] [nvarchar](1) NULL,
	[erityisopettaja] [nvarchar](1) NULL,
	[tuntiopettaja] [nvarchar](1) NULL,
	[vakaopettaja] [nvarchar](1) NULL,
	[opo] [nvarchar](1) NULL,
	[sairaalaope] [nvarchar](1) NULL,
	[aineenopettaja_yo] [nvarchar](1) NULL,
	[pedagogiset_yo] [nvarchar](1) NULL,
	[erityisopettaja_amk] [nvarchar](1) NULL,
	[ainekelpoisuus1] [nvarchar](2) NULL,
	[ainekelpoisuus2] [nvarchar](2) NULL,
	[ainekelpoisuus3] [nvarchar](2) NULL,
	[ainekelpoisuus4] [nvarchar](2) NULL,
	[ainekelpoisuus5] [nvarchar](2) NULL,
	[ik] [nvarchar](2) NULL,
	[il] [nvarchar](2) NULL,
	[im] [nvarchar](2) NULL,
	[in] [nvarchar](2) NULL,
	[io] [nvarchar](2) NULL,
	[ip] [nvarchar](2) NULL,
	[iq] [nvarchar](2) NULL,
	[ir] [nvarchar](2) NULL,
	[is] [nvarchar](2) NULL,
	[it] [nvarchar](2) NULL,
	[iu] [nvarchar](2) NULL,
	[iv] [nvarchar](2) NULL,
	[iw] [nvarchar](2) NULL,
	[ix] [nvarchar](2) NULL,
	[iy] [nvarchar](2) NULL,
	[ja] [nvarchar](2) NULL,
	[jb] [nvarchar](2) NULL,
	[jc] [nvarchar](2) NULL,
	[jd] [nvarchar](2) NULL,
	[ke] [nvarchar](2) NULL,
	[oa] [nvarchar](2) NULL,
	[ob] [nvarchar](2) NULL,
	[oe] [nvarchar](2) NULL,
	[of] [nvarchar](2) NULL,
	[og] [nvarchar](2) NULL,
	[pv] [nvarchar](2) NULL,
	[rv] [nvarchar](2) NULL,
	[sv] [nvarchar](2) NULL,
	[va] [nvarchar](2) NULL,
	[vo] [nvarchar](2) NULL,
	[vs] [nvarchar](2) NULL,
	[sektori_kaste_tk] [varchar](1) NOT NULL,
	[varhaiskasvatus_kelpoisuus] [nvarchar](1) NULL,
	[perusaste_alempi_kelpoisuus] [nvarchar](1) NULL,
	[perusaste_ylempi_kelpoisuus] [nvarchar](1) NULL,
	[lukio_kelpoisuus] [nvarchar](1) NULL,
	[ammatillinen_kelpoisuus] [nvarchar](1) NULL,
	[varhaiskasvatus] [nvarchar](1) NULL,
	[alemp_perusaste] [nvarchar](1) NULL,
	[ylempi_perusaste] [nvarchar](1) NULL,
	[lukio_opettaja] [nvarchar](1) NULL,
	[ammatillinen] [nvarchar](1) NULL,
	[lkm] [int] NULL,
	[tietolahde] [nvarchar](50) NULL,
	[rivinumero] [int] NULL
) ON [PRIMARY]

END

GO


