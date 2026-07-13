SELECT Top 100 percent

_ContactKey as ContactID, Email, HasOptedOutOfEmail, FirstName, IsPersonAccount, LastName, CreatedDate, Securities_and_International_Opt_Out__c, YCT_Opt_Out__c, DoNotCall

FROM Ent.[Contact_Salesforce_1]

WHERE 

HasOptedOutOfEmail = 'False'

AND

Email IS NOT NULL


ORDER BY "CreatedDate" DESC
