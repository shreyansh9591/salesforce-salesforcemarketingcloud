select  
C.Contact_ID, 
C.Customer_ID,
A.PersonEmail,
A.PersonContactId

From Customer_Segments C
Left Join ent.[Account_Salesforce_4] A on 
C.Customer_ID = A.FinServ__CustomerID__c