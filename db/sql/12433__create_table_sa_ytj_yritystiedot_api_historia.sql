USE KOSKI_SA
IF  EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[sa].[sa_ytj_yritystiedot_api_historia]') AND type in (N'U'))
DROP TABLE [sa].[sa_ytj_yritystiedot_api_historia]
GO

/****** Object:  Table [sa].[sa_ytj_yritystiedot_api_historia]    Script Date: 22.12.2026 13.47.32 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [sa].[sa_ytj_yritystiedot_api_historia](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[ytunnus] [varchar](256) NOT NULL,
	[historiatyyppi] [varchar](50) NOT NULL,
	[koodi] [varchar](256) NULL,
	[seloste] [varchar](5000) NULL,
	[alkupvm] [date] NULL,
	[loppupvm] [date] NULL,
	[versio] [int] NULL,
	[imp_created] [datetime] NULL,
	[source] [nvarchar](100) NULL,
	[username] [nvarchar](55) NULL,
 CONSTRAINT [PK_sa_ytj_yritystiedot_api_historia] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [sa].[sa_ytj_yritystiedot_api_historia] ADD  CONSTRAINT [DF__sa_ytj_yritystiedot_api_historia_imp_created]  DEFAULT (getdate()) FOR [imp_created]
GO


