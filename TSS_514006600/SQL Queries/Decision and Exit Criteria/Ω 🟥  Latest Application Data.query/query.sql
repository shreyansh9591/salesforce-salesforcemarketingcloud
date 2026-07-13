SELECT  a.personcontactid as ContactID, 
        a.PersonEmail as ContactEmail,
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

    FROM ENT.[Account_Salesforce_4] a 
    
    
    JOIN ENT.[Application__c_Salesforce] outerap ON outerap.[Account__c] = a.[id]
    JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs ON a.[id] = fs.[FinServ__PrimaryOwner__c]
    JOIN  (SELECT ap.Account__c, MAX(ap.Submitted_On__c) as submitteddate
        FROM ENT.[Application__c_Salesforce] ap
        group by ap.Account__c)  i ON i.Account__c = outerap.[Account__c] AND i.submitteddate = outerap.Submitted_On__c
        
    where a.ispersonaccount = 'true'