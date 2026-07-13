SELECT
    c.id as ContactID,
    c.Email as ContactEmail,
    c.AccountId as ContactAccountID,
    a.id as AccountID,
    fs.Crypto_Account_Enabled__c as Crypto_Account_Enabled__c,
    fs.Account_Fund_Date__c as Account_Fund_Date__c,
    fs.FinServ__Household__c as FinServ__Household__c,
    fs.FinServ__ApplicationDate__c,
    fs.FinServ__OpenDate__c,
    fs.FinServ__Status__c,
    fs.FinServ__LastTransactionDate__c,
    fs.FinServ__CurrentPostedBalance__c,
    fs.Account_Type__c as FinServ__Account_Type__c,
    fs.Asset_Class__c as FinServ__Asset_Class__c,
    fs.Bill_Plan__c,
    fs.Commission_Profile__c,
    fs.Linking_RepID_Type__c,
    fs.Rebate_Commissions__c,
    fs.Total_Quantity__c,
    fs.Total_Trades__c,
    fs.As_of_Date__c,
    r.Country__c,
    r.Is_MiFID__c,
    r.CountryRestrictions__c,
    r.AllowCrypto__c,
    ap.CreatedDate,
    ap.Account_Type__c,
    ap.Annual_Income__c,
    ap.Asset_Class__c,
    ap.Country_Of_Residence__c,
    ap.Liquid_Net_Worth__c,
    ap.Lead_Source__c,
    ap.Net_Worth__c,
    ap.Promo_Code__c,
    ap.OtherSource__c,
    ap.Sales_Representative__c,
    ap.Submitted_On__c,
    ap.Years_Trading_Futures__c,
    ap.Years_Trading_Options__c,
    ap.Years_Trading_Stocks__c,
    fs.id,
    fs.Name as Account_Number,
    fa.first_trade_date as First_Trade_Date__c
FROM 
    
    
    ENT.[FinServ__FinancialAccount__c_Salesforce_3] fs
    JOIN ENT.[Account_Salesforce_7] a ON a.[id] = fs.[FinServ__PrimaryOwner__c]
    JOIN ENT.[Contact_Salesforce_7] c ON c.[AccountId] = a.[id]
    LEFT JOIN ENT.[Application__c_Salesforce_2] ap ON ap.[Account__c] = a.[id]
    LEFT JOIN ENT.[Region__c_Salesforce_3] r ON r.[id] = a.[Region_lookup__c]
    LEFT JOIN ENT.[MarketingCloud_FinancialAccounts_Data] fa ON fa.account_number = fs.Name
    
    
    
    