--3451. Find Invalid IP Addresses
select ip, count(*) as invalid_count from logs 
where case when regexp_like(ip, '^(0|[1-9][0-9]*)(\.(0|[1-9][0-9]*)){3}$') 
and to_number(regexp_substr(ip, '[^.]+', 1, 1)) between 0 and 255 
and to_number(regexp_substr(ip, '[^.]+', 1, 2)) between 0 and 255 
and to_number(regexp_substr(ip, '[^.]+', 1, 3)) between 0 and 255 
and to_number(regexp_substr(ip, '[^.]+', 1, 4)) between 0 and 255 then 1 else 0 end = 0 
group by ip order by invalid_count desc, ip desc