USE [VipunenTK]
GO

/****** Object:  Table [dbo].[f_2_30_Opettajat]    Script Date: 28.12.2026 16.49.37 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[f_2_30_Opettajat]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[f_2_30_Opettajat](
	[tilastointivuosi] [nvarchar](4) NULL,
	[tilv_date] [date] NULL,
	[sukupuoli_koodi] [nvarchar](1) NULL,
	[sukupuoli_id] [int] NULL,
	[ikaryhma] [nvarchar](10) NULL,
	[ikaryhma_id] [int] NULL,
	[tutkinnon_koulutuskoodi] [nvarchar](6) NULL,
	[tutkinnon_koulutuskoodi_id] [int] NULL,
	[opiskelun_koulutuskoodi] [nvarchar](6) NULL,
	[opiskelun_koulutuskoodi_id] [int] NULL,
	[svuosi] [int] NULL,
	[tyonantajasektori] [nvarchar](1) NULL,
	[työnantajasektori_id] [int] NULL,
	[työnantajan_maakunta_koodi] [nvarchar](2) NULL,
	[työnantajan_maakunta_id] [int] NULL,
	[ptoim_edv] [nvarchar](2) NULL,
	[ptoim_edv_id] [int] NULL,
	[ptoim_seurv] [nvarchar](2) NULL,
	[ptoim_seurv_id] [int] NULL,
	[kokemus] [nvarchar](3) NULL,
	[kokemus_id] [int] NULL,
	[ammattikoodi] [nvarchar](5) NULL,
	[ammatti_id] [int] NULL,
	[toimialakoodi] [nvarchar](5) NULL,
	[toimiala_id] [int] NULL,
	[toimiala_taso1_id] [int] NULL,
	[tyosuhteen_laatu] [nvarchar](1) NULL,
	[tyosuhteen_laatu_id] [int] NULL,
	[hitukoodi] [nvarchar](8) NULL,
	[hitu_id] [int] NULL,
	[kelpoinen] [nvarchar](1) NULL,
	[kelpoisuus_tehtavaan_hitu_id] [int] NULL,
	[aineenopettaja_yo] [nvarchar](1) NULL,
	[aineenopettaja_yo_id] [int] NULL,
	[pedagogiset_yo] [nvarchar](1) NULL,
	[pedagogiset_yo_id] [int] NULL,
	[erityisopettaja_amk] [nvarchar](1) NULL,
	[erityisopettaja_amk_id] [int] NULL,
	[sektori_kaste_tk] [varchar](1) NOT NULL,
	[sektori_kaste_tk_id] [int] NULL,
	[kelpoisuus_kaste_tk] [nvarchar](1) NULL,
	[kelpoisuus_kaste_tk_id] [int] NULL,
	[ammattiryhma_id] [int] NULL,
	[ammattiryhma_pk_id] [int] NULL,
	[kaste] [nvarchar](2) NULL,
	[kaste_id] [int] NULL,
	[rivinro] [int] NULL,
	[hitu_kelpoisuudet] [varchar](255) NULL,
	[hitu_kelpoisuudet_id] [int] NULL,
	[ainekelpoisuus] [nvarchar](255) NULL,
	[ainekelpoisuus_id] [int] NULL,
	[opepatevyys] [varchar](255) NULL,
	[opepatevyys_id] [int] NULL,
	[lkm] [int] NULL
) ON [PRIMARY]

END

GO


