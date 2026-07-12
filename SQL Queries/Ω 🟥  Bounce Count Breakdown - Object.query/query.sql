SELECT BounceCategory as BounceCategory,
BounceSubCategory as BounceSubCategory,
count(BounceSubCategory) as Count,
'Client' as SF_Object
FROM [Soft Bounce Investigation - Client Count v2]
GROUP BY BounceCategory, BounceSubCategory

UNION 

SELECT BounceCategory as BounceCategory,
BounceSubCategory as BounceSubCategory,
count(BounceSubCategory) as Count,
'Lead' as SF_Object
FROM [Soft Bounce Investigation - Lead Count v2]
GROUP BY BounceCategory, BounceSubCategory

UNION 

SELECT BounceCategory as BounceCategory,
BounceSubCategory as BounceSubCategory,
count(BounceSubCategory) as Count,
'Prospect' as SF_Object
FROM [Soft Bounce Investigation - Prospect Count v2]
GROUP BY BounceCategory, BounceSubCategory
