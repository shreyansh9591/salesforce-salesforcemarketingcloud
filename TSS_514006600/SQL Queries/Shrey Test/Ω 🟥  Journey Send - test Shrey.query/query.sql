Select s.SubscriberKey,
s.JobID, s.EventDate, 
s.TriggeredSendCustomerKey, 
s.TriggererSendDefinitionObjectID,
a.EmailAddress

From _Sent s 
LEFT JOIN ent._Subscribers a ON s.SubscriberKey = a.SubscriberKey

where s.SubscriberKey LIKE '%0033J00000X%'