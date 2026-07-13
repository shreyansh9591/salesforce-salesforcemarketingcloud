SELECT
    MAX(Account_Fund_Date__c) as Account_Fund_Date__c 
    , C.ID as ContactID
    , MAX(fs.FinServ__ApplicationDate__c) as FinServ__ApplicationDate__c
    , MAX(fs.FinServ__OpenDate__c) as FinServ__OpenDate__c
    , MAX(fs.FinServ__LastTransactionDate__c) as FinServ__LastTransactionDate__c
    , MIN(fs.First_Trade_Date__c) as First_Trade_Date__c
    , MIN(fs.Linking_RepID_Type__c) as Linking_RepID_Type__c
    , MAX(ap.CreatedDate) as CreatedDate
FROM ENT.[Contact_Salesforce_4] c
JOIN ENT.[Account_Salesforce_4] a 
    ON c.[AccountId] = a.[id]
JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs 
    ON a.[id] = fs.[FinServ__PrimaryOwner__c]
LEFT JOIN ENT.[Application__c_Salesforce] ap 
    ON ap.[Account__c] = a.[id]
GROUP BY C.ID