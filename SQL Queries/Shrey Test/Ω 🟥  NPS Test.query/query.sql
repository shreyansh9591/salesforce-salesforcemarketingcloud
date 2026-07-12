Select A.PersonContactId as PersonContactId , 
A.FinServ__Id as FinServ__Id,
A.Account_ID as Account_ID,
A.PersonEmail as PersonEmail

from [High and Medium-Value Clients for NPS Advocacy Survey] A

Left Join  [Test NPS 3] B on A.PersonContactId = B.PersonContactId
where B.PersonContactId = null