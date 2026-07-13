SELECT s.subscriber_key,
CASE WHEN a.Securities_and_International_Opt_Out__c = 'true' THEN 'true'
    Else 'false'
    END AS pref_unsubscribe,
CASE WHEN a.Securities_and_International_Opt_Out__c = 'true' THEN 'false'
    END AS IdeasAndEducation,
CASE WHEN a.Securities_and_International_Opt_Out__c = 'true' THEN 'false'
    END AS OffersAndAnnouncements,
CASE WHEN a.Securities_and_International_Opt_Out__c = 'true' THEN 'false'
    END AS NewsAndAffiliates,
CASE WHEN a.Securities_and_International_Opt_Out__c = 'true' THEN 'false'
    END AS Events,
CASE WHEN a.Securities_and_International_Opt_Out__c = 'true' THEN 'false'
    END AS MarketInsights,
CASE WHEN a.Securities_and_International_Opt_Out__c = 'true' THEN 'false'
    END AS Newsletter,
CASE WHEN a.Securities_and_International_Opt_Out__c = 'true' THEN 'false'
    END AS OptionsNewsandResources
FROM ent.Contact_Salesforce_4 a
LEFT JOIN pref_center_selections s on s.subscriber_key = a.ID
WHERE s.subscriber_key IS NOT NULL 