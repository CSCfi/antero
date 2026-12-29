USE [VipunenTK_DW]
GO

/****** Object:  Table [dbo].[d_kelpoisuusnimike_hitu]    Script Date: 29.12.2026 10.32.53 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[d_kelpoisuusnimike_hitu]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[d_kelpoisuusnimike_hitu](
	[id] [int] NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[kelpoisuus_koodi] [nvarchar](20) NULL,
	[kelpoisuus_nimike] [nvarchar](250) NULL,
	[kelpoisuus_nimike_SV] [nvarchar](250) NULL,
	[kelpoisuus_nimike_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]

END

GO


