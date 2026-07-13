SELECT 
rtrim(left(coalesce(CAST(a.id as char(255)),'<null>'), 255)) as id, rtrim(left(coalesce(CAST(c.Email as char(255)),'<null>'), 255)) as contactemail, rtrim(left(coalesce(CAST(c.AccountId as char(255)),'<null>'), 255)) as AccountId, rtrim(left(coalesce(CAST(f.id as char(255)),'<null>'), 255)) as finservid, rtrim(left(coalesce(CAST(f.FinServ__Household__c as char(255)),'<null>'), 255)) as FinServ__Household__c, rtrim(left(coalesce(CAST(f.Account_Fund_Date__c as char(255)),'<null>'), 255)) as Account_Fund_Date__c from ent.Contact_Salesforce_4 c
JOIN ent.Account_Salesforce_4 a ON c.id = a.id
JOIN ent.FinServ__FinancialAccount__c_Salesforce_1 f on a.id = f.FinServ__Household__c

WHERE c.id = '0035w00003FzsKxAAJ'