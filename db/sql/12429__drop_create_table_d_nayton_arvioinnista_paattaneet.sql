USE [ANTERO]
GO

/****** Object:  Table [dw].[d_nayton_arvioinnista_paattaneet]    Script Date: 18.12.2026 9.54.37 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS [dw].[d_nayton_arvioinnista_paattaneet]

GO

CREATE TABLE [dw].[d_nayton_arvioinnista_paattaneet](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[opettajat] [int] NOT NULL,
	[tyontekijat] [int] NOT NULL,
	[tyonantajan_edustajat] [int] NOT NULL,
	[itsenaiset_ammatinharjoittajat] [int] NOT NULL,
	[muut_koulutuksen_jarjestajan_edustajat] [int] NOT NULL,
	[selite_fi] [varchar](max) NOT NULL,
	[selite_sv] [varchar](max) NOT NULL,
	[selite_en] [varchar](max) NOT NULL,
	[selite2_fi] AS (
        CASE
			WHEN id = -1 THEN 'Tieto puuttuu'
            WHEN opettajat >= 1 AND (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat >= 1) THEN 'Opettaja ja työelämän edustaja'
            WHEN opettajat = 0 AND muut_koulutuksen_jarjestajan_edustajat >= 1 AND (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat >= 1) THEN 'Muu koulutuksen järjestäjän edustaja ja työelämän edustaja'
            WHEN opettajat + muut_koulutuksen_jarjestajan_edustajat >= 2 and (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat = 0) THEN 'Kaksi koulutuksen järjestäjän edustajaa (erityinen syy)'
            ELSE 'Muu'
        END
    ) PERSISTED,
	[selite2_sv] AS (
        CASE
			WHEN id = -1 THEN 'Information saknas'
            WHEN opettajat >= 1 AND (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat >= 1) THEN 'Lärare och företrädare för arbetslivet'
            WHEN opettajat = 0 AND muut_koulutuksen_jarjestajan_edustajat >= 1 AND (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat >= 1) THEN 'Annan företrädare för utbildningsanordnaren och företrädare för arbetslivet'
            WHEN opettajat + muut_koulutuksen_jarjestajan_edustajat >= 2 and (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat = 0)  THEN 'Två företrädare för utbildningsanordnaren (av särskilda skäl)'
            ELSE 'Annat'
        END
    ) PERSISTED,
	[selite2_en] [varchar](100) NULL,
	[jarjestys2] AS (
        CASE
			WHEN id = -1 THEN 9
            WHEN opettajat >= 1 AND (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat >= 1) THEN 1
            WHEN opettajat = 0 AND muut_koulutuksen_jarjestajan_edustajat >= 1 AND (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat >= 1) THEN 2
            WHEN opettajat + muut_koulutuksen_jarjestajan_edustajat >= 2 and (tyonantajan_edustajat + tyontekijat + itsenaiset_ammatinharjoittajat = 0)  THEN 3
            ELSE 4
        END
    ) PERSISTED,
	[source] [varchar](100) NOT NULL,
	[loadtime] [datetime] NOT NULL,
	[username] [varchar](30) NOT NULL,
 CONSTRAINT [PK__d_nayton_arvioinnista_paattaneet] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [dw].[d_nayton_arvioinnista_paattaneet] ADD  CONSTRAINT [DF__d_nayton_arvioinnista_paattaneet__loadtime]  DEFAULT (getdate()) FOR [loadtime]
GO

ALTER TABLE [dw].[d_nayton_arvioinnista_paattaneet] ADD  CONSTRAINT [DF__d_nayton_arvioinnista_paattaneet__username]  DEFAULT (suser_sname()) FOR [username]