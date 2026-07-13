SELECT
    FirstName AS FirstName,
    LastName AS LastName,
    MasterRecordId AS MasterRecordId,
    OwnerId AS OwnerId,
    ParentId AS ParentId,
    PersonEmail AS PersonEmail,
    PersonIndividualId AS PersonIndividualId,
    RecordTypeId AS RecordTypeId,
    Name AS Name,
    Type AS Type,
    Customer_ID__pc AS Customer_ID__pc,
    Domestic_or_International__pc AS Domestic_or_International__pc,
    FinServ__IndividualId__pc AS FinServ__IndividualId__pc,
    FinServ__IndividualType__pc AS FinServ__IndividualType__pc,
    Industry__pc AS Industry__pc,
    LastModifiedBy__pc AS LastModifiedBy__pc,
    No_More_Business__pc AS No_More_Business__pc,
    Region__pc AS Region__pc,
    Relationship_Manager__c AS Relationship_Manager__c,
    Relationship_Manager__pc AS Relationship_Manager__pc,
    Securities_and_International_Opt_Out__pc AS Securities_and_International_Opt_Out__pc,
    TS_Customer_Segment__pc AS TS_Customer_Segment__pc,
    TS_Customer_Type__pc AS TS_Customer_Type__pc,
    TS_Sec_Business_Line__pc AS TS_Sec_Business_Line__pc,
    VIP_Level__pc AS VIP_Level__pc,
    YCT_Courses__pc AS YCT_Courses__pc,
    YCT_Customer_Segment__pc AS YCT_Customer_Segment__pc,
    YCT_Opt_Out__pc AS YCT_Opt_Out__pc,
    Account_Closed_Date__c AS Account_Closed_Date__c,
    Account_Fund_Date__c AS Account_Fund_Date__c,
    Account_Type__c AS Account_Type__c,
    Application__c AS Application__c,
    Application_Approval_Date__c AS Application_Approval_Date__c,
    Asset_Class__c AS Asset_Class__c,
    Asset_Class_Type__c AS Asset_Class_Type__c,
    Brokerage_Account__c AS Brokerage_Account__c,
    Created_By__c AS Created_By__c,
    CreatedBy__c AS CreatedBy__c,
    Crypto_Account_Enabled__c AS Crypto_Account_Enabled__c,
    EQ__c AS EQ__c,
    FinServ__AssetRebalance__c AS FinServ__AssetRebalance__c,
    FinServ__Household__c AS FinServ__Household__c,
    FinServ__JointOwner__c AS FinServ__JointOwner__c,
    FinServ__PrimaryOwner__c AS FinServ__PrimaryOwner__c,
    Last_Modified_By__c AS Last_Modified_By__c,
    Linking_Rep_ID__c AS Linking_Rep_ID__c,
    FinServ__Name AS FinServ__Name,
    Opportunity__c AS Opportunity__c,
    Option_Trades__c AS Option_Trades__c,
    Options_Enabled__c AS Options_Enabled__c,
    Options_Level__c AS Options_Level__c,
    Owner_Email__c AS Owner_Email__c,
    FinServ__OwnerId AS FinServ__OwnerId,
    FinServ__CreatedByID AS FinServ__CreatedByID,
    FinServ__CreatedDate AS FinServ__CreatedDate,
    FinServ__RecordTypeId AS FinServ__RecordTypeId,
    FinServ__LastModifiedById AS FinServ__LastModifiedById,
    PersonContactId AS PersonContactId,
    Region_Id__pc AS Region_Id__pc,
    Account_ID AS Account_ID,
    FinServ__Status__c AS FinServ__Status__c,
    Run_Rate_Status__c AS Run_Rate_Status__c,
    PersonHasOptedOutOfEmail AS PersonHasOptedOutOfEmail,
    PersonMailingCountry AS PersonMailingCountry,
    Is_MiFID__C AS Is_MiFID__C,
    AllowCrypto__C AS AllowCrypto__C,
    CountryRestrictions__c AS CountryRestrictions__c,
    RegionRestriction__c AS RegionRestriction__c,
    Balance AS Balance,
    PC_IdeasAndEducation AS PC_IdeasAndEducation,
    PC_OffersAndAnnouncements AS PC_OffersAndAnnouncements,
    PC_NewsAndAffiliates AS PC_NewsAndAffiliates,
    PC_Events AS PC_Events,
    PC_MarketInsights AS PC_MarketInsights,
    PC_Newsletter AS PC_Newsletter,
    Fully_Paid_Lending__c AS Fully_Paid_Lending__c,
    PersonMailingState AS PersonMailingState,
    FinServ__CloseDate__c AS FinServ__CloseDate__c,
    FinServ__Id AS FinServ__Id,
    Last_Futures_Trade_Date AS Last_Futures_Trade_Date,
    Last_Equities_Trade_Date AS Last_Equities_Trade_Date,
    Last_Equities_Options_Trade_Date AS Last_Equities_Options_Trade_Date,
    Last_Futures_Options_Trade_Date AS Last_Futures_Options_Trade_Date,
    Last_Trade_Date AS Last_Trade_Date,
    Options_Approved__c AS Options_Approved__c,
    Options_Enabled_Client AS Options_Enabled_Client,
    PC_OptionsNewsAndResources AS PC_OptionsNewsAndResources


from   [Master_Client_DE_TSEU]


WHERE 
    TS_Customer_Segment__pc = 'Brokerage'
    AND TS_Customer_Type__pc = 'Retail'
    /*AND PersonMailingCountry = 'US' */
    AND Balance > 0
    AND PersonEmail NOT LIKE '%@tradestation.com%'
    AND Asset_Class__c LIKE '%Equities%'
    AND Asset_Class__c NOT LIKE '%Futures%'
    AND Options_Enabled_Client = 'False'
    AND Account_Fund_Date__c < CAST(DATEADD(day, -30, GETDATE()) AS date)
    AND (
        Last_Equities_Trade_Date IS NULL
        OR Last_Equities_Trade_Date < CAST(DATEADD(day, -365, GETDATE()) AS date)
    )
    AND PC_IdeasAndEducation = 'True'