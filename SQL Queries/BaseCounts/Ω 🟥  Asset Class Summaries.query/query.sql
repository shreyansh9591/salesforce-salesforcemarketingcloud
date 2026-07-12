SELECT 
        a.[ID] as Account_ID,
        a.[PersonContactId],
        SUM(IIF(fs.[Asset_Class__c] = 'Equities' AND fs.[Crypto_Account_Enabled__c] = 'False',1,0)) as [Equities_Cnt],
        SUM(IIF(fs.[Asset_Class__c] = 'Equities' AND fs.[Crypto_Account_Enabled__c] = 'True',1,0)) as [Equities_Crypto_Cnt],
        SUM(IIF(fs.[Asset_Class__c] = 'Futures' AND fs.[Platform__c] = 'Tradestation',1,0)) as [Futures_Cnt],
        SUM(IIF(fs.[Asset_Class__c] = 'Futures' AND fs.[Platform__c] = 'Futures Plus (TT)',1,0)) as [Futures_Plus_Cnt]
FROM ENT.[Account_Salesforce_4] a
JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs 
  ON a.[ID] = fs.[FinServ__PrimaryOwner__c]
WHERE  a.[PersonContactId] IS NOT NULL
AND fs.[FinServ__Status__c] = 'Completed'
GROUP BY a.[ID], a.[PersonContactId]
