SELECT  c.id as ContactID, 
        c.Email as ContactEmail,
        outerap.Submitted_On__c,
        outerap.CreatedDate,
        outerap.Annual_Income__c,
        outerap.Country_Of_Residence__c,
        outerap.Liquid_Net_Worth__c,
        outerap.Lead_Source__c,
        outerap.Net_Worth__c,
        outerap.Promo_Code__c,
        outerap.OtherSource__c,
        outerap.Years_Trading_Futures__c,
        outerap.Years_Trading_Options__c,
        outerap.Years_Trading_Stocks__c,
        outerap.Asset_Class__c
FROM  ENT.[Contact_Salesforce_4] c
    JOIN ENT.[Account_Salesforce_4] a ON c.[AccountId] = a.[id]
    JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs ON a.[id] = fs.[FinServ__PrimaryOwner__c]
    JOIN ENT.[Application__c_Salesforce] outerap ON outerap.[Account__c] = a.[id]
    JOIN  (SELECT ic.Email, MAX(ap.Submitted_On__c) as submitteddate
        FROM    ENT.[Contact_Salesforce_4] ic
                JOIN ENT.[Account_Salesforce_4] ia ON ic.[AccountId] = ia.[id]
                JOIN ENT.[Application__c_Salesforce] ap ON ap.[Account__c] = ia.[id]
        group by ic.Email)  i 
            ON i.Email = c.[Email] AND i.submitteddate = outerap.Submitted_On__c
WHERE ISNULL(c.email, '') <> ''
