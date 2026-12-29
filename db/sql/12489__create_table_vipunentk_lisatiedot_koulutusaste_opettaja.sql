USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[koulutusaste_opettaja]    Script Date: 29.12.2026 12.45.32 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[koulutusaste_opettaja]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[koulutusaste_opettaja](
	[id] [int] NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[koulutusaste_koodi] [nvarchar](10) NULL,
	[koulutusaste] [nvarchar](250) NULL,
	[koulutusaste_SV] [nvarchar](250) NULL,
	[koulutusaste_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](10) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]


INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Tuntematon', N'Information saknas', N'Missing data', N'98', N'K         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'99', N'K         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (0, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'0', N'Varhaiskasvatus ja esiopetus', N'Småbarnspedagik och förskoleundervisning', N'**EN** Varhaiskasvatus ja esiopetus', N'10', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1', N'Perusopetus, vuosiluokat 1-6', N'Grundläggande utbildning, årsklasser 1-6', N'**EN** Perusopetus, vuosiluokat 1-6', N'11', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (2, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'2', N'Perusopetus, vuosiluokat 7-9', N'Grundläggande utbildning, årsklasser 7-9', N'**EN** Perusopetus, vuosiluokat 7-9', N'12', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (3, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'34', N'Lukiokoulutus', N'Gymnasieutbildning', N'**EN** Lukiokoulutus', N'34', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (4, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'35', N'Ammatillinen koulutus', N'Yrkesutbildning', N'**EN** Ammatillinen koulutus', N'35', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (5, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'9', N'Muu tai tuntematon', N'Övrig eller okänd', N'**EN** Muu tai tuntematon', N'95', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (6, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'50', N'Taiteen ja musiikin koulutus', N'Musik- och dansutbildning', N'Cultural education', N'50', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (7, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'60', N'Kansanopistot, kansalaisopistot, työväenopistot yms.', N'Folkhögskolor, medborgarinstitut o.d.', N'Folk high schools, adult education centres, evening institutes, etc.', N'60', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (8, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'99', N'Muu tai tuntematon', N'Övrig eller okänd', N'**EN** Muu tai tuntematon', N'95', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

END

GO


