USE [VipunenTK_lisatiedot]
GO

/****** Object:  Table [dbo].[koulutusaste_kelpoisuus_tk]    Script Date: 29.12.2026 12.24.51 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[koulutusaste_kelpoisuus_tk]') AND type in (N'U'))
BEGIN

CREATE TABLE [dbo].[koulutusaste_kelpoisuus_tk](
	[id] [int] NULL,
	[luotu] [date] NULL,
	[alkaa] [date] NULL,
	[paattyy] [date] NULL,
	[kaste_kelpoisuus_koodi] [nvarchar](2) NULL,
	[kaste_kelpoisuus] [nvarchar](250) NULL,
	[kaste_kelpoisuus_SV] [nvarchar](250) NULL,
	[kaste_kelpoisuus_EN] [nvarchar](250) NULL,
	[jarjestys] [nvarchar](50) NULL,
	[virhetilanne] [nchar](1) NULL,
	[poistettu] [nchar](1) NULL,
	[tietolahde] [nvarchar](50) NULL,
	[kommentti] [nvarchar](250) NULL
) ON [PRIMARY]


INSERT [dbo].[koulutusaste_kelpoisuus_tk] ([id], [luotu], [alkaa], [paattyy], [kaste_kelpoisuus_koodi], [kaste_kelpoisuus], [kaste_kelpoisuus_SV], [kaste_kelpoisuus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-1', N'Kelpoisuustieto puuttuu', N'Uppgift om behörighet saknas', N'**EN** Kelpoisuustieto puuttuu', N'8', N'K', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_kelpoisuus_tk] ([id], [luotu], [alkaa], [paattyy], [kaste_kelpoisuus_koodi], [kaste_kelpoisuus], [kaste_kelpoisuus_SV], [kaste_kelpoisuus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (-2, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'-2', N'Virhetilanne', N'Feltillstånd', N'Error occurred', N'9', N'K', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_kelpoisuus_tk] ([id], [luotu], [alkaa], [paattyy], [kaste_kelpoisuus_koodi], [kaste_kelpoisuus], [kaste_kelpoisuus_SV], [kaste_kelpoisuus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (0, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'0', N'Ei kelpoisuutta tehtävään', N'Saknar behörighet för uppgiften', N'**EN** Ei kelpoisuutta tehtävään', N'0', N'E', N'0', N'Manuaalinen', N'CSC Mika')

INSERT [dbo].[koulutusaste_kelpoisuus_tk] ([id], [luotu], [alkaa], [paattyy], [kaste_kelpoisuus_koodi], [kaste_kelpoisuus], [kaste_kelpoisuus_SV], [kaste_kelpoisuus_EN], [jarjestys], [virhetilanne], [poistettu], [tietolahde], [kommentti]) VALUES (1, CAST(N'2026-09-16' AS Date), CAST(N'1900-01-01' AS Date), CAST(N'9999-01-01' AS Date), N'1', N'Kelpoisuus tehtävään', N'Behörig för uppgiften', N'**EN** Kelpoisuus tehtävään', N'1', N'E', N'0', N'Manuaalinen', N'CSC Mika')

END


GO


