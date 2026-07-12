SELECT automationcustomerkey,
       automationinstanceid,
       automationinstancestatus,
       AutomationName,
       automationinstanceendtime_utc
       
FROM   (SELECT automationcustomerkey,
               automationinstanceid,
               automationinstancestatus,
               AutomationName,
               automationinstanceendtime_utc,
               Row_number()
                 OVER (
                   partition BY automationcustomerkey
                   ORDER BY automationinstanceendtime_utc DESC) AS run_count
        FROM   [_automationinstance]) AS instances
        WHERE  run_count = 1
