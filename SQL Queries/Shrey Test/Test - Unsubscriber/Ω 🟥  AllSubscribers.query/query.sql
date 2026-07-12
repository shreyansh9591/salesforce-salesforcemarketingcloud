select SubscriberKey, EmailAddress, Status ,DateUnsubscribed , B.ID as AccountId

from ent._Subscribers A

Left Join Ent.[Account_Salesforce_4] B
ON A.SubscriberKey = B.PersoncontactId
