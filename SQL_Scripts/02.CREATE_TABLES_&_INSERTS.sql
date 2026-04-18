USE [Cards_transactions]
GO

/****** Object:  Table [dbo].[DimCard]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimCard](
	[Card_ID] [int] NOT NULL,
	[User_ID] [int] NOT NULL,
	[Card_Brand] [nvarchar](50) NOT NULL,
	[Card_Type] [nvarchar](50) NOT NULL,
	[Card_Number] [bigint] NOT NULL,
	[CVV] [smallint] NULL,
	[Credit_Limit] [int] NOT NULL,
	[Num_Cards_Issued] [int] NOT NULL,
	[Year_Pin_Last_Changed] [int] NULL,
	[Expires] [date] NOT NULL,
	[Acct_Open_Date] [date] NOT NULL,
	[Has_Chip] [bit] NULL,
	[Card_On_Dark_Web] [nvarchar](10) NULL,
	[LoadDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Card_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DimDate]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimDate](
	[Date_ID] [int] NOT NULL,
	[Date] [date] NOT NULL,
	[Year] [int] NOT NULL,
	[Month] [int] NOT NULL,
	[Month Name] [nvarchar](20) NOT NULL,
	[Month Year] [nvarchar](20) NOT NULL,
	[Quarter] [nvarchar](10) NOT NULL,
	[Day] [int] NOT NULL,
	[Day of Week] [int] NOT NULL,
	[Day Name] [nvarchar](20) NOT NULL,
	[Week Number] [int] NOT NULL,
	[IsWeekend] [bit] NOT NULL,
	[LoadDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Date_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DimError]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimError](
	[error_ID] [int] IDENTITY(1,1) NOT NULL,
	[error_text] [nvarchar](255) NOT NULL,
	[LoadDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[error_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DimMCC]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimMCC](
	[MCC_ID] [int] IDENTITY(1,1) NOT NULL,
	[MCC_Code] [int] NOT NULL,
	[Description] [nvarchar](100) NOT NULL,
	[LoadDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[MCC_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DimUseChip]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimUseChip](
	[Type_ID] [int] IDENTITY(1,1) NOT NULL,
	[Use_Chip] [nvarchar](20) NOT NULL,
	[LoadDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Type_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DimUser]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DimUser](
	[id] [int] NOT NULL,
	[current_age] [smallint] NOT NULL,
	[retirement_age] [smallint] NOT NULL,
	[birth_year] [smallint] NOT NULL,
	[birth_month] [tinyint] NOT NULL,
	[gender] [nvarchar](10) NOT NULL,
	[address] [nvarchar](150) NOT NULL,
	[per_capita_income] [decimal](19, 4) NOT NULL,
	[yearly_income] [decimal](19, 4) NOT NULL,
	[total_debt] [decimal](19, 4) NOT NULL,
	[credit_score] [smallint] NOT NULL,
	[num_credit_cards] [tinyint] NOT NULL,
	[LoadDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[FactTransaction]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FactTransaction](
	[Transaction_ID] [bigint] IDENTITY(1,1) NOT NULL,
	[Date_ID] [int] NOT NULL,
	[User_ID] [int] NOT NULL,
	[Card_ID] [int] NOT NULL,
	[MCC_ID] [int] NOT NULL,
	[Type_ID] [int] NOT NULL,
	[Amount] [decimal](19, 2) NOT NULL,
	[Error_id] [int] NOT NULL,
	[Source_System_ID] [tinyint] NOT NULL,
	[LoadDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Transaction_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Staging_Transactions]    Script Date: 14/01/2026 17:13:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Staging_Transactions](
	[Staging_ID] [bigint] IDENTITY(1,1) NOT NULL,
	[id] [nvarchar](255) NULL,
	[client_id] [nvarchar](255) NULL,
	[card_id] [nvarchar](255) NULL,
	[mcc] [nvarchar](255) NULL,
	[date] [nvarchar](255) NULL,
	[amount] [nvarchar](255) NULL,
	[use_chip] [nvarchar](4000) NULL,
	[errors] [nvarchar](4000) NULL,
	[LoadDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Staging_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[DimCard] ([Card_ID], [User_ID], [Card_Brand], [Card_Type], [Card_Number], [CVV], [Credit_Limit], [Num_Cards_Issued], [Year_Pin_Last_Changed], [Expires], [Acct_Open_Date], [Has_Chip], [Card_On_Dark_Web], [LoadDate]) VALUES (-1, -1, N'Unknown', N'Unknown', -1, -1, -1, -1, -1, CAST(N'1900-01-01' AS Date), CAST(N'1900-01-01' AS Date), 0, N'Unknown', CAST(N'2025-12-20T11:54:08.2633333' AS DateTime2))
GO
INSERT [dbo].[DimDate] ([Date_ID], [Date], [Year], [Month], [Month Name], [Month Year], [Quarter], [Day], [Day of Week], [Day Name], [Week Number], [IsWeekend], [LoadDate]) VALUES (-1, CAST(N'1900-01-01' AS Date), 0, 0, N'Unknown', N'Unknown', N'Unknown', 0, 0, N'Unknown', 0, 0, CAST(N'2025-12-20T10:58:35.2933333' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[DimError] ON 
GO
INSERT [dbo].[DimError] ([error_ID], [error_text], [LoadDate]) VALUES (-1, N'No Errors', CAST(N'2025-12-20T12:01:01.2900000' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[DimError] OFF
GO
SET IDENTITY_INSERT [dbo].[DimMCC] ON 
GO
INSERT [dbo].[DimMCC] ([MCC_ID], [MCC_Code], [Description], [LoadDate]) VALUES (-1, -1, N'Unknown', CAST(N'2025-12-14T12:58:33.9566667' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[DimMCC] OFF
GO
SET IDENTITY_INSERT [dbo].[DimUseChip] ON 
GO
INSERT [dbo].[DimUseChip] ([Type_ID], [Use_Chip], [LoadDate]) VALUES (-1, N'Unknown', CAST(N'2025-12-14T13:00:08.0866667' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[DimUseChip] OFF
GO
INSERT [dbo].[DimUser] ([id], [current_age], [retirement_age], [birth_year], [birth_month], [gender], [address], [per_capita_income], [yearly_income], [total_debt], [credit_score], [num_credit_cards], [LoadDate]) VALUES (-1, 0, 0, 0, 0, N'Unknown', N'Unknown', CAST(0.0000 AS Decimal(19, 4)), CAST(0.0000 AS Decimal(19, 4)), CAST(0.0000 AS Decimal(19, 4)), 0, 0, CAST(N'2025-12-14T13:03:52.9666667' AS DateTime2))
GO
ALTER TABLE [dbo].[DimMCC] ADD  CONSTRAINT [DF_DimMCC_LoadDate]  DEFAULT (getdate()) FOR [LoadDate]
GO
ALTER TABLE [dbo].[DimUseChip] ADD  CONSTRAINT [DF_DimUseChip_FechaCarga]  DEFAULT (getdate()) FOR [LoadDate]
GO
ALTER TABLE [dbo].[DimUser] ADD  CONSTRAINT [DF_DimUser_LoadDate]  DEFAULT (getdate()) FOR [LoadDate]
GO
ALTER TABLE [dbo].[Staging_Transactions] ADD  CONSTRAINT [DF_Staging_Transactions_LoadDate]  DEFAULT (getdate()) FOR [LoadDate]
GO
ALTER TABLE [dbo].[FactTransaction]  WITH CHECK ADD  CONSTRAINT [FK_FactTransaction_DimCard] FOREIGN KEY([Card_ID])
REFERENCES [dbo].[DimCard] ([Card_ID])
GO
ALTER TABLE [dbo].[FactTransaction] CHECK CONSTRAINT [FK_FactTransaction_DimCard]
GO
ALTER TABLE [dbo].[FactTransaction]  WITH CHECK ADD  CONSTRAINT [FK_FactTransaction_DimDate] FOREIGN KEY([Date_ID])
REFERENCES [dbo].[DimDate] ([Date_ID])
GO
ALTER TABLE [dbo].[FactTransaction] CHECK CONSTRAINT [FK_FactTransaction_DimDate]
GO
ALTER TABLE [dbo].[FactTransaction]  WITH CHECK ADD  CONSTRAINT [FK_FactTransaction_DimError] FOREIGN KEY([Error_id])
REFERENCES [dbo].[DimError] ([error_ID])
GO
ALTER TABLE [dbo].[FactTransaction] CHECK CONSTRAINT [FK_FactTransaction_DimError]
GO
ALTER TABLE [dbo].[FactTransaction]  WITH CHECK ADD  CONSTRAINT [FK_FactTransaction_DimMCC] FOREIGN KEY([MCC_ID])
REFERENCES [dbo].[DimMCC] ([MCC_ID])
GO
ALTER TABLE [dbo].[FactTransaction] CHECK CONSTRAINT [FK_FactTransaction_DimMCC]
GO
ALTER TABLE [dbo].[FactTransaction]  WITH CHECK ADD  CONSTRAINT [FK_FactTransaction_DimUseChip] FOREIGN KEY([Type_ID])
REFERENCES [dbo].[DimUseChip] ([Type_ID])
GO
ALTER TABLE [dbo].[FactTransaction] CHECK CONSTRAINT [FK_FactTransaction_DimUseChip]
GO
ALTER TABLE [dbo].[FactTransaction]  WITH CHECK ADD  CONSTRAINT [FK_FactTransaction_DimUser] FOREIGN KEY([User_ID])
REFERENCES [dbo].[DimUser] ([id])
GO
ALTER TABLE [dbo].[FactTransaction] CHECK CONSTRAINT [FK_FactTransaction_DimUser]
GO



