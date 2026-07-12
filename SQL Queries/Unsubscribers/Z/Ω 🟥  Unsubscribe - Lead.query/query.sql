SELECT Distinct subscriberkey, PersonContactId,FirstName, LastName, Email, PC_IdeasAndEducation, PC_OffersAndAnnouncements, PC_NewsAndAffiliates, PC_Events, PC_MarketInsights, PC_Newsletter
FROM _Unsubscribe A
INNER JOIN
Master_Lead_DE B
ON A.SubscriberKey = B.PersonContactId

Where EventDate > 'Aug 11 2021 0:00AM' 