SELECT Top 100 percent

ContactID, Email, HasOptedOutOfEmail, FirstName, IsPersonAccount, LastName, CreatedDate, Securities_and_International_Opt_Out__c, YCT_Opt_Out__c, DoNotCall

FROM Master_IP_Warming a

WHERE 

HasOptedOutOfEmail = 'False'

AND

Email IS NOT NULL

AND NOT EXISTS (
SELECT *
    FROM Day_1 b
    WHERE b.ContactID = a.ContactID)

AND NOT EXISTS (
SELECT *
    FROM Day_2 c
    WHERE c.ContactID = a.ContactID)
    
AND NOT EXISTS (
SELECT *
    FROM Day_3 d
    WHERE d.ContactID = a.ContactID)
    
ORDER BY "CreatedDate" DESC

    
