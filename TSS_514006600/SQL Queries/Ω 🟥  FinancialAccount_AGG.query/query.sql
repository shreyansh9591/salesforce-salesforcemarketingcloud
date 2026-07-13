SELECT a.[FinServ__PrimaryOwner__c] as accountid,
MIN(a.Pro_Status__c+0) as Pro_Status__c,
Max(case when Options_Level__c = 'Not Approved' then 0 else Options_Level__c end) as Options_Level__c,
SUM(isnull(total_trades,0)) as Number_Trades,
AVG(isnull(total_trades, 0)) as Average_Monthly_Trades ,
Max(f.last_trade_date_options) as last_trade_date_options, 
Max(f.last_trade_date_futures) as last_trade_date_futures ,
Max(f.last_trade_date_equities) as last_trade_date_equities,
SUM(isnull(total_equity_tss,0)) as total_equity,
SUM(isnull(total_cash,0)) as total_cash,
SUM(isnull(a.Total_Revenue__c,0)) as total_revenue


FROM ENT.[FinServ__FinancialAccount__c_Salesforce_1] a
    LEFT JOIN PreviousMonthRevenueTradeDataForFinancialAccount pm ON pm.account_number = a.[Name]
    LEFT JOIN MarketingCloud_FinancialAccounts_Data f ON f.account_number = a.[Name]
GROUP BY [FinServ__PrimaryOwner__c]