SELECT distinct a.[PersonContactId],
               a.[PersonEmail]
FROM ENT.[Account_Salesforce_4] a
 JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs1
     ON a.[PersonEmail] = fs1.[Owner_Email__c]
	 AND fs1.[Account_Fund_Date__c] IS NOT NULL
     AND (fs1.FinServ__Status__c = 'Completed' OR fs1.Run_Rate_Status__c = 'Active')
LEFT JOIN ENT.[Region__c_Salesforce_1] r
    on ( r.[ID] = a.[Region_Id__pc])
WHERE [Securities_and_International_Opt_Out__pc] = 'False'
AND a.[PersonHasOptedOutOfEmail] = 'False'
AND a.[No_More_Business__pc] = 'False'
AND r.[CountryRestrictions__c] IS NULL
AND a.[IsPersonAccount] = 'True'
AND a.[PersonContactId] IS NOT NULL
AND a.[PersonEmail] IS NOT NULL
AND r.[Is_MiFID__C] != 1