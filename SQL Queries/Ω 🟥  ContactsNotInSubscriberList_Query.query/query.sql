SELECT SubscriberKey
FROM Daily_AllSubs_Update
WHERE SubscriberKey NOT IN (SELECT SubscriberKey FROM ent._subscribers)
