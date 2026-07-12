select A.PersonContactId as PersonContactId from [Sec Opt out in SF] A
left join [AllUnSubscribers with AccID] B
ON A.PersonContactId = B.Subscriberkey 
where B.Subscriberkey = null