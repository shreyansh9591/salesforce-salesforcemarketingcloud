SELECT TOP 10
  rtrim(left(coalesce(CAST(o.SubscriberKey as char(255)),'<null>'), 255)) as SubscriberKey, rtrim(left(coalesce(CAST(o.EventDate as char(255)),'<null>'), 255)) as opendate, rtrim(left(coalesce(CAST(j.EmailName as char(255)),'<null>'), 255)) as EmailName from _Open o
JOIN _Job j ON o.JobID = j.JobID
ORDER BY o.EventDate DESC
