SELECT 
    PersonEmail AS EmailAddress,
    PersonContactId,
    FirstName,
    LastName,
    'Main' AS Audience
FROM [Technical Trading Across Stocks and Futures Webinar invite clients]

UNION ALL

SELECT 
    EmailAddress,
    SubscriberKey AS PersonContactId,
    FirstName,
    LastName,
    'Seed' AS Audience
FROM [Lifecycle Team Seed List]

UNION ALL

SELECT 
    EmailAddress,
    SubscriberKey AS PersonContactId,
    FirstName,
    LastName,
    'Seed' AS Audience
FROM [Education Team Seed List]