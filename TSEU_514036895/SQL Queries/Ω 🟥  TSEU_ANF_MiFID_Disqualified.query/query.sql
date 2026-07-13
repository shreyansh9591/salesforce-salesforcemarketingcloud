SELECT 
    e.[FinServ__FinancialAccount__c:FinServ__PrimaryOwner__r:PersonContactId] AS SubscriberKey,
    e.[FinServ__FinancialAccount__c:Application__r:Customer_email__c] AS EmailAddress
FROM [Sales Approved Not Funded V1 - 2026-04-10T133709434] e
WHERE e.[FinServ__FinancialAccount__c:FinServ__OpenDate__c] >= '2026-05-13'
  AND e.[FinServ__FinancialAccount__c:FinServ__OpenDate__c] <= '2026-06-02'
  AND e.[FinServ__FinancialAccount__c:FinServ__PrimaryOwner__r:PersonContactId] NOT IN (
      SELECT s.SubscriberKey
      FROM _Sent s
      WHERE s.JobID IN (
          SELECT JobID FROM _Job
          WHERE EmailName = 'TSEU AOP - Approved Not Funded - Email 1 - What to Expect'
            AND DeliveredTime >= '2026-05-13'
      )
  )
