USE [VipunenTK]
GO

/****** Object:  Table [dbo].[d_virta_patevyydet]    Script Date: 29.12.2026 14.42.34 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[d_virta_patevyydet]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[d_virta_patevyydet](
	[id] [int] NOT NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[patevyys_koodi] [nvarchar](10) NULL,
	[patevyys] [nvarchar](300) NULL,
	[patevyys_SV] [nvarchar](300) NULL,
	[patevyys_EN] [nvarchar](300) NULL,
	[patevyysryhma] [nvarchar](150) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](10) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL,
 CONSTRAINT [PK_d_virta_patevyydet] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

END

GO


