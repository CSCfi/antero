USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[koulutusaste_opettaja_tk]    Script Date: 29.12.2026 13.13.19 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[koulutusaste_opettaja_tk]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[koulutusaste_opettaja_tk](
	[id] [int] NOT NULL,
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


INSERT [dbo].[koulutusaste_opettaja_tk] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Tuntematon', N'Information saknas', N'Missing data', N'8', N'K         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja_tk] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'9', N'K         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja_tk] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (0, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1', N'Varhaiskasvatus ja esiopetus', N'Småbarnspedegik och föreskoleundervisting', N'**EN** Varhaiskasvatus ja esiopetus', N'1', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja_tk] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'2', N'Alempi perusaste', N'Lägre grundnivå', N'**EN** Alempi perusaste', N'2', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja_tk] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (2, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'3', N'Ylempi perusaste', N'Högre grundnivå', N'**EN** Ylempi perusaste', N'3', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja_tk] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (3, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'4', N'Toinen aste, lukio', N'Andra stadiet, gymnasieutbildning', N'**EN** Toinen aste, lukio', N'4', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja_tk] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (4, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'5', N'Toinen aste, ammatillinen', N'Andra stadiet, yrkesutbildning', N'**EN** Toinen aste, ammatillinen', N'5', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_opettaja_tk] ([id], [luotu], [alkaa], [paattyy], [koulutusaste_koodi], [koulutusaste], [koulutusaste_SV], [koulutusaste_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (5, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'9', N'Muu tai tuntematon', N'Övrig eller okänd', N'**EN** Muu tai tuntematon', N'7', N'E         ', N'0', N'Manuaalinen', N'CSC Mika')

END

GO


