

SELECT S.SubscriberKey FROM ent._Subscribers S
Join ent.Account_Salesforce_4 A on S.SubscriberKey = A.PersoncontactID
where Status = 'unsubscribed'and SubscriberKey not in (Select PersoncontactID from ent.Account_Salesforce_4 where PersonHasOptedOutOfEmail
 = 'true')