USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[ammattiryhma_opettaja]    Script Date: 28.12.2026 17.16.34 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ammattiryhma_opettaja]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[ammattiryhma_opettaja](
	[id] [int] NULL,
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
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]

INSERT [dbo].[ammattiryhma_opettaja] ([id], [luotu], [alkaa], [paattyy], [ammattiryhma_koodi], [ammattiryhma], [ammattiryhma_SV], [ammattiryhma_EN], [ammattiryhma_peruskoulu], [ammattiryhma_peruskoulu_SV], [ammattiryhma_peruskoulu_EN], [jarjestys], [jarjestys_peruskoulu], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Tuntematon', N'Information saknas', N'Missing data', N'Tuntematon', N'Information saknas', N'Missing data', N'8', N'8', N'K', N'0', N'Manuaalinen', N'CSC Mika')
INSERT [dbo].[ammattiryhma_opettaja] ([id], [luotu], [alkaa], [paattyy], [ammattiryhma_koodi], [ammattiryhma], [ammattiryhma_SV], [ammattiryhma_EN], [ammattiryhma_peruskoulu], [ammattiryhma_peruskoulu_SV], [ammattiryhma_peruskoulu_EN], [jarjestys], [jarjestys_peruskoulu], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'9', N'9', N'K', N'0', N'Manuaalinen', N'CSC Mika')
INSERT [dbo].[ammattiryhma_opettaja] ([id], [luotu], [alkaa], [paattyy], [ammattiryhma_koodi], [ammattiryhma], [ammattiryhma_SV], [ammattiryhma_EN], [ammattiryhma_peruskoulu], [ammattiryhma_peruskoulu_SV], [ammattiryhma_peruskoulu_EN], [jarjestys], [jarjestys_peruskoulu], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1', N'Varhaiskasvatuksen opettajat ja esiopettajat', N'Lärare inom småbarnspedagik och förskollärare', N'EN** Varhaiskasvatuksen opettajat ja esiopettajat', N'Esiopettajat', N'Förskollärare', N'EN** Esiopettajat', N'1', N'1', N'E', N'0', N'Manuaalinen', N'CSC Mika')
INSERT [dbo].[ammattiryhma_opettaja] ([id], [luotu], [alkaa], [paattyy], [ammattiryhma_koodi], [ammattiryhma], [ammattiryhma_SV], [ammattiryhma_EN], [ammattiryhma_peruskoulu], [ammattiryhma_peruskoulu_SV], [ammattiryhma_peruskoulu_EN], [jarjestys], [jarjestys_peruskoulu], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (2, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'2', N'Luokanopettajat', N'Klasslärare', N'EN** Luokanopettajat', N'Luokanopettajat', N'Klasslärare', N'EN** Luokanopettajat', N'2', N'2', N'E', N'0', N'Manuaalinen', N'CSC Mika')
INSERT [dbo].[ammattiryhma_opettaja] ([id], [luotu], [alkaa], [paattyy], [ammattiryhma_koodi], [ammattiryhma], [ammattiryhma_SV], [ammattiryhma_EN], [ammattiryhma_peruskoulu], [ammattiryhma_peruskoulu_SV], [ammattiryhma_peruskoulu_EN], [jarjestys], [jarjestys_peruskoulu], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (3, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'3', N'Aineenopettajat ja muut opettajat', N'Ämneslärare och övriga lärare', N'EN** Aineenopettajat ja muut opettajat', N'Aineenopettajat', N'Ämneslärare', N'EN** Aineenopettajat', N'3', N'4', N'E', N'0', N'Manuaalinen', N'CSC Mika')
INSERT [dbo].[ammattiryhma_opettaja] ([id], [luotu], [alkaa], [paattyy], [ammattiryhma_koodi], [ammattiryhma], [ammattiryhma_SV], [ammattiryhma_EN], [ammattiryhma_peruskoulu], [ammattiryhma_peruskoulu_SV], [ammattiryhma_peruskoulu_EN], [jarjestys], [jarjestys_peruskoulu], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (4, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'4', N'Erityisopettajat', N'Speciallärare', N'EN** Erityisopettajat', N'Erityisopettajat  ja erityisluokanopettajat', N'Speciallärare  och specialklasslärare', N'EN** Erityisopettajat  ja erityisluokanopettajat', N'4', N'3', N'E', N'0', N'Manuaalinen', N'CSC Mika')
INSERT [dbo].[ammattiryhma_opettaja] ([id], [luotu], [alkaa], [paattyy], [ammattiryhma_koodi], [ammattiryhma], [ammattiryhma_SV], [ammattiryhma_EN], [ammattiryhma_peruskoulu], [ammattiryhma_peruskoulu_SV], [ammattiryhma_peruskoulu_EN], [jarjestys], [jarjestys_peruskoulu], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (5, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'5', N'Opinto-ohjaajat', N'Studiehandledare', N'EN** Opinto-ohjaajat', N'Oppilaanohjaajat', N'Elevhandledare', N'EN** Oppilaanohjaajat', N'5', N'5', N'E', N'0', N'Manuaalinen', N'CSC Mika')
INSERT [dbo].[ammattiryhma_opettaja] ([id], [luotu], [alkaa], [paattyy], [ammattiryhma_koodi], [ammattiryhma], [ammattiryhma_SV], [ammattiryhma_EN], [ammattiryhma_peruskoulu], [ammattiryhma_peruskoulu_SV], [ammattiryhma_peruskoulu_EN], [jarjestys], [jarjestys_peruskoulu], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (6, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'6', N'Muut', N'Andra lärare', N'EN** Muut', N'Muut', N'Andra lärare', N'EN** Muut', N'6', N'6', N'E', N'0', N'Manuaalinen', N'CSC Mika')

END

GO


