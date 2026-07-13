select EmailAddress from _Subscribers
group by EmailAddress
having count(EmailAddress) > 1