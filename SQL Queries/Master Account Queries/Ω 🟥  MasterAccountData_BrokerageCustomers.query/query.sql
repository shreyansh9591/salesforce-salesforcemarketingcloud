SELECT 
        a.[BillingCity],
        a.[BillingCountry],
        a.[BillingPostalCode],
        a.[BillingState],
        a.[BillingStreet],
        /*a.[Business_Line_TS_Securities__c],*/
        a.[CreatedById],
        a.[FinServ__PrimaryContact__c],
        a.[FinServ__ReferredByContact__c],
        a.[FinServ__ReferredByContact__pc],
        a.[FinServ__ReferredByUser__c],
        a.[FinServ__ReferredByUser__pc],
        a.[FirstName],
        a.[ID] AS [Account_ID],
        a.[IsPersonAccount],
        a.[LastModifiedById],
        a.[LastName],
        a.[MasterRecordId],
        a.[OwnerId],
        a.[ParentId],
        a.[PersonContactId],
        a.[PersonEmail],
        a.[PersonHasOptedOutOfEmail],
        a.[PersonIndividualId],
        a.[RecordTypeId],
        a.[Name],
        a.[Type],
        a.[Asset_Classes_for_Accounts__pc],
        a.[Business_Line_TS_International__pc],
        a.[Business_Line_TS_Securities__pc],
        a.[Contact_Created_on__pc],
        a.[FinServ__ContactPreference__pc],
        a.[CreatedBy__pc],
        a.[CreatedDate],
        a.[FinServ__CreatedFromLead__pc],
        a.[Customer_ID__pc],
        a.[Domestic_or_International__pc],
        a.[DynamicsId__pc],
        a.[FinServ__IndividualId__pc],
        a.[FinServ__IndividualType__pc],
        a.[Industry__pc],
        a.[LastModifiedBy__pc],
        a.[No_More_Business__pc],
        a.[Region__pc],
        a.[Relationship_Manager__c],
        a.[Relationship_Manager__pc],
        a.[Securities_and_International_Opt_Out__pc],
        'Brokerage' as [TS_Customer_Segment__pc],
        a.[TS_Customer_Type__pc],
        a.[TS_Sec_Business_Line__pc],
        a.[VIP_Level__pc],
        a.[YCT_Courses__pc],
        a.[YCT_Customer_Segment__pc],
        a.[YCT_Opt_Out__pc],
        a.[Email_Validation_Status__c],
        a.[Email_Validation_Date__c],
        fs.[Account_Closed_Date__c],
        fs.[Account_Fund_Date__c],
        fs.[Account_Type__c],
        fs.[Application__c],
        fs.[Application_Approval_Date__c],
        fs.[Asset_Class__c],
        fs.[Brokerage_Account__c],
        fs.[Created_By__c],
        fs.[CreatedBy__c],
        fs.[Crypto_Account_Enabled__c],
        fs.[EQ__c],
        fs.[FinServ__AssetRebalance__c],
        fs.[FinServ__Household__c],
        fs.[FinServ__JointOwner__c],
        fs.[FinServ__PrimaryOwner__c],
        fs.[Last_Modified_By__c],
        fs.[Linking_Rep_ID__c],
        fs.[Name] AS FinServ__Name,
        fs.[Opportunity__c],
        fs.[Id] AS FinServ__Id,
        fs.[Option_Trades__c],
        case when fs.[Asset_Class__c] = 'Equities' AND  fs.[Options_Level__c] <>  'Not Approved' then 1
            when fs.[Asset_Class__c] = 'Equities' AND  fs.[Options_Level__c] =  'Not Approved' then 0
            when fs.[Asset_Class__c] = 'Futures' AND  fs.[Platform__c] =  'Tradestation' then 0
            when fs.[Asset_Class__c] = 'Futures' AND  fs.[Platform__c] in  ('Futures Plus (TT)') then 1
            else fs.[Options_Enabled__c] end as [Options_Enabled__c],
        fs.[Options_Level__c],
        fs.[Owner_Email__c],
        fs.[OwnerID] AS FinServ__OwnerId,
        fs.[FinServ__Status__c],
        fs.[Run_Rate_Status__c],
        fs.[RunRate_Status_Date__c],
        fs.[Sales_Rep__c],
        fs.[CreatedByID] AS FinServ__CreatedByID,
        fs.[CreatedDate] AS FinServ__CreatedDate,
        fs.[RecordTypeId] AS FinServ__RecordTypeId,
        fs.[LastModifiedById] AS FinServ__LastModifiedById,
        r.[Is_MiFID__C],
        r.[AllowCrypto__C],
        r.[CountryRestrictions__c],
        r.[RegionRestriction__c], 
        a.[PersonMailingCountry],
        fs.[FinServ__Balance__c] as Balance,
        /*td.[total_equity_tss] as Balance,*/
        fs.Fully_Paid_Lending__c,
        fs.Options_Approved__c,
        fs.Division__c,
        fs.Business_Line_TS_Securities__c,
        fs.Business_Line_TS_Europe__c,
        a.PersonMailingState,
        sums.last_trade_date_equities as Last_Equities_Trade_Date,
        sums.last_trade_date_futures as Last_Futures_Trade_Date,
        sums.last_trade_date_futures_options as Last_Futures_Options_Trade_Date,
        sums.last_trade_date_equities_options as Last_Equities_Options_Trade_Date,
        Agg.Options_Enabled_Client as Options_Enabled_Client,
        

        /* for global Last_Trade_Date */
        ( SELECT    MAX(LastTradeDate) as  max_date
          FROM      ( SELECT    sums.last_trade_date_equities AS LastTradeDate
                      UNION
                      SELECT    sums.last_trade_date_futures AS LastTradeDate
                      UNION
                      SELECT    sums.last_trade_date_futures_options AS LastTradeDate
                      UNION
                      SELECT    sums.last_trade_date_equities_options AS LastTradeDate
                    ) a
        ) Last_Trade_Date 
        
        
FROM ENT.[Account_Salesforce_4] a
    JOIN ENT.[FinServ__FinancialAccount__c_Salesforce_1] fs ON (a.[ID] = fs.[FinServ__PrimaryOwner__c]
                            AND fs.FinServ__Status__c = 'Completed' )
                            
    LEFT JOIN ENT.[Region__c_Salesforce_1] r  ON ( r.[ID] = a.[Region_Id__pc])
    LEFT JOIN (select max(last_trade_date_equities) as last_trade_date_equities, 
                max(last_trade_date_futures) as last_trade_date_futures,
                max(case when fr.asset_class__c = 'Futures' then last_trade_date_options end) as last_trade_date_futures_options,
                max(case when fr.asset_class__c = 'Equities' then last_trade_date_options end) as last_trade_date_equities_options,
                fr.[FinServ__PrimaryOwner__c] as groupowner
            from ENT.MarketingCloud_FinancialAccounts_Data eq 
                inner join ENT.[FinServ__FinancialAccount__c_Salesforce_1] fr  ON fr.name = eq.account_number
            group by fr.[FinServ__PrimaryOwner__c] ) sums ON sums.groupowner = a.[ID]
            
    /* set Option Enabled for any of the Brokerage Accounts that belong to options_level__c = 1 to 5 (CRM-12176) */ 
    LEFT JOIN (select      
                Case when max(TRY_CAST(ft.options_level__c AS int) ) > 0 then 'True' else 'False' end  as Options_Enabled_Client,
                ft.[FinServ__PrimaryOwner__c] as groupowner
            from ENT.[FinServ__FinancialAccount__c_Salesforce_1] ft 
            where ft.FinServ__Status__c = 'Completed'
            group by ft.[FinServ__PrimaryOwner__c] ) Agg ON Agg.groupowner = a.[ID] 
    
            
WHERE [Securities_and_International_Opt_Out__pc] = 'False'
AND a.[PersonHasOptedOutOfEmail] = 'False'
AND a.[No_More_Business__pc] = 'False'
AND r.[CountryRestrictions__c] IS NULL
AND a.[IsPersonAccount] = 'True'
AND a.[PersonContactId] IS NOT NULL
AND a.[PersonEmail] IS NOT NULL
AND r.[Is_MiFID__C] != 1
AND a.Business_Line_TS_Europe__c = 'False'