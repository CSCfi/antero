USE [VipunenTK]
GO

/****** Object:  Table [dbo].[f_Perusasteen_erityisopetus_2_22c_ryhmat_ja_oppilaat]    Script Date: 28.12.2026 13.53.06 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[f_Perusasteen_erityisopetus_2_22c_ryhmat_ja_oppilaat]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[f_Perusasteen_erityisopetus_2_22c_ryhmat_ja_oppilaat](
	[tilv] [nvarchar](4) NULL,
	[tilv_date] [date] NULL,
	[oppilaitos] [nvarchar](5) NULL,
	[oppilaitoksen_taustatiedot_id] [int] NOT NULL,
	[oppilaitoksen_sijainti_id] [int] NOT NULL,
	[vuosiluokat] [varchar](5) NOT NULL,
	[vuosiluokat_id] [int] NOT NULL,
	[ryhmatyyppi] [varchar](2) NOT NULL,
	[oppilaat] [int] NULL,
	[luokat] [int] NULL,
	[ryhmakoko_id] [int] NOT NULL,
	[kunnan_kokoluokka_id] [int] NOT NULL
) ON [PRIMARY]

END

GO


