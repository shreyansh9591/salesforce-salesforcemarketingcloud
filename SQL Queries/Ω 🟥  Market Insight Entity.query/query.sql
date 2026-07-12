Select FirstName, LastName, MasterRecordId, OwnerId, ParentId, PersonEmail, Account_ID, PersonIndividualId, RecordTypeId, Name, Type, Customer_ID__pc, Domestic_or_International__pc, FinServ__IndividualId__pc, FinServ__IndividualType__pc, Industry__pc, LastModifiedBy__pc, No_More_Business__pc, Region__pc, Relationship_Manager__c, Relationship_Manager__pc, Securities_and_International_Opt_Out__pc, TS_Customer_Segment__pc, TS_Customer_Type__pc, TS_Sec_Business_Line__pc, VIP_Level__pc, YCT_Courses__pc, YCT_Customer_Segment__pc, YCT_Opt_Out__pc, PersonContactId, PersonHasOptedOutOfEmail, PersonMailingCountry
FROM ENT.[Account_Salesforce_4] a
JOIN [External_Market_insghts_Upload_Entities] mi
ON mi.[Account_ID] = a.[ID]
