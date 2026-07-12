SELECT Distinct subscriber_key,PersonContactId, pref_unsubscribe
FROM pref_center_selections A
INNER JOIN
Master_Client_DE B
ON A.subscriber_key = B.PersonContactId 

Where pref_unsubscribe = 'True'
