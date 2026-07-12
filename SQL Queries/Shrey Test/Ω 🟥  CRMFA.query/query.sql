select a.Division__c, a.trad_pldivision, a.RN, ap.DynamicsId__c, ap.Id, a.Crm_DynamicsId__c from FA_CRM a

inner join ent.FinServ__FinancialAccount__c_Salesforce_1 ap on ap.DynamicsId__c = a.Crm_DynamicsId__c
 