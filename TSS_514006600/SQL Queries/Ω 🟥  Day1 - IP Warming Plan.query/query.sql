SELECT Top 25 percent

ContactID, Email, HasOptedOutOfEmail, FirstName, IsPersonAccount, LastName, CreatedDate, Securities_and_International_Opt_Out__c, YCT_Opt_Out__c, DoNotCall

FROM Master_IP_Warming

WHERE 

HasOptedOutOfEmail = 'False'

AND

Email IS NOT NULL

ORDER BY "CreatedDate" DESC


