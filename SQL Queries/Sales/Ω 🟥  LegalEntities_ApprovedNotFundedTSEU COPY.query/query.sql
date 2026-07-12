SELECT  c.ID as [PersonContactId],
        c.[FirstName],
        c.[LastName],
        c.Email as [PersonEmail],
        
        a.[BillingCity],
        a.[BillingCountry],
        a.[BillingPostalCode],
        a.[BillingState],
        a.[BillingStreet],
        a.[Business_Line_TS_Securities__c],
        
       
        a.[Name],
        a.[Business_Line_TS_International__pc],
        a.[Business_Line_TS_Securities__pc],
        a.[Customer_ID__pc],
        a.[Domestic_or_International__pc],
        a.[No_More_Business__pc],
        a.[Region__pc],
        a.[Relationship_Manager__c],
        a.[Securities_and_International_Opt_Out__pc],
        
        fs.[FinServ__OpenDate__c] ,
        fs.[Account_Closed_Date__c],
        fs.[Account_Fund_Date__c],
        fs.[Account_Type__c],
        fs.[Application_Approval_Date__c],
        fs.[Asset_Class__c],
        fs.[Business_Line_TS_Europe__c],
        fs.[Division__c],
        fs.[Brokerage_Account__c],
        fs.[Crypto_Account_Enabled__c],
        fs.[Linking_Rep_ID__c],
        fs.[Name] AS FinServ__Name,
        fs.[Id] AS Account_ID,
        fs.[Option_Trades__c],
        fs.[Options_Enabled__c],
        fs.[Options_Level__c],
        fs.[Run_Rate_Status__c],
        fs.[RunRate_Status_Date__c],
        fs.[Sales_Rep__c],
        fs.Fully_Paid_Lending__c,
        
        
        r.[Is_MiFID__C],
        r.[AllowCrypto__C],
        r.[CountryRestrictions__c],
        r.[RegionRestriction__c]
        
FROM ENT.[Account_Salesforce_4] a
    JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs ON a.[ID] = fs.[FinServ__PrimaryOwner__c]
    LEFT JOIN ENT.[Region__c_Salesforce_1] r ON ( r.[ID] = a.[Region_Id__pc])
    JOIN ENT.[Contact_Salesforce_4] c ON a.[FinServ__PrimaryContact__c] = c.ID
WHERE [Securities_and_International_Opt_Out__pc] = 'False'
AND a.[PersonHasOptedOutOfEmail] = 'False'
AND a.[No_More_Business__pc] = 'False'
AND r.[CountryRestrictions__c] IS NULL
AND a.[IsPersonAccount] = 'False'
AND a.[PersonContactId] IS  NULL
and DATEDIFF( d,fs.[FinServ__OpenDate__c] ,getdate()) <= 2
and fs.[Account_Fund_Date__c] IS NULL

