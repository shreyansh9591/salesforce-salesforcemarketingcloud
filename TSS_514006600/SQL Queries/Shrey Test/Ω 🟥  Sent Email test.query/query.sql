Select Top 6000 SubscriberKey as SubscriberKey ,
EventDate as EventDate,
Domain as Domain,
TriggererSendDefinitionObjectID as TriggererSendDefinitionObjectID,
TriggeredSendCustomerKey as TriggeredSendCustomerKey,
JobID as JobID,
BatchID as BatchID


From ent._sent
Order by EventDate desc