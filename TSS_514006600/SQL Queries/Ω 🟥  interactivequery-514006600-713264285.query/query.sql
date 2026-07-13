select rtrim(left(coalesce(CAST(contactid as char(255)),'<null>'), 255)) as contactid, rtrim(left(coalesce(CAST(email as char(255)),'<null>'), 255)) as email from day_4
where contactid not in (select contactid from day_2)
and contactid not in (select contactid from day_1)
and contactid not in (select contactid from day_3)