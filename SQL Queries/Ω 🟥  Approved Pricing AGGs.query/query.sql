SELECT a.[FinServ__PrimaryOwner__c] as accountid,
Commission_Profiles__c = STUFF(
  (
    SELECT DISTINCT ',' + b.Commission_Profile__c
    FROM ENT.[FinServ__FinancialAccount__c_Salesforce_1] b
    WHERE a.[FinServ__PrimaryOwner__c] = b.[FinServ__PrimaryOwner__c]
    AND (FinServ__Status__c = 'Approved' 
    OR FinServ__Status__c like 'Entered%'
    OR FinServ__Status__c = 'Completed')
    FOR XML PATH('')
  ), 1, 1, '')
FROM ENT.[FinServ__FinancialAccount__c_Salesforce_1] a
WHERE FinServ__Status__c = 'Approved' 
    OR FinServ__Status__c like 'Entered%'
    OR FinServ__Status__c = 'Completed'
GROUP BY [FinServ__PrimaryOwner__c] 