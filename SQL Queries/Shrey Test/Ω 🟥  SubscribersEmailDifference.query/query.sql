SELECT 
  s.SubscriberKey as SubscriberKey, 
  c.PersonEmail as EmailAddress, 
  s.Status as Status 
FROM 
  ent._Subscribers s 
  INNER JOIN ent.Account_Salesforce_4 c ON s.SubscriberKey = c.PersoncontactID
WHERE 
  s.EmailAddress != c.PersonEmail