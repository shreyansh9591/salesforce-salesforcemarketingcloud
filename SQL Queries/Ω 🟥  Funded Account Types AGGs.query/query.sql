SELECT a.[FinServ__PrimaryOwner__c] as accountid,
funded_accounttypes = STUFF(
  (
    SELECT DISTINCT ',' + b.Account_Type__c
    FROM ENT.[FinServ__FinancialAccount__c_Salesforce_1] b
    WHERE a.[FinServ__PrimaryOwner__c] = b.[FinServ__PrimaryOwner__c]
        AND  FinServ__Status__c = 'Completed' 
    FOR XML PATH('')
  ), 1, 1, '')
FROM ENT.[FinServ__FinancialAccount__c_Salesforce_1] a
WHERE FinServ__Status__c = 'Completed' 
GROUP BY [FinServ__PrimaryOwner__c] 