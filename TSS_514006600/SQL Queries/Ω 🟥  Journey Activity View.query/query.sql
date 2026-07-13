select  
/*Journey*/
j.JourneyName, 
j.JourneyID, 
j.VersionNumber, 
j.VersionID, 
j.CreatedDate, 
j.LastPublishedDate, 
j.ModifiedDate, 
j.JourneyStatus,
/*Journey Activity*/
ja.ActivityID, 
ja.ActivityName, 
ja.ActivityType, 
ja.JourneyActivityObjectID,
ja.ActivityExternalKey,
/*sent*/
s.AccountID, 
s.OYBAccountID,
s.JobID, 
s.ListID, 
s.BatchID, 
s.SubscriberID,
s.SubscriberKey, 
s.EventDate, 
s.Domain, 
s.TriggererSendDefinitionObjectID,
s.TriggeredSendCustomerKey


FROM
    ent._Journey j
INNER JOIN
    ent._JourneyActivity ja ON j.VersionID = ja.VersionID
INNER JOIN
    ent._Sent s ON ja.JourneyActivityObjectID = s.TriggererSendDefinitionObjectID
WHERE
s.EventDate >= DATEADD(day, -30, GETDATE())
 /*j.JourneyID = 'fd50281f-5fdc-4a43-8986-1d045815ee69' 
 and
j.VersionNumber = '36'

    
    
   j.JourneyStatus = 'Running'  Filter for active journeys
    AND ja.ActivityType = 'EMAIL' -- Filter for email activities
    AND s.EventDate >= DATEADD(day, -30, GETDATE()) -- Filter for recent sends (e.g., last 30 days)
    
 */  
 
