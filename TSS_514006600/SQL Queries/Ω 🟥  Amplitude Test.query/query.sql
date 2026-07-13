Select [Contact Key], [Hub-Beta-Users],
A.FirstName,
A.LastName,
A.PersonEmail,
A.PersonMailingCountry,
A.Domestic_or_International__pc
From [Hub-Beta-Users_tg4khnj3] B
LEFT JOIN ent.Account_Salesforce_4 A
   on B.[Contact Key] = A.PersoncontactID 