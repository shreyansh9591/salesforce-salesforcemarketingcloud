/*select 
M.FinServ__Name as FAAccfromSF,
M.FinServ__Status__c as Status

from Master_Client_DE M

Left join CurrentMonthRevenueTradeDataForFinancialAccount C on M.FinServ__Name = C.account_number
where C.account_number is null*/

Select 
C.account_number as FaAccNumber,
F.name as FAAccfromSF,
C.total_equity_tss as fromcurrentmonthfile,
F.FinServ__Balance__c as BalanceFromSF,
C.account_type as AccountType

from CurrentMonthRevenueTradeDataForFinancialAccount C
Join Master_Client_DE M on C.account_number = M.FinServ__Name 
Join ent.FinServ__FinancialAccount__c_Salesforce_1 F on C.account_number = F.name


/* Select 
C.account_number as FaAccNumber,
F.name as FAAccfromSF,
C.total_equity_tss as fromcurrentmonthfile,
F.FinServ__Balance__c as BalanceFromSF,
C.account_type as AccountType

from CurrentMonthRevenueTradeDataForFinancialAccount C
Join ent.FinServ__FinancialAccount__c_Salesforce_1 F on 
C.account_number = F.name */