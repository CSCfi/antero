USE [ANTERO]
GO

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[sa].[sa_amos_suoritepaatos_rahoitusperusteet_ja_myonnetty_rahoitus_uusi]') AND type in (N'U'))
DROP TABLE [sa].[sa_amos_suoritepaatos_rahoitusperusteet_ja_myonnetty_rahoitus_uusi]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [sa].[sa_amos_suoritepaatos_rahoitusperusteet_ja_myonnetty_rahoitus_uusi](
	[Koulutuksen järjestäjä] [nvarchar](255) NULL,
	[Y-tunnus] [nvarchar](10) NULL,
	[Omistajatyyppi] [nvarchar](255) NULL,
	[Vuosi] [nvarchar](4) NULL,
	[Suoritepäätöksen tyyppi] [nvarchar](255) NULL,
	[Suoritepäätös] [nvarchar](255) NULL,
	[Tavoitteellinen opiskelijavuosimäärä yhteensä] [float] NULL,
	[Tavoitteellinen opiskelijavuosimäärä, muu kuin työvoimakoulutus] [float] NULL,
	[Tavoitteellinen opiskelijavuosimäärä, työvoimakoulutus] [float] NULL,
	[Profiilikerroin] [float] NULL,
	[Painotetut tavoitteelliset opiskelijavuodet] [float] NULL,
	[Tavoitteelliset opiskelijavuodet, €] [float] NULL,
	[Painottamattomat opiskelijavuodet] [float] NULL,
	[Lähtötason mukaan painotetut opiskelijavuodet] [float] NULL,
	[Lähtötason mukaan painotetut opiskelijavuodet, €] [float] NULL,
	[Kustannusryhmän ja muiden perusteiden mukaan painotetut opiskelijavuodet] [float] NULL,
	[Kustannusryhmän ja muiden perusteiden mukaan painotetut opiskelijavuodet, €] [float] NULL,
	[Toteutuneet opiskelijavuodet yhteensä, €] [float] NULL,
	[Kiky-vähennys, €] [float] NULL,
	[Osaamispisteiden määrä] [float] NULL,
	[Tutkinnon osien painotetut osaamispisteet] [float] NULL,
	[Tutkintojen määrä] [float] NULL,
	[Tutkintojen painotetut pisteet] [float] NULL,
	[Osaamispisteiden ja tutkintojen pisteiden painotettu määrä] [float] NULL,
	[Osaamispisteet ja tutkinnot, €] [float] NULL,
	[Jatko-opintoihin siirtyneet ja työllistyneet] [float] NULL,
	[Jatko-opintoihin siirtyneet ja työllistyneet, painotettu määrä] [float] NULL,
	[Jatko-opintoihin siirtyneet ja työllistyneet, €] [float] NULL,
	[Opiskelunsa aloittaneiden palautteen pisteet] [float] NULL,
	[Opiskelunsa aloittaneiden palautteen painotetut pisteet] [float] NULL,
	[Opiskelunsa aloittaneiden opiskelijapalaute, €] [float] NULL,
	[Opiskelunsa päättäneiden palautteen pisteet] [float] NULL,
	[Opiskelunsa päättäneiden palautteen painotetut pisteet] [float] NULL,
	[Opiskelunsa päättäneiden opiskelijapalaute, €] [float] NULL,
	[Työpaikkakyselyn pisteet] [float] NULL,
	[Työpaikkakysely, €] [float] NULL,
	[Työpaikkaohjaajakyselyn pisteet] [float] NULL,
	[Työpaikkaohjaajakyselyn painotetut pisteet] [float] NULL,
	[Työpaikkaohjaajakysely, €] [float] NULL,
	[Laskennallinen perusrahoitus ennen muutosrajoitteiden vaikutusta (2026-2028), €] [float] NULL,
	[Muutosrajoitteiden vaikutus (2026-2028), €] [float] NULL,
	[Laskennallinen perusrahoitus, €] [float] NULL,
	[Harkinnanvarainen rahoitus, €] [float] NULL,
	[Rahoitus yhteensä (ei sis. alv), €] [float] NULL,
	[Arvonlisäverokorvaus, €] [float] NULL,
	[source] [nvarchar](50) NULL,
	[tiedostonimi] [varchar](255) NULL,
	[lastmodified] [datetime2](7) NULL,
	[imp_date] [datetime2](7) NULL
) ON [PRIMARY]
GO


IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[sa].[sa_amos_suoritepaatos_rahoitusperusteet_ja_myonnetty_rahoitus_uusi_kaikki]') AND type in (N'U'))
DROP TABLE [sa].[sa_amos_suoritepaatos_rahoitusperusteet_ja_myonnetty_rahoitus_uusi_kaikki]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [sa].[sa_amos_suoritepaatos_rahoitusperusteet_ja_myonnetty_rahoitus_uusi_kaikki](
	[Koulutuksen järjestäjä] [nvarchar](255) NULL,
	[Y-tunnus] [nvarchar](10) NULL,
	[Omistajatyyppi] [nvarchar](255) NULL,
	[Vuosi] [nvarchar](4) NULL,
	[Suoritepäätöksen tyyppi] [nvarchar](255) NULL,
	[Suoritepäätös] [nvarchar](255) NULL,
	[Tavoitteellinen opiskelijavuosimäärä yhteensä] [float] NULL,
	[Tavoitteellinen opiskelijavuosimäärä, muu kuin työvoimakoulutus] [float] NULL,
	[Tavoitteellinen opiskelijavuosimäärä, työvoimakoulutus] [float] NULL,
	[Profiilikerroin] [float] NULL,
	[Painotetut tavoitteelliset opiskelijavuodet] [float] NULL,
	[Tavoitteelliset opiskelijavuodet, €] [float] NULL,
	[Painottamattomat opiskelijavuodet] [float] NULL,
	[Lähtötason mukaan painotetut opiskelijavuodet] [float] NULL,
	[Lähtötason mukaan painotetut opiskelijavuodet, €] [float] NULL,
	[Kustannusryhmän ja muiden perusteiden mukaan painotetut opiskelijavuodet] [float] NULL,
	[Kustannusryhmän ja muiden perusteiden mukaan painotetut opiskelijavuodet, €] [float] NULL,
	[Toteutuneet opiskelijavuodet yhteensä, €] [float] NULL,
	[Kiky-vähennys, €] [float] NULL,
	[Osaamispisteiden määrä] [float] NULL,
	[Tutkinnon osien painotetut osaamispisteet] [float] NULL,
	[Tutkintojen määrä] [float] NULL,
	[Tutkintojen painotetut pisteet] [float] NULL,
	[Osaamispisteiden ja tutkintojen pisteiden painotettu määrä] [float] NULL,
	[Osaamispisteet ja tutkinnot, €] [float] NULL,
	[Jatko-opintoihin siirtyneet ja työllistyneet] [float] NULL,
	[Jatko-opintoihin siirtyneet ja työllistyneet, painotettu määrä] [float] NULL,
	[Jatko-opintoihin siirtyneet ja työllistyneet, €] [float] NULL,
	[Opiskelunsa aloittaneiden palautteen pisteet] [float] NULL,
	[Opiskelunsa aloittaneiden palautteen painotetut pisteet] [float] NULL,
	[Opiskelunsa aloittaneiden opiskelijapalaute, €] [float] NULL,
	[Opiskelunsa päättäneiden palautteen pisteet] [float] NULL,
	[Opiskelunsa päättäneiden palautteen painotetut pisteet] [float] NULL,
	[Opiskelunsa päättäneiden opiskelijapalaute, €] [float] NULL,
	[Työpaikkakyselyn pisteet] [float] NULL,
	[Työpaikkakysely, €] [float] NULL,
	[Työpaikkaohjaajakyselyn pisteet] [float] NULL,
	[Työpaikkaohjaajakyselyn painotetut pisteet] [float] NULL,
	[Työpaikkaohjaajakysely, €] [float] NULL,
	[Laskennallinen perusrahoitus ennen muutosrajoitteiden vaikutusta (2026-2028), €] [float] NULL,
	[Muutosrajoitteiden vaikutus (2026-2028), €] [float] NULL,
	[Laskennallinen perusrahoitus, €] [float] NULL,
	[Harkinnanvarainen rahoitus, €] [float] NULL,
	[Rahoitus yhteensä (ei sis. alv), €] [float] NULL,
	[Arvonlisäverokorvaus, €] [float] NULL,
	[source] [nvarchar](50) NULL,
	[tiedostonimi] [varchar](255) NULL,
	[lastmodified] [datetime2](7) NULL,
	[imp_date] [datetime2](7) NULL
) ON [PRIMARY]
GO

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[sa].[sa_amos_suoritepaatos_perusrahoituksen_kohdennukset_uusi]') AND type in (N'U'))
DROP TABLE [sa].[sa_amos_suoritepaatos_perusrahoituksen_kohdennukset_uusi]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [sa].[sa_amos_suoritepaatos_perusrahoituksen_kohdennukset_uusi](
	[Koulutuksen järjestäjä] [varchar](255) NULL,
	[Y-tunnus] [varchar](10) NULL,
	[Omistajatyyppi] [varchar](255) NULL,
	[Vuosi] [varchar](4) NULL,
	[Suoritepäätöksen tyyppi] [varchar](255) NULL,
	[Suoritepäätös] [varchar](255) NULL,
	[Talousarvio] [varchar](255) NULL,
	[Käyttötarkoituksen kohdennus] [varchar](255) NULL,
	[Harkinnanvarainen rahoitus, €] [float] NULL,
	[source] [varchar](255) NULL,
	[tiedostonimi] [varchar](255) NULL,
	[lastmodified] [datetime2](7) NULL,
	[imp_date] [datetime2](7) NULL
) ON [PRIMARY]
GO


SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[sa].[sa_amos_suoritepaatos_perusrahoituksen_kohdennukset_uusi_kaikki]') AND type in (N'U'))
DROP TABLE [sa].[sa_amos_suoritepaatos_perusrahoituksen_kohdennukset_uusi_kaikki]
GO

CREATE TABLE [sa].[sa_amos_suoritepaatos_perusrahoituksen_kohdennukset_uusi_kaikki](
	[Koulutuksen järjestäjä] [varchar](255) NULL,
	[Y-tunnus] [varchar](10) NULL,
	[Omistajatyyppi] [varchar](255) NULL,
	[Vuosi] [varchar](4) NULL,
	[Suoritepäätöksen tyyppi] [varchar](255) NULL,
	[Suoritepäätös] [varchar](255) NULL,
	[Talousarvio] [varchar](255) NULL,
	[Käyttötarkoituksen kohdennus] [varchar](255) NULL,
	[Harkinnanvarainen rahoitus, €] [float] NULL,
	[source] [varchar](255) NULL,
	[tiedostonimi] [varchar](255) NULL,
	[lastmodified] [datetime2](7) NULL,
	[imp_date] [datetime2](7) NULL
) ON [PRIMARY]
GO

