USE [VipunenTK_DW]
GO

/****** Object:  Table [dbo].[d_hinnoittelutunnus]    Script Date: 29.12.2026 10.08.13 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[d_hinnoittelutunnus]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[d_hinnoittelutunnus](
	[id] [int] NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[hitu_koodi] [nvarchar](10) NULL,
	[hitunimi] [nvarchar](250) NULL,
	[hitunimi_SV] [nvarchar](250) NULL,
	[hitunimi_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]

END

GO


