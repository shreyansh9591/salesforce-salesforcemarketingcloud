select

rtrim(left(coalesce(CAST(account_ID as char(255)),'<null>'), 255)) as account_ID, rtrim(left(coalesce(CAST(fs.ID as char(255)),'<null>'), 255)) as ID, rtrim(left(coalesce(CAST(fs.Account_Fund_Date__C as char(255)),'<null>'), 255)) as Account_Fund_Date__C, rtrim(left(coalesce(CAST(row_number() over (partition by account_id order by newId()) as char(255)),'<null>'), 255)) as rn from [Welcome Crypto Test] a

LEFT JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs
    ON a.[account_ID] = fs.[FinServ__PrimaryOwner__c]
    