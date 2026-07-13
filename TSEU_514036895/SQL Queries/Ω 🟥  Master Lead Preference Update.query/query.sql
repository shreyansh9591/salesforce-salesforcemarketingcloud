SELECT 
FirstName, 
LastName,
MasterRecordId, 
OwnerId, 
Email, 
EmailBouncedDate,
EmailBouncedReason,
RecordTypeId, 
Name, 
Business_Line_TS_International__c,
Business_Line_TS_Securities__c,
Business_Line_YCT__c, 
City,
Company,
ConvertedAccountId,
ConvertedContactId, 
ConvertedDate, 
ConvertedOpportunityId,
Country, CreatedBy__c, 
CreatedById, 
CreatedDate,
Description, 
DoNotCall, 
FinServ__ConversionDateTime__c,
FinServ__CreatedByMe__c,
FinServ__CreatedFromLead__c, 
FinServ__Employer__c,
FinServ__ExpressedInterest__c, 
FinServ__Household__c,
FinServ__ReferredByContact__c,
FinServ__ReferredByUser__c, 
FinServ__RelatedAccount__c, 
HasOptedOutOfEmail, 
Id, 
IndividualId, 
IsConverted, 
IsDeleted, 
LastActivityDate,
LastModifiedBy__c,
LastModifiedById,
LastTransferDate,
LeadSource, 
NumberOfEmployees,
PostalCode, 
Rating, 
Salutation,
State,
Status, 
Title, Website,
PersonContactId, 
L.zoom_app__IsCreatedByZoomApp__c as zoom_app__IsCreatedByZoomApp__c,
S.IdeasAndEducation as PC_IdeasAndEducation
, S.OffersAndAnnouncements as PC_OffersAndAnnouncements
, S.NewsAndAffiliates as PC_NewsAndAffiliates
, S.Events as PC_Events
, S.MarketInsights as PC_MarketInsights
, S.Newsletter as PC_Newsletter
, S.OptionsNewsAndResources as PC_OptionsNewsAndResources

FROM [Master_Lead_DE_TSEU] L
LEFT JOIN [pref_center_selections] S
on L.PersonContactId = S.subscriber_key