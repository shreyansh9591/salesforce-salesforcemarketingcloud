Select 
A.EventDate, 
A.TriggeredSendExternalKey, 
A.EmailAddress, 
A.EventType, 
A.ClientID, 
A.SendID, 
A.SubscriberID, 
A.SubscriberKey

FROM [Email Sent -Test Shrey] A
Join ENT.[Account_Salesforce_7] B
ON  A.SubscriberKey = B.PersonContactId
where ClientID = '514006600' /*TSS BU */
And B.Division__c = 'TSS'
