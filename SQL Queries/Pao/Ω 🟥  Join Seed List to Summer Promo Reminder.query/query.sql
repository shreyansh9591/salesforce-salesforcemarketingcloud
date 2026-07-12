SELECT
    EmailAddress,
    PersonContactID,
    FirstName,
    LastName
FROM [Summer Promo Reminder Email List]
WHERE EmailAddress NOT LIKE '%@tradestation.com'

UNION

SELECT
    EmailAddress,
    SubscriberKey AS PersonContactID,
    FirstName,
    LastName
FROM [Lifecycle Team Seed List]