SELECT
PersonContactId AS subscriber_key

FROM [Master_Client_DE_TSEU]

UNION 

SELECT
PersonContactId AS subscriber_key

FROM [Master_Prospect_DE_TSEU]

UNION 

SELECT
ID AS subscriber_key

FROM [Master_Lead_DE_TSEU]
