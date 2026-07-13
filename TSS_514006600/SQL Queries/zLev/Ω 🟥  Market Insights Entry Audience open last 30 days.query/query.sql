select Distinct
a.FirstName,
a.PersonContactId,
a.PersonEmail

From 
[Market Insights - Entry AudienceStep1] a
JOIN [OpensLast30Days] b
on a.PersonContactId=b.SubscriberKey

