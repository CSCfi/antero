USE [VipunenTK_DW]
GO

/****** Object:  Table [dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]    Script Date: 28.12.2026 13.50.17 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[sa_2_22c_Perusasteen_erityisopetus_ryhmat_ja_oppilaat](
	[tilv] [nvarchar](4) NULL,
	[tilv_date] [date] NULL,
	[jarj] [nvarchar](10) NULL,
	[tunn] [nvarchar](5) NULL,
	[opoh8m] [int] NULL,
	[opoh8n] [int] NULL,
	[opoh9m] [int] NULL,
	[opoh9n] [int] NULL,
	[opohy] [int] NULL,
	[opet] [int] NULL,
	[erop] [int] NULL,
	[elop] [int] NULL,
	[eropk] [int] NULL,
	[elopk] [int] NULL,
	[lk16] [int] NULL,
	[lk79] [int] NULL,
	[op16] [int] NULL,
	[op79] [int] NULL,
	[lkka16] [int] NULL,
	[lkka79] [int] NULL,
	[pr16] [int] NULL,
	[pr79] [int] NULL,
	[prop16] [int] NULL,
	[prop79] [int] NULL,
	[prka16] [int] NULL,
	[prka79] [int] NULL,
	[er16] [int] NULL,
	[er79] [int] NULL,
	[erop16] [int] NULL,
	[erop79] [int] NULL,
	[erka16] [int] NULL,
	[erka79] [int] NULL,
	[luontipvm] [date] NULL,
	[tietolahde] [nvarchar](20) NULL
) ON [PRIMARY]

END

GO


