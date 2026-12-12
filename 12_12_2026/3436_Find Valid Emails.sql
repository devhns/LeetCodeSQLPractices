--3436. Find Valid Emails
SELECT user_id, email
FROM Users
WHERE REGEXP_LIKE(email, '^[a-zA-Z0-9_]+@[a-zA-Z]+\.com$')
--metnin basindan itibaren az,AZ,00,_kontrolü
--@ bi adet geçmeli, peþinden gelenler yalnýzca harf olabilir
--+.comdan önceki kurallardan en az 1 örnek gelmeli, gelmezse olmaz
--\.com .com ile devam etmeli. sadece . koymak herhangi bir karekter demektir, \. olmalý noktayý temsil etmek için
ORDER BY user_id ASC;
