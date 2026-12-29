USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[kelpoisuusnimike_hitu]    Script Date: 29.12.2026 10.28.22 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[kelpoisuusnimike_hitu]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[kelpoisuusnimike_hitu](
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


INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Tuntematon', N'Information saknas', N'Missing data', N'40', N'K', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'35', N'K', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'27', N'varhaiskasvatuksen opettajat', N'lärare inom småbarnspedagik', N'**EN** varhaiskasvatuksen opettajat', N'10', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (2, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1026', N'peruskoulu, tuntiopettaja', N'grundskola, timlärare', N'**EN** peruskoulu, tuntiopettaja', N'16', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (3, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1021', N'peruskoulu, rehtori', N'grundskola, rektor', N'**EN** peruskoulu, rehtori', N'21', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (4, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1028', N'peruskoulu, oppilaanohjaaja', N'grundskola, elevhandledare', N'**EN** peruskoulu, oppilaanohjaaja', N'20', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (14, CAST(N'2026-12-09' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1029', N'peruskoulu, sairaalaopettaja', N'grundskola, lärare vid sjukhusskola', N'**EN** peruskoulu, sairaalaopettaja', N'18', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (15, CAST(N'2026-12-09' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'102629', N'peruskoulu, tuntiopettaja, sairaalaopettaja', N'grundskola, timlärare, lärare vid sjukhusskola', N'**EN** peruskoulu, tuntiopettaja, sairaalaopettaja', N'17', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (5, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1022', N'peruskoulu, lehtori', N'grundskola, lektor', N'**EN** peruskoulu, lehtori', N'19', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (6, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1023', N'peruskoulu, luokanopettaja', N'grundskola, klasslärare', N'**EN** peruskoulu, luokanopettaja', N'15', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (7, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1024', N'peruskoulu, esiopettaja', N'grundskola, förskollärare', N'**EN** peruskoulu, esiopettaja', N'11', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (8, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'102426', N'peruskoulu, esiopettaja, tuntiopettaja', N'grundskola, förskollärare, timlärare', N'**EN** peruskoulu, esiopettaja, tuntiopettaja', N'12', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (9, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1025', N'peruskoulu, erityisopettaja', N'grundskola, speciallärare', N'**EN** peruskoulu, erityisopettaja', N'13', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (10, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'102526', N'peruskoulu, erityisopettaja, tuntiopettaja', N'grundskola, speciallärare, timlärare', N'**EN** peruskoulu, erityisopettaja, tuntiopettaja', N'14', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (11, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'11', N'lukio', N'gymnasiet', N'**EN** lukio', N'22', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (12, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1121', N'lukio, rehtori', N'gymnasiet, rektor', N'**EN** lukio, rehtori', N'23', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[kelpoisuusnimike_hitu] ([id], [luotu], [alkaa], [paattyy], [kelpoisuus_koodi], [kelpoisuus_nimike], [kelpoisuus_nimike_SV], [kelpoisuus_nimike_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (13, CAST(N'2026-11-23' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'99999999', N'ei kelpoisuuksia (hinnoittelutunnus)', N'saknar behörighet (lönepunkt)', N'**EN** ei kelpoisuuksia (hinnoittelutunnus)', N'30', N'E', N'0', N'Manuaalinen', N'CSC Mika')

END

GO


