SELECT PersonContactId, COUNT(*) AS RecordCount
FROM [0626 Master DE - Mobile charting enhancement]
GROUP BY PersonContactId
HAVING COUNT(*) > 1