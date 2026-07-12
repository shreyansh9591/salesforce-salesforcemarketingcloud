Select A.ID_Acc as ID_Acc,
B.Id as ID,
A.DynamicsId__c as DynamicsId__c_Acc,
B.DynamicsId__c as DynamicsId__c
from [Acc ID] A
Join ent.FinServ__FinancialAccount__c_Salesforce_1 B
ON A.ID_Acc = B.FinServ__PrimaryOwner__c