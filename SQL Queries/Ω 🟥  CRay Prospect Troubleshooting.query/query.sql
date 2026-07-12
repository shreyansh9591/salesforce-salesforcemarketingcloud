SELECT
FirstName, LastName, MasterRecordId, OwnerId, ParentId, PersonEmail, PersonIndividualId, RecordTypeId, Name, [Type], Customer_ID__pc, Domestic_or_International__pc, FinServ__IndividualId__pc, FinServ__IndividualType__pc, Industry__pc, LastModifiedBy__pc, No_More_Business__pc, Region__pc, Relationship_Manager__c, Relationship_Manager__pc, Securities_and_International_Opt_Out__pc, TS_Customer_Segment__pc, TS_Customer_Type__pc, TS_Sec_Business_Line__pc, VIP_Level__pc, YCT_Courses__pc, YCT_Customer_Segment__pc, YCT_Opt_Out__pc, Account_Closed_Date__c, Account_Fund_Date__c, Account_Type__c, Application__c, Application_Approval_Date__c, Asset_Class__c, Asset_Class_Type__c, Brokerage_Account__c, Created_By__c, CreatedBy__c, Crypto_Account_Enabled__c, EQ__c, FinServ__AssetRebalance__c, FinServ__Household__c, FinServ__JointOwner__c, FinServ__PrimaryOwner__c, Last_Modified_By__c, Linking_Rep_ID__c, FinServ__Name, Opportunity__c, FinServ__Id, Option_Trades__c, Options_Enabled__c, Options_Level__c, Owner_Email__c, FinServ__OwnerId, FinServ__CreatedByID, FinServ__CreatedDate, FinServ__RecordTypeId, FinServ__LastModifiedById, PersonContactId, Region_Id__pc, Account_ID, FinServ__Status__c, Run_Rate_Status__c, PersonHasOptedOutOfEmail, PersonMailingCountry, Is_MiFID__C, AllowCrypto__C, CountryRestrictions__c, RegionRestriction__c, Contact_Created_on__pc, IsPersonAccount
   
FROM
    Master_Prospect_DE
WHERE
    TS_Customer_Segment__PC = 'Prospect'
AND
    TS_Customer_Type__pc = 'Retail'
AND
    IsPersonAccount = 1
AND
    PersonEmail is not null
AND 
    Contact_created_on__PC > '20200101'
AND
    AllowCrypto__C = 1