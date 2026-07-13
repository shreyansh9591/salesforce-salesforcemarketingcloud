Select distinct k.personcontactid , k.emailaddress, k.firstname, k.lastname, m.Last_Equities_Options_Trade_Date 
from [12-14 Options Clients - Never Traded Options] k 
    left join  [Options-Enabled Clients Who Never Placed an Options Trade] o
                    on k.personcontactid = o.personcontactid
    join Master_Client_DE m on m.personcontactid = k.personcontactid
where o.personcontactid is null
and m.[Options_Level__c] not in ( '1' )
and m.Last_Equities_Options_Trade_Date is not null