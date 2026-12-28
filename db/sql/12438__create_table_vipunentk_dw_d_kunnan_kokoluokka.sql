USE [VipunenTK_DW]
GO

/****** Object:  Table [dbo].[d_kunnan_kokoluokka]    Script Date: 28.12.2026 10.56.03 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[d_kunnan_kokoluokka]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[d_kunnan_kokoluokka](
	[id] [int] NOT NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[kunnan_kokoluokka_koodi] [nvarchar](10) NULL,
	[kunnan_kokoluokka] [nvarchar](250) NULL,
	[kunnan_kokoluokka_SV] [nvarchar](250) NULL,
	[kunnan_kokoluokka_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]
END
GO


