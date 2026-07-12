Select p.DynamicId__c, a.ID as AccountID , a.PersonContactId as PersonContactId
From   [PersoncontactIDShrey] P
LEFT Join ENT.[Account_Salesforce_4] a on a.[DynamicsId__c] = P.DynamicId__c
