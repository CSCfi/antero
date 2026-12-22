USE [Koski_SA]
GO


/****** Object:  Table [sa].[sa_ytj_yritystiedot_api]    Script Date: 22.12.2026 13.49.49 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[sa].[sa_ytj_yritystiedot_api]') AND type in (N'U'))
DROP TABLE [sa].[sa_ytj_yritystiedot_api]
GO

/****** Object:  Table [sa].[sa_ytj_yritystiedot_api]    Script Date: 22.12.2026 13.49.49 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [sa].[sa_ytj_yritystiedot_api](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[ytunnus] [varchar](256) NOT NULL,
	[toiminimi] [varchar](5000) NULL,
	[versio] [varchar](10) NULL,
	[posti_postinumero] [varchar](64) NULL,
	[posti_maa] [varchar](256) NULL,
	[posti_toimipaikka] [varchar](256) NULL,
	[kaynti_postinumero] [varchar](256) NULL,
	[kaynti_maa] [varchar](256) NULL,
	[kaynti_toimipaikka] [varchar](256) NULL,
	[yrityslopetettu] [bit] NULL,
	[yrityslopetettu_pvm] [date] NULL,
	[yritysmuoto_seloste] [varchar](5000) NULL,
	[yritysmuoto_koodi] [varchar](256) NULL,
	[kotipaikka_seloste] [varchar](5000) NULL,
	[kotipaikka_koodi] [varchar](256) NULL,
	[toimiala_seloste] [varchar](5000) NULL,
	[toimiala_koodi] [varchar](256) NULL,
	[kieli_seloste] [varchar](5000) NULL,
	[rekisteroity] [date] NULL,
	[elinkeinotoimintalopetettu_pvm] [date] NULL,
	[elinkeino_toiminta] [varchar](256) NULL,
	[imp_created] [datetime] NULL,
	[source] [nvarchar](100) NULL,
	[username] [nvarchar](55) NULL
) ON [PRIMARY]
GO

ALTER TABLE [sa].[sa_ytj_yritystiedot_api] ADD  CONSTRAINT [DF__sa_ytj_yritystiedot_api_testi_imp_created]  DEFAULT (getdate()) FOR [imp_created]
GO


