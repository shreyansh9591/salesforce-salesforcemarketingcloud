SELECT 
    c.Email as ContactEmail,
    MAX(fs.Account_Fund_Date__c) as MAX_Account_Fund_Date__c,
    MAX(fs.FinServ__ApplicationDate__c) as MAX_FinServ__ApplicationDate__c,
    MAX(fs.FinServ__OpenDate__c) as MAX_FinServ__OpenDate__c,
    MAX(fs.FinServ__LastTransactionDate__c) AS MAX_FinServ__LastTransactionDate__c,
    MIN(fs.First_Trade_Date__c) AS MIN_First_Trade_Date__c,
    MIN(fs.Linking_RepID_Type__c) AS MIN_Linking_RepID_Type__c,
    MAX(fs.CreatedDate) AS CreatedDate,
    MAX(outerap.Created_On__c) AS Application_Createdon
    
FROM
    ENT.[Contact_Salesforce_7] c
    JOIN ENT.[Account_Salesforce_7] a ON c.[AccountId] = a.[id]
    LEFT JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_3] fs ON a.[id] = fs.[FinServ__PrimaryOwner__c]
    LEFT JOIN ENT.[Application__c_Salesforce_2] outerap ON outerap.[Account__c] = a.[id]
WHERE ISNULL(c.Email, '') <> '' and (fs.CreatedDate!='' OR outerap.Created_On__c!='')
GROUP BY c.Email