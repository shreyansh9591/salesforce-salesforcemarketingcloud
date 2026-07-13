Select A.id as ID ,
A.DynamicsId__c from ent.Opportunity_Salesforce_1 A
Join OpportunityID B
on A.DynamicsId__c = B.DynamicsId__c