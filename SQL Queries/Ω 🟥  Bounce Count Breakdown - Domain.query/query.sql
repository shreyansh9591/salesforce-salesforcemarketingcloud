SELECT BounceCategory as BounceCategory,
BounceSubCategory as BounceSubCategory,
count(BounceSubCategory) as Count,
Domain
FROM [Soft Bounce Investigation - Client Count v2]
GROUP BY BounceCategory, BounceSubCategory, Domain


UNION 

SELECT BounceCategory as BounceCategory,
BounceSubCategory as BounceSubCategory,
count(BounceSubCategory) as Count,
Domain
FROM [Soft Bounce Investigation - Lead Count v2]
GROUP BY BounceCategory, BounceSubCategory, Domain

UNION 

SELECT BounceCategory as BounceCategory,
BounceSubCategory as BounceSubCategory,
count(BounceSubCategory) as Count,
Domain
FROM [Soft Bounce Investigation - Prospect Count v2]
GROUP BY BounceCategory, BounceSubCategory, Domain

