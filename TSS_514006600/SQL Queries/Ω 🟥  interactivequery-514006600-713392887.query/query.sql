SELECT   rtrim(left(coalesce(CAST(a.PersonEmail as char(255)),'<null>'), 255)) as PersonEmail, rtrim(left(coalesce(CAST('1' as char(255)),'<null>'), 255)) as t from Master_Prospect_DE a inner join Master_Client_DE b
on a.PersonEmail = b.PersonEmail
union
SELECT  a.PersonEmail,'2' as t from Master_Prospect_DE a inner join 	Master_Winback_DE b
on a.PersonEmail = b.PersonEmail
union
SELECT   a.PersonEmail,'3' as t from Master_Client_DE  a inner join 	Master_Winback_DE b
on a.PersonEmail = b.PersonEmail
