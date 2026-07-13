SELECT
    d.ContactID
    , ap.Annual_Income__c
    , ap.Country_Of_Residence__c
    , ap.Liquid_Net_Worth__c
    , ap.Lead_Source__c
    , ap.Net_Worth__c
    , ap.Promo_Code__c
    , ap.OtherSource__c
    , ap.Submitted_On__c
    , ap.Years_Trading_Futures__c
    , ap.Years_Trading_Options__c
    , ap.Years_Trading_Stocks__c 
    , ap.asset_class__C as Application_Asset_Class__c
FROM [Decision and Exit Criteria - Master] d
LEFT JOIN ENT.[Application__c_Salesforce] ap
    ON d.AccountID = ap.Account__c
WHERE
    d.createdDate = ap.createddate