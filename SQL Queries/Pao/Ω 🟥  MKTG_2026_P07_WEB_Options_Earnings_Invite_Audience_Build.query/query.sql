SELECT PersonContactId, EmailAddress, FirstName, Audience
FROM (
    SELECT
        PersonContactId, EmailAddress, FirstName, Audience,
        ROW_NUMBER() OVER (PARTITION BY EmailAddress ORDER BY 
            CASE WHEN Audience = 'Options' THEN 1 
                 WHEN Audience = 'Equities' THEN 2 
                 ELSE 3 END) AS RowNum
    FROM (
        SELECT PersonContactId, EmailAddress, FirstName, Audience
        FROM (
            SELECT
                PersonContactId,
                PersonEmail AS EmailAddress,
                FirstName,
                'Options' AS Audience,
                ROW_NUMBER() OVER (PARTITION BY PersonEmail ORDER BY PersonContactId) AS RowNum
            FROM [Active Options-Enabled Clients]
        ) Options
        WHERE RowNum = 1

        UNION ALL

        SELECT PersonContactId, EmailAddress, FirstName, Audience
        FROM (
            SELECT
                PersonContactId,
                PersonEmail AS EmailAddress,
                FirstName,
                'Equities' AS Audience,
                ROW_NUMBER() OVER (PARTITION BY PersonEmail ORDER BY PersonContactId) AS RowNum
            FROM [Active Equities Traders 90 days]
            WHERE PersonEmail NOT IN (
                SELECT PersonEmail FROM [Active Options-Enabled Clients]
            )
        ) Equities
        WHERE RowNum = 1

        UNION ALL

        SELECT
            SubscriberKey AS PersonContactId,
            EmailAddress,
            FirstName,
            'Seeds' AS Audience
        FROM [Lifecycle Team Seed List]
    ) Combined
) Final
WHERE RowNum = 1