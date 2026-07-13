SELECT Distinct subscriber_key, pref_unsubscribe, PersonContactId
FROM pref_center_selections A
INNER JOIN
Master_Prospect_DE B
ON A.subscriber_key = B.PersonContactId 

Where pref_unsubscribe = 'True'
