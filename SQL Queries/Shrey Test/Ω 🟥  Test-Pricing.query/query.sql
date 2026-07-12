SELECT 
    A.AccountId,
    A.trad_BrokerageAccountId,
    F.DynamicsId__c,
    F.Name as FinServ__FinancialAccountNumber__c
    
FROM [Test-Pricing] A


Left Join ENT.[FinServ__FinancialAccount__c_Salesforce_1] F
ON F.DynamicsId__c = A.trad_BrokerageAccountId