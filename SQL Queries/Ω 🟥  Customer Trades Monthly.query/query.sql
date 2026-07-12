SELECT 
b.[FinServ__PrimaryOwner__c] as AccountId,
max(a.month) as month,
max(a.contact_id) as contact_id,
max(d.PersonContactId) as PersoncontactId,
max(d.FinServ__PrimaryContact__c ) as primarycontact,
max(d.PersonEmail) as Email,
SUM(isnull(a.total_trades,0)) as total_trades_previous_month,
SUM(isnull(c.total_trades,0)) as total_trades_preprevious_month,
Case 
when SUM(isnull(c.total_trades,0)) = 0 and SUM(isnull(a.total_trades,0)) = 0  
  then '0'
when SUM(isnull(c.total_trades,0)) = 0 and SUM(isnull(a.total_trades,0)) <> 0
  then '100'
when SUM(isnull(c.total_trades,0)) <> 0 and SUM(isnull(a.total_trades,0)) = 0
  then '-100'
when SUM(isnull(c.total_trades,0)) > 0 and SUM(isnull(a.total_trades,0)) > 0
  then (CAST((SUM(isnull(a.total_trades,0)) - SUM(isnull(c.total_trades,0)) ) as decimal(10,0)) / SUM(isnull(c.total_trades,0)) ) *100 

END as total_trades_percentage_change

FROM PreviousMonthRevenueTradeDataForFinancialAccount a
    LEFT JOIN  ENT.[FinServ__FinancialAccount__c_Salesforce_1] b ON a.account_number = b.[Name]
    LEFT JOIN [PreviousOfPreviousMonthRevenueTradeDataForFinancialAccount] c on a.contact_id = c.contact_id
    LEFT JOIN ENT.[Account_Salesforce_4] d on a.contact_id = d.DynamicsId__c
    
GROUP BY [FinServ__PrimaryOwner__c]