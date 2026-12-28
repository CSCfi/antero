USE [VipunenTK_DW]
GO

/****** Object:  Table [dbo].[f_2_30_Opettajat]    Script Date: 28.12.2026 16.44.51 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[f_2_30_Opettajat]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[f_2_30_Opettajat](
	[tilv] [nvarchar](4) NULL,
	[tilv_date] [date] NULL,
	[sp] [nvarchar](1) NULL,
	[ikaryhma] [nvarchar](10) NULL,
	[koulk] [nvarchar](6) NULL,
	[koulk_opisk] [nvarchar](6) NULL,
	[saika] [nvarchar](6) NULL,
	[svuosi] [int] NULL,
	[tyonantajasektori] [nvarchar](1) NULL,
	[oy_maak] [nvarchar](2) NULL,
	[ptoim_edv] [nvarchar](2) NULL,
	[ptoim_seurv] [nvarchar](2) NULL,
	[kokemus] [nvarchar](3) NULL,
	[ammattikoodi] [nvarchar](5) NULL,
	[toimiala] [nvarchar](5) NULL,
	[koko] [nvarchar](1) NULL,
	[hitu] [nvarchar](8) NULL,
	[kelpoinen] [nvarchar](1) NULL,
	[aineenopettaja_yo] [nvarchar](1) NULL,
	[pedagogiset_yo] [nvarchar](1) NULL,
	[erityisopettaja_amk] [nvarchar](1) NULL,
	[sektori_kaste_tk] [nvarchar](1) NOT NULL,
	[ammattiryhma_avain] [nvarchar](2) NULL,
	[ammattiryhma_avain_pk] [nvarchar](2) NULL,
	[kelpoisuus_kaste_tk] [nvarchar](1) NULL,
	[rivinro] [int] NULL,
	[kaste] [nvarchar](2) NULL,
	[hitu_kelpoisuudet] [nvarchar](255) NULL,
	[hitu_kelpoisuudet_avain] [nvarchar](20) NULL,
	[ainekelpoisuus] [nvarchar](255) NULL,
	[opepatevyys] [nvarchar](255) NULL,
	[lkm] [int] NULL,
	[tietolahde] [nvarchar](50) NULL
) ON [PRIMARY]

END

GO


