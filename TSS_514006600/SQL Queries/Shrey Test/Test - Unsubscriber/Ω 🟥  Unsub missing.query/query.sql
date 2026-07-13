SELECT 
PersonContactId as SubscriberKey,
A.UnsubDateUTC,
A.BusinessUnitID,
A.UnsubReason

FROM Ent.Account_Salesforce_4 B
join Ent._BusinessUnitUnsubscribes A

on A.SubscriberKey = B.PersonContactId

where PersonHasOptedOutOfEmail = 'true' and  PersonContactId not in (select SubscriberKey from Ent._BusinessUnitUnsubscribes)