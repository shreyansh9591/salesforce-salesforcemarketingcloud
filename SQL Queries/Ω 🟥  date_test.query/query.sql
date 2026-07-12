SELECT [FinServ__PrimaryOwner__c]
, [Account_Fund_Date__C]
, 1 as WelcomeQualified

from ENT.[FinServ__FinancialAccount__c_Salesforce_1]

where datediff(dd, [Account_Fund_Date__C], getdate()) <= 35
and datediff(dd, [Account_Fund_Date__C], getdate()) >= 20