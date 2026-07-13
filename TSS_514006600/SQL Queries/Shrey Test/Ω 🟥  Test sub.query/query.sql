/*select SubscriberKey, EmailAddress, Status ,DateUnsubscribed , B.ID as AccountId

from ent._Subscribers A

Right Join Ent.[Account_Salesforce_4] B
ON A.SubscriberKey = B.PersoncontactId

where A.SubscriberKey is null */

select A.PersoncontactId as AccountId,
A.PersonHasOptedOutOfEmail as PersonHasOptedOutOfEmail,
A.PersonEmail as EmailAddress

from Ent.[Account_Salesforce_4] A

Left Join ent._Subscribers B
ON A.PersoncontactId = B.SubscriberKey

where B.SubscriberKey is null and A.PersoncontactId <> ''