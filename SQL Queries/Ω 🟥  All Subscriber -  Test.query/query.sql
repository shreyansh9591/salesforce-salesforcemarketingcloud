Select A.Subscriberkey as Subscriberkey,
A.AccountId as AccountId,
B.DynamicsId as DynamicsId__c

from AllSubscribers A
Inner Join DeletedInactiveAccounts B
ON A.AccountId = B.Id