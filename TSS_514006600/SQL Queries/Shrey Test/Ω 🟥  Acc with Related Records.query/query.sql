Select  A.DynamicsId__c as DynamicsId__c,
A.Id as ID_Acc,
A.StateCode__c as StateCode__c

from ent.[Account_Salesforce_4] A
Join [Acc ID] B
ON A.DynamicsId__pc = B.DynamicsId__c
