SELECT DISTINCT 
       
        a.[FinServ__PrimaryContact__c],
        a.[FinServ__ReferredByContact__c],
        a.[FinServ__ReferredByContact__pc],
        a.[FinServ__ReferredByUser__c],
        a.[FinServ__ReferredByUser__pc],
        a.[FirstName],
        a.[ID] AS [Account_ID],
        a.[IsPersonAccount],
        a.[LastModifiedById],
        a.[LastName],
        a.[MasterRecordId],
        a.[OwnerId],
        a.[ParentId],
        a.[PersonContactId],
        a.[PersonEmail],
        a.[PersonHasOptedOutOfEmail],
        a.[PersonIndividualId],
        a.[RecordTypeId],
        a.[Name],
        a.[Type],
        a.[Asset_Classes_for_Accounts__pc],
        a.[Business_Line_TS_International__pc],
        a.[Business_Line_TS_Securities__pc],
        a.[Contact_Created_on__pc],
        a.[FinServ__ContactPreference__pc],
        a.[CreatedBy__pc],
        a.[CreatedDate],
        a.[FinServ__CreatedFromLead__pc],
        a.[Customer_ID__pc],
        a.[Domestic_or_International__pc],
        a.[DynamicsId__pc],
        a.[FinServ__IndividualId__pc],
        a.[FinServ__IndividualType__pc],
        a.[Industry__pc],
        a.[LastModifiedBy__pc],
        a.[No_More_Business__pc],
        a.[Region__pc],
        a.[Relationship_Manager__c],
        a.[Relationship_Manager__pc],
        a.[Securities_and_International_Opt_Out__pc],
        a.[TS_Customer_Segment__pc],
        a.[TS_Customer_Type__pc],
        a.[TS_Sec_Business_Line__pc],
        a.[VIP_Level__pc],
        a.[YCT_Courses__pc],
        a.[YCT_Customer_Segment__pc],
        a.[YCT_Opt_Out__pc],
        a.[PersonMailingCountry],r.[Country__c],
        a.PersonMailingState
FROM ENT.[Account_Salesforce_4] a
    JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs  ON ( a.[ID] = fs.[FinServ__PrimaryOwner__c]
                AND  fs.[Run_Rate_Status__c] in ('Active', 'MaxDelete'))
    LEFT JOIN ENT.[Region__c_Salesforce_1] r ON ( r.[ID] = a.[Region_Id__pc])
WHERE [Securities_and_International_Opt_Out__pc] = 'False'
AND a.[PersonHasOptedOutOfEmail] = 'False'
AND a.[No_More_Business__pc] = 'False'
AND a.[IsPersonAccount] = 'True'
AND a.[PersonContactId] IS NOT NULL
AND a.[PersonEmail] IS NOT NULL
AND r.[Country__c] = 'United States'
AND a.[TS_Customer_Type__pc] = 'Retail'
AND a.[PersonEmail] NOT LIKE '123%'
AND a.[ID] not in (SELECT fs2.[FinServ__PrimaryOwner__c] FROM  ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs2 
    WHERE fs2.[FinServ__Status__c] = 'Completed'
        AND fs2.[Asset_Class__c] = 'Futures')
