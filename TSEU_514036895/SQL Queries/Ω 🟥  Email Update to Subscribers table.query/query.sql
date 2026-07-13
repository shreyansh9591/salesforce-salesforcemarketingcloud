/* ================================================================
   QUERY: Email Mismatch — All Subscribers vs. Synchronized Contact
   TARGET: Temporary / Audit Data Extension
   PURPOSE: Identify subscribers whose All Subscribers email address
            no longer matches the current email on the contact record.
   ================================================================ */

SELECT
    sub.SubscriberKey,
    sub.EmailAddress            AS AllSubscribers_Email,
    cnt.PersonEmail             AS Contact_Email,       
    sub.Status                  AS SubscriberStatus

FROM
    ent._Subscribers            sub 
    
    INNER JOIN
    ENT.[Account_Salesforce_7]      cnt  
    ON sub.SubscriberKey = cnt.PersoncontactId  

WHERE
    
    LOWER(LTRIM(RTRIM(sub.EmailAddress)))
        <>
    LOWER(LTRIM(RTRIM(cnt.PersonEmail)))

    AND sub.EmailAddress    IS NOT NULL
    AND cnt.PersonEmail IS NOT NULL