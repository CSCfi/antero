USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[kunnan_kokoluokka]    Script Date: 28.12.2026 10.52.55 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[kunnan_kokoluokka]') AND type in (N'F'))
BEGIN

CREATE TABLE [dbo].[kunnan_kokoluokka](
	[id] [int] NOT NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[kunnan_kokoluokka_koodi] [nvarchar](10) NULL,
	[kunnan_kokoluokka] [nvarchar](250) NULL,
	[kunnan_kokoluokka_SV] [nvarchar](250) NULL,
	[kunnan_kokoluokka_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]

INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'Ö99', N'K', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')
INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Tuntematon', N'Information saknas', N'Missing data', N'99', N'K', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')
INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1', N'Alle 2 000', N'Under 2 000', N'Under 2 000', N'01', N'E', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')
INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (2, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'2', N'2 000 - 5 000', N'2 000 - 5 000', N'2 000 - 5 000', N'02', N'E', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')
INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (3, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'3', N'5 001 - 10 000', N'5 001 - 10 000', N'5 001 - 10 000', N'03', N'E', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')
INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (4, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'4', N'10 001 - 20 000', N'10 001 - 20 000', N'10 001 - 20 000', N'04', N'E', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')
INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (5, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'5', N'20 001 - 40 000', N'20 001 - 40 000', N'20 001 - 40 000', N'05', N'E', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')
INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (6, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'6', N'40 001 - 100 000', N'40 001 - 100 000', N'40 001 - 100 000', N'06', N'E', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')
INSERT [dbo].[kunnan_kokoluokka] ([id], [luotu], [alkaa], [paattyy], [kunnan_kokoluokka_koodi], [kunnan_kokoluokka], [kunnan_kokoluokka_SV], [kunnan_kokoluokka_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (7, CAST(N'2026-10-26' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'7', N'Yli 100 000', N'Över 100 000', N'Over 100 000', N'07', N'E', N' ', N'Valtiokonttorin luokitus', N'CSC Mika')


END

GO


