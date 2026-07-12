select Y.email,	Y.[Contact Id],Y.[Contact Id_1],
A.PersoncontactID
from [YIR with Emails] Y
Join ent.[Account_Salesforce_4] A on 
Y.[Contact Id_1] = A.DynamicsId__c