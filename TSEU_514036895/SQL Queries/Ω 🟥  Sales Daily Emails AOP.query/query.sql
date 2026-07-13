SELECT t.ID as TaskID,
case when t.whoid IS null then c.id else t.whoid END AS ContactID,
case when t.whoid IS null then c.id else t.whoid END AS whoid,
Subject,
ActivityDate,
t.OwnerID,
Status,
case when t.whoid IS null then c.Firstname else cw.Firstname END AS FirstName
FROM ENT.[Task_Salesforce_3] t
    LEFT JOIN ENT.[Account_Salesforce_7] c2 ON c2.[ID] = t.[whatid]
    LEFT JOIN ENT.[Contact_Salesforce_7] c ON c.[ID] = c2.FinServ__PrimaryContact__c
    LEFT JOIN ENT.[Contact_Salesforce_7] cw ON cw.[ID] = t.whoid
WHERE  Status='Open'

and  
  ( c2.Business_Line_TS_Europe__c  = 'True'
    OR c.Business_Line_TS_Europe__c   = 'True' 
    OR cw.Business_Line_TS_Europe__c  = 'True')
    
and (Subject like 'AOPTEST1%'
OR Subject like 'AOPTEST2%' 
OR Subject like 'AOPTESTF%'
OR Subject like 'AOPA%'
OR Subject like 'AOPB%'
OR Subject like 'AOPC%')
AND ActivityDate BETWEEN DATEADD(day,-7, convert(date, getdate())) AND convert(date, getdate())
AND ( t.whoid is not null OR c.id is not null)