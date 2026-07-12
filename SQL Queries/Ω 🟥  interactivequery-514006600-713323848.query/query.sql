Select rtrim(left(coalesce(CAST(s.JobID as char(255)),'<null>'), 255)) as JobID, rtrim(left(coalesce(CAST(s.EventDate as char(255)),'<null>'), 255)) as EventDate, rtrim(left(coalesce(CAST(j.EmailName as char(255)),'<null>'), 255)) as EmailName from _sent s

JOIN _job j on s.JobID = j.jobID

WHERE s.EventDate BETWEEN 'Jan 2 2021' and 'Apr 2 2021' and j.EmailName like '%Market Insights%'
