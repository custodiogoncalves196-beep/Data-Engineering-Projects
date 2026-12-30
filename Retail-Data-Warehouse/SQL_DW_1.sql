CREATE TABLE Dim_Data (
    Date_Id INTEGER PRIMARY KEY,
    FullDate DATE NOT NULL UNIQUE,
    Day INTEGER NOT NULL,
    Week INTEGER NOT NULL,
    Month INTEGER NOT NULL,
    Quarter INTEGER NOT NULL,
    Year INTEGER NOT NULL,
    ISOWeekYear INTEGER NOT NULL
);


CREATE TABLE Dim_franquia(
	Franch_id VARCHAR PRIMARY KEY,
	FranchRegion VARCHAR(100) NOT NULL,
	FranchRegionPostalCode INTEGER (20) NOT NULL,
	FranchModelType VARCHAR(100) NOT NULL
);

CREATE TABLE Fact_Receita (
    Revenue_Id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Franch_Id VARCHAR(10) NOT NULL,
    Client_Id INTEGER NOT NULL,
    Date_Id INTEGER NOT NULL,
    Item_Id INTEGER NOT NULL,
    Qty INTEGER NOT NULL,
    Revenue NUMERIC(12,2) NOT NULL,

	FOREIGN KEY (Franch_Id)
        REFERENCES Dim_Franquia(Franch_Id),

    FOREIGN KEY (Client_Id)
        REFERENCES Dim_Cliente(Client_Id),

    FOREIGN KEY (Date_Id)
        REFERENCES Dim_Data(Date_Id),

    FOREIGN KEY (Item_Id)
        REFERENCES Dim_Item(Item_Id)
);

CREATE TABLE Dim_Cliente (
    Client_Id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    SourceClient_Id VARCHAR(20) NOT NULL,
    CustomerName VARCHAR(150) NOT NULL,
    CustomerType VARCHAR(30) NOT NULL,
    MmbrZip VARCHAR(20),
    MmbrEmail VARCHAR(150),
    MmbrDate DATE,
    MemTypeId VARCHAR(10),
    MemTypeName VARCHAR(50),
    CorporateLocation VARCHAR(100),
    SourceSystem VARCHAR(50) NOT NULL,

    UNIQUE (SourceSystem, SourceClient_Id)
);

CREATE TABLE Dim_Item (
    Item_Id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    SourceItem_Id VARCHAR(20) NOT NULL,
    ItemName VARCHAR(150) NOT NULL,
    ItemType VARCHAR(30) NOT NULL,
    MerchType VARCHAR(50),
    EventTypeCode VARCHAR(20),
    SourceSystem VARCHAR(50) NOT NULL,

    UNIQUE (SourceSystem, SourceItem_Id)
);