select FinancialAccount = b.name , FinStatus = FinServ__Status__c, 'attribute:ContactID' = a.personContactid
FROM ENT.[Account_Salesforce_4] a
    INNER JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] b on a.id = b.FinServ__PrimaryOwner__c
    left join CurrentMonthRevenueTradeDataForFinancialAccount c on c.account_number  = b.name
WHERE a.[PersonContactId] IS NOT NULL
and c.account_number is NULL
and FinServ__Status__c = 'Completed'