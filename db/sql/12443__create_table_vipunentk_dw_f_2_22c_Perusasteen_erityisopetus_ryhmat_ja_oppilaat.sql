USE [VipunenTK_DW]
GO

/****** Object:  Table [dbo].[f_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]    Script Date: 28.12.2026 13.50.58 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[f_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[f_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat](
	[tilv] [nvarchar](4) NULL,
	[tilv_date] [date] NULL,
	[tunn] [nvarchar](5) NULL,
	[vuosiluokat] [varchar](5) NOT NULL,
	[ryhmatyyppi] [varchar](2) NOT NULL,
	[oppilaat] [int] NULL,
	[luokat] [int] NULL,
	[ka] [decimal](9, 1) NULL,
	[asukasmaara] [int] NULL
) ON [PRIMARY]

END

GO


