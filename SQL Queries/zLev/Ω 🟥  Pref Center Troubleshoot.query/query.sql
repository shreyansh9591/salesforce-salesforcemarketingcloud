SELECT TOP 10000000
PersonContactId,
Account_ID,
count(PersonContactId) as total

FROM Master_Client_DE

GROUP BY PersonContactId, Account_ID

ORDER BY count(personcontactid) DESC