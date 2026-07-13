Select Subscriberkey as Subscriberkey ,
UnsubDateUTC as UnsubDateUTC,
BusinessUnitID as BusinessUnitID,
UnsubReason as UnsubReason,
SubscriberStatus as SubscriberStatus,
B.id as AccountID
from [AllUnSubscribers] A

JOIN ent.Account_Salesforce_4 B

ON A.Subscriberkey = B.PersonContactId