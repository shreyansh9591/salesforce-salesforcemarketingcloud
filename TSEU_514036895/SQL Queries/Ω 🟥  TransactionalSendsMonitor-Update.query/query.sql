SELECT
    a.EventCategoryType,
    a.TimestampUTC,
    a.CompositeId,
    COALESCE(NULLIF(a.DefinitionKey,  ''), b.DefinitionKey)  AS DefinitionKey,
    COALESCE(NULLIF(a.EmailAddress,   ''), b.EmailAddress)   AS EmailAddress,
    COALESCE(NULLIF(a.SubscriberKey,  ''), b.SubscriberKey)  AS SubscriberKey,
    COALESCE(NULLIF(a.DefinitionId,   ''),  b.DefinitionId)  AS DefinitionId,
    a.MessageKey,
    a.Reason,
    a.StatusCode,
    a.StatusMessage,
    a.JobID,
    a.BatchID,
    a.ListID,
    a.SubscriberID,
    a.EmailID,
    a.InsertedDate,
    a.EventType,
    a.EventUniqueId
FROM [TransactionalSendsMonitorTSEU] a
LEFT JOIN [TransactionalSendsMonitorTSEU] b
    ON  a.JobID = b.JobID
    AND a.SubscriberID = b.SubscriberID
    AND b.EventCategoryType = 'TransactionalSendEvents.EmailSent'
    AND a.EventCategoryType <> 'TransactionalSendEvents.EmailSent'