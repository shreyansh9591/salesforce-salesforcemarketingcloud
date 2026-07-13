SELECT
rtrim(left(coalesce(CAST(PersonContactId as char(255)),'<null>'), 255)) as PersonContactId, rtrim(left(coalesce(CAST(PersonEmail as char(255)),'<null>'), 255)) as PersonEmail, rtrim(left(coalesce(CAST(PC_MarketInsights as char(255)),'<null>'), 255)) as PC_MarketInsights, rtrim(left(coalesce(CAST(FirstName as char(255)),'<null>'), 255)) as FirstName from [Master_Prospect_DE] p
LEFT JOIN [Soft Bounce Investigation] b
ON p.PersonContactId=b.SubscriberKey

WHERE
PC_MarketInsights = 1
AND 
TS_Customer_Segment__pc = 'Prospect'
AND
TS_Customer_Type__pc = 'Retail'
AND
IsPersonAccount ='True'
AND
PersonMailingCountry = 'US'
AND 
Contact_Created_on__pc >= DATEADD(day,-365, GETDATE())
AND b.SubscriberKey is NULL 



UNION 

SELECT
PersonContactId,
Email as PersonEmail,
PC_MarketInsights,
FirstName from [Master_Lead_DE] l
LEFT JOIN [Soft Bounce Investigation] b
ON l.PersonContactId=b.SubscriberKey

WHERE
PC_MarketInsights = 1
AND 
Country = 'United States'
AND 
Status ='New'
AND 
CreatedDate >= DATEADD(day,-365, GETDATE())
AND b.SubscriberKey is NULL 

UNION 

SELECT
PersonContactId,
PersonEmail,
PC_MarketInsights,
FirstName from [Master_Client_DE] c
LEFT JOIN [Soft Bounce Investigation] b
ON c.PersonContactId=b.SubscriberKey

WHERE
PC_MarketInsights = 1
AND
TS_Customer_Type__pc = 'Retail'
AND
(Run_Rate_Status__c = 'Active' OR Run_Rate_Status__c = 'MaxDelete')
AND
PersonMailingCountry = 'US'
AND b.SubscriberKey is NULL 