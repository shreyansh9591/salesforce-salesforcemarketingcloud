Select PersonContactId as subscriberkey , PersonEmail as EmailAddress ,
'Unsubscribed' as Status
from ent.Account_Salesforce_4 where Securities_and_International_Opt_Out__pc  = 'true'