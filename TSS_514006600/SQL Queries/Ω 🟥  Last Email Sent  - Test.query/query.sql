Select B.Subscriberkey as Subscriberkey,
A.PersonEmail as EmailAddress,
A.Name as Name,
A.FinServ__CustomerID__c As CustomerID,
S.EventDate as EventDate,
S.JobId as JobID,
j.EmailSubject as EmailSubject

From [UnsubViaAutomation] B 
Left join ent.Account_Salesforce_4 A ON A.PersonContactId = B.Subscriberkey
Left join ent._sent S ON B.Subscriberkey = S.Subscriberkey
inner join _job j on j.jobid = s.jobid