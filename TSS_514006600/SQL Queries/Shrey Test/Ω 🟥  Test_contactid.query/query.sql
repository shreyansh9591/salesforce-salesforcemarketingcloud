Select  B.Email,
A.PersonContactId as PersonContactID
From ent.[Account_Salesforce_4] A
join [iOS_Testers_Test] B on
B.Email = A.PersonEmail
