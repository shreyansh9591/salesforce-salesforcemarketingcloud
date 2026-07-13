SELECT Distinct subscriberkey, subscriber_key, pref_unsubscribe
FROM _Unsubscribe A
INNER JOIN
pref_center_selections B
ON A.SubscriberKey = B.subscriber_key

Where EventDate > 'Aug 11 2021 0:00AM' and pref_unsubscribe = 'true'