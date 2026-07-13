Select Top 100
SubscriberKey,
JobID, EventDate, 
TriggeredSendCustomerKey, 
TriggererSendDefinitionObjectID

From _Open 
where JobID = '1009836'

Order by EventDate desc