SELECT 
    de.PersonContactId,  
    de.PersonContactId AS SubscriberKey,  
    de.EmailAddress,
    mc.FirstName
FROM 
    _Open o
JOIN 
    [2024 Year in Review List] de
    ON o.SubscriberKey = de.PersonContactId
LEFT JOIN 
    [Master_Client_DE] mc
    ON de.PersonContactId = mc.PersonContactId
WHERE 
    o.JobID = 857578