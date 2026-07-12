Select  
  Contact_ID
, Customer_ID
, a.PersonContactId
, a.PersonEmail
From
Customer_Segments cs
Left Join ENT.[Account_Salesforce_4] a ON a.Customer_ID__pc = cs.Customer_ID
