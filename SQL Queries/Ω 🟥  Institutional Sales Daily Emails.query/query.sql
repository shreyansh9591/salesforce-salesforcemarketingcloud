SELECT t.ID as TaskID,
case when t.whoid IS null then c.id else t.whoid END AS ContactID,
case when t.whoid IS null then c.id else t.whoid END AS whoid,
Subject,
ActivityDate,
t.OwnerID,
Status,
case when t.whoid IS null then c.Firstname else cw.Firstname END AS FirstName
FROM ENT.[Task_Salesforce_1] t
    LEFT JOIN ENT.[Account_Salesforce_4] c2 ON c2.[ID] = t.[whatid]
    LEFT JOIN ENT.[Contact_Salesforce_4] c ON c.[ID] = c2.FinServ__PrimaryContact__c
    LEFT JOIN ENT.[Contact_Salesforce_4] cw ON cw.[ID] = t.whoid
WHERE  Status='Open'
and (Subject like 'HED%'
OR Subject like 'FAM%'
OR Subject like 'HED2%'
OR Subject like 'FAM2%'
OR Subject like 'HED3%'
OR Subject like 'FAM3%'
OR Subject like 'HED4%'
OR Subject like 'FAM4%')
AND ActivityDate BETWEEN DATEADD(day,-7, convert(date, getdate())) AND convert(date, getdate())
AND ( t.whoid is not null OR c.id is not null)