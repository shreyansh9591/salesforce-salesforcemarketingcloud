Select
j.JobID,
j.EmailName,
j.DeliveredTime as SendTime,
o.EventDate as OpenTime,
s.EmailAddress,
s.SubscriberKey
from [_Job] j
join [_Open] o
on j.JobID = o.JobID
join ENT._Subscribers s
on o.SubscriberID = s.SubscriberID
where
o.IsUnique = 1 and
o.EventDate > dateadd(d,-30,getdate())