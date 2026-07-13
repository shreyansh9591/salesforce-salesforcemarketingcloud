select top 5000000 s.SubscriberKey, s.EmailAddress
from _Subscribers s join [Duplicate Emails] de on de.EmailAddress = s.EmailAddress
order by s.EmailAddress Desc