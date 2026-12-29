USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[tyosuhde]    Script Date: 29.12.2026 14.08.54 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tyosuhde]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[tyosuhde](
	[id] [int] NOT NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[tyosuhde_koodi] [nvarchar](10) NOT NULL,
	[tyosuhde] [nvarchar](250) NULL,
	[tyosuhde_SV] [nvarchar](250) NULL,
	[tyosuhde_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]


INSERT [dbo].[tyosuhde] ([id], [luotu], [alkaa], [paattyy], [tyosuhde_koodi], [tyosuhde], [tyosuhde_SV], [tyosuhde_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Tieto puuttuu', N'Information saknas', N'Missing data', N'8', N'K', N' ', N'Manuaalinen', N'')

INSERT [dbo].[tyosuhde] ([id], [luotu], [alkaa], [paattyy], [tyosuhde_koodi], [tyosuhde], [tyosuhde_SV], [tyosuhde_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'9', N'K', N' ', N'Manuaalinen', N'')

INSERT [dbo].[tyosuhde] ([id], [luotu], [alkaa], [paattyy], [tyosuhde_koodi], [tyosuhde], [tyosuhde_SV], [tyosuhde_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1', N'Kokoaikainen, täysipalkkainen', N'**SV** Kokoaikainen, täysipalkkainen', N'**EN** Kokoaikainen, täysipalkkainen', N'1', N'E', N' ', N'TK', N'')

INSERT [dbo].[tyosuhde] ([id], [luotu], [alkaa], [paattyy], [tyosuhde_koodi], [tyosuhde], [tyosuhde_SV], [tyosuhde_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (2, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'2', N'Kokoaikainen, palkka vähennetty', N'**SV** Kokoaikainen, palkka vähennetty', N'**EN** Kokoaikainen, palkka vähennetty', N'2', N'E', N' ', N'TK', N'')

INSERT [dbo].[tyosuhde] ([id], [luotu], [alkaa], [paattyy], [tyosuhde_koodi], [tyosuhde], [tyosuhde_SV], [tyosuhde_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (3, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'3', N'Osa-aikainen', N'Deltidsanställd', N'**EN** Osa-aikainen', N'4', N'E', N' ', N'TK', N'')

INSERT [dbo].[tyosuhde] ([id], [luotu], [alkaa], [paattyy], [tyosuhde_koodi], [tyosuhde], [tyosuhde_SV], [tyosuhde_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (4, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'4', N'Sivutoiminen', N'Bisyssla', N'**EN** Sivutoiminen', N'5', N'E', N' ', N'TK', N'')

INSERT [dbo].[tyosuhde] ([id], [luotu], [alkaa], [paattyy], [tyosuhde_koodi], [tyosuhde], [tyosuhde_SV], [tyosuhde_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (5, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'5', N'Virkavapaalla oleva', N'Tjänstledig', N'**EN** Virkavapaalla oleva', N'6', N'E', N' ', N'TK', N'')

INSERT [dbo].[tyosuhde] ([id], [luotu], [alkaa], [paattyy], [tyosuhde_koodi], [tyosuhde], [tyosuhde_SV], [tyosuhde_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (6, CAST(N'2026-09-15' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'6', N'Kokoaikainen', N'Heltidsanställd', N'***EN** Kokoaikainen', N'3', N'E', N' ', N'TK', N'')

END

GO


