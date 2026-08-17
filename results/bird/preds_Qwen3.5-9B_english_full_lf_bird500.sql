SELECT count(*) , count(*) FROM customers WHERE currency = "EUR" UNION SELECT count(*) , count(*) FROM customers WHERE currency = "CZK"
SELECT t1.customerid FROM customers AS t1 JOIN yearmonth AS t2 ON t1.customerid = t2.customerid WHERE t1.segment = "LAM" AND t2.date LIKE "2012%" ORDER BY t2.consumption LIMIT 1
SELECT avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = "SME" AND T1.Date LIKE "2013%"
SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T3 ON T1.CustomerID = T3.CustomerID JOIN yearmonth AS T2 ON T1.Date = T2.Date WHERE T3.Currency = "CZK" AND T3.Currency = "EUR" AND T1.date LIKE "2012%"
SELECT DATE FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "CZK" GROUP BY DATE ORDER BY sum(T2.consumption) DESC LIMIT 1
SELECT Date FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.segment = 'SME' AND T2.date LIKE "2013%" ORDER BY T2.consumption DESC LIMIT 1
SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid JOIN customers AS T3 ON T1.customerid = T3.customerid WHERE T3.currency = "CZK" AND T1.date LIKE "2013%" AND T3.segment = "SME" INTERSECT SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid JOIN customers AS T3 ON T1.customerid = T3.customerid WHERE T3.currency = "CZK" AND T1.date LIKE "2013%" AND T3.segment = "LAM" INTERSECT SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid JOIN customers AS T3 ON T1.customerid = T3.customerid WHERE T3.currency = "CZK"
SELECT max(Consumption) , min(Consumption) , T1.segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "EUR" AND T2.date = "2012" INTERSECT SELECT max(Consumption) , min(Consumption) , T1.segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "EUR" AND T2.date = "2013"
SELECT sum(Consumption) FROM yearmonth WHERE customerid = 6 AND date BETWEEN "2013-08" AND "2013-11"
SELECT count(*) FROM gasstations WHERE country = "Czech Republic" AND segment = "discount" - (SELECT count(*) FROM gasstations WHERE country = "Slovakia" AND segment = "discount")
SELECT count(*) FROM customers WHERE segment = 'SME' AND currency = 'CZK' - count(*) FROM customers WHERE segment = 'SME' AND currency = 'EUR'
SELECT count(*) / (SELECT count(*) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = "LAM") FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = "LAM" AND T1.consumption > 46.73
SELECT count(*) / (SELECT count(*) FROM yearmonth) FROM yearmonth WHERE date LIKE "2012-02" AND consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012%"
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID WHERE T2.Date LIKE "2013-09%"
SELECT DISTINCT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Date LIKE "2013-06%"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "EUR" AND T2.consumption > 1000
SELECT T3.Description FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID JOIN products AS T3 ON T2.ProductID = T3.ProductID WHERE T1.Country = "Czech Republic"
SELECT DISTINCT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.ChainID = 11
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Country = "Czech Republic" AND T1.date > "2012/1/1"
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/24" AND T2.Time = "16:25:00"
SELECT T1.segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid WHERE T2.date = "2012/8/23" AND T2.time = "21:20:00"
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Country = "CZE" AND T1.date = "2012/8/26" AND T1.Time BETWEEN "8:00" AND "9:00"
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Amount = 548.4 AND T2.Date = "2012/8/24"
SELECT count(*) / (SELECT count(*) FROM yearmonth) * 100 FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "EUR" AND T2.date = "2012/8/25"
SELECT (Consumption2012 - Consumption2013) / Consumption2012 FROM yearmonth AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.date = "2012/8/25" AND T2.date = "2013/8/25"
SELECT count(*) / (SELECT count(*) FROM gasstations WHERE country = "SVK") FROM gasstations WHERE country = "SVK" AND segment = "premium"
SELECT sum(amount) , date FROM transactions_1k WHERE customerid = 38508 AND date LIKE "2012-01%" GROUP BY date
SELECT T1.customerid , avg(T2.price) , T1.currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid GROUP BY T1.customerid ORDER BY sum(T2.amount) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.ProductID = 5 AND T2.price > 29 AND T1.date LIKE "2012-08"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Angela" AND T2.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id JOIN major AS T4 ON T1.link_to_major = T4.major_id WHERE T3.event_name = "Women's Soccer" AND T4.major_name = "Student_Club" AND T1.t_shirt_size = "M"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.link_to_major = (SELECT major_id FROM major WHERE major_name = "Student_Club") AND T1.type = "Meeting" GROUP BY T1.event_name HAVING count(*) > 10
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 EXCEPT SELECT event_name FROM event WHERE TYPE = "fundraiser"
SELECT sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = "Vice President"
SELECT T2.first_name , T2.last_name FROM zip_code AS T1 JOIN member AS T2 ON T1.zip_code = T2.zip WHERE T1.state = "Illinois" AND T2.position = "Student_Club"
SELECT approved FROM expense WHERE expense_date = "2019-10-08" AND link_to_budget = (SELECT link_to_budget FROM expense WHERE expense_date = "2019-10-08")
SELECT avg(cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.event_id WHERE T1.link_to_member = (SELECT member_id FROM member WHERE first_name = "Elijah" AND last_name = "Allen") AND T2.event_date LIKE "9/%" OR T2.event_date LIKE "10/%"
SELECT sum(T1.spent) - (SELECT sum(T1.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = "Student_Club" AND T2.event_date LIKE "2019%") FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = "Student_Club" AND T2.event_date LIKE "2020%"
SELECT notes FROM event WHERE event_date = "2019/9/14" AND TYPE = "fundraising"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT status FROM event WHERE expense_description = "Post Cards , Posters" AND expense_date = "2019/8/20"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Brent" AND T2.last_name = "Thomason"
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "Business" AND T2.t_shirt_size = "M"
SELECT T1.department FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.position = "President"
SELECT date_received FROM income WHERE amount = 25 AND link_to_member = (SELECT member_id FROM member WHERE first_name = "Connor" AND last_name = "Hilton")
SELECT count(*) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Yearly Kickoff" AND T1.category = "Advertisement" AND T1.remaining > (SELECT max(remaining) FROM budget AS T3 JOIN event AS T4 ON T3.link_to_event = T4.event_id WHERE T4.event_name = "October Meeting" AND T3.category = "Advertisement")
SELECT sum(cost) FROM expense WHERE expense_description = "pizza"
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.phone = "809-555-3360"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.event_name = "Women's Soccer"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "School of Applied Sciences, Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = "closed" ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT link_to_event FROM budget GROUP BY link_to_event ORDER BY sum(amount) DESC LIMIT 1
SELECT sum(spent) FROM budget WHERE category = "Food"
SELECT T2.first_name , T2.last_name FROM attendance AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id GROUP BY T2.member_id HAVING count(*) > 7
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member JOIN budget AS T3 ON T2.link_to_budget = T3.budget_id JOIN event AS T4 ON T3.link_to_event = T4.event_id WHERE T4.event_name = "Yearly Kickoff" AND T3.category = "Student Government"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id ORDER BY sum(T2.amount) LIMIT 1
SELECT cost / (SELECT sum(cost) FROM expense) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "Yearly Kickoff"
SELECT source FROM income WHERE date_received LIKE "9/2019" GROUP BY source ORDER BY sum(amount) DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.link_to_major = (SELECT major_id FROM major WHERE major_name = "Physics Teaching") AND T2.department = "Student_Club"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Advertisement" ORDER BY T2.spent DESC LIMIT 1
SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id JOIN member AS T3 ON T1.link_to_member = T3.member_id WHERE T3.first_name = "Maya" AND T3.last_name = "Mclean" AND T2.event_name = "Women's Soccer"
SELECT sum(cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T3.event_id = T2.link_to_event WHERE T3.event_name = "September Speaker" AND T1.expense_description = "Posters"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = "closed" AND T2.amount - T2.spent < 0 ORDER BY T2.spent - T2.amount DESC LIMIT 1
SELECT T2.expense_description , sum(T2.cost) FROM budget AS T1 JOIN expense AS T2 ON T1.budget_id = T2.link_to_budget WHERE T1.link_to_event = "October Meeting" AND T2.approved = "yes" GROUP BY T2.expense_description
SELECT category FROM budget WHERE link_to_event = "April Speaker" ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v" GROUP BY T1.member_id
SELECT expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Sacha" AND T2.last_name = "Harrison"
SELECT category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215"
SELECT T2.last_name , T1.department , T1.college FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "Environmental Engineering"
SELECT T2.category FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.location = "MU 215" AND T1.type = "guest speaker" AND T2.spent = 0
SELECT count(*) / (SELECT count(*) FROM income WHERE amount = 50 AND source = "Student_Club") FROM income WHERE amount = 50 AND source = "Student_Club" AND T1.t_shirt_size = "Medium"
SELECT event_name FROM event WHERE TYPE = "game" AND status = "closed" AND event_date BETWEEN "3/15/2019" AND "3/20/2020"
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > ( SELECT avg(cost) FROM expense )
SELECT T1.first_name , T1.last_name , sum(cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member JOIN budget AS T3 ON T2.link_to_budget = T3.budget_id WHERE T3.category = "Water" OR T3.category = "Veggie tray" OR T3.category = "Supplies" GROUP BY T1.first_name , T1.last_name
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = "9/9/2019"
SELECT admission , count(*) FROM patient WHERE sex = 'M' GROUP BY admission
SELECT count(*) FROM patient WHERE sex = 'F' AND birthday > 1930
SELECT count(*) / (SELECT count(*) FROM patient WHERE diagnosis = 'SLE') FROM patient WHERE diagnosis = 'SLE' AND admission = 'OP'
SELECT T1.Date FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = 30609
SELECT T1.id , T1.sex , T1.birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T2.LDH > 240
SELECT T1.id , T2.age FROM patient AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T2.pt > 14
SELECT T1.id , T1.sex , T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.id = T2.id WHERE T2.thrombosis = 1
SELECT count(*) FROM patient WHERE sex = 'F' AND admission = 'Outpatient' AND birthday LIKE "1997%"
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.thrombosis = 1 AND T2."Examination Date" LIKE "1997/%" AND T1.sex = "F"
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.date , T2.age FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T2.Diagnosis = "SJS" ORDER BY T2.birthday LIMIT 1
SELECT count(*) , sex FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.ua > 420 GROUP BY T1.sex
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.birthday > "1993-12-31" AND T2."Examination Date" BETWEEN "1990-01-01" AND "1993-12-31"
SELECT T1.age , T2.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID ORDER BY T2.HGB DESC LIMIT 1
SELECT aCL IgG , aCL IgM FROM Examination WHERE Examination Date = "1993/11/12" AND ID IN (SELECT ID FROM Patient WHERE Diagnosis = "SLE" AND Birthday = "1994/2/19")
SELECT (T1.T-CHO - T2.T-CHO) / T2.T-CHO FROM Laboratory AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T1.date = "1981/12/1" AND T2.date = "1981/11/1"
SELECT T1.id FROM Examination AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T2.GPT > 30 AND T2.ALB < 4 AND T1."Examination Date" BETWEEN "1987/7/6" AND "1996/1/31"
SELECT count(*) FROM examination WHERE thrombosis = 2 AND ana pattern = 'S' AND aCL IgM > (SELECT avg(aCL IgM) FROM examination) * 1.2
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.admission = 'OP' AND T2.date LIKE "1991-10-%" AND T2.T-BIL >= 3.4 AND T2.T-BIL <= 20.5
SELECT avg(T1.ALB) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.sex = "F" AND T2.Diagnosis = "SLE" AND T1.PLT > 400
SELECT count(*) FROM patient WHERE diagnosis = "APS" AND sex = "F"
SELECT count(*) / (SELECT count(*) FROM patient WHERE birthday LIKE "1980%" AND diagnosis = "RA") FROM patient WHERE birthday LIKE "1980%" AND diagnosis = "RA" AND sex = "F"
SELECT CRIT FROM Laboratory WHERE ID = 57266 AND UA > 420
SELECT id FROM patient WHERE sex = 'M' INTERSECT SELECT id FROM laboratory WHERE gpt > 40
SELECT T2.Diagnosis FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.GPT > 40 ORDER BY T2.Birthday
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.UN >= 40 AND T2.UN <= 60
SELECT T2.sex , T1.T-BIL FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T1.T-BIL > 1.73 GROUP BY T2.sex
SELECT avg(T2.age) FROM patient AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.T-CHO > 5.16
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T1.TG > 150 AND T2.birthday < "1974-03-20"
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T1.birthday BETWEEN 1936 AND 1956 AND T2.CPK > 200
SELECT T1.id , T1.sex , T1.age FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.GLU > 100 AND T2.T-CHO < 200
SELECT T1.id , T1.sex , T1.birthday , T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T2.RBC < 4
SELECT id , sex FROM patient WHERE diagnosis = "SLE" INTERSECT SELECT id , sex FROM patient WHERE HGB >= 110 ORDER BY birthday ASC LIMIT 1
SELECT T1.id , T1.age FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T2.HCT > 45 GROUP BY T1.id HAVING count(*) >= 2
SELECT count(*) , count(*) FROM Laboratory WHERE PLT < 150 OR PLT > 450
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.birthday LIKE "1984%" AND T2.PLt BETWEEN 100 AND 400
SELECT count(*) / (SELECT count(*) FROM patient WHERE birthday < date("now", "-55 years") AND sex = "F") FROM patient WHERE birthday < date("now", "-55 years") AND sex = "F" AND got > 120
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.WBC BETWEEN 4 AND 10 AND T2.FG > 200
SELECT count(*) FROM Laboratory WHERE IGG > 1400
SELECT count(*) FROM Laboratory AS T1 JOIN Examination AS T2 ON T1.id = T2.id WHERE T1.IGG < 16 AND T2.symptoms = 1
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.birthday > "1990/1/1" AND T1.IGA = "Normal"
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGM > 160 GROUP BY T1.Diagnosis ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CRP = "Abnormal" AND date NOT IN (SELECT date FROM Laboratory WHERE CRP = "Normal")
SELECT count(*) FROM Laboratory WHERE CRE > 1.1 AND date < "1970-01-01"
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.admission = "Inpatient" AND T2.RNP = "Negative"
SELECT count(*) FROM examination WHERE sm = "Negative" AND thrombosis = 0
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.sex = "F" AND T2.symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms = "None" AND T2.Symptoms =
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.CENTROMEA = 'Negative' AND T2.SSB = 'Negative' AND T1.sex = 'M'
SELECT min(birthday) FROM patient WHERE diagnosis = "abnormal level of glutamic oxaloacetic transaminase"
SELECT count(*) FROM Laboratory AS T1 JOIN Examination AS T2 ON T1.id = T2.id WHERE T1.CPK = "Normal" AND T2.RVVT = "Positive"
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 GROUP BY T2.league_id ORDER BY sum(T2.home_team_goal + T2.away_team_goal) DESC LIMIT 1
SELECT T1.team_long_name FROM Team AS T1 JOIN MATCH AS T2 ON T1.team_api_id = T2.away_team_api_id WHERE T2.season = 2010 AND T2.away_team_goal > T2.home_team_goal AND T2.league_id = (SELECT id FROM League WHERE country_id = (SELECT id FROM Country WHERE name = 'Scotland') AND name = 'Premier League') GROUP BY T2.away_team_api_id ORDER BY count(*) DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 AND T2.home_team_goal = T2.away_team_goal GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 1
SELECT T1.player_name , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height , T1.birthday , T1.weight , T1.height ,
SELECT T1.name , count(*) FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed > 50 AND buildUpPlaySpeed < 60
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date = "2012")
SELECT count(*) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.preferred_foot = "left" AND T1.birthday LIKE "1987%" AND T1.birthday LIKE "1992%"
SELECT avg(long_shots) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 GROUP BY T1.player_api_id ORDER BY avg(T2.heading_accuracy) DESC LIMIT 10
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2009/2010" GROUP BY T1.id HAVING avg(home_team_goal) > avg(away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970%/%"
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date LIKE "2011%"
SELECT avg(home_team_goal) FROM MATCH AS T1 JOIN country AS T2 ON T1.country_id = T2.id WHERE T2.name = "Poland" AND T1.season = "2010/2011"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id GROUP BY T1.player_api_id ORDER BY avg(T2.finishing) DESC LIMIT 1
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date LIKE "201%"
SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 ON T1.date = T2.date JOIN MATCH AS T3 ON T1.date = T3.date AND T1.player_api_id = T3.home_player_X11 JOIN MATCH AS T4 ON T2.date = T4.date AND T2.player_api_id = T4.away_player_X11 JOIN Player AS T5 ON T3.home_player_X11 = T5.player_api_id JOIN Player AS T6 ON T4.away_player_X11 = T6.player_api_id WHERE T5.player_name = "Abdou Diallo" AND T6.player_name = "Aaron Appindangoye"
SELECT player_name FROM Player WHERE birthday < "1990-01-01"
SELECT player_name FROM Player ORDER BY weight DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = "left" INTERSECT SELECT count(*) FROM MATCH
SELECT count(*) FROM MATCH WHERE date < "1986" AND home_player_Y4 = 1 AND away_player_Y4 = 1
SELECT DISTINCT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volley > 70 INTERSECT SELECT DISTINCT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.dribbling > 70
SELECT count(*) FROM MATCH AS T1 JOIN LEAGUE AS T2 ON T1.league_id = T2.id WHERE T2.name = "Belgium Jupiler League" AND T1.date LIKE "2009-04%"
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2008/2009" GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 1
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ariel Borysiuk" - (SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Paulin Puel")
SELECT avg(overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , chanceCreationPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_fifa_api_id = T2.team_fifa_api_id WHERE T2.team_long_name = "Ajax"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.overall_rating = 77 AND T2.date = "2016/6/23" ORDER BY T1.birthday ASC LIMIT 1
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Mooy" AND T1.date = "2016/2/4"
SELECT attacking_work_rate FROM Player_Attributes WHERE player_fifa_api_id = (SELECT player_fifa_api_id FROM Player WHERE player_name = "Francesco Migliore") AND date = "2015/5/1"
SELECT date FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = "Kevin Constant") AND crossing = (SELECT max(crossing) FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = "Kevin Constant")) ORDER BY date ASC LIMIT 1
SELECT buildUpPlayPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "FC Lorient" AND T1.date = "2010/2/22"
SELECT defenceAggressionClass FROM Team_Attributes WHERE defenceAggression > 60 AND team_long_name = "Hannover 96" AND date = "2015/9/10"
SELECT avg(overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date BETWEEN "2007/2/22" AND "2016/4/21"
SELECT preferred_foot , overall_rating FROM Player_Attributes WHERE date = "2013/7/12" AND player_api_id = 19189 UNION SELECT preferred_foot , overall_rating FROM Player_Attributes WHERE date = "2013/7/12" AND player_api_id = 19190
SELECT player_name FROM Player ORDER BY weight DESC LIMIT 1
SELECT player_name FROM Player ORDER BY weight DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN MATCH AS T2 ON T1.player_api_id = T2.home_player_X1 WHERE T2.home_player_X1 = 1
SELECT T1.team_short_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.buildUpPlayPassing = "safe"
SELECT count(*) FROM Player WHERE player_name LIKE "Aaron%" AND birthday > "1990-12-31"
SELECT T1.jumping - T2.jumping FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.overall_rating = 6 AND T2.overall_rating = 23
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = "right" ORDER BY potential LIMIT 4
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = "left" AND attacking_work_rate = "High" ORDER BY crossing DESC LIMIT 1
SELECT home_team_goal , away_team_goal FROM MATCH AS T1 JOIN league AS T2 ON T1.league_id = T2.id WHERE T1.date = "2008-09-24" AND T2.name = "Belgian Jupiler League"
SELECT defenceDefenderLineClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "KSV Cercle Brugge"
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2015-2016" GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 4
SELECT T1.team_long_name FROM Team AS T1 JOIN MATCH AS T2 ON T1.team_api_id = T2.away_team_api_id ORDER BY T2.away_team_goal DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT count(*) FROM Player WHERE weight < 180 INTERSECT SELECT DISTINCT player_api_id FROM Player_Attributes WHERE overall_rating > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid JOIN status AS T4 ON T2.statusid = T4.statusid WHERE T3.round = 20 AND T4.status = "Eliminated in Q1"
SELECT T1.surname FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = (SELECT raceid FROM races WHERE round = 19 AND YEAR = 2022) ORDER BY T2.milliseconds LIMIT 1
SELECT T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany"
SELECT lat , lng FROM circuits WHERE circuitref = "Australian Grand Prix"
SELECT lat , lng FROM circuits WHERE circuitref = "Abu Dhabi Grand Prix"
SELECT q1 FROM qualifying AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid WHERE T2.forename = "Bruno" AND T1.qualifyid = 354
SELECT T1.number FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.q3 = "0:01:54" AND T2.raceid = 903
SELECT count(*) FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = "Bahrain Grand Prix" AND YEAR = 2007) AND statusId != 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.round = 592 ORDER BY T1.dob LIMIT 1
SELECT T1.url FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T2.time = "0:01:27" AND T2.raceid = 161
SELECT location , lat , lng FROM circuits WHERE circuitref = "Malaysian Grand Prix"
SELECT T1.url FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.round = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.q3 = "1:33" AND T2.position = 45
SELECT T1.url FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year WHERE T2.round = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.round = 872 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid ORDER BY T2.fastestlapspeed DESC LIMIT 1
SELECT avg(T1.fastestlapspeed) , avg(T2.fastestlapspeed) FROM results AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid - 1 WHERE T1.driverid = (SELECT driverid FROM drivers WHERE forename = "Paul" AND surname = "di Resta") AND T1.grid = 853
SELECT count(*) , count(*) - count(DISTINCT statusId) FROM results WHERE raceId IN (SELECT raceId FROM races WHERE date = "1983/7/16")
SELECT name FROM races WHERE date LIKE "1950%"
SELECT T1.forename , T1.surname , sum(T2.points) FROM drivers AS T1 JOIN driverstandings AS T2 ON T1.driverid = T2.driverid GROUP BY T1.driverid ORDER BY sum(T2.points) DESC LIMIT 1
SELECT T1.forename , T1.surname , T3.name , T2.milliseconds FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid ORDER BY T2.milliseconds LIMIT 1
SELECT avg(T1.milliseconds) FROM laptimes AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid AND T1.driverid = T2.driverid JOIN races AS T3 ON T3.raceid = T2.raceid JOIN drivers AS T4 ON T4.driverid = T2.driverid WHERE T4.forename = "Lewis" AND T4.surname = "Hamilton" AND T3.year = 2009 AND T3.name = "Malaysian Grand Prix"
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T1.driverid = T3.driverid WHERE T3.forename = "Hamilton" AND T2.year >= 2010 AND T1.position != 1
SELECT T1.forename , T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverstandings AS T2 ON T1.driverid = T2.driverid GROUP BY T1.driverid ORDER BY count(*) DESC LIMIT 1
SELECT forename , surname , dob FROM drivers WHERE nationality = "Japanese" ORDER BY dob DESC LIMIT 1
SELECT T1.name , T2.name , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T1.date LIKE "2005-09%"
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Michael" AND T3.surname = "Schumacher" AND T2.fastestlap = 1
SELECT T1.name , T2.points FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T2.position ORDER BY T2.position LIMIT 1
SELECT count(*) / (SELECT count(*) FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany") * 100 FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "European Grand Prix"
SELECT lat , lng FROM circuits WHERE circuitref = "Silverstone"
SELECT circuitref FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob ASC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND T3.year = 2007 AND T2.position = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T2.position ASC LIMIT 1
SELECT fastestLapSpeed FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year = 2009 AND T2.name = "Spanish Grand Prix" ORDER BY fastestLapSpeed DESC LIMIT 1
SELECT T1.rank FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T1.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" AND T2.name = "Chinese Grand Prix" AND T2.year = 2008
SELECT T1.time FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year = 2008 AND T2.name = "Austrian Grand Prix" AND T1.position = 2
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year = 2008 AND T2.name = "Chinese Grand Prix" INTERSECT SELECT count(*) FROM results
SELECT (1 - (SELECT max(POINTS) - min(POINTS) FROM results WHERE raceId = (SELECT raceId FROM races WHERE YEAR = 2008 AND name = "Australian Grand Prix") ORDER BY positionOrder LIMIT 1)) * 100
SELECT count(*) FROM circuits WHERE country = "Australia" AND location = "Adelaide"
SELECT max(T1.points) FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 291 AND T2.points = 0
SELECT count(*) FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid WHERE T1.nationality = "Japanese" AND T2.points = 0
SELECT count(*) , count(*) - count(DISTINCT statusId) FROM results AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid JOIN status AS T3 ON T1.statusid = T3.statusid WHERE T2.nationality = "Japanese" AND T3.status = "Finished" AND T1.year BETWEEN 2007 AND 2009
SELECT avg(T1.time) , T1.year FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T1.position = 1 AND T2.year < 1975 GROUP BY T1.year
SELECT fastestlap FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year = 2009 AND T1.position = 1
SELECT avg(T2.fastestlapspeed) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.year = 2009 AND T1.name = "Spanish Grand Prix"
SELECT count(*) FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T1.dob < "1985" AND T2.lap > 50 AND T2.raceid IN (SELECT raceid FROM races WHERE YEAR BETWEEN 2000 AND 2005)
SELECT count(*) FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "French" AND T2.time < "02:00.00"
SELECT code FROM drivers WHERE nationality = "American"
SELECT count(*) FROM drivers WHERE nationality = "Netherlands" AND driverid IN (SELECT driverid FROM drivers ORDER BY dob DESC LIMIT 3)
SELECT driverRef FROM drivers WHERE nationality = "German" ORDER BY dob ASC LIMIT 1
SELECT T1.driverid , T1.code FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T1.dob LIKE "1971%" ORDER BY T2.milliseconds LIMIT 1
SELECT count(*) FROM results WHERE status = "Disqualified" AND raceId IN ( SELECT raceId FROM races WHERE round BETWEEN 50 AND 100 )
SELECT count(*) , LOCATION , lat , lng FROM circuits WHERE country = "Austria" GROUP BY LOCATION
SELECT T1.year , T3.forename , T3.surname , T1.name , T1.date , T1.time FROM races AS T1 JOIN qualifying AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid ORDER BY T3.dob DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN pitstops AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "German" AND T1.dob BETWEEN "1980" AND "1985" GROUP BY T1.driverid ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.forename , T1.surname , T2.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND T3.year = 2008 AND T2.position = 1
SELECT T1.url FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Singapore Grand Prix" AND T3.year = 2009 AND T2.position = 1
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = '3-D Man'
SELECT T1.name , T1.nationality , T1.constructorresultsid , T1.points FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Monaco Grand Prix" AND T3.year BETWEEN 1980 AND 2010 ORDER BY T1.points DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid JOIN circuits AS T4 ON T3.circuitid = T4.circuitid WHERE T3.year = 2008 AND T4.name = "Marina Bay Street Circuit" AND T2.position = 1 AND T3.round = 3
SELECT T1.forename , T1.surname , T1.nationality , T3.name FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid ORDER BY T1.dob DESC LIMIT 1
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Canadian Grand Prix" ORDER BY count(*) DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid ORDER BY T2.milliseconds LIMIT 1
SELECT DISTINCT T1.name , max(T2.milliseconds) FROM circuits AS T1 JOIN laptimes AS T2 ON T1.circuitid = T2.raceid WHERE T1.country = "Italy" GROUP BY T1.circuitid
SELECT count(*) FROM superpower AS t1 JOIN hero_power AS t2 ON t1.id = t2.power_id JOIN superhero AS t3 ON t2.hero_id = t3.id WHERE t1.power_name = "Super Strength" AND t3.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN colour AS T4 ON T1.eye_colour_id = T4.id WHERE T3.power_name = "Agility" AND T4.colour = "blue"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "blond"
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' ORDER BY T1.height_cm DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' JOIN colour AS T3 ON T1.eye_colour_id = T3.id GROUP BY T3.colour ORDER BY count(*) DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN hero_power AS T3 ON T1.id = T3.hero_id JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T2.publisher_name = 'Marvel Comics' AND T4.power_name = 'Super Strength'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.weight_kg DESC LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN colour AS T3 ON T1.eye_colour_id = T3.id WHERE T2.publisher_name = 'Marvel Comics' AND T3.colour = 'Gold'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'IQ' ORDER BY T2.attribute_value ASC LIMIT 1
SELECT T1.race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = "Copycat"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = "Durability" AND T2.attribute_value < 50
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'death touch'
SELECT count(*) FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'strength' AND T2.attribute_value = 100 AND T1.gender_id = 2
SELECT count(*) , count(*) FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = "self-interest" INTERSECT SELECT count(*) , count(*) FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = "good" JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T3.publisher_name = "Marvel Comics"
SELECT T1.publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'DC Comics' INTERSECT SELECT T1.publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'Marvel Comics'
SELECT publisher_id FROM superhero WHERE superhero_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = 'Unknown'
SELECT avg(weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Female'
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id JOIN gender AS T4 ON T3.gender_id = T4.id WHERE T4.gender = 'Male'
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 EXCEPT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.race_id = (SELECT id FROM race WHERE race = "Human")
SELECT count(*) / (SELECT count(*) FROM superhero WHERE height_cm >= 150 AND height_cm <= 180) FROM superhero WHERE height_cm >= 150 AND height_cm <= 180 AND publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT T1.superhero_name FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Male' AND T1.weight_kg > (SELECT avg(weight_kg) FROM superhero) * 0.79
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T2.hero_id = 1
SELECT count(*) FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T1.power_name = 'Stealth'
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'strength' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT t1.superhero_name FROM superhero AS t1 JOIN publisher AS t2 ON t1.publisher_id = t2.id JOIN hero_attribute AS t3 ON t1.id = t3.hero_id JOIN attribute AS t4 ON t3.attribute_id = t4.id WHERE t2.publisher_name = "Dark Horse Comics" AND t4.attribute_name = "Durability" ORDER BY t3.attribute_value DESC LIMIT 1
SELECT T1.eye_colour , T1.hair_colour , T1.skin_colour FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id JOIN colour AS T4 ON T1.skin_colour_id = T4.id JOIN gender AS T5 ON T1.gender_id = T5.id JOIN publisher AS T6 ON T1.publisher_id = T6.id WHERE T5.gender = "female" AND T6.publisher_name = "Dark Horse Comics"
SELECT T1.superhero_name , T3.publisher_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id JOIN colour AS T4 ON T1.hair_colour_id = T4.id JOIN colour AS T5 ON T1.skin_colour_id = T5.id WHERE T2.colour = T4.colour AND T2.colour = T5.colour
SELECT count(*) / (SELECT count(*) FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id WHERE T1.gender = 'Female') FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN colour AS T3 ON T2.eye_colour_id = T3.id WHERE T1.gender = 'Female' AND T3.colour = 'Blue'
SELECT count(*) FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = 'Amazo'
SELECT T1.height_cm FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'amber'
SELECT superhero_name FROM superhero WHERE eye_colour_id = "colour".id WHERE colour = "black" INTERSECT SELECT superhero_name FROM superhero WHERE hair_colour_id = "colour".id WHERE colour = "black"
SELECT T1.superhero_name FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = 'neutral'
SELECT count(*) FROM attribute AS t1 JOIN hero_attribute AS t2 ON t1.id = t2.attribute_id WHERE t1.attribute_name = 'strength' AND t2.attribute_value = (SELECT max(attribute_value) FROM hero_attribute AS t3 JOIN attribute AS t4 ON t3.attribute_id = t4.id WHERE t4.attribute_name = 'strength')
SELECT count(*) / (SELECT count(*) FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id WHERE T1.gender = 'Female') * 100 FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN publisher AS T3 ON T2.publisher_id = T3.id WHERE T1.gender = 'Female' AND T3.publisher_name = 'Marvel Comics'
SELECT weight_kg FROM superhero WHERE superhero_name = "Emil Blonsky" - SELECT weight_kg FROM superhero WHERE superhero_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = 'Abomination'
SELECT superhero_name FROM superhero WHERE hero_attribute = "speed" ORDER BY attribute_value DESC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T2.hero_id = (SELECT id FROM superhero WHERE superhero_name = '3-D Man')
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "brown"
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Hawkman" OR T2.superhero_name = "Karate Kid" OR T2.superhero_name = "Speedy"
SELECT count(*) / (SELECT count(*) FROM superhero) * 100 FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'blue'
SELECT count(*) , count(*) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Male' INTERSECT SELECT count(*) , count(*) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Female'
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = "Karen Beecher-Duncan"
SELECT count(*) FROM superhero WHERE eye_colour_id = "blue" AND weight_kg = "null"
SELECT count(*) FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id JOIN colour AS T3 ON T1.skin_colour_id = T3.id WHERE T2.alignment = 'villain' AND T3.colour = 'green'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Wind' ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T4.power_name = 'Phoenix Force'
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'DC Comics' INTERSECT SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'Marvel Comics'
SELECT DisplayName , Reputation FROM users WHERE DisplayName = "Harlan" OR DisplayName = "Jarrod Dixon"
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011%"
SELECT count(*) FROM users WHERE LastAccessDate > "2014/9/1"
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = "Eliciting priors from experts"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "csgillespie"
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.LastEditorUserId WHERE T2.Title = "Examples for teaching: Correlation does not mean causation"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Age > 60 AND T1.score > 19
SELECT T2.Body FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.id WHERE T1.TagName = "bayesian"
SELECT avg(T2.Score) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = "csgillespie"
SELECT count(*) / (SELECT count(*) FROM posts WHERE score > 5) FROM posts WHERE score > 5 AND T1.age > 65 JOIN users AS T1 ON T1.id = posts.owneruserid
SELECT T2.FavoriteCount FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.UserId = 3025 AND T1.CreationDate = "2014/4/23 20:29:39"
SELECT T1.Title FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserId = 23853 AND T2.CreationDate = "2013/07/12 09:08:18"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT count(*) FROM posts WHERE OWNERUSERID = 24 UNION SELECT count(*) FROM votes WHERE USERID = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT T1.DisplayName FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "thank you user93!"
SELECT T1.Reputation FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = "Understanding what Dassault iSight is doing?"
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = "Open source tools for visualizing multi-dimensional data?"
SELECT T1.Text FROM comments AS T1 JOIN postHistory AS T2 ON T1.UserId = T2.UserId JOIN posts AS T3 ON T3.Id = T2.PostId WHERE T3.Title = "Why square the difference instead of taking the absolute value in standard deviation?"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.BountyAmount = 50 AND T2.PostId IN (SELECT Id FROM posts WHERE Title LIKE "%variance%")
SELECT avg(T1.ViewCount) , T2.Title , T2.Comment FROM posts AS T1 JOIN posthistory AS T2 ON T1.id = T2.postid JOIN tags AS T3 ON T1.id = T3.excerptpostid WHERE T3.TagName = 'humor'
SELECT count(*) FROM (SELECT userid FROM badges GROUP BY userid HAVING count(*) > 5)
SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.PostId HAVING COUNT(*) = 1 INTERSECT SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.PostId HAVING COUNT(*) = 1 INTERSECT SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.PostId HAVING COUNT(*) = 1 INTERSECT SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.PostId HAVING COUNT(*) = 1 INTERSECT SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.PostId HAVING COUNT(*) = 1 INTERSECT SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.PostId HAVING COUNT(*) = 1 INTER
SELECT percentage((SELECT count(*) FROM badges WHERE date > "2010" AND date < "2011") , (SELECT count(*) FROM badges WHERE date > "2011" AND date < "2012"))
SELECT avg(T2.Reputation) , avg(T2.Age) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id GROUP BY T2.Id HAVING count(*) > 10
SELECT count(*) , YEAR FROM votes WHERE CreationDate >= "2010" AND CreationDate <= "2011" GROUP BY YEAR
SELECT id FROM posts WHERE ownerdisplayname = "slashnick" ORDER BY answercount DESC LIMIT 1
SELECT T1.DisplayName , T2.Score FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = "Harvey Motulsky" INTERSECT SELECT T1.DisplayName , T2.Score FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = "Noah Snyder"
SELECT DISTINCT T2.TagName FROM posts AS T1 JOIN tags AS T2 ON T1.Tags = T2.TagName WHERE T1.OwnerDisplayName = "Mark Meckes" AND T1.CommentCount = 0
SELECT count(*) / (SELECT count(*) FROM posts WHERE CommunityOwnedDate = "2013-01-01") FROM posts WHERE CommunityOwnedDate = "2013-01-01" AND tags LIKE "%R%"
SELECT T1.ViewCount - T2.ViewCount FROM posts AS T1 JOIN posts AS T2 ON T1.Id = T2.ParentId WHERE T1.OwnerDisplayName = "Mornington" AND T2.OwnerDisplayName = "Amos"
SELECT avg(T1.Count) FROM postLinks AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.answercount <= 2 AND T1.creationdate LIKE "2010%"
SELECT CreationDate FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = "chl" ORDER BY CreationDate ASC LIMIT 1
SELECT T1.DisplayName FROM users AS T1 JOIN badges AS T2 ON T1.Id = T2.UserId WHERE T2.Name = "Autobiographer" ORDER BY T2.Date ASC LIMIT 1
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Location = "United Kingdom" AND T1.FavoriteCount >= 4
SELECT id , title FROM posts WHERE ownerdisplayname = "Harvey Motulsky" ORDER BY viewcount DESC LIMIT 1
SELECT id , OWNERDISPLAYNAME FROM posts WHERE creationdate >= "2010-01-01" AND creationdate <= "2010-12-31" ORDER BY score DESC LIMIT 1
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Reputation > 1000 AND T1.CreationDate >= "2011/01/01" AND T1.CreationDate <= "2011/12/31"
SELECT T1.ViewCount , T2.DisplayName FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = "Computer Game Datasets"
SELECT count(*) FROM comments AS T1 JOIN posts AS T2 ON T1.postid = T2.id ORDER BY T2.score DESC LIMIT 1
SELECT T1.Text , T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT count(*) * 100 / (SELECT count(*) FROM posts) FROM posts WHERE score > 50
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = "sample"
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine , you win :)"
SELECT T2.Text FROM posts AS T1 JOIN comments AS T2 ON T1.id = T2.postid WHERE T1.viewcount BETWEEN 100 AND 150 ORDER BY T2.score DESC LIMIT 1
SELECT count(*) FROM comments WHERE score = 0 AND postid IN (SELECT postid FROM comments GROUP BY postid HAVING count(*) = 1)
SELECT count(*) FROM comments AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.UpVotes = 0 AND T1.Score BETWEEN 5 AND 10
SELECT name FROM cards WHERE hasFoil = 1 AND convertedManaCost >= 4
SELECT name FROM cards WHERE borderColor = "borderless" AND hasFoil = 0
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.rarity = "mythic" AND T2.format = "gladiator" AND T2.status = "banned"
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = "Artifact" AND T2.layout != "Double" AND T1.format = "Vintage"
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.power = "Unknown" AND T2.format = "Commander"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.artist = "Stephen Daniel"
SELECT T1.name , T1.artist , T1.isPromo FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) / (SELECT count(*) FROM foreign_data) * 100 FROM foreign_data WHERE language = "Chinese Simplified"
SELECT count(*) FROM cards WHERE power = "Infinite"
SELECT borderColor FROM cards WHERE name = "Ancestor's Chosen"
SELECT text FROM rulings WHERE uuid = (SELECT uuid FROM cards WHERE name = "Benalish Knight")
SELECT count(*) FROM cards WHERE borderColor = "borderless"
SELECT count(*) FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.isStorySpotlight = 1 AND T2.language = "French"
SELECT count(*) FROM cards WHERE originaltype = "Summon - Angel" AND subtypes != "Angel"
SELECT id FROM cards WHERE duelDeck = "Duel Deck 1"
SELECT count(*) FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = "banned" AND T2.borderColor = "white"
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = "Artifact" AND T1.colorIdentity = "B" AND T2.language = "foreign"
SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "Black" AND availability = "paper" INTERSECT SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "Black" AND availability = "mtgo"
SELECT count(*) , id FROM cards WHERE isStorySpotlight = 1 AND text = "No"
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = "Commander" AND T1.language = "Brazilian Portuguese"
SELECT TYPE FROM foreign_data WHERE language = "german"
SELECT count(*) FROM cards WHERE power = "Unknown" AND keywords LIKE "%triggered ability%"
SELECT count(*) FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "premodern" AND T1.faceName = T1.name AND T1.name LIKE "%This is a triggered mana ability%"
SELECT T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.layout = "normal" AND T2.language = "French" AND T1.borderColor = "Black" AND T1.artist = "Matthew D. Wilson" AND T1.type = "Creature"
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = "Ravnica" AND T2.baseSetSize = 180
SELECT count(*) / (SELECT count(*) FROM legalities WHERE format = "Commander") FROM legalities WHERE format = "Commander" AND hasContentWarning = 0
SELECT count(*) FROM foreign_data WHERE power = "null" AND language = "French"
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT count(*) FROM cards WHERE layout != "normal"
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.mcmId = T2.mcmId AND T2.name = "Archenemy"
SELECT language FROM foreign_data WHERE name = "A Pedra Fellwar"
SELECT name FROM cards WHERE convertedManaCost > 10 INTERSECT SELECT "Serra Angel" FROM cards UNION SELECT name FROM cards WHERE convertedManaCost > 10 INTERSECT SELECT "Shrine Keeper" FROM cards
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Ancestor's Chosen" AND T2.language = "Italian"
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Ancestor's Chosen" AND T1.language = "korean"
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Hauptset Zehnte Edition" AND T1.artist = "Adam Rex"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Eighth Edition" AND T2.language = "simplified chinese"
SELECT count(*) FROM cards WHERE name = "Angel of Mercy" AND isOnlineOnly = 1
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = "Ice Age" AND T1.language = "Italian"
SELECT count(*) FROM cards WHERE name = "Adarkar Valkyrie" AND availability != "United States"
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.translation = "Italian" AND T1.baseSetSize < 100
SELECT DISTINCT T1.artist FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Coldsnap" AND T1.artist = "Jeremy Jarvis" OR T1.artist = "Aaron Miller" OR T1.artist = "Chippy"
SELECT count(*) FROM cards WHERE convertedManaCost > 5 AND power = "Unknown" AND setCode = "Coldsnap"
SELECT flavortext FROM foreign_data WHERE name = "Ancestor's Chosen" AND language = "Italian"
SELECT T3.text FROM sets AS T1 JOIN cards AS T2 ON T1.id = T2.setCode JOIN rulings AS T3 ON T2.uuid = T3.uuid WHERE T1.name = "Coldsnap" AND T3.language = "Italian"
SELECT T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.setCode = "Coldsnap" ORDER BY T1.convertedManaCost DESC LIMIT 1
SELECT count(*) , count(*) * 100 / (SELECT count(*) FROM cards WHERE setCode = "Coldsnap") FROM cards WHERE convertedManaCost = 7 AND setCode = "Coldsnap"
SELECT count(*) FROM cards WHERE setCode = "Coldsnap" AND power >= 10
SELECT format , count(*) FROM legalities WHERE status = 'banned' GROUP BY format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name , T3.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T1.setCode = T3.code WHERE T3.name = "Hour of Devastation"
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = "Korean" EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = "Japanese"
SELECT T1.frameVersion , T2.name FROM cards AS T1 JOIN cards AS T2 ON T1.artist = T2.artist WHERE T1.artist = "Allen Williams" INTERSECT SELECT T1.frameVersion , T2.name FROM cards AS T1 JOIN cards AS T2 ON T1.artist = T2.artist WHERE T1.artist = "Allen Williams" JOIN legalities AS T3 ON T2.uuid = T3.uuid WHERE T3.status = "banned"
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.count) FROM (SELECT count(*) , T2.molecule_id FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'O' INTERSECT SELECT count(*) , T2.molecule_id FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN connected AS T3 ON T1.atom_id = T3.atom_id JOIN bond AS T4 ON T3.bond_id = T4.bond_id WHERE T1.element = 'O' AND T4.bond_type = 'single')
SELECT avg(T1.count) FROM (SELECT count(*) , T2.label FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' AND T1.bond_type = 'single' GROUP BY T2.label)
SELECT T1.molecule_id FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = "triple" INTERSECT SELECT molecule_id FROM molecule WHERE label = "carcinogenic"
SELECT count(*) / (SELECT count(*) FROM atom WHERE element = 'C' AND molecule_id IN (SELECT molecule_id FROM bond WHERE bond_type = 'double')) FROM atom WHERE element = 'C' AND molecule_id IN (SELECT molecule_id FROM bond WHERE bond_type = 'double')
SELECT DISTINCT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 IN (SELECT T3.atom_id FROM atom AS T3 JOIN connected AS T4 ON T3.atom_id = T4.atom_id WHERE T4.atom_id2 = "TR004_8_9")
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'double' UNION SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id2 JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'double'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'Hydrogen' GROUP BY T1.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id IN (SELECT molecule_id FROM molecule WHERE label != 'carcinogenic') GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T1.bond_type FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id WHERE T2.atom_id = "TR004_8" AND T2.atom_id2 = "TR004_20"
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'single' AND T1.element = 'iodine' UNION SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'single' AND T1.element = 'sulfur'
SELECT 100.0 * count(*) / (SELECT count(*) FROM molecule WHERE label = 'carcinogenic') FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogenic' AND T2.element != 'F'
SELECT count(*) / (SELECT count(*) FROM bond WHERE bond_type = 'triple') * 100 FROM bond WHERE bond_type = 'triple' AND molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic')
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR000' ORDER BY T1.element LIMIT 3
SELECT count(*) / (SELECT count(*) FROM bond WHERE molecule_id = "TR008") * 100 FROM bond WHERE bond_type = "double" AND molecule_id = "TR008"
SELECT count(*) / (SELECT count(*) FROM molecule) * 100 FROM molecule WHERE carcinogenic = 1
SELECT count(*) / (SELECT count(*) FROM atom WHERE molecule_id = "TR206") * 100 FROM atom WHERE element = "Hydrogen" AND molecule_id = "TR206"
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'toxicology' AND T2.molecule_id = 'TR060'
SELECT T1.bond_type , T2.label FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR010' GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' AND T1.label != 'carcinogenic' ORDER BY T1.label LIMIT 3
SELECT count(*) FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T1.bond_id = T3.bond_id JOIN molecule AS T4 ON T3.molecule_id = T4.molecule_id WHERE T2.atom_id2 = "12" AND T4.label = "TR009"
SELECT T1.bond_type , T2.element , T2.element FROM bond AS T1 JOIN connected AS T21 ON T1.bond_id = T21.bond_id JOIN atom AS T2 ON T21.atom_id = T2.atom_id JOIN connected AS T22 ON T1.bond_id = T22.bond_id JOIN atom AS T3 ON T22.atom_id = T3.atom_id WHERE T21.atom_id = (SELECT T4.atom_id FROM atom AS T4 JOIN molecule AS T5 ON T4.molecule_id = T5.molecule_id WHERE T5.label = 'TR001_6_9') AND T22.atom_id = (SELECT T4.atom_id FROM atom AS T4 JOIN molecule AS T5 ON T4.molecule_id = T5.molecule_id WHERE T5.label = 'TR001_6_9')
SELECT count(*) FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id = 19
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT DISTINCT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.atom_id BETWEEN 21 AND 25 AND carcinogenic = 1
SELECT T1.bond_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.element = 'Phosphorus' INTERSECT SELECT T1.bond_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.element = 'Nitrogen'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(count(*) , connected.bond_id) FROM connected JOIN atom ON connected.atom_id = atom.atom_id WHERE atom.element = 'Iodine' GROUP BY connected.bond_id
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple' AND T1.molecule_id = "TR041"
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR144_8_19"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple'
SELECT count(*) / (SELECT count(*) FROM bond WHERE bond_type = 'single') * 100 FROM bond WHERE bond_type = 'single' AND molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic')
SELECT count(*) FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = 'triple' AND T2.element = 'phosphorus' UNION SELECT count(*) FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = 'triple' AND T2.element = 'bromine'
SELECT count(*) FROM atom AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'Cl' AND T2.bond_type = 'single'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = "TR001_10_11"
SELECT count(*) / (SELECT count(*) FROM molecule WHERE label = 'carcinogenic') FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogenic' AND T2.element = 'chlorine'
SELECT count(*) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' AND T1.element = 'toxicology' AND T1.atom_id = (SELECT atom_id FROM atom WHERE molecule_id = T2.molecule_id ORDER BY atom_id LIMIT 1 OFFSET 3)
SELECT count(*) / (SELECT count(*) FROM atom WHERE molecule_id = 'TR006') , 'Hydrogen' FROM atom WHERE molecule_id = 'TR006' AND element = 'Hydrogen'
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label != 'carcinogenic' GROUP BY T2.molecule_id HAVING count(*) > 5
SELECT count(*) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.virtual = "Y" AND T1.rtype = "SAT" AND T1.avgscrmath > 400
SELECT cds FROM satscores WHERE enroll12 > 500
SELECT max(Percent (%) Eligible Free (Ages 5-17)) FROM frpm WHERE enrollment12 > 0.3
SELECT T1.CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite
SELECT T1.schoolname , T2.street FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE T1.enrollment ( "K-12" ) - T1.enrollment ( "Ages 5-17" ) > 30
SELECT T1.sname FROM satscores AS T1 JOIN frpm AS T2 ON T1.cds = T2.cdscode WHERE T2.percent (%) eligible free (K-12) > 0.1 INTERSECT SELECT T1.sname FROM satscores AS T1 WHERE T1.numge1500 >= 1500
SELECT T1.FundingType FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.County = "Riverside" AND T2.AvgScrMath > 400
SELECT T1.schoolname , T2.street , T2.streetabr , T2.city , T2.zip FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE T1.schooltype = "High" AND T1.countyname = "Monterey" AND T1.percent (%) eligible FRPM (Ages 15-17) > 800
SELECT T1.sname , T1.avgscrwrite , T2.ext FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.opendate > "1991" OR T2.closeddate < "2000"
SELECT T1.sname , T1.DOCType FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.FundingType = "Local" AND T2.enroll12 - T2.enroll12 > (SELECT avg(enroll12 - enroll12) FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.FundingType = "Local")
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 2
SELECT T1.Percent (%) Eligible Free (K-12) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.SOC = "66" ORDER BY T1.FRPM Count (K-12) DESC LIMIT 5
SELECT T1.Street , T1.City , T1.Zip , T1.State FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.AdmFName1 , T1.AdmLName1 FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY NumGE1500 DESC LIMIT 1
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.County = "Fresno" AND T2.OpenDate BETWEEN "1980-01-01" AND "1980-12-31"
SELECT T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.cname = "Fresno Unified" ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.virtual = 'Y' INTERSECT SELECT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.virtual = 'Y' ORDER BY T1.cname , T1.avgscrread LIMIT 5
SELECT T1.sname , T1.AvgScrWrite FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.AdmFName1 = "Ricci" AND T2.AdmLName1 = "Ulrich"
SELECT sname FROM satscores WHERE rtype = "State Special" ORDER BY enroll12 DESC LIMIT 1
SELECT count(*) / 12 FROM schools WHERE county = "Alameda" AND district = "Elementary School District" AND opendate LIKE "1980%"
SELECT count(*) / count(*) FROM frpm WHERE countyname = "Orange" AND districttype = "Unified School District" AND schooltype = "Merged" SELECT count(*) FROM frpm WHERE countyname = "Orange" AND districttype = "Elementary School District" AND schooltype = "Merged"
SELECT T1.MailStreet , T1.schoolname FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds ORDER BY T2.avgscrmath DESC LIMIT 1
SELECT count(*) FROM frpm WHERE county = "Los Angeles" AND charter school (Y/N) = 0 AND percent (%) eligible free (K-12) < 0.18
SELECT Enrollment (Ages 5-17) FROM frpm WHERE School Name = "State Special School" AND County Name = "Fremont" AND Academic Year = "2014-2015"
SELECT T2.school_name , T1.`Percent (%) Eligible FRPM (Ages 5-17)` FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE T2.GSoffered = "K-9" AND T2.County = "Los Angeles"
SELECT count(*) , T1.County FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.GSoffered = "No" AND T1.County Name = "San Diego" INTERSECT SELECT count(*) , T1.County FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.GSoffered = "No" AND T1.County Name = "Santa Barbara"
SELECT GSoffered FROM schools ORDER BY Longitude DESC LIMIT 1
SELECT count(*) , T1.city FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.GSoffered = "K-8" AND T1.magnet = 1 GROUP BY T1.city
SELECT T1.District Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT AdmEmail1 FROM schools WHERE County = "San Bernardino" AND District = "San Bernardino City Unified" AND OpenDate >= "2009-01-01" AND OpenDate <= "2010-12-31" AND EdOpsName = "Intermediate/Middle Schools" OR EdOpsName = "Unified Schools"
SELECT count(*) FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A5 = "East Bohemia" AND T1.frequency = "after"
SELECT count(*) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'female' AND T1.A10 > 6000 AND T1.A10 < 10000
SELECT count(*) FROM client AS t1 JOIN district AS t2 ON t1.district_id = t2.district_id WHERE t1.gender = 'male' AND t2.A5 = 'North Bohemia' AND t2.A10 > 8000
SELECT T1.account_id , avg(T2.A10) , max(avg(T2.A10)) - min(avg(T2.A10)) FROM disp AS T1 JOIN client AS T2 ON T1.client_id = T2.client_id WHERE T2.gender = 'female' GROUP BY T2.district_id ORDER BY avg(T2.A10) LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id ORDER BY T2.birth_date DESC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.status = 'Approved' AND T2.date LIKE "1997%" ORDER BY T2.amount LIMIT 1
SELECT account_id FROM loan WHERE duration > 12 AND status = 'Approved' ORDER BY amount DESC LIMIT 1 INTERSECT SELECT account_id FROM account WHERE date LIKE "1993%"
SELECT count(*) FROM client AS t1 JOIN district AS t2 ON t1.district_id = t2.district_id WHERE t2.A5 = "Sokolov" AND t1.gender = "female" AND t1.birth_date < "1950-01-01"
SELECT T1.A5 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'female' AND T2.birth_date = "1976/1/29"
SELECT count(*) / (SELECT count(*) FROM client WHERE district_id = 1) FROM client WHERE district_id = 1 AND gender = 'male'
SELECT (T1.balance - T2.balance) / T2.balance FROM trans AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.date = "1998/12/27" AND T2.date = "1993/3/22" INTERSECT SELECT T1.client_id FROM client AS T1 JOIN loan AS T2 ON T1.client_id = T2.account_id WHERE T2.status = "Approved" AND T2.date = "1993/7/5"
SELECT sum(amount) , sum(payments) FROM loan WHERE status = 'Fully paid'
SELECT count(*) / (SELECT count(*) FROM loan WHERE amount < 100000) FROM loan WHERE amount < 100000 AND status = 'Running'
SELECT T1.A10 , T1.A15 FROM district AS T1 JOIN loan AS T2 ON T1.district_id = T2.district_id WHERE T2.status = 'Running'
SELECT T1.A2 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'female' GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.frequency = 'monthly' AND T1.status = 'Approved' AND T1.amount >= 250000 AND T1.date BETWEEN "1995-01-01" AND "1997-12-31"
SELECT T1.A5 , sum(T2.amount) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN trans AS T3 ON T2.account_id = T3.account_id WHERE T3.type = 'withdrawal' AND T3.operation != 'Credit Card' AND T3.date LIKE "1996-01%" GROUP BY T1.A5 ORDER BY sum(T2.amount) DESC LIMIT 10
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN disp AS T3 ON T2.account_id = T3.account_id WHERE T3.type = "Branch" AND T1.status = "running" AND T3.disp_id = 1
SELECT count(*) FROM client WHERE district_id = (SELECT district_id FROM district ORDER BY A8 DESC LIMIT 1 OFFSET 1) AND gender = 'male'
SELECT T1.account_id FROM trans AS T1 JOIN card AS T2 ON T1.account_id = T2.card_id WHERE T2.type = 'Credit' AND T1.amount < ( SELECT avg(amount) FROM trans WHERE date LIKE "1998%")
SELECT T1.type FROM card AS T1 JOIN disp AS T2 ON T1.disp_id = T2.disp_id WHERE T1.type NOT IN ("CREDIT") INTERSECT SELECT T1.type FROM card AS T1 JOIN disp AS T2 ON T1.disp_id = T2.disp_id JOIN client AS T3 ON T2.client_id = T3.client_id JOIN district AS T4 ON T3.district_id = T4.district_id WHERE T4.A10 > 8000 AND T4.A10 <= 9000
SELECT avg(A8) FROM district WHERE A8 > 4000 INTERSECT SELECT avg(A8) FROM district WHERE A8 > 4000 INTERSECT SELECT avg(A8) FROM district WHERE district_id IN (SELECT district_id FROM account WHERE date >= "1997")
SELECT sum(T1.amount) FROM trans AS T1 JOIN client AS T2 ON T1.account_id = T2.client_id WHERE T2.client_id = 3356 AND T1.type = 'withdrawal' AND T1.operation = 'cash'
SELECT count(*) / (SELECT count(*) FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A10 > 10000)) FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A10 > 10000) AND gender = 'female'
SELECT T1.amount , T1.duration FROM loan AS T1 JOIN client AS T2 ON T1.account_id = T2.client_id WHERE T2.gender = 'male' AND T2.birth_date = "1996" INTERSECT SELECT T1.amount , T1.duration FROM loan AS T1 JOIN client AS T2 ON T1.account_id = T2.client_id WHERE T2.gender = 'male' AND T2.birth_date = "1997"
SELECT frequency FROM account WHERE account_id = 3
SELECT count(*) / (SELECT count(*) FROM client WHERE gender = 'male') FROM client AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'male' AND T2.frequency = 'weekly'
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'female' ORDER BY T2.birth_date , avg(T1.amount) LIMIT 1
SELECT avg(T1.amount) FROM loan AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.status = 'Running' AND T2.type = 'withdrawal'
SELECT T1.client_id , T1.age FROM client AS T1 JOIN card AS T2 ON T1.client_id = T2.disp_id WHERE T2.type = 'Credit' AND T1.age > 70
SELECT T1.account_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.date = "1993" INTERSECT SELECT T1.account_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id JOIN trans AS T3 ON T1.account_id = T3.account_id WHERE T3.date < T1.date
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A10 = 'east Bohemia' AND T1.date BETWEEN "1995-01-01" AND "2000-12-31"
