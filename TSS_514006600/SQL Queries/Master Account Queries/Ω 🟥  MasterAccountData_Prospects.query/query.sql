SELECT 
        a.[BillingCity],
        a.[BillingCountry],
        a.[BillingPostalCode],
        a.[BillingState],
        a.[BillingStreet],
        /*a.[Business_Line_TS_Securities__c],*/
        a.[CreatedById],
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
        a.[PersonMailingCountry],
        r.[Is_MiFID__C],
        r.AllowCrypto__C,
        r.[CountryRestrictions__c],
        r.[RegionRestriction__c],
        a.Region_Id__pc,
        a.PersonMailingState,
        a.Email_Validation_Status__c,
        a.Email_Validation_Date__c,
        a.Division__c,
        a.Business_Line_TS_Securities__c,
        a.Business_Line_TS_Europe__c

FROM ENT.[Account_Salesforce_4] a
LEFT JOIN ENT.[Region__c_Salesforce_1] r
    on ( r.[ID] = a.[Region_Id__pc])
LEFT JOIN RestrictedCountriesbyEmail rc
    on a.PersonEmail = rc.Email
LEFT JOIN (SELECT Distinct a.[PersonEmail]
        FROM ENT.[Account_Salesforce_4] a
        JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs
        ON  a.[PersonEmail] = fs.[Owner_Email__c]
        AND (fs.[Account_Fund_Date__c] IS NOT NULL  OR fs.FinServ__Status__c = 'Completed'
		)
        ) f
	ON a.[PersonEmail] = f.PersonEmail
WHERE a.[Securities_and_International_Opt_Out__pc] = 'False'
  AND a.[PersonHasOptedOutOfEmail] = 'False'
  AND a.[No_More_Business__pc] = 'False'
  AND a.[IsPersonAccount] = 'True'
  AND a.[PersonContactId] IS NOT NULL
  AND a.[PersonEmail] IS NOT NULL
  AND rc.Email IS NULL
  AND f.PersonEmail IS NULL
  AND a.Business_Line_TS_Europe__c = 'False'