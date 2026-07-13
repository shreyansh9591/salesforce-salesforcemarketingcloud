SELECT
    c.id as ContactID,
    MAX(c.Email) as ContactEmail,
    MAX(fs.Account_Fund_Date__c) as MAX_Account_Fund_Date__c,
    MAX(fs.FinServ__ApplicationDate__c) as MAX_FinServ__ApplicationDate__c,
    MAX(fs.FinServ__OpenDate__c) as MAX_FinServ__OpenDate__c,
    MAX(fs.FinServ__LastTransactionDate__c) AS MAX_FinServ__LastTransactionDate__c,
    MIN(fs.First_Trade_Date__c) AS MIN_First_Trade_Date__c,
    MIN(fs.Linking_RepID_Type__c) AS MIN_Linking_RepID_Type__c,
    MAX(fs.CreatedDate) AS CreatedDate
FROM
    ENT.[Contact_Salesforce_7] c
    JOIN ENT.[Account_Salesforce_7] a ON c.[AccountId] = a.[id]
    JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_3] fs ON a.[id] = fs.[FinServ__PrimaryOwner__c]
WHERE fs.Asset_Class__c = 'Futures'
AND Platform__c= 'Futures Plus (TT)'
GROUP BY c.id, fs.Asset_Class__c