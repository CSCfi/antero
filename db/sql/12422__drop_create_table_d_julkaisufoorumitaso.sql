USE [ANTERO]
GO

/****** Object:  Table [dw].[d_julkaisufoorumitaso]    Script Date: 17.12.2026 13.35.25 ******/
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dw].[d_julkaisufoorumitaso]') AND type in (N'U'))
DROP TABLE [dw].[d_julkaisufoorumitaso]
GO

/****** Object:  Table [dw].[d_julkaisufoorumitaso]    Script Date: 17.12.2026 13.35.25 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dw].[d_julkaisufoorumitaso](
	[id] [bigint] IDENTITY(1,1) NOT NULL,
	[loadtime] [datetime2](4) NOT NULL,
	[username] [nvarchar](128) NOT NULL,
	[source] [nvarchar](255) NULL,
	[julkaisufoorumitaso_koodi] [varchar](100) NULL,
	[julkaisufoorumitaso_fi] [nvarchar](255) NULL,
	[julkaisufoorumitaso_sv] [nvarchar](255) NULL,
	[julkaisufoorumitaso_en] [nvarchar](255) NULL,
	[jarjestys_julkaisufoorumitaso_koodi]  AS (case when [julkaisufoorumitaso_koodi] = '-1' then '99999' when [julkaisufoorumitaso_koodi] = '-' then '99998' else CONVERT([varchar](10),[julkaisufoorumitaso_koodi]) end),
 CONSTRAINT [PK__d_julkaisufoorumitaso] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dw].[d_julkaisufoorumitaso] ADD  CONSTRAINT [DF__d_julkaisufoorumitaso__loadtime]  DEFAULT (getdate()) FOR [loadtime]
GO

ALTER TABLE [dw].[d_julkaisufoorumitaso] ADD  CONSTRAINT [DF__d_julkaisufoorumitaso__username]  DEFAULT (suser_name()) FOR [username]