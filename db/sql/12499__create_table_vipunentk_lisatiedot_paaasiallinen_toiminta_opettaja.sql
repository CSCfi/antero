USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[paaasiallinen_toiminta_opettaja]    Script Date: 29.12.2026 13.31.23 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[paaasiallinen_toiminta_opettaja]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[paaasiallinen_toiminta_opettaja](
	[id] [int] NOT NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[paaasiallinen_toiminta_koodi] [nvarchar](10) NULL,
	[paaasiallinen_toiminta] [nvarchar](250) NULL,
	[paaasiallinen_toiminta_SV] [nvarchar](250) NULL,
	[paaasiallinen_toiminta_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](10) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]


INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'998', N'K         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Tuntematon', N'Okänd', N'Unknown', N'999', N'K         ', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'10', N'Töissä opettajana', N'Lärare', N'**EN** Töissä opettajana', N'10', N'E         ', N'0', N'TK', N'CSC Mika')

INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (2, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'11', N'Töissä', N'Sysselsatt', N'**EN** Töissä', N'11', N'E         ', N'0', N'TK', N'CSC Mika')

INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (3, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'12', N'Työtön', N'Arbetslös', N'**EN** Työtön', N'12', N'E         ', N'0', N'TK', N'CSC Mika')

INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (4, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'13', N'Opiskelemassa', N'Studerande', N'**EN** Opiskelemassa', N'13', N'E         ', N'0', N'TK', N'CSC Mika')

INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (5, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'14', N'Eläkkeellä', N'Pensionär', N'**EN** Eläkkeellä', N'14', N'E         ', N'0', N'TK', N'CSC Mika')

INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (6, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'15', N'Muu työvoiman ulkopuolella', N'Person utanför arbetskraften', N'**EN** Muu työvoiman ulkopuolella', N'15', N'E         ', N'0', N'TK', N'CSC Mika')

INSERT [dbo].[paaasiallinen_toiminta_opettaja] ([id], [luotu], [alkaa], [paattyy], [paaasiallinen_toiminta_koodi], [paaasiallinen_toiminta], [paaasiallinen_toiminta_SV], [paaasiallinen_toiminta_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (7, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'16', N'Ei väestössä', N'Ej i befolkningen', N'**EN** Ei väestössä', N'16', N'E         ', N'0', N'TK', N'CSC Mika')

END

GO


