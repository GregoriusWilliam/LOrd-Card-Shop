CREATE TABLE [dbo].[TransactionHeader] (
    [TransactionID]   INT NOT NULL,
    [TransactionDate] DATE          NULL,
    [CustomerID]      INT           NULL,
    [Status]          VARCHAR (100) NULL,
    [ID]			  INT IDENTITY(1,1) NOT NULL, 
    PRIMARY KEY CLUSTERED ([ID] ASC),
    CONSTRAINT [FK_TransactionHeader_ToUsers] FOREIGN KEY ([CustomerID]) REFERENCES [dbo].[Users] ([UserID])
);

