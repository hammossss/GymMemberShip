USE [GymMembershipDB]
GO

/****** Object:  Table [dbo].[MemberSubscriptions]    Script Date: 2026-01-30 16:11:13 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[MemberSubscriptions](
	[MemberSubscriptionID] [int] IDENTITY(1,1) NOT NULL,
	[MemberID] [uniqueidentifier] NOT NULL,
	[SubscriptionID] [int] NOT NULL,
	[MemberStartDate] [datetime] NOT NULL,
	[MemberEndDate] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
 CONSTRAINT [PK_MemberSubscriptions] PRIMARY KEY CLUSTERED 
(
	[MemberSubscriptionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_MemberSubscriptions] UNIQUE NONCLUSTERED 
(
	[MemberID] ASC,
	[SubscriptionID] ASC,
	[MemberStartDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[MemberSubscriptions] ADD  CONSTRAINT [DF_MemberSubscriptions_MemberStartDate]  DEFAULT (getdate()) FOR [MemberStartDate]
GO

ALTER TABLE [dbo].[MemberSubscriptions] ADD  CONSTRAINT [DF_MemberSubscriptions_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO

ALTER TABLE [dbo].[MemberSubscriptions]  WITH CHECK ADD  CONSTRAINT [FK_MemberSubscriptions_Members] FOREIGN KEY([MemberID])
REFERENCES [dbo].[Members] ([MemberID])
ON DELETE CASCADE
GO

ALTER TABLE [dbo].[MemberSubscriptions] CHECK CONSTRAINT [FK_MemberSubscriptions_Members]
GO

ALTER TABLE [dbo].[MemberSubscriptions]  WITH CHECK ADD  CONSTRAINT [FK_MemberSubscriptions_Subscriptions] FOREIGN KEY([SubscriptionID])
REFERENCES [dbo].[Subscriptions] ([SubscriptionID])
GO

ALTER TABLE [dbo].[MemberSubscriptions] CHECK CONSTRAINT [FK_MemberSubscriptions_Subscriptions]
GO

ALTER TABLE [dbo].[MemberSubscriptions]  WITH CHECK ADD  CONSTRAINT [CK_MemberSubscriptions_Dates] CHECK  (([MemberEndDate] IS NULL OR [MemberEndDate]>=[MemberStartDate]))
GO

ALTER TABLE [dbo].[MemberSubscriptions] CHECK CONSTRAINT [CK_MemberSubscriptions_Dates]
GO


