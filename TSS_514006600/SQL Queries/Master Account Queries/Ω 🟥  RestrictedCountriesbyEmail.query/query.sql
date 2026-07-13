SELECT distinct a.[PersonEmail] as Email
FROM ENT.[Account_Salesforce_4] a
 JOIN ENT.[Region__c_Salesforce_1] r
    on ( r.[ID] = a.[Region_Id__pc])
WHERE
( r.[CountryRestrictions__c] IS NOT NULL
  OR r.[Is_MiFID__C] = 1)
AND a.PersonEmail IS NOT NULL