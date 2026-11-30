USE [ANTERO]
GO

/****** Object:  View [dw].[v_virta_jtp_latausraportit_duplikaatit]    Script Date: 30.11.2026 8.17.56 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO




ALTER   VIEW [dw].[v_virta_jtp_latausraportit_duplikaatit] AS

SELECT
	[organisaationimi] as 'Organisaatio',
	[kuvaus] as 'Kuvaus',
	[julkaisunorgtunnus] as 'JulkaisunOrgTunnus',
	[duplikaattijulkaisunorgtunnus] as 'DuplikaattijulkaisunOrgTunnus',
	[duplikaattijulkaisunnimi] as 'Duplikaattijulkaisun nimi',
	[julkaisunnimi] as 'Julkaisun nimi',
	[julkaisuvuosi] as 'Julkaisuvuosi',
	COALESCE([ilmoitusvuosi],-1) as 'Ilmoitusvuosi',
	[tila] as 'Julkaisun tila',
	[julkaisutyyppikoodi] as 'Julkaisutyyppi',
	lkm=1
FROM [ANTERO].[sa].[sa_virta_jtp_latausraportit_duplikaatit]