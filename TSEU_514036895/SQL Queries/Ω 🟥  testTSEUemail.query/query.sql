select SubscriberKey, b.personEmail as EmailAddress,
b.Securities_and_International_Opt_Out__c as EmailOpt 

from   ent.[All subs test TSS] A

Join ENT.[Account_Salesforce_7]  B

on A.SubscriberKey = B.PersoncontactId
where (B.Division__c = 'TSS'
OR B.Division__c = 'TSEU'
OR B.Division__c = 'TSS/TSEU')