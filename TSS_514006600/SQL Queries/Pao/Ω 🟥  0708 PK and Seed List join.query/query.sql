SELECT 
    PersonEmail AS EmailAddress,
    PersonContactId,
    FirstName,
    LastName,
    'Main' AS Audience
FROM [Actively Trading Clients with Balance]

UNION ALL

SELECT 
    EmailAddress,
    SubscriberKey AS PersonContactId,
    FirstName,
    LastName,
    'Seed' AS Audience
FROM [Lifecycle Team Seed List]