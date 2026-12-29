USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[kokemus_opettaja]    Script Date: 29.12.2026 12.01.29 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[kokemus_opettaja]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[kokemus_opettaja](
	[id] [int] NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[kokemus_koodi] [nvarchar](20) NULL,
	[kokemus] [nvarchar](250) NULL,
	[kokemus_SV] [nvarchar](250) NULL,
	[kokemus_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]


INSERT [dbo].[kokemus_opettaja] ([id], [luotu], [alkaa], [paattyy], [kokemus_koodi], [kokemus], [kokemus_SV], [kokemus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Tieto puuttuu', N'Information saknas', N'Missing data', N'8', N'K', N' ', N'Manuaalinen', N'')

INSERT [dbo].[kokemus_opettaja] ([id], [luotu], [alkaa], [paattyy], [kokemus_koodi], [kokemus], [kokemus_SV], [kokemus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'9', N'K', N' ', N'Manuaalinen', N'')

INSERT [dbo].[kokemus_opettaja] ([id], [luotu], [alkaa], [paattyy], [kokemus_koodi], [kokemus], [kokemus_SV], [kokemus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-4', N'-4 vuotta', N'-4 år', N'-4 years', N'1', N'E', N' ', N'TK', N'Mika/CSC')

INSERT [dbo].[kokemus_opettaja] ([id], [luotu], [alkaa], [paattyy], [kokemus_koodi], [kokemus], [kokemus_SV], [kokemus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (2, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'5-9', N'5-9 vuotta', N'5-9 år', N'5-9 years', N'2', N'E', N' ', N'TK', N'Mika/CSC')

INSERT [dbo].[kokemus_opettaja] ([id], [luotu], [alkaa], [paattyy], [kokemus_koodi], [kokemus], [kokemus_SV], [kokemus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (3, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'10+', N'10+ vuotta', N'10+ år', N'10+ years', N'3', N'E', N' ', N'TK', N'Mika/CSC')

END

GO


