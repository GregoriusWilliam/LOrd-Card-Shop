CREATE TABLE [dbo].[TransactionDetail] (
    [TransactionID] INT NOT NULL,
    [CardID]        INT NULL,
    [Quantity]      INT NULL,
    [ID] 			INT IDENTITY (1,1) NOT NULL, 
    PRIMARY KEY CLUSTERED ([ID] ASC),
    CONSTRAINT [FK_TransactionDetail_ToTransactionHeader] FOREIGN KEY ([ID]) REFERENCES [dbo].[TransactionHeader] ([ID]),
    CONSTRAINT [FK_TransactionDetail_ToCard] FOREIGN KEY ([CardID]) REFERENCES [dbo].[Card] ([CardId])
);

