Select i.Lead_and_Referral__c LeadID, 
    a.email  email,
    a.name as [Customer Name], 
    s.name as surveyname,
    q.question__c  SurveyQuestion,
     isnull (Answer__c, q.answer_Text__c) as SurveyResponse,
    q.Answer_Rating__c SurveyResponse_Number,
    i.Status__c InviteStatus,
    i.Invitation_Link__c InvitationLink,
    i.id  SurveyInviteID,
    q.Answer_Rating__c Rating,
    q.createdDate as ResponseDate,
    i.createdDate as InvitationDate
    
FROM ent.FormStack_Survey__c_Salesforce s
    INNER JOIN ENT.[Formstack_Survey_Invite__c_Salesforce] i ON s.id = i.Formstack_Survey__c
    INNER JOIN ent.[Lead_Salesforce_3] a ON a._ContactKey = i.Lead_and_Referral__c
    LEFT OUTER JOIN ent.[Formstack_Survey_Response__c_Salesforce] r on i.id = r.Formstack_Survey_Invite__c
    LEFT OUTER JOIN ent.[Formstack_Question_Response__c_Salesforce] q on r.id = q.Formstack_Survey_Response__c
    LEFT OUTER JOIN ent.[Formstack_Question_Choice__c_Salesforce] c on q.id = c.Formstack_Question_Response__c


