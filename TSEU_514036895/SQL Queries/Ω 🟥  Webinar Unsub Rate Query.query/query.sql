SELECT
    j.EmailName,
    CAST(j.DeliveredTime AS DATE)        AS SendDate,
    COUNT(DISTINCT s.SubscriberKey)      AS TotalSent,
    COUNT(DISTINCT u.SubscriberKey)      AS Unsubscribes,
    CAST(
      COUNT(DISTINCT u.SubscriberKey) * 100.0
      / NULLIF(COUNT(DISTINCT s.SubscriberKey), 0)
    AS DECIMAL(6,4))                     AS UnsubRate_Pct
FROM _Job j
LEFT JOIN _Sent s
    ON j.JobID = s.JobID
LEFT JOIN _Unsubscribe u
    ON j.JobID = u.JobID
    AND u.EventDate >= j.DeliveredTime
WHERE j.DeliveredTime >= DATEADD(MONTH, -12, GETDATE())
  AND (
       j.EmailName LIKE '%Webinar%'
    OR j.EmailName LIKE '%Replay%'
    OR j.EmailName LIKE '%Master Class%'
    OR j.EmailName LIKE '%Getting Started%'
    OR j.EmailName LIKE '%Invite%'
    OR j.EmailName LIKE '%Follow%Up%'
  )
GROUP BY j.EmailName, j.DeliveredTime