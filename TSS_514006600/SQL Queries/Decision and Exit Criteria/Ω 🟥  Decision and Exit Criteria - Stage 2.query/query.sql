SELECT
    C.Email as ContactEmail
     , c.AccountID as ContactAccountID
     , fs.Asset_Class__c
     , D.ContactID
     , A.id as AccountID
FROM [Decision and Exit Criteria - Master] D
JOIN ENT.[Contact_Salesforce_4] c 
    ON D.ContactID = C.id
JOIN ENT.[Account_Salesforce_4] a 
    ON c.[AccountId] = a.[id]
JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs 
    ON a.[id] = fs.[FinServ__PrimaryOwner__c]

