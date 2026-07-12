SELECT 
 M.FirstName
, M.LastName
, M.MasterRecordId
, M.OwnerId
, M.ParentId
, M.PersonEmail
, M.PersonIndividualId
, M.RecordTypeId
, M.Name
, M.Type
, M.Customer_ID__pc
, M.Domestic_or_International__pc
, M.FinServ__IndividualId__pc
, M.FinServ__IndividualType__pc
, M.Industry__pc
, M.LastModifiedBy__pc
, M.No_More_Business__pc
, M.Region__pc
, M.Relationship_Manager__c
, M.Relationship_Manager__pc
, M.Securities_and_International_Opt_Out__pc
, M.TS_Customer_Segment__pc
, M.TS_Customer_Type__pc
, M.TS_Sec_Business_Line__pc
, M.VIP_Level__pc
, M.YCT_Courses__pc
, M.YCT_Customer_Segment__pc
, M.YCT_Opt_Out__pc
, M.Account_Closed_Date__c
, M.Account_Fund_Date__c
, M.Account_Type__c
, M.Application__c
, M.Application_Approval_Date__c
, M.Asset_Class__c
, M.Asset_Class_Type__c
, M.Brokerage_Account__c
, M.Created_By__c
, M.CreatedBy__c
, M.Crypto_Account_Enabled__c
, M.EQ__c
, M.FinServ__AssetRebalance__c
, M.FinServ__Household__c
, M.FinServ__JointOwner__c
, M.FinServ__PrimaryOwner__c
, M.Last_Modified_By__c
, M.Linking_Rep_ID__c
, M.FinServ__Name
, M.Opportunity__c
, M.FinServ__Id
, M.Option_Trades__c
, M.Options_Enabled__c
, M.Options_Level__c
, M.Owner_Email__c
, M.FinServ__OwnerId
, M.FinServ__CreatedByID
, M.FinServ__CreatedDate
, M.FinServ__RecordTypeId
, M.FinServ__LastModifiedById
, M.PersonContactId
, M.Region_Id__pc
, M.Account_ID
, M.FinServ__Status__c
, M.Run_Rate_Status__c
, M.PersonHasOptedOutOfEmail
, M.PersonMailingCountry
, M.Is_MiFID__C
, M.AllowCrypto__C
, M.CountryRestrictions__c
, M.RegionRestriction__c
, M.Balance
, S.IdeasAndEducation as PC_IdeasAndEducation
, S.OffersAndAnnouncements as PC_OffersAndAnnouncements
, S.NewsAndAffiliates as PC_NewsAndAffiliates
, S.Events as PC_Events
, S.MarketInsights as PC_MarketInsights
, S.Newsletter as PC_Newsletter
, S.OptionsNewsAndResources as PC_OptionsNewsAndResources
, M.Fully_Paid_Lending__c
, M.PersonMailingState
, M.Last_Equities_Trade_Date
, M.Last_Futures_Trade_Date
, M.Last_Futures_Options_Trade_Date
, M.Last_Equities_Options_Trade_Date
, M.Last_Trade_Date
, M.Options_Approved__c
, M.Options_Enabled_Client
, M.Email_Validation_Status__c
, M.Email_Validation_Date__c
, M.Division__c
, M.Business_Line_TS_Securities__c
, M.Business_Line_TS_Europe__c


FROM Master_Client_DE M
LEFT JOIN pref_center_selections S
on M.PersonContactId = S.subscriber_key

