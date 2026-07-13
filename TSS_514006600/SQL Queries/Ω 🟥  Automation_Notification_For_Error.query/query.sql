SELECT
  A.automationcustomerkey,
  B.[Key],
  Name,
  A.automationinstancestatus as Status
FROM
  [All Automation Instance Status] A
JOIN [Automation_Notification_For_Error] B
on A.automationcustomerkey = B.[Key]
WHERE A.automationinstancestatus = 'Error'
