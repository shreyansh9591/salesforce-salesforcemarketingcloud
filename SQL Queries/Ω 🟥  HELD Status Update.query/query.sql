SELECT SubscriberKey, EmailAddress, Status
,CASE
    WHEN Status = 'HELD'
    THEN 'Active'
    END as 'Active'
FROM HELD_Status