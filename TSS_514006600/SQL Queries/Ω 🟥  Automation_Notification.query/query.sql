SELECT
  [Key],
  Name,
  Status
FROM
  Automation_Notification_For_Status
WHERE
  Status = 'Inactive trigger'
OR
  Status = 'Paused'