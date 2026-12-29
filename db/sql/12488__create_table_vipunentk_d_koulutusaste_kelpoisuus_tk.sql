USE [VipunenTK]
GO

/****** Object:  Table [dbo].[d_koulutusaste_kelpoisuus_tk]    Script Date: 29.12.2026 12.31.15 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[d_koulutusaste_kelpoisuus_tk]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[d_koulutusaste_kelpoisuus_tk](
	[id] [int] NOT NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[kaste_kelpoisuus_koodi] [nvarchar](2) NULL,
	[kaste_kelpoisuus] [nvarchar](250) NULL,
	[kaste_kelpoisuus_SV] [nvarchar](250) NULL,
	[kaste_kelpoisuus_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL,
 CONSTRAINT [PK_d_koulutusaste_kelpoisuus_tk] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

END

GO


