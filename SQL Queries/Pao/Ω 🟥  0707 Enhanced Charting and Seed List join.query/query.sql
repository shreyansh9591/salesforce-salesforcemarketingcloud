SELECT 
    PersonEmail AS EmailAddress,
    PersonContactId,
    FirstName,
    LastName,
    'Main' AS Audience
FROM [0626 Master DE - Mobile charting enhancement]

UNION ALL

SELECT 
    EmailAddress,
    SubscriberKey AS PersonContactId,
    FirstName,
    LastName,
    'Seed' AS Audience
FROM [Lifecycle Team Seed List]