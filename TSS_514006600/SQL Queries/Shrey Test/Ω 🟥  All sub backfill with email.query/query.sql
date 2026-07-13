select SubscriberKey, b.Email as EmailAddress,
b.Securities_and_International_Opt_Out__c as EmailOpt 

from   ent.[All subs test TSS] A

Join ENT.[Contact_Salesforce_4]  B

on A.SubscriberKey = B.ID
