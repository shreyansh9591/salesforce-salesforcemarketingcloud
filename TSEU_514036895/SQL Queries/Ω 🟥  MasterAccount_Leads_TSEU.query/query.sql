SELECT 
Business_Line_TS_International__c,
Business_Line_TS_Securities__c,
City,
Company,
ConvertedAccountId,
ConvertedContactId,
ConvertedDate,
ConvertedOpportunityId,
Country,
CreatedBy__c,
l.CreatedById,
l.CreatedDate,
Description,
DoNotCall,
Email,
l.Phone as Phone,
EmailBouncedDate,
EmailBouncedReason,
FinServ__ConversionDateTime__c,
FinServ__CreatedByMe__c,
FinServ__CreatedFromLead__c,
FinServ__Employer__c,
FinServ__ExpressedInterest__c,
FinServ__Household__c,
FinServ__ReferredByContact__c,
FinServ__ReferredByUser__c,
FinServ__RelatedAccount__c,
FirstName,
HasOptedOutOfEmail,
l.Id, l.Id as LeadID,
IndividualId,
IsConverted,
l.IsDeleted,
l.LastActivityDate,
LastModifiedBy__c,
l.LastModifiedById,
l.LastModifiedDate,
LastName,
LastTransferDate,
LeadSource,
MasterRecordId,
l.Name,
NumberOfEmployees,
l.OwnerId,
PostalCode,
Rating,
RecordTypeId,
Salutation,
State,
Status,
Title,
Website,
[_ContactKey] as PersonContactId
/*,
l.zoom_app__IsCreatedByZoomApp__c*/

FROM ENT.[Lead_Salesforce_5] l
LEFT JOIN [Sendable Countries] r
    on ( r.[Country__c] = l.[Country])


WHERE 
HasOptedOutOfEmail = 'False'
AND [Email] IS NOT NULL
AND Country_in_EU__c ='True'
