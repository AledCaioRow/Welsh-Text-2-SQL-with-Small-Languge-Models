SELECT count(CASE when currency = 'EUR' THEN 1 ELSE 0 END) / count(CASE when currency = 'CZK' THEN 1 ELSE 0 END) FROM customers
SELECT T1.CustomerID FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Segment = 'LAM' AND T2.Date LIKE "2012-%" ORDER BY T2.Consumption ASC LIMIT 1
SELECT avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE '2013-%'
SELECT sum(Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "CZK" AND T1.Date LIKE "2012" UNION SELECT sum(Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "EUR" AND T1.Date LIKE "2012"
SELECT YEAR FROM yearmonth WHERE Consumption = (SELECT max(Consumption) FROM yearmonth)
SELECT date FROM yearmonth WHERE customerid IN (SELECT customerid FROM customers WHERE segment = 'SME') AND date LIKE '2013%' ORDER BY consumption DESC LIMIT 1
SELECT sum(Consumption) FROM yearmonth WHERE Date LIKE "2013-%" AND CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = "SME") UNION SELECT sum(Consumption) FROM yearmonth WHERE Date LIKE "2013-%" AND CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = "LAM") UNION SELECT sum(Consumption) FROM yearmonth WHERE Date LIKE "2013-%" AND CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = "KAM")
SELECT segment FROM customers WHERE currency = 'EUR' GROUP BY segment ORDER BY sum(Consumption) DESC LIMIT 1
SELECT sum(Consumption) FROM yearmonth WHERE customerid = 6 AND date BETWEEN "2013-08-01" AND "2013-11-30"
SELECT count(*) FROM gasstations WHERE country = 'Czech Republic' AND segment = 'discount' EXCEPT SELECT count(*) FROM gasstations WHERE country = 'Slovakia' AND segment = 'discount'
SELECT count(*) FROM customers WHERE currency = 'CZK' - count(*) FROM customers WHERE currency = 'EUR'
SELECT count(*) , sum(Consumption) FROM yearmonth WHERE CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = "LAM") AND Consumption > 46.73
SELECT count(*) * 100.0 / (SELECT count(*) FROM yearmonth WHERE date LIKE "2012-02%") FROM yearmonth WHERE consumption > 528.3 AND date LIKE "2012-02%"
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012-%"
SELECT T2.Description FROM yearmonth AS T1 JOIN products AS T2 ON T1.Consumption = T2.ProductID WHERE T1.Date = "2013-09"
SELECT DISTINCT T1.country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.date LIKE "2013-06-%"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = "EUR" AND T2.Consumption > 1000
SELECT T3.Description FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID JOIN products AS T3 ON T1.ProductID = T3.ProductID WHERE T2.Country = "Czech Republic"
SELECT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.ChainID = 11
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.country = 'Czech Republic' AND T1.date > '2012-01-01'
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012-08-24' AND T2.Time = '16:25:00'
SELECT T1.Segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/23" AND T2.Time = "21:20:00"
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T1.date = '2012-08-26' AND T1.time BETWEEN '08:00' AND '09:00' AND T2.country = 'CZE'
SELECT T2.Country FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.Date = "2012-08-24" AND T1.Amount = 548.4
SELECT count(*) , sum(CASE WHEN T1.Currency = "EUR" THEN 1 ELSE 0 END) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/08/25"
SELECT (Consumption - (SELECT Consumption FROM yearmonth WHERE Date LIKE "2013%")) / (SELECT Consumption FROM yearmonth WHERE Date LIKE "2012%") FROM yearmonth WHERE Date = "2012/8/25"
SELECT sum(case when segment = "premium" then 1 else 0 end) * 100.0 / count(*) FROM gasstations WHERE country = "SVK"
SELECT sum(amount) FROM transactions_1k WHERE customerid = 38508 AND date LIKE "2012-01-%"
SELECT T1.CustomerID , avg(T2.Price) , T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T1.CustomerID ORDER BY sum(T2.Amount) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.ProductID = 5 AND T2.Price > 29.00 AND T1.Date = "2012-08"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Angela" AND T2.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "Women's Soccer" AND T1.position = "Student_Club" AND T1.t_shirt_size = "Medium"
SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id JOIN member AS T3 ON T1.link_to_member = T3.member_id WHERE T2.type = "meeting" AND T3.position = "Student_Club" GROUP BY T1.link_to_event HAVING count(*) > 10
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 EXCEPT SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = 'fundraiser'
SELECT sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = "Vice President"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = "IL" AND T1.position = "Student_Club"
SELECT * FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "October Meeting" AND T3.event_date = "2019-10-08"
SELECT sum(T1.cost) FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Elijah" AND T2.last_name = "Allen" AND T1.expense_date LIKE "9/%" OR T1.expense_date LIKE "10/%"
SELECT sum(T1.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = 'Student_Club' AND T2.event_date LIKE '2019' UNION SELECT sum(T1.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = 'Student_Club' AND T2.event_date LIKE '2020'
SELECT notes FROM event WHERE event_name = "fundraising" AND event_date = "2019/9/14"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Post Cards , Posters" AND T1.event_date = "2019/8/20"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Brent" AND T2.last_name = "Thomason"
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Business" AND T1.t_shirt_size = "M"
SELECT T1.department FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.position = 'President'
SELECT date_received FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Connor" AND T2.last_name = "Hilton" AND T1.source = "dues"
SELECT count(*) FROM budget WHERE category = "Advertisement" AND amount > (SELECT max(amount) FROM budget WHERE event_status = "October Meeting")
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id WHERE T1.expense_description = 'pizza'
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "VA"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.phone = "809-555-3360"
SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Women's Soccer"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "School of Applied Sciences, Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT spent FROM budget ORDER BY spent DESC LIMIT 1
SELECT sum(spent) FROM budget WHERE category = "food"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T1.member_id HAVING count(*) > 7
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN budget AS T2 ON T1.member_id = T2.link_to_event WHERE T2.category = "Yearly Kickoff"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event ORDER BY T2.spent LIMIT 1
SELECT sum(T1.cost) * 100 / (SELECT sum(cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.category = "Yearly Kickoff") FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.category = "Yearly Kickoff"
SELECT source FROM income WHERE date_received LIKE "2019-09-%" ORDER BY amount DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Physics Teaching' AND T1.position = 'Student_Club'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = 'advertisement' ORDER BY T2.amount DESC LIMIT 1
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Women's Soccer' AND T1.first_name = 'Maya' AND T1.last_name = 'Mclean'
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'September Speaker' AND T1.expense_description = 'posters'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.cost DESC LIMIT 1
SELECT T1.category , sum(T1.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'October Meeting' GROUP BY T1.category
SELECT category FROM budget WHERE link_to_event = (SELECT event_id FROM event WHERE event_name = 'April Speaker') ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v" GROUP BY T1.member_id
SELECT T1.expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Sacha" AND T2.last_name = "Harrison"
SELECT TYPE FROM event WHERE LOCATION = "MU 215"
SELECT T1.last_name , T2.department , T2.college FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Environmental Engineering"
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215" AND T2.type = "guest speaker" AND T1.spent = 0
SELECT count(*) , sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.t_shirt_size = "medium" AND T1.source = "Student_Club"
SELECT event_name FROM event WHERE type = "game" AND status = "closed" AND event_date BETWEEN "3/15/2019" AND "3/20/2020"
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > ( SELECT avg(cost) FROM expense )
SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "water" OR T2.expense_description = "veggie tray" OR T2.expense_description = "supplies"
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = "9/9/2019"
SELECT abs(count(*) - (SELECT count(*) FROM patient WHERE sex = 'M' AND admission = 'Inpatient')) / count(*) FROM patient WHERE sex = 'M'
SELECT count(*) * 100 / (SELECT count(*) FROM patient) FROM patient WHERE birthday > 1930 AND sex = 'F'
SELECT count(*) , admission FROM examination WHERE diagnosis = 'SLE' GROUP BY admission
SELECT T1.Date FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T2.Diagnosis = "SLE" AND T2.id = 30609
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.LDH > 250
SELECT T1.id , T1.birthday FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.RVVT = "Positive"
SELECT T1.id , T1.sex , T2.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.id = T2.id WHERE T2.Thrombosis = "Severe"
SELECT count(*) FROM patient WHERE sex = 'F' AND first_date LIKE "1997%"
SELECT count(*) FROM examination AS T1 JOIN patient AS T2 ON T1.id = T2.id WHERE T1.examinationdate LIKE "1997/%" AND T1.thrombosis = (SELECT max(thrombosis) FROM examination) AND T2.sex = "F"
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.Date , T2.age FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T2.Diagnosis = "SJS" ORDER BY T1.Date DESC LIMIT 1
SELECT count(*) , sex FROM patient WHERE id IN (SELECT id FROM laboratory WHERE UA > 6.0) GROUP BY sex
SELECT count(*) FROM patient WHERE birthday > "1960-01-01" AND first_date BETWEEN "1990-01-01" AND "1993-12-31"
SELECT T1.Diagnosis , T1.Examination Date , T1.Symptoms , T2.Birthday , T2.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID JOIN Laboratory AS T3 ON T1.Examination Date = T3.Date ORDER BY T3.HGB DESC LIMIT 1
SELECT aCL IgG , aCL IgM , aCL IgA FROM Examination WHERE Examination Date = "1993-11-12" AND Diagnosis = "SLE" AND Examination Date = "1994-02-19"
SELECT (T-CHO - TG) / T-CHO FROM Laboratory WHERE Date LIKE "1981/11/%" UNION SELECT (T-CHO - TG) / T-CHO FROM Laboratory WHERE Date LIKE "1981/12/%"
SELECT T1.id FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id JOIN laboratory AS T3 ON T1.id = T3.id WHERE T3.GPT > 30 AND T3.ALB < 4 AND T2.examinationdate BETWEEN "1987/7/6" AND "1996/1/31"
SELECT count(*) FROM examination WHERE Thrombosis = 2 AND ANA = 1 AND aCL_IgM > (SELECT avg(aCL_IgM) FROM examination) * 1.2
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.date LIKE "1991-10-%" AND T2.T-BIL BETWEEN 0.2 AND 1.2 AND T1.Admission = "Outpatient"
SELECT avg(T1.ALB) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id JOIN Examination AS T3 ON T3.id = T2.id WHERE T3.Diagnosis = "SLE" AND T2.sex = "F" AND T1.PLT > 400
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.sex = "F" AND T2.diagnosis = "APS"
SELECT count(*) , sex FROM patient WHERE birthday LIKE "1980%" AND diagnosis = "RA" GROUP BY sex
SELECT UA FROM Laboratory WHERE ID = 57266 AND Date = (SELECT Date FROM Laboratory ORDER BY Date DESC LIMIT 1)
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.gpt > 40
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 40 ORDER BY T1.Birthday
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.UN >= 30 AND T2.UN <= 45
SELECT T1.sex , avg(T2.T-BIL) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id GROUP BY T1.sex HAVING avg(T2.T-BIL) > 2.0
SELECT avg(T1.age) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.sex = "M" AND T2.T-CHO > 200
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.TG > 150 AND T1.birthday < date('now', '-50 years')
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = "M" AND T1.birthday BETWEEN "1936-01-01" AND "1956-12-31" AND T2.CPK > 150
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.glu > 160 AND T2.t_cho < 200
SELECT T1.id , T1.Diagnosis , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.RBC < 4.5
SELECT T1.id , T1.sex FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.diagnosis = "SLE" AND T1.birthday = (SELECT max(birthday) FROM patient WHERE diagnosis = "SLE") AND T1.sex = "F"
SELECT T1.id , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.HCT > 0.45 GROUP BY T1.id HAVING count(*) >= 2
SELECT count(*) , 'lower' FROM Laboratory WHERE PLT < 150000 INTERSECT SELECT count(*) , 'higher' FROM Laboratory WHERE PLT > 400000
SELECT T1.id FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id JOIN laboratory AS T3 ON T1.id = T3.id WHERE T3.plt < 150 AND T1.birthday < 1984
SELECT count(*) , sex FROM patient WHERE birthday < date('now' , '-55 years') GROUP BY sex HAVING count(*) > 0 INTERSECT SELECT count(*) , sex FROM examination AS T1 JOIN patient AS T2 ON T1.id = T2.id WHERE T2.sex = 'F' AND T1.PT > 1.5 GROUP BY sex
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.wbc < 4.5 AND T2.wbc > 16 AND T2.fg > 4.0
SELECT count(*) FROM laboratory WHERE IGG > (SELECT avg(IGG) FROM laboratory)
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.igg < 100 AND T2.symptoms = 1
SELECT count(*) FROM patient WHERE first_date > "1990-01-01" AND id IN (SELECT id FROM laboratory WHERE iga < 1.5)
SELECT Diagnosis FROM Examination WHERE aCL IgM > 10 GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM patient WHERE id NOT IN ( SELECT id FROM laboratory WHERE CRP = "Abnormal" )
SELECT count(*) FROM (SELECT * FROM laboratory WHERE CRE > 1.5) AS T1 JOIN patient AS T2 ON T1.id = T2.id WHERE T2.firstdate > date('2017-01-01')
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.RNP = "Normal" AND T1.admission = "Yes"
SELECT count(*) FROM examination WHERE SM = "N" AND Thrombosis = 0
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.sex = 'F' AND T2.sc170 = 'N' AND T2.symptoms = 'None'
SELECT count(*) FROM patient WHERE sex = 'M' AND id IN (SELECT id FROM laboratory WHERE centromea = 'N' AND ssb = 'N')
SELECT T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.GOT > 40 ORDER BY T1.birthday DESC LIMIT 1
SELECT count(*) FROM (SELECT T1.id FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id JOIN laboratory AS T3 ON T1.id = T3.id WHERE T3.CPK < 200 AND T2.LAC = "Positive")
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 GROUP BY T1.id ORDER BY sum(T2.home_team_goal + T2.away_team_goal) DESC LIMIT 1
SELECT T1.team_short_name FROM Team AS T1 JOIN MATCH AS T2 ON T1.team_api_id = T2.away_team_api_id WHERE T2.season = 2010 AND T2.country_id = 4 AND T2.away_team_goal > T2.home_team_goal GROUP BY T1.team_short_name ORDER BY count(*) DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 AND T2.home_team_goal = T2.away_team_goal GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT DISTINCT T1.player_name , T1.birthday FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T2.date BETWEEN 2013 AND 2015
SELECT T1.name , count(*) FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed BETWEEN 50 AND 60
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.date LIKE "2012" AND T2.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date LIKE "2012")
SELECT count(*) * 100.0 / (SELECT count(*) FROM Player) FROM Player WHERE preferred_foot = 'left' AND birthday BETWEEN '1987-01-01' AND '1992-12-31'
SELECT avg(T1.long_shots) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ahmed Samir Farag"
SELECT player_name FROM Player WHERE height > 180 ORDER BY avg_heading_accuracy DESC LIMIT 10
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2009/2010" AND avg(T2.home_team_goal) > avg(T2.away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970-10-%"
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date LIKE "2011%"
SELECT avg(home_team_goal) FROM MATCH AS T1 JOIN Country AS T2 ON T1.country_id = T2.id WHERE T2.name = 'Poland' AND T1.season = '2010/2011'
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T1.height DESC LIMIT 1
SELECT avg(overall_rating) FROM Player_Attributes WHERE date BETWEEN 2010 AND 2015 AND overall_rating > 170
SELECT abs(avg(T1.ball_control) - avg(T2.ball_control)) FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 ON T1.date = T2.date WHERE T1.player_name = 'Abdou Diallo' AND T2.player_name = 'Aaron Appindangoye'
SELECT player_name FROM Player WHERE birthday < (SELECT birthday FROM Player WHERE player_name = "Abdelaziz Barrada") AND player_name = "Aaron Lennon"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = 'left' AND attacking_work_rate = 'attack'
SELECT count(*) FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_X1 WHERE T1.birthday < "1986" AND T2.season = "2013"
SELECT DISTINCT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM MATCH AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T2.name = "Jupiler Pro League" AND T1.date LIKE "2009-04-%" AND T1.country_id = "Belgium"
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2008/2009" GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 1
SELECT (T1.overall_rating - T2.overall_rating) / T2.overall_rating * 100 FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 WHERE T1.date = T2.date AND T1.player_name = "Ariel Borysiuk" AND T2.player_name = "Paulin Puel"
SELECT avg(overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Pietro Marino'
SELECT chanceCreationPassing , chanceCreationPassingClass FROM Team_Attributes WHERE team_long_name = 'Ajax' ORDER BY chanceCreationPassing DESC LIMIT 1
SELECT DISTINCT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.date = "2016-06-23" AND T2.overall_rating = 77 ORDER BY T1.birthday LIMIT 1
SELECT overall_rating FROM Player_Attributes WHERE date = "2016/2/4" AND player_name = "Aaron Mooy"
SELECT attacking_work_rate FROM Player_Attributes WHERE date = "2015/5/1" AND player_name = "Francesco Migliore"
SELECT date FROM Player_Attributes WHERE player_name = "Kevin Constant" AND crossing = (SELECT max(crossing) FROM Player_Attributes WHERE player_name = "Kevin Constant") ORDER BY date ASC LIMIT 1
SELECT T1.buildUpPlayPassingClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_short_name = 'FC Lorient' AND T2.date = '2010-02-22'
SELECT defenceAggressionClass FROM Team_Attributes WHERE date = "2015-09-10" AND team_long_name = "Hannover 96"
SELECT avg(overall_rating) FROM Player_Attributes WHERE date BETWEEN '2007-02-22' AND '2016-04-21' AND player_name = 'Marko Arnautovic'
SELECT overall_rating FROM Player_Attributes WHERE date = "2013/7/12" AND player_name = "Landon Donovan" UNION SELECT overall_rating FROM Player_Attributes WHERE date = "2013/7/12" AND player_name = "Jordan Bowery"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.attacking_work_rate = "Attack" INTERSECT SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.defensive_work_rate = "Defence"
SELECT T1.team_short_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.chanceCreationPassingClass = "Safe"
SELECT count(*) FROM Player WHERE birthday > "1990" AND player_name LIKE "Aaron%"
SELECT DISTINCT overall_rating FROM Player_Attributes WHERE player_fifa_api_id = 6 UNION SELECT DISTINCT overall_rating FROM Player_Attributes WHERE player_fifa_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = 'right' ORDER BY potential LIMIT 4
SELECT count(*) FROM Player_Attributes WHERE crossing = (SELECT max(crossing) FROM Player_Attributes) AND preferred_foot = 'left'
SELECT home_team_goal , away_team_goal FROM MATCH WHERE date = "2008-09-24" AND league_id = (SELECT id FROM League WHERE name = "Jupiler League" AND country_id = (SELECT id FROM Country WHERE name = "Belgium"))
SELECT buildUpPlaySpeedClass FROM Team_Attributes WHERE team_long_name = "KSV Cercle Brugge"
SELECT finishing , curve FROM Player ORDER BY weight DESC LIMIT 1
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = 2015 GROUP BY T1.id ORDER BY count(*) DESC LIMIT 4
SELECT T1.team_long_name FROM Team AS T1 JOIN MATCH AS T2 ON T1.team_api_id = T2.away_team_api_id ORDER BY T2.home_team_goal DESC LIMIT 1
SELECT DISTINCT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY overall_rating DESC LIMIT 1
SELECT count(*) * 100.0 / (SELECT count(*) FROM Player) FROM Player WHERE height < 180 AND strength > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 20 AND T2.positiontext = "Eliminated"
SELECT T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 19 AND T2.number = 2 ORDER BY T2.q1 ASC LIMIT 1
SELECT T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany"
SELECT T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "Australian Grand Prix"
SELECT T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "Abu Dhabi Grand Prix"
SELECT q1 FROM qualifying WHERE raceid = 354 AND driverid = (SELECT driverid FROM drivers WHERE forename = "Bruno" AND surname = "Senna")
SELECT T1.number FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 903 AND T2.q3 = "0:01:54"
SELECT count(*) FROM results WHERE raceid IN ( SELECT raceid FROM races WHERE name = "Bahrain Grand Prix" AND YEAR = 2007 ) AND statusid IN ( SELECT statusid FROM status WHERE status = "DNF" )
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 592 ORDER BY T1.dob LIMIT 1
SELECT T1.url FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 161 AND T2.time = "0:01:27"
SELECT T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "Malaysian Grand Prix"
SELECT T1.url FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 45 AND T2.q3 = "0:01:33"
SELECT T1.url FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year WHERE T2.round = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 872 AND T2.position = "1" ORDER BY T1.dob DESC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid ORDER BY T2.fastestlapspeed DESC LIMIT 1
SELECT (T1.fastestlapspeed - T2.fastestlapspeed) / T2.fastestlapspeed * 100 FROM results AS T1 JOIN results AS T2 WHERE T1.number = 853 AND T2.number = (SELECT max(number) FROM results WHERE number < 853)
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.date = "1983-07-16"
SELECT name FROM races ORDER BY YEAR , date ASC LIMIT 1
SELECT T1.forename , T1.surname , T2.points FROM drivers AS T1 JOIN driverstandings AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = (SELECT max(raceid) FROM races) ORDER BY T2.points DESC LIMIT 1
SELECT T1.driverid , T1.raceid , min(T2.milliseconds) FROM pitstops AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid AND T1.raceid = T2.raceid GROUP BY T1.driverid , T1.raceid
SELECT avg(T2.time) FROM races AS T1 JOIN laptimes AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.name = "Malaysian Grand Prix" AND T1.year = 2009 AND T3.forename = "Lewis" AND T3.surname = "Hamilton"
SELECT count(*) FROM ( SELECT * FROM circuits WHERE name != "Bahrain International Circuit" AND YEAR >= 2010 )
SELECT T1.forename , T1.surname , T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverstandings AS T2 ON T1.driverid = T2.driverid GROUP BY T1.driverid ORDER BY count(*) DESC LIMIT 1
SELECT forename , surname , dob FROM drivers WHERE nationality = "Japanese" ORDER BY dob DESC LIMIT 1
SELECT T1.name , T2.circuit_name , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T1.year = 2005 AND T1.month = 9
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T2.driverid = "77" AND fastestlap = "1"
SELECT T1.name , T1.date , T2.points FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T2.driverid = ( SELECT driverid FROM drivers WHERE forename = "Lewis" AND surname = "Hamilton" ) ORDER BY T1.date ASC LIMIT 1
SELECT count(*) * 100 / (SELECT count(*) FROM circuits WHERE country = "Germany") FROM circuits WHERE LOCATION LIKE "%Europe%"
SELECT lat , lng FROM circuits WHERE name = "Silverstone"
SELECT circuitRef FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = "Canadian Grand Prix" AND T3.year = 2007 AND T2.rank = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T2.driverid = ( SELECT driverid FROM drivers WHERE forename = "Lewis" AND surname = "Hamilton" ) ORDER BY T2.rank ASC LIMIT 1
SELECT max(T2.fastestlapspeed) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.name = "Spanish Grand Prix" AND T1.year = 2009
SELECT rank FROM results WHERE raceid = 5 AND driverid = ( SELECT driverid FROM drivers WHERE forename = "Lewis" AND surname = "Hamilton" )
SELECT T1.time FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "AustChineseralian Grand Prix" AND T2.year = 2008 AND T1.rank = 2
SELECT count(*) FROM (SELECT DISTINCT driverid FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = 'Chinese Grand Prix' AND T2.year = 2008 AND T1.position < 11)
SELECT (T1.fastestlapspeed - T2.fastestlapspeed) / T2.fastestlapspeed * 100 FROM results AS T1 JOIN results AS T2 WHERE T1.rank = 1 AND T2.rank = 20 AND T1.raceid = 6 AND T2.raceid = 6
SELECT count(*) FROM circuits WHERE LOCATION = "Adelaide" AND country = "Australia"
SELECT max(T1.points) FROM constructorStandings AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 291 AND T2.points = 0
SELECT count(*) FROM (SELECT T1.name FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid WHERE T1.nationality = "Japanese" AND T2.points = 0 GROUP BY T1.name HAVING count(*) = 2)
SELECT count(*) FROM (SELECT T1.driverid FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "Japanese" AND T2.statusid = 1 AND T2.year BETWEEN 2007 AND 2009)
SELECT avg(T2.time) , T1.year FROM seasons AS T1 JOIN results AS T2 ON T1.year = T2.year WHERE T2.rank = 1 AND T1.year < 1975 GROUP BY T1.year
SELECT T1.number FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.year = 2009 ORDER BY T2.rank LIMIT 1
SELECT avg(T2.fastestlapspeed) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.name = "Spanish Grand Prix" AND T1.year = 2009
SELECT count(*) FROM (SELECT * FROM drivers WHERE dob < 1985 INTERSECT SELECT * FROM laptimes WHERE lap > 50 INTERSECT SELECT * FROM seasons WHERE YEAR >= 2000 AND YEAR <= 2005)
SELECT count(*) FROM (SELECT T1.driverid , T2.time FROM laptimes AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T2.nationality = "French" AND T1.time < "02:00.00")
SELECT code FROM drivers WHERE nationality = "American"
SELECT code FROM drivers ORDER BY dob DESC LIMIT 3
SELECT driverRef FROM drivers WHERE nationality = "German" ORDER BY dob DESC LIMIT 1
SELECT T1.driverid , T1.code FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T1.dob LIKE "%1971%" AND T2.fastestlap = 1
SELECT count(*) FROM results WHERE raceid BETWEEN 50 AND 100 AND statusid = 'Disqualified'
SELECT count(*) , LOCATION , lat , lng FROM circuits WHERE country = "Austria" GROUP BY LOCATION
SELECT T1.name , T1.date , T1.time , T2.year FROM races AS T1 JOIN qualifying AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid ORDER BY T3.dob DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN pitstops AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "German" AND T1.dob BETWEEN 1980 AND 1985 GROUP BY T1.driverid ORDER BY AVG(T2.duration) LIMIT 3
SELECT T1.forename , T1.surname , T2.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND T3.year = 2008 AND T2.position = 1
SELECT T1.constructorRef , T1.url FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Singapore GP" AND T3.year = 2009 AND T2.position = 1
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.superhero_name = "3-D Man"
SELECT T1.points , T2.name , T2.nationality FROM constructorStandings AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T1.raceid = T3.raceid WHERE T3.name = "Monaco Grand Prix" AND T3.year BETWEEN 1980 AND 2010 ORDER BY T1.points DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid JOIN circuits AS T4 ON T3.circuitid = T4.circuitid WHERE T4.name = "Marina Bay Street Circuit" AND T3.year = 2008 AND T3.round = 3 ORDER BY T2.position ASC LIMIT 1
SELECT T1.forename , T1.surname , T1.nationality , T2.name FROM drivers AS T1 JOIN races AS T2 ON T1.driverid = T2.circuitid ORDER BY T1.dob DESC LIMIT 1
SELECT count(*) FROM results AS T1 JOIN status AS T2 ON T1.statusid = T2.statusid WHERE T1.raceid = (SELECT raceid FROM races WHERE name = "Canadian Grand Prix") AND T2.status = "Accident" ORDER BY count(*) DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid ORDER BY T2.milliseconds LIMIT 20
SELECT T1.circuitRef , T1.name , T1.location , T1.country , T1.lat , T1.lng , T1.alt , T1.url FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T1.country = "Italy"
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 JOIN superpower AS T3 ON T1.id = T2.hero_id AND T2.power_id = T3.id WHERE T3.power_name = "Super Strength" AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 JOIN superpower AS T3 ON T1.id = T2.hero_id AND T2.power_id = T3.id WHERE T3.power_name = "Agility" AND T1.eye_colour_id = (SELECT id FROM colour WHERE colour = "Blue")
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "blue" INTERSECT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T2.colour = "blond"
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = "Marvel Comics" ORDER BY T1.height_cm DESC
SELECT T1.colour , COUNT(*) FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.publisher_id = (SELECT id FROM publisher WHERE publisher_name = "Marvel Comics") GROUP BY T1.id ORDER BY COUNT(*) DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 JOIN superpower AS T3 ON T1.id = T2.hero_id AND T2.power_id = T3.id JOIN publisher AS T4 ON T1.publisher_id = T4.id WHERE T4.publisher_name = 'Marvel Comics' AND T3.power_name = 'Super Strength'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.weight_kg LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN colour AS T3 ON T1.eye_colour_id = T3.id WHERE T3.colour = "gold" AND T2.publisher_name = "Marvel Comics"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_value = (SELECT min(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = "intelligence"))
SELECT T1.race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = "Copycat"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = "durability") AND T2.attribute_value < 50
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 JOIN superpower AS T3 ON T1.id = T2.hero_id AND T2.power_id = T3.id WHERE T3.power_name = "Death Touch"
SELECT count(*) FROM hero_attribute AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id JOIN attribute AS T3 ON T3.id = T1.attribute_id JOIN gender AS T4 ON T4.id = T2.gender_id WHERE T3.attribute_name = "strength" AND T1.attribute_value = 100 AND T4.gender = "female"
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.alignment_id = (SELECT id FROM alignment WHERE alignment = "Chaotic") GROUP BY T1.publisher_name
SELECT count(*) FROM publisher WHERE publisher_name = "DC Comics" UNION SELECT count(*) FROM publisher WHERE publisher_name = "Marvel Comics"
SELECT id FROM publisher WHERE publisher_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = "female"
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.gender_id = (SELECT id FROM gender WHERE gender = 'male') LIMIT 5
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id = "null"
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.race_id = (SELECT id FROM race WHERE race = "Human")
SELECT count(*) * 100.0 / count(*) FROM superhero WHERE height_cm BETWEEN 150 AND 180 AND publisher_id = (SELECT id FROM publisher WHERE publisher_name = "Marvel Comics")
SELECT superhero_name FROM superhero WHERE weight_kg > (SELECT avg(weight_kg) FROM superhero) * 1.79 AND gender_id = 1
SELECT T2.power_name FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T1.hero_id = 1
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = "Stealth"
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_value = (SELECT max(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = "strength"))
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = "Dark Horse Comics" ORDER BY T1.weight_kg DESC LIMIT 1
SELECT T1.eye_colour_id , T1.hair_colour_id , T1.skin_colour_id FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T2.publisher_name = "Dark Horse Comics" AND T3.gender = "Female"
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.eye_colour_id = T2.hair_colour_id AND T2.eye_colour_id = T2.skin_colour_id
SELECT count(*) , T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id JOIN gender AS T3 ON T2.gender_id = T3.id WHERE T3.gender = "female" AND T1.colour = "blue" GROUP BY T1.colour
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id JOIN superhero AS T3 ON T3.id = T1.hero_id WHERE T3.superhero_name = "Amazo"
SELECT T1.height_cm FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "amber"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "black" INTERSECT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T2.colour = "black"
SELECT T1.superhero_name FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = "Neutral"
SELECT count(*) FROM hero_attribute WHERE attribute_value = (SELECT max(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = "strength"))
SELECT count(*) , percent FROM (SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T3.gender = "female" AND T2.publisher_name = "Marvel Comics") AS T4 JOIN (SELECT count(*) FROM superhero AS T1 JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T3.gender = "female") AS T5 ON T4.count(*) = T4.count(*) GROUP BY T4.count(*) , T5.count(*)
SELECT weight_kg FROM superhero WHERE superhero_name = "Emil Blonsky" UNION SELECT weight_kg FROM superhero WHERE superhero_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T3 ON T1.id = T3.hero_id JOIN superpower AS T2 ON T3.power_id = T2.id WHERE T1.superhero_name = "Abomination"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_name = "speed" ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T2.hero_id = (SELECT id FROM superhero WHERE superhero_name = "3-D Man")
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "blue" INTERSECT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T2.colour = "brown"
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Hawkman" OR T2.superhero_name = "Karate Kid" OR T2.superhero_name = "Speedy"
SELECT count(*) * 100 / (SELECT count(*) FROM superhero) FROM superhero JOIN colour ON superhero.eye_colour_id = colour.id WHERE colour.colour = "blue"
SELECT count(*) , T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id WHERE T1.gender = "Male" GROUP BY T1.gender
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = "Karen Beecher-Duncan"
SELECT count(eye_colour_id) - count(weight_kg) FROM superhero WHERE weight_kg = "null"
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.skin_colour_id = T2.id JOIN alignment AS T3 ON T1.alignment_id = T3.id WHERE T2.colour = "green" AND T3.alignment = "villain"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 JOIN superpower AS T3 ON T1.id = T2.hero_id AND T2.power_id = T3.id WHERE T3.power_name = "Wind Control" ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T4.id = T3.power_id WHERE T4.power_name = 'Phoenix Force'
SELECT count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "DC Comics" UNION SELECT count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "Marvel Comics"
SELECT DisplayName FROM users ORDER BY Reputation DESC LIMIT 1
SELECT displayname FROM users WHERE creationdate LIKE "2011%"
SELECT count(*) FROM users WHERE lastaccessdate > '2014-09-01T00:00:00'
SELECT ownerdisplayname FROM posts WHERE title = "Eliciting priors from experts"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "csgillespie"
SELECT lasteditordisplayname FROM posts WHERE title = "Examples for teaching: Correlation does not mean causation"
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.age > 40 AND T2.score > 19
SELECT T1.Body FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.ExcerptPostId WHERE T2.TagName = "bayesian"
SELECT avg(T1.score) FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.displayname = 'csgillespie'
SELECT count(*) , avg(T1.age) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T2.score > 5 GROUP BY T1.age
SELECT T1.FavoriteCount FROM posts AS T1 JOIN comments AS T2 ON T1.id = T2.postid WHERE T2.userid = 3025 AND T2.CreationDate = "2014-04-23 20:29:39"
SELECT T1.CommentCount FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserId = 23853 AND T2.CreationDate = "2013-07-12T09:08:18"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT count(*) FROM posts AS T1 JOIN votes AS T2 ON T1.id = T2.postid WHERE T1.owneruserid = 24
SELECT viewcount FROM posts WHERE title = "Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer"
SELECT Text FROM comments WHERE Score = 17
SELECT userdisplayname FROM posthistory WHERE text = "thank you user93!"
SELECT T1.DisplayName , T1.Reputation FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Understanding what Dassault iSight is doing?'
SELECT owneruserid FROM posts WHERE title = "Open source tools for visualizing multi-dimensional data?"
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T2.PostId = T3.Id WHERE T3.Title LIKE '%variance%' AND T2.BountyAmount = 50
SELECT T1.Title , T1.CommentCount FROM posts AS T1 JOIN tags AS T2 ON T1.Tags = T2.TagName WHERE T2.TagName = 'humor' GROUP BY T1.Tags
SELECT count(*) FROM (SELECT T1.UserId FROM users AS T1 JOIN badges AS T2 ON T1.Id = T2.UserId GROUP BY T1.Id HAVING count(*) > 5)
SELECT T1.UserId FROM posthistory AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount >= 1000 GROUP BY T1.PostId HAVING COUNT(*) = 1
SELECT (count(*) * 100) - (count(*) * 100) FROM badges WHERE name = 'Student' AND date LIKE '2010%' UNION SELECT (count(*) * 100) - (count(*) * 100) FROM badges WHERE name = 'Student' AND date LIKE '2011%'
SELECT avg(T1.upvotes) , avg(T2.age) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid GROUP BY T1.id HAVING count(*) > 10
SELECT sum(CASE WHEN creationdate LIKE "2010%" THEN 1 ELSE 0 END) / sum(CASE WHEN creationdate LIKE "2011%" THEN 1 ELSE 0 END) FROM votes
SELECT T1.id FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.displayname = 'slashnick' ORDER BY T1.answercount DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Harvey Motulsky" UNION SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Noah Snyder" ORDER BY T1.Score DESC LIMIT 1
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T2.OwnerDisplayName = "Mark Meckes" EXCEPT SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id JOIN comments AS T3 ON T2.Id = T3.PostId
SELECT count(*) * 100 / (SELECT count(*) FROM posts) FROM posts WHERE tags LIKE '%R%'
SELECT viewcount FROM posts WHERE ownerdisplayname = "Mornington" - viewcount FROM posts WHERE ownerdisplayname = "Amos"
SELECT avg(MONTH(T1.CreationDate)) FROM postlinks AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.AnswerCount <= 2 AND T1.CreationDate BETWEEN "2010-01-01" AND "2010-12-31"
SELECT T1.CreationDate FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = 'chl' ORDER BY T1.CreationDate ASC LIMIT 1
SELECT T2.DisplayName FROM badges AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Name = "Autobiographer" ORDER BY T1.Date ASC LIMIT 1
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.location = "United Kingdom" AND T2.favoritecount >= 4
SELECT T1.id , T1.title FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.displayname = "Harvey Motulsky" ORDER BY T1.viewcount DESC LIMIT 1
SELECT T1.id , T1.OwnerDisplayName FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.id WHERE T1.CreaionDate LIKE "2010%" ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) * 100 / (SELECT count(*) FROM posts) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.reputation > 1000 AND T1.creationdate BETWEEN "2011-01-01" AND "2011-12-31"
SELECT T1.ViewCount , T2.DisplayName FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = "Computer Game Datasets"
SELECT T2.CommentCount FROM posts AS T1 JOIN tags AS T2 ON T1.Tags = T2.TagName ORDER BY T1.Score DESC LIMIT 1
SELECT T1.Text , T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = "Analysing wind data with R" ORDER BY T1.CreationDate DESC LIMIT 10
SELECT count(*) , T1.id FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.reputation = (SELECT max(reputation) FROM users) AND T1.score > 50 GROUP BY T1.id
SELECT excerptpostid , wikipostid FROM tags WHERE tagname = "sample"
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine, you win :)"
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) FROM comments WHERE postid IN (SELECT id FROM posts WHERE commentcount = 1) AND score = 0
SELECT count(*) * 100.0 / count(DISTINCT T1.id) FROM users AS T1 JOIN comments AS T2 ON T1.id = T2.userid WHERE T2.score BETWEEN 5 AND 10 AND T1.upvotes = 0
SELECT name FROM cards WHERE hasFoil = 1 AND edhrecRank < 10
SELECT name FROM cards WHERE availability = 'Borderless' AND hasFoil = 0
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Gladiator" AND T2.status = "Banned" AND T1.rarity = "Mythic"
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = "Artifact" AND T2.isAlternative = 0 AND T1.format = "Vintage"
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.power = "Unknown" AND T2.format = "Commander"
SELECT T1.name , T1.text , T4.text FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid JOIN foreign_data AS T3 ON T1.uuid = T3.uuid JOIN rulings AS T4 ON T1.uuid = T4.uuid WHERE T1.artist = "Stephen Daniel"
SELECT T1.name , T1.artist FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) * 100 / (SELECT count(*) FROM cards) FROM cards WHERE availability = "Chinese Simplified"
SELECT count(*) FROM cards WHERE power = "∞"
SELECT borderColor FROM cards WHERE name = "Ancestor's Chosen"
SELECT text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) * 100 / (SELECT count(*) FROM cards) FROM cards WHERE borderless = 1
SELECT count(*) , sum(CASE WHEN T1.language = "fr" THEN 1 ELSE 0 END) FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.isStorySpotlight = 1
SELECT count(*) FROM cards WHERE originaltype = "Summon - Angel" AND subtypes != "Angel"
SELECT id FROM cards WHERE duelDeck = "Duel Deck"
SELECT count(*) FROM cards WHERE rarity = "Banned" AND borderColor = "White"
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = "Artifact" AND T1.colors = "Black" AND T2.language = "foreign"
SELECT mana_cost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "black" AND availability = "paper" AND mtgo = "yes"
SELECT count(*) , id FROM cards WHERE isStorySpotlight = 1 AND text = "" GROUP BY id
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = "Brazilian Portuguese" AND T2.block = "Commander"
SELECT translation FROM set_translations WHERE language = "German"
SELECT count(*) FROM cards WHERE power = "Unknown" AND keywords LIKE "%triggered%*"
SELECT count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = "This is a triggered mana ability." AND T1.isAlternative = 0 AND T1.isFullArt = 0 AND T1.isOnlineOnly = 0 AND T1.isPromo = 0 AND T1.isReprint = 0 AND T1.isStorySpotlight = 0 AND T1.isTimeshifted = 0 AND T1.isOversized = 0 AND T1.isStarter = 0 AND legality_status = "legal" AND T1.faceConvertedManaCost = T1.convertedManaCost
SELECT T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.artist = "Matthew D. Wilson" AND T1.type = "Creature" AND T1.layout = "normal" AND T1.borderColor = "black" AND T2.language = "fr"
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = "Ravnica" AND T2.baseSetSize = 180
SELECT count(*) / (SELECT count(*) FROM cards) FROM cards WHERE legalities.format = "Commander" AND legalities.status = "Legal" AND hasContentWarning = 0
SELECT count(*) / (SELECT count(*) FROM cards WHERE power = "") FROM foreign_data WHERE language = "fr"
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT count(*) FROM cards WHERE layout != "normal"
SELECT DISTINCT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Archenemy" AND T2.code = "ARC"
SELECT language FROM set_translations WHERE translation = "A Pedra Fellwar"
SELECT name FROM cards WHERE convertedManaCost > (SELECT convertedManaCost FROM cards WHERE name = "Shrine Keeper") AND name = "Serra Angel"
SELECT T2.translation FROM cards AS T1 JOIN set_translations AS T2 ON T1.setCode = T2.setCode WHERE T1.name = "Ancestor's Chosen" AND T2.language = "Italian"
SELECT count(*) FROM foreign_data WHERE name = "Ancestor's Chosen" AND language = "ko"
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Hauptset Zehnte Edition" AND T1.artist = "Adam Rex"
SELECT translation FROM set_translations WHERE language = "zh-CN" AND setCode = "8ED"
SELECT count(*) FROM cards WHERE name = "Angel of Mercy" AND isOnlineOnly = 1
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.block = "Ice Age" AND T2.language = "Italian"
SELECT count(*) FROM cards WHERE name = "Adarkar Valkyrie" AND availability != "US"
SELECT count(*) FROM (SELECT T1.baseSetSize FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = "Italian") WHERE T1.baseSetSize < 100
SELECT artist FROM cards WHERE setCode = "Coldsnap" AND artist IN ("Jeremy Jarvis", "Aaron Miller", "Chippy")
SELECT count(*) FROM cards WHERE convertedManaCost > 5 AND power = "Unknown" AND setCode = "Coldsnap"
SELECT T2.flavorText FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.name = "Ancestor's Chosen" AND T2.language = "Italian"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T2.setCode = T3.code WHERE T3.name = "Coldsnap" AND T1.date LIKE "2006-05-05"
SELECT T2.translation FROM cards AS T1 JOIN set_translations AS T2 ON T1.uuid = T2.uuid WHERE T1.setCode = "Coldsnap" AND T2.language = "Italian" ORDER BY T1.convertedManaCost DESC LIMIT 1
SELECT count(*) * 100 / (SELECT count(*) FROM cards WHERE setcode = "Coldsnap") FROM cards WHERE convertedmanacost = 7 AND setcode = "Coldsnap"
SELECT count(*) * 100 / (SELECT count(*) FROM cards WHERE setcode = "Coldsnap") FROM cards WHERE edhrecrank < 100
SELECT T1.format , T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = "Banned" GROUP BY T1.format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.status FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.setCode = "HOU"
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.code WHERE T2.language = 'ko' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.code WHERE T2.language = 'ja'
SELECT T1.frameVersion , T2.name FROM cards AS T1 JOIN cards AS T2 ON T1.id = T2.id WHERE T1.artist = "Allen Williams" INTERSECT SELECT T2.name FROM cards AS T1 JOIN legalities AS T2 ON T1.id = T2.uuid WHERE T2.status = "Banned"
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.num_oxygen) FROM (SELECT count(*) , T2.molecule_id FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = "O" GROUP BY T2.molecule_id HAVING T2.label = "single-bonded")
SELECT avg(T1.single_bonds) FROM (SELECT T2.molecule_id , count(*) FROM molecule AS T2 JOIN atom AS T3 ON T2.molecule_id = T3.molecule_id JOIN bond AS T4 ON T4.molecule_id = T2.molecule_id WHERE T4.bond_type = 'single' AND T2.label = 'carcinogenic' GROUP BY T2.molecule_id) AS T1
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T2.atom_id = T3.molecule_id WHERE T3.bond_type = "triple" AND T1.label = "carcinogenic"
SELECT sum(T1.weight) / sum(T2.weight) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T3.molecule_id = T2.molecule_id WHERE T1.element = "C" AND T3.bond_type = "double"
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004_8_9"
SELECT T3.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T1.molecule_id = T3.molecule_id JOIN bond AS T4 ON T2.bond_id = T4.bond_id WHERE T4.bond_type = "double"
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = "H" GROUP BY T1.element ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM molecule WHERE label = "carcinogen") GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T3.bond_type FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T1.atom_id = "TR004_8" AND T2.atom_id2 = "TR004_20"
SELECT count(*) FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.molecule_id WHERE T1.element = "I" AND T1.element = "S" AND T2.bond_type = "single"
SELECT count(*) , sum(CASE WHEN T1.label = "carcinogenic" AND T2.element != "F" THEN 1 ELSE 0 END) FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id
SELECT count(*) , sum(CASE WHEN T1.label = 'carcinogenic' THEN 1 ELSE 0 END) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple'
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR000" ORDER BY T1.element LIMIT 3
SELECT count(*) * 100.0 / (SELECT count(*) FROM bond WHERE molecule_id = "TR008") FROM bond WHERE molecule_id = "TR008" AND bond_type = "double"
SELECT count(*) * 100.0 / (SELECT count(*) FROM molecule) FROM molecule WHERE label = "carcinogenic"
SELECT sum(T1.amount) / T2.total_atoms * 100 FROM (SELECT T3.molecule_id , T3.element , count(*) FROM atom AS T3 JOIN molecule AS T4 ON T3.molecule_id = T4.molecule_id WHERE T4.label = "TR206" AND T3.element = "H" GROUP BY T3.molecule_id) AS T1 JOIN (SELECT count(*) FROM atom WHERE molecule_id = "TR206") AS T2
SELECT T1.element , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR060" AND T1.element = "toxicology"
SELECT T1.bond_type , T2.carcinogenic FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.molecule_id = "TR010" GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T1.molecule_id = T3.molecule_id WHERE T3.bond_type = 'single' AND T1.label NOT IN (SELECT label FROM molecule WHERE label LIKE '%carcinogenic%') ORDER BY T1.label LIMIT 3
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T4.molecule_id = T3.molecule_id WHERE T1.atom_id = 12 AND T4.molecule_id = "TR009"
SELECT T1.bond_type , T2.atom_id , T2.atom_id2 FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id WHERE T1.bond_id = "TR001_6_9"
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.atom_id BETWEEN 21 AND 25 INTERSECT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogenic'
SELECT T1.bond_type FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id JOIN atom AS T4 ON T2.atom_id2 = T4.atom_id WHERE T3.element = 'P' AND T4.element = 'N'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "double" GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.num_bonds) FROM (SELECT T2.atom_id , count(*) FROM atom AS T2 JOIN connected AS T1 ON T2.atom_id = T1.atom_id WHERE T2.element = "I" GROUP BY T2.atom_id)
SELECT element FROM atom EXCEPT SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id
SELECT T1.atom_id , T2.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id IN (SELECT T2.bond_id FROM bond AS T2 JOIN molecule AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.label = "TR041" AND T2.bond_type = "triple")
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T3.element FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T1.bond_type = "triple"
SELECT count(*) * 100 / (SELECT count(*) FROM bond WHERE bond_type = 'single') FROM bond WHERE bond_type = 'single' AND molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic')
SELECT count(*) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T3.molecule_id = T2.molecule_id JOIN connected AS T4 ON T4.bond_id = T3.bond_id WHERE T3.bond_type = "triple" AND T1.element = "P" OR T1.element = "Br"
SELECT sum(T1.count) / count(*) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T3.molecule_id = T2.molecule_id WHERE T1.element = "Cl" AND T3.bond_type = "single"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_id = "TR001_10_11"
SELECT sum(T1.count) * 100.0 / T2.count FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = "Cl" AND T2.label = "Carcinogen"
SELECT count(*) , T1.molecule_id FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = "carcinogenic" GROUP BY T1.molecule_id HAVING count(*) = 4
SELECT sum(count) , T1.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = "H" AND T2.molecule_id = "TR006" GROUP BY T2.label
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label != "carcinogen" GROUP BY T1.molecule_id HAVING count(*) > 5
SELECT count(*) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T1.avgscrmath > 400 AND T2.virtual = 'Y'
SELECT cds FROM satscores WHERE enroll12 > 500
SELECT max(T1.Percent (%) Eligible FRPM (Ages 5-17)) FROM satscores AS T1 JOIN frpm AS T2 ON T1.cds = T2.CDSCode WHERE T1.NumGE1500 > 0.3 * T1.NumTstTakr
SELECT T1.AvgScrWrite , T2.CharterNum FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T1.AvgScrWrite > 499 ORDER BY T1.AvgScrWrite DESC
SELECT T1.schoolname , T1.street FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.enrollment (ages 5-17) - T1.enrollment (K-12) > 30
SELECT T1.schoolname FROM frpm AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.CDS WHERE T1.Percent (%) Eligible Free (K-12) > 0.1 INTERSECT SELECT T2.sname FROM satscores AS T2 WHERE T2.NumGE1500 >= 1
SELECT T1.FundingType FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.County = "Riverside" AND T2.AvgScrMath > 400
SELECT T1.schoolname , T1.street , T1.city , T1.zip FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.county = "Monterey" AND T2.Percent (%) Eligible FRPM (Ages 5-17) > 800 AND T1.schooltype = "High School"
SELECT T1.school , T1.avgscrwrite , T2.charternum FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.openDate > 1991 OR T2.closeddate < 2000
SELECT T1.schoolname , T1.districtname , T1.countyname , T1.doctype FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.enrollment.(k-12) - T1.enrollment.(ages 5-17) > ( SELECT avg(enrollment.(k-12) - enrollment.(ages 5-17)) FROM frpm WHERE charterfundingtype = 'Local' ) AND T2.doctype = 'Local'
SELECT Percent_ (%) Eligible_Free_ (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 2 OFFSET 8
SELECT percent_eligible_frpm FROM frpm WHERE low_grade = 1 AND high_grade = 12 AND district_type = "66" ORDER BY frpm_count DESC LIMIT 5
SELECT street , city , zip , state FROM schools ORDER BY EILName ASC LIMIT 1
SELECT T1.AdmFName1 , T1.AdmLName1 FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.NumGE1500 DESC LIMIT 1
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.openDate >= "1980-01-01" AND T2.openDate <= "1980-12-31" AND T2.district = "Fresno"
SELECT T1.phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.district = "Fresno Unified" ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.school FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Virtual = 'Y' ORDER BY T2.AvgScrRead DESC LIMIT 5
SELECT T1.school , T1.avgscrwrite FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.AdmFName1 = "Ricci" AND T2.AdmLName1 = "Ulrich"
SELECT T1.State FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.StatusType = "Special Education" ORDER BY T2.enroll12 DESC LIMIT 1
SELECT avg(count(*)) FROM schools WHERE openDate LIKE "1980-%" AND county = "Alameda" AND district LIKE "Elementary School District"
SELECT count(*) FROM frpm WHERE district Type = "Merged Unified School District" AND county Name = "Orange" / count(*) FROM frpm WHERE district Type = "Merged Elementary School District"
SELECT T1.MailStreet , T1.MailCity , T1.MailZip , T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrMath DESC LIMIT 6 OFFSET 1
SELECT count(*) FROM frpm WHERE county_name = "Los Angeles" AND percent_eligible_free_k12 < 0.18 AND charter_school_y_n = "N"
SELECT sum(T1.Enrollment (Ages 5-17)) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.School = 'State Special School' AND T2.City = 'Fremont' AND T1.`Academic Year` = '2014-15'
SELECT Percent (%) Eligible FRPM (Ages 5-17) FROM frpm WHERE County Name = "Los Angeles" AND Low Grade = "K" AND High Grade = "9"
SELECT county FROM frpm WHERE county LIKE "%San%" OR county LIKE "%Santa%" GROUP BY county ORDER BY count(*) DESC LIMIT 1
SELECT gsoffered FROM schools ORDER BY longitude DESC LIMIT 1
SELECT count(*) , city FROM schools WHERE GSserved = "K-8" AND Magnet = 1 GROUP BY city
SELECT T1.District_Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT T1.AdmEmail1 FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.County = "San Bernardino" AND T1.City = "San Bernardino City Unified" AND T1.OpenDate BETWEEN "2009-01-01" AND "2010-12-31" AND T2.School Type = "Public Intermediate/Middle" AND T2.District Type = "Unified"
SELECT count(*) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.A2 = "East Bohemia" AND T2.frequency = "Issuance"
SELECT count(*) FROM (SELECT district_id FROM client GROUP BY district_id HAVING avg(birth_date) > 6000 AND avg(birth_date) < 10000)
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'male' AND T2.A2 = 'North Bohemia' AND T1.birth_date > '1950-01-01'
SELECT T1.account_id , avg(T1.amount) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.district_id = T3.district_id WHERE T3.gender = 'Female' GROUP BY T1.account_id ORDER BY avg(T1.amount) LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id GROUP BY T1.account_id ORDER BY avg(T1.amount) DESC LIMIT 1
SELECT T1.account_id , T1.date , T1.amount FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.status = 'Approved' AND T1.date LIKE '1997%' ORDER BY T1.amount ASC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.status = 'approved' AND T2.duration > 12 AND T1.date LIKE '1993%' ORDER BY T2.amount DESC LIMIT 1
SELECT count(*) FROM client AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'Female' AND T1.birth_date < '1950-01-01' AND T2.frequency = 'Open' AND T1.district_id = (SELECT district_id FROM district WHERE district_name = 'Sokolov')
SELECT T1.district_id FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id JOIN account AS T3 ON T2.client_id = T3.account_id WHERE T2.gender = 'F' AND T2.birth_date = '1976-01-29'
SELECT count(T1.gender) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'South Bohemia' GROUP BY T1.district_id HAVING count(*) = (SELECT max(count(*)) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'South Bohemia')
SELECT sum(amount) FROM trans WHERE date >= '1993-03-22' AND date <= '1998-12-27'
SELECT sum(amount) FROM loan WHERE status = 'OK'
SELECT count(*) , sum(amount) FROM loan WHERE amount < 100000 GROUP BY status HAVING sum(amount) = 0
SELECT T1.A2 , T1.A3 , T1.A10 FROM district AS T1 JOIN loan AS T2 ON T1.district_id = T2.district_id WHERE T2.status = 'running' EXCEPT SELECT T1.A2 , T1.A3 , T1.A10 FROM district AS T1 JOIN loan AS T2 ON T1.district_id = T2.district_id WHERE T2.status = 'finished'
SELECT T1.A2 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'female' GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.amount >= 250000 AND T1.status = 'approved' AND T2.frequency = 'M' AND T1.date BETWEEN '1995-01-01' AND '1997-12-31'
SELECT T2.A2 FROM trans AS T1 JOIN district AS T2 ON T1.account_id LIKE T2.district_id WHERE T1.type = 'W' AND T1.date LIKE '1996-01%' GROUP BY T2.A2 ORDER BY sum(T1.amount) DESC LIMIT 10
SELECT count(*) FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T3.A2 = "Branch" AND T2.status = "Running"
SELECT count(*) FROM client WHERE district_id = ( SELECT district_id FROM account WHERE date = '1995-01-01' GROUP BY district_id ORDER BY count(*) DESC LIMIT 1 OFFSET 1 ) AND gender = 'male'
SELECT T1.account_id FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.type = 'Credit' AND T2.amount < (SELECT avg(amount) FROM trans WHERE TYPE = 'Credit' AND date LIKE '1998%') AND T2.date LIKE '1998%'
SELECT T2.A10 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.frequency != "Loan" AND T2.A10 BETWEEN 8000 AND 9000
SELECT avg(T1.A11) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.A11 > 4000 AND T2.date >= "1997-01-01" AND T1.A2 = "1995"
SELECT T1.amount FROM trans AS T1 JOIN client AS T2 ON T1.account_id = T2.district_id WHERE T2.client_id = 3356 AND T1.type = 'W' AND T1.operation = 'C'
SELECT count(*) , gender FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A10 > 10000) GROUP BY gender
SELECT sum(T1.amount) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.district_id = T3.district_id WHERE T3.gender = 'male' AND T1.date BETWEEN 1996 AND 1997
SELECT sum(amount) FROM trans WHERE k_symbol = 'Debit' AND amount = 3539
SELECT count(*) / (SELECT count(*) FROM client WHERE gender = 'male') FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T1.frequency = 'weekly'
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'Female' ORDER BY T2.birth_date ASC , avg(T1.amount) ASC LIMIT 1
SELECT avg(T1.amount) , T2.date FROM loan AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.status = 'running' GROUP BY T2.date
SELECT T1.client_id , T1.birth_date FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN card AS T3 ON T2.disp_id = T3.disp_id WHERE T3.type = 'Credit' INTERSECT SELECT T1.client_id , T1.birth_date FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN loan AS T3 ON T2.disp_id = T3.account_id
SELECT T1.account_id , T3.A2 , T3.A3 FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T1.date = 1993 AND T2.date > ( SELECT max(date) FROM trans WHERE trans.account_id = T1.account_id )
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'east Bohemia' AND T1.date BETWEEN '1995-01-01' AND '2000-12-31'
