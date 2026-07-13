select
j.JourneyName,
j.VersionNumber,
ja.ActivityName as 'EmailName',
s.EventDate as 'SendTime',
su.EmailAddress,
su.SubscriberKey as 'ContactKey',
s.SubscriberID as 'ContactID'    ,
s.JobID,
s.ListID,
s.BatchID
from [_Sent] s
join [_JourneyActivity] ja 
on s.TriggererSendDefinitionObjectID = ja.JourneyActivityObjectID
join [_Journey] j
on ja.VersionID = j.VersionID
join [_Subscribers] su
on s.SubscriberID = su.SubscriberID
where ja.ActivityType in  ('EMAIL','EMAILV2')
and j.JourneyName = 'Market Insights'
and s.EventDate > dateadd(hh,-24,getdate())