Select 
SubscriberID,
DateUndeliverable,
DateJoined,
DateUnsubscribed,
Domain,
EmailAddress,
BounceCount,
SubscriberKey,
SubscriberType,
Status,
Locale,
B.Id as AccountId,
B.DynamicsID__C as DynamicsID__C
from
ent._Subscribers A
Left Join Ent.[Account_Salesforce_4] B
ON A.SubscriberKey = B.PersoncontactId
where Status = 'Unsubscribed'
