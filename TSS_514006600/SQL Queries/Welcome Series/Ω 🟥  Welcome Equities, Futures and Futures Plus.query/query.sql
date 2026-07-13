SELECT distinct 
        a.[BillingCity],
        a.[BillingCountry],
        a.[BillingPostalCode],
        a.[BillingState],
        a.[BillingStreet],
        a.[Business_Line_TS_Securities__c],
        a.[CreatedById],
        a.[FinServ__PrimaryContact__c],
        a.[FinServ__ReferredByContact__c],
        a.[FinServ__ReferredByContact__pc],
        a.[FinServ__ReferredByUser__c],
        a.[FinServ__ReferredByUser__pc],
        a.[FirstName],
        a.[ID] as Account_ID,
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
        a.[Region_Id__pc],
        a.[TS_Customer_Type__c],
        fs.[Account_Closed_Date__c],
        fs.[Account_Fund_Date__c],
        fs.[Account_Type__c],
        fs.[Application__c],
        fs.[Application_Approval_Date__c],
        fs.[Asset_Class__c],
        fs.[Brokerage_Account__c],
        fs.[Created_By__c],
        fs.[CreatedBy__c],
        fs.[Crypto_Account_Enabled__c],
        fs.[EQ__c],
        fs.[FinServ__AssetRebalance__c],
        fs.[FinServ__Household__c],
        fs.[FinServ__JointOwner__c],
        fs.[FinServ__PrimaryOwner__c],
        fs.[Last_Modified_By__c],
        fs.[Linking_Rep_ID__c],
        fs.[Name] AS FinServ__Name,
        fs.[Opportunity__c],
        fs.[Id] AS FinServ__Id,
        fs.[Option_Trades__c],
        fs.[Options_Enabled__c],
        fs.[Options_Level__c],
        fs.[OwnerID] AS FinServ__OwnerId,
        fs.[Run_Rate_Status__c],
        fs.[RunRate_Status_Date__c],
        fs.[Sales_Rep__c],
        fs.[CreatedByID] AS FinServ__CreatedByID,
        fs.[CreatedDate] AS FinServ__CreatedDate,
        fs.[RecordTypeId] AS FinServ__RecordTypeId,
        fs.[Linking_RepID_Type__c],
        fs.[Platform__c],
        fs.[LastModifiedById] AS FinServ__LastModifiedById
FROM ENT.[Account_Salesforce_4] a
JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs 
    ON a.[ID] = fs.[FinServ__PrimaryOwner__c]
JOIN [Asset Class Summary]  s
     ON a.[ID] = s.[Account_ID]
LEFT JOIN ENT.[Application__c_Salesforce] app
     ON app.[ID] = fs.[Application__c]
WHERE   a.[Securities_and_International_Opt_Out__pc] = 'False'
    AND a.[PersonHasOptedOutOfEmail] = 'False'
    AND a.[No_More_Business__pc] = 'False'
    AND a.[IsPersonAccount] = 'True'
    AND a.[PersonContactId] IS NOT NULL
    AND   a.[PersonEmail] IS NOT NULL
    AND a.TS_Customer_Type__pc = 'Retail' 
    AND fs.Account_Fund_Date__c = CAST(GETDATE() AS Date)
    AND s.[Futures_Plus_Cnt] > 0
    AND ISNULL(app.Promo_Code__c,'') <> 'DLLRAFVH'
    AND ( s.[Equities_Cnt] > 0
            OR s.[Futures_Cnt] > 0 )
    AND s.[Equities_Crypto_Cnt] = 0
    AND NOT EXISTS (
	SELECT 1
	FROM [Equities Futures Futures Plus Log v2] l
	WHERE a.[PersonContactId] = l.PersoncontactID
	)