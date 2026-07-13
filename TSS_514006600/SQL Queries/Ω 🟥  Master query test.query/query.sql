SELECT 
mt.[PersonContactId]
FROM MasterAccountData_Final mt
JOIN [Welcome Crypto Test] wt
ON mt.[PersonContactId] = wt.[PersonContactId]