SELECT
    SubscriberKey
    , EventDate
    , Domain
    , BounceCategoryID
    , BounceCategory
    , BounceTypeID
    , BounceType
    , SMTPBounceReason
    , SMTPMessage
    , SMTPCode
    , BounceSubcategory
    , BounceSubcategoryID
    , TriggeredSendCustomerKey
    , JobID
FROM _Bounce
WHERE 
    TriggeredSendCustomerKey = '15343'
 OR 
    TriggeredSendCustomerKey = '15541' 
