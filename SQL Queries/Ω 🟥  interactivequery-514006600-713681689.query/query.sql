select  rtrim(left(coalesce(CAST(a.[PersonEmail] as char(255)),'<null>'), 255)) as [PersonEmail], rtrim(left(coalesce(CAST(a.[ID] as char(255)),'<null>'), 255)) as [ID], rtrim(left(coalesce(CAST(fs.[Account_Fund_Date__c] as char(255)),'<null>'), 255)) as [Account_Fund_Date__c], rtrim(left(coalesce(CAST(fs.FinServ__Status__c as char(255)),'<null>'), 255)) as FinServ__Status__c, rtrim(left(coalesce(CAST(fs.[FinServ__PrimaryOwner__c] as char(255)),'<null>'), 255)) as [FinServ__PrimaryOwner__c] from ENT.[Account_Salesforce_4] a
 JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs 
     ON (a.[ID] = fs.[FinServ__PrimaryOwner__c]
     AND fs.FinServ__Status__c = 'Completed' )
LEFT JOIN ENT.[Region__c_Salesforce_1] r
    on ( r.[ID] = a.[Region_Id__pc])
    WHERE [Securities_and_International_Opt_Out__pc] = 'False'
AND a.[PersonHasOptedOutOfEmail] = 'False'
AND a.[No_More_Business__pc] = 'False'
AND r.[CountryRestrictions__c] IS NULL
AND a.[IsPersonAccount] = 'True'
AND a.[PersonContactId] IS NOT NULL
AND a.[PersonEmail] IS NOT NULL and a.[PersonEmail] in ('alabruzza@comcast.net','dchiras2@yahoo.com', 
'msankowski@netscape.net','p4pete@optonline.net','rdigkuwait@yahoo.com')
AND r.[Is_MiFID__C] != 1
    