Select A.ID_Acc as ID_Acc,
B.Id as ID,
A.DynamicsId__c as DynamicsId__c_Acc,
B.DynamicsId__c as DynamicsId__c
from [Acc ID] A
Join ent.Application__c_Salesforce B
ON A.ID_Acc = B.Account__c