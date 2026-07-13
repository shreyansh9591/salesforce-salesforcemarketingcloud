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
Join Ent.[Account_Salesforce_4] B
ON  A.SubscriberKey = B.PersonContactId
where A.ClientID = '514006600' /*TSS BU */
And (B.Division__c = 'TSEU' OR B.Division__c = 'TSS/TSEU')
