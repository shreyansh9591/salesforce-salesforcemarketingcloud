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

where JOBID = '165250'
