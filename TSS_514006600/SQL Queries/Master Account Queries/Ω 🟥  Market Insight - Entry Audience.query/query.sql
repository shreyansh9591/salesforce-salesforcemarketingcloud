SELECT Distinct PersonContactId,
PersonEmail,
PC_MarketInsights,
FirstName,
TS_Customer_Segment__pc,
PersonMailingCountry,
Run_Rate_Status__c


FROM 
[Master_Client_DE] 
WHERE
TS_Customer_Segment__pc = 'Brokerage'
AND
TS_Customer_Type__pc = 'Retail'
AND
(Run_Rate_Status__c = 'Active' OR Run_Rate_Status__c = 'MaxDelete')
AND
PersonMailingCountry = 'US'
AND
(PersonEmail NOT LIKE '%@tradestation.com%' OR PersonEmail NOT LIKE '%@youcantrade.com%')
AND
PC_MarketInsights = 'True'

