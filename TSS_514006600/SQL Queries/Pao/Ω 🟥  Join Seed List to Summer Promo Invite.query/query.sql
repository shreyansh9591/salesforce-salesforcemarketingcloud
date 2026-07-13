SELECT 
    EmailAddress,
    PersonContactID,
    FirstName,
    LastName,
    'Main' AS Audience
FROM [20260706_Summer_Promo_Campaign]

UNION ALL

SELECT 
    EmailAddress,
    SubscriberKey AS PersonContactID,
    FirstName,
    LastName,
    'Seed' AS Audience
FROM [Lifecycle Team Seed List]