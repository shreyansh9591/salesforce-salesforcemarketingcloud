SELECT 
    s.PersonEmail AS EmailAddress
FROM MKTG_DE_2026_P06_WEB_Summer_Promo_Reminder AS s
WHERE s.PersonEmail IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM [IRA prospects in FinServ__FinancialAccount__c_Salesforce_1] AS i
        WHERE LOWER(i.Owner_Email__c) = LOWER(s.PersonEmail)
    )
