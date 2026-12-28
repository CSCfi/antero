USE [VipunenTK]
GO

/****** Object:  View [dbo].[v_f_tab_perusasteen_erityisopetus_ryhmat_ja_oppilaat]    Script Date: 28.12.2026 14.41.18 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


















CREATE   OR ALTER         VIEW [dbo].[v_f_tab_perusasteen_erityisopetus_ryhmat_ja_oppilaat]
AS
SELECT [Tilastovuosi]
      ,[Oppilaitos] = LTRIM([Oppilaitos]) + ' (' + [Oppilaitoskoodi] + ')'
	  ,[Opetuksen järjestäjä] =
	    CASE
		   WHEN [Opetuksen järjestäjä] like '%Kaupunki' or [Opetuksen järjestäjä] like '%Kunta' THEN UPPER(LEFT([Opetuksen järjestäjä], 1))+LOWER(SUBSTRING([Opetuksen järjestäjä], 2, LEN([Opetuksen järjestäjä])))
		   ELSE [Opetuksen järjestäjä]
		END
	  ,[Oppilaitostyyppi]
	  ,[Oppilaitoksen omistajatyyppi]
	  ,[Oppilaitoksen opetuskieli]
	  ,[Oppilaitoksen kunta]
	  ,[Kuntatyyppi] 
	  ,[Oppilaitoksen maakunta]
	  ,[Kunnan koko]
      ,[Vuosiluokka]
	  ,[Opetusryhmän koko] = [Ryhmän kokoluokka]
	  ,[Ryhmän kokoluokka]
	  ,[ryhmatyyppi]

	  -- sv

	  ,[Statistikår] = [Tilastovuosi]
      ,[Läroanstalt] = LTRIM([Läroanstalt]) + ' (' + [Oppilaitoskoodi] + ')'
	  ,[Utbildningsanordnare] =
	    CASE
		   WHEN [Utbildningsanordnare] like '%Kaupunki' or [Utbildningsanordnare] like '%Kunta' or [Utbildningsanordnare] like '%Stad' or [Utbildningsanordnare] like '%Kommun' THEN UPPER(LEFT([Utbildningsanordnare], 1))+LOWER(SUBSTRING([Utbildningsanordnare], 2, LEN([Utbildningsanordnare])))
		   ELSE [Utbildningsanordnare]
		END
	  ,[Läroanstaltens typ]
	  ,[Läroanstaltens ägartyp]
	  ,[Läroanstaltens undervisningsspråk]
	  ,[Läroanstaltens kommun]
	  ,[Läroanstaltens landskap]
	  ,[Kommunens storlek]
      ,[Årskurs]

	  ,[Oppilaat]
      ,[Luokat]

	  ,[jarjestys Oppilaitostyyppi]
	  ,[jarjestys Oppilaitoksen omistajatyyppi]
	  ,[jarjestys Oppilaitoksen opetuskieli]
	  ,[jarjestys Oppilaitoksen kunta]
	  ,[jarjestys Oppilaitoksen maakunta]
      ,[jarjestys Vuosiluokka]
	  ,[jarjestys Opetusryhmän koko] = [jarjestys Ryhmän kokoluokka]
	  ,[jarjestys Ryhmän kokoluokka]
	  ,[jarjestys Kunnan koko]
	  ,[ryhmakoko_id]
FROM(
SELECT 
       [Tilastovuosi] = f.tilv
      ,[Oppilaitos] = d1.oppilaitos, [Oppilaitoskoodi] = d1.oppilaitoskoodi
	  ,[Opetuksen järjestäjä] = d1.koulutuksen_jarjestaja
	  ,[Oppilaitostyyppi] = d1.oppilaitostyyppi
	  ,[Oppilaitoksen omistajatyyppi] = d1.oppilaitoksen_omistajatyyppi
	  ,[Oppilaitoksen opetuskieli] = d1.opetuskieli
	  ,[Oppilaitoksen kunta] = d2.kunta
	  ,[Kuntatyyppi] = d2.kuntaryhma
	  ,[Oppilaitoksen maakunta] = d2.maakunta
	  ,[Kunnan koko] = d4.kunnan_kokoluokka 
      ,[Vuosiluokka] = d3.luokkajako_16_79
	  ,[Ryhmän kokoluokka] = 
	  CASE
	  WHEN [ryhmakoko_id] = -1 THEN 'Tuntematon'
	  WHEN [ryhmakoko_id] = 1 THEN '1-5 oppilasta'
	  WHEN [ryhmakoko_id] = 2 THEN '6-9 oppilasta'
	  WHEN [ryhmakoko_id] = 3 THEN '10-14 oppilasta'
	  WHEN [ryhmakoko_id] = 4 THEN '15-19 oppilasta'
	  WHEN [ryhmakoko_id] = 5 THEN '20-24 oppilasta'
	  WHEN [ryhmakoko_id] = 6 THEN '25-29 oppilasta'
	  WHEN [ryhmakoko_id] = 7 THEN 'Yli 29 oppilasta'
	  END
	  ,[ryhmatyyppi]

      ,[Läroanstalt] = d1.oppilaitos_SV 
	  ,[Utbildningsanordnare] = d1.koulutuksen_jarjestaja_SV
	  ,[Läroanstaltens typ] = d1.oppilaitostyyppi_SV
	  ,[Läroanstaltens ägartyp] = d1.oppilaitoksen_omistajatyyppi_SV
	  ,[Läroanstaltens undervisningsspråk] = d1.opetuskieli_SV
	  ,[Läroanstaltens kommun] = d2.kunta_SV
	  ,[Läroanstaltens landskap] = d2.maakunta_SV
	  ,[Kommunens storlek] = d4.kunnan_kokoluokka_SV 
      ,[Årskurs] = d3.luokkajako_16_79_SV

      ,[Oppilaat]
      ,[Luokat]

	  ,[jarjestys Oppilaitostyyppi] = d1.jarjestys_oppilaitostyyppi
	  ,[jarjestys Oppilaitoksen omistajatyyppi] = d1.jarjestys_omistajatyyppi
	  ,[jarjestys Oppilaitoksen opetuskieli] = d1.jarjestys_opetuskieli
	  ,[jarjestys Oppilaitoksen kunta] = d2.kunta
	  ,[jarjestys Oppilaitoksen maakunta] = d2.jarjestys_maakunta
      ,[jarjestys Vuosiluokka] = d3.luokkajako_16_79_jarjestys
	  ,[jarjestys Ryhmän kokoluokka] = 
	  CASE
	  WHEN [ryhmakoko_id] = -1 THEN 9
	  ELSE [ryhmakoko_id]
	  END
	  ,[jarjestys Kunnan koko] = d4.jarjestys
	  ,[ryhmakoko_id]

FROM [VipunenTK].[dbo].[f_Perusasteen_erityisopetus_2_22c_ryhmat_ja_oppilaat] f
LEFT JOIN dbo.d_oppilaitoksen_taustatiedot d1 on d1.id=f.oppilaitoksen_taustatiedot_id
LEFT JOIN dbo.d_alueluokitus d2 on d2.id=f.oppilaitoksen_sijainti_id
LEFT JOIN dbo.d_perusopetuksen_vuosiluokat d3 on d3.id=f.vuosiluokat_id
LEFT JOIN dbo.d_kunnan_kokoluokka d4 on d4.id = f.kunnan_kokoluokka_id

) a

GO


