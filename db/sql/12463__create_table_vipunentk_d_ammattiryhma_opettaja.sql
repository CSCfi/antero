USE [VipunenTK]
GO

/****** Object:  Table [dbo].[d_ammattiryhma_opettaja]    Script Date: 29.12.2026 9.11.14 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[d_ammattiryhma_opettaja]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[d_ammattiryhma_opettaja](
	[id] [int] NOT NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[ammattiryhma_koodi] [nvarchar](2) NULL,
	[ammattiryhma] [nvarchar](250) NULL,
	[ammattiryhma_SV] [nvarchar](250) NULL,
	[ammattiryhma_EN] [nvarchar](250) NULL,
	[ammattiryhma_peruskoulu] [nvarchar](250) NULL,
	[ammattiryhma_peruskoulu_SV] [nvarchar](250) NULL,
	[ammattiryhma_peruskoulu_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[jarjestys_peruskoulu] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL,
 CONSTRAINT [PK__d_ammattiryhma_opettaja] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

END

GO


