SELECT 
distinct Country__c,
CountryRestrictions__c,
Country_in_EU__c
FROM ENT.[Region__c_Salesforce_3]

WHERE  Country_in_EU__c = 'True'