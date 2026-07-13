SELECT Distinct
b.SubscriberKey,
b.BounceType,
b.BounceCategory,
b.BounceSubcategory, 
j.EmailName,
j.JobId,
b.domain

FROM _Bounce b
JOIN _Job as j ON b.JobID = j.JobID

WHERE
j.EmailName = 'Market Insights'
AND b.IsUnique = 1