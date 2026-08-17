SELECT count(*) FROM customers WHERE currency = 'EUR' / count(*) FROM customers WHERE currency = 'CZK'
SELECT T1.customerid , T1.segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T2.date LIKE "2012%" ORDER BY T2.consumption LIMIT 1
SELECT avg(T2.Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.segment = 'SME' AND T2.date LIKE "2013%"
SELECT avg(Consumption) - avg(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "CZK" EXCEPT SELECT avg(Consumption) - avg(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "EUR" AND T2.date LIKE "2012%"
SELECT T1.date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.currency = "CZK" GROUP BY T1.date ORDER BY sum(T1.consumption) DESC LIMIT 1
SELECT max(T1.consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = 'SME' AND T1.date LIKE "2013%"
SELECT avg(T1.consumption) - avg(T2.consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = "SME" AND T2.currency = "CZK" AND T1.date LIKE "2013%" INTERSECT SELECT avg(T1.consumption) - avg(T2.consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = "LAM" AND T2.currency = "CZK" AND T1.date LIKE "2013%" INTERSECT SELECT avg(T1.consumption) - avg(T2.consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = "KAM" AND T2.currency = "CZK" AND T1.date LIKE "2013%"
SELECT T1.segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = 'EUR' AND T2.date = '2013-01' INTERSECT SELECT T1.segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = 'EUR' AND T2.date = '2012-01'
SELECT sum(Consumption) FROM yearmonth WHERE customerid = 6 AND date BETWEEN "2013-08-01" AND "2013-11-30"
SELECT count(*) FROM gasstations WHERE country = "Czech Republic" AND segment = "discount" - count(*) FROM gasstations WHERE country = "Slovakia" AND segment = "discount"
SELECT count(*) FROM customers WHERE segment = 'SME' AND currency = 'CZK' - count(*) FROM customers WHERE segment = 'SME' AND currency = 'EUR'
SELECT count(*) * 100.0 / count(*) FROM yearmonth WHERE consumption > 46.73 AND segment = 'LAM'
SELECT count(*) * 100.0 / count(DISTINCT customerid) FROM yearmonth WHERE date = "2012-02" AND consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012%"
SELECT DISTINCT T2.description FROM transactions_1k AS T1 JOIN products AS T2 ON T1.productid = T2.productid WHERE T1.date = "2013-09"
SELECT T2.country FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T1.date LIKE "2013-06-%"
SELECT count(*) FROM customers AS t1 JOIN yearmonth AS t2 ON t1.customerid = t2.customerid WHERE t1.currency = 'EUR' AND t2.consumption > 1000
SELECT T3.description FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid JOIN products AS T3 ON T1.productid = T3.productid WHERE T2.country = "Czech Republic"
SELECT DISTINCT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.ChainID = 11
SELECT count(*) FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.country = "Czech Republic" AND T2.date > "2012/1/1"
SELECT T1.currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid WHERE T2.date = "2012/8/24" AND T2.time = "16:25:00"
SELECT T1.segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T2.date = "2012/8/23 21:20:00"
SELECT count(*) FROM transactions_1k WHERE Date = "2012/8/26" AND TIME BETWEEN "8:00" AND "9:00"
SELECT t1.segment FROM customers AS t1 JOIN yearmonth AS t2 ON t1.customerid = t2.customerid JOIN transactions_1k AS t3 ON t2.customerid = t3.customerid WHERE t3.date = "2012/8/24" AND t3.amount = 548.4
SELECT count(*) FROM customers WHERE currency = 'EUR' AND date = '2012/8/25'
SELECT (consumption_2013 - consumption_2012) / consumption_2012 FROM yearmonth WHERE date = "2012/8/25"
SELECT sum(segment) , sum("premium") , sum("premium") / sum(segment) FROM gasstations WHERE country = "SVK"
SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.CustomerID = 38508 UNION SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.CustomerID = 38508 AND T1.Date = "2012-01"
SELECT T1.customerid , avg(T2.price) , T1.currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid GROUP BY T1.customerid ORDER BY sum(T2.amount) DESC LIMIT 1
SELECT T2.Consumption FROM transactions_1k AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Price > 29.00 AND T1.ProductID = 5 AND T2.Date = "2012-08"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Angela" AND T2.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "Women's Soccer" AND T1.position = "Student" AND T1.t_shirt_size = "medium"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN major AS T3 JOIN member AS T4 ON T3.major_id = T4.link_to_major WHERE T4.position = 'Student_Club' GROUP BY T1.event_id HAVING count(*) > 10 INTERSECT SELECT count(*) FROM event WHERE TYPE = 'Meeting'
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 EXCEPT SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 INTERSECT SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 EXCEPT SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 WHERE T1.type = 'fundraiser' user assistant
SELECT sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = "Vice President"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = 'IL' AND T1.position = 'Student_Club'
SELECT approved FROM expense WHERE expense_date = "2019-10-08"
SELECT avg(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T3.event_id = T2.link_to_event WHERE T3.event_date LIKE "9/%" OR T3.event_date LIKE "10/%" AND T1.link_to_member = "Elijah Allen"
SELECT sum(T1.spent) - sum(T2.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_date LIKE "2019%" AND T1.category = "Student_Club" - SELECT sum(T1.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_date LIKE "2020%" AND T1.category = "Student_Club"
SELECT notes FROM event WHERE event_date = "2019/9/14" AND TYPE = "fundraising"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT status FROM event WHERE event_date = "2019/8/20" AND event_name = "Post Cards , Posters"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Brent" AND T2.last_name = "Thomason"
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.department = "Business" AND T2.t_shirt_size = "medium"
SELECT T1.department FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.position = 'President'
SELECT T1.event_date FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.first_name = "Connor" AND T3.last_name = "Hilton"
SELECT count(*) FROM budget WHERE category = "Advertisement" AND link_to_event = "Yearly Kickoff" - count(*) FROM budget WHERE category = "Advertisement" AND link_to_event = "October Meeting"
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.category = 'Pizza'
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.phone = "809-555-3360"
SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Women's Soccer"
SELECT T2.first_name , T2.last_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.department = "School of Applied Sciences , Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(spent) FROM budget WHERE category = "Food"
SELECT T2.first_name , T2.last_name FROM attendance AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id GROUP BY T2.member_id HAVING count(*) > 7
SELECT T2.first_name , T2.last_name FROM budget AS T1 JOIN member AS T2 ON T1.link_to_event = T2.member_id JOIN event AS T3 ON T3.event_id = T1.link_to_event WHERE T3.event_name = "Yearly Kickoff"
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN expense AS T3 ON T2.link_to_member = T3.link_to_member ORDER BY T3.cost LIMIT 1
SELECT sum(T1.cost) , sum(T1.cost) / count(*) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "Yearly Kickoff"
SELECT source FROM income WHERE date_received LIKE "9/2019%" GROUP BY source ORDER BY sum(amount) DESC LIMIT 1
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = 'Physics Teaching' AND T2.position = 'Student_Club'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Advertisement" ORDER BY T2.spent DESC LIMIT 1
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.first_name = "Maya" AND T3.last_name = "Mclean" AND T1.event_name = "Women's Soccer"
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T3.event_id = T2.link_to_event WHERE T3.event_name = 'September Speaker' AND T2.category = 'Posters'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' ORDER BY T2.spent - T2.remaining DESC LIMIT 1
SELECT sum(T1.cost) , T1.expense_description FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T3.event_id = T2.link_to_event WHERE T3.event_name = 'October Meeting' AND T1.approved = 1 GROUP BY T1.expense_description
SELECT category FROM budget WHERE link_to_event = 'April Speaker' ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v" GROUP BY T1.member_id
SELECT expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Sacha" AND T2.last_name = "Harrison"
SELECT category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215"
SELECT T2.last_name , T1.department , T1.college FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "environmental engineering"
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215" AND T2.type = "guest speaker" AND T1.spent = 0
SELECT sum(amount) FROM income WHERE amount = 50 AND source = 'Student_Club' AND link_to_member IN (SELECT member_id FROM member WHERE t_shirt_size = 'medium')
SELECT event_name FROM event WHERE TYPE = "game" AND status = "closed" AND event_date BETWEEN "3/15/2019" AND "3/20/2020"
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "water" INTERSECT SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "veggie tray" INTERSECT SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "supplies"
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = "9/9/2019"
SELECT count(*) , count(*) - count(*) FROM patient WHERE sex = 'M' GROUP BY admission
SELECT count(*) FROM patient WHERE sex = 'F' AND birthday > "1930-01-01"
SELECT count(*) * 1.0 / count(DISTINCT T1.id) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.diagnosis = 'SLE' AND T2.admission = 'Outpatient'
SELECT DISTINCT T1.Diagnosis , T2.Date FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = 30609
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.LDH > 300
SELECT T1.id , T2.age FROM examination AS T1 JOIN patient AS T2 ON T1.id = T2.id WHERE T1.RVVT = "Positive"
SELECT T1.id , T1.sex , T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.id = T2.id WHERE T2.Thrombosis = "Severe"
SELECT count(*) FROM patient WHERE sex = 'F' AND first date = "1997" AND admission = "Outpatient"
SELECT count(*) FROM examination AS T1 JOIN patient AS T2 ON T1.id = T2.id WHERE T1.thrombosis = 1 AND T1.examination date = "1997" AND T2.sex = 'F'
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.date , T2.Birthday FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T2.Diagnosis = "SJS" ORDER BY T2.Birthday LIMIT 1
SELECT count(*) , sex FROM patient WHERE birthday > "1950-01-01" AND diagnosis = "Abnormal uric acid counts" GROUP BY sex
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.birthday > "1990-01-01" AND T1.birthday < "1993-01-01" AND T2.examination date >= "1990-01-01" AND T2.examination date <= "1993-12-31"
SELECT T1.sex , T1.description , T2.Diagnosis FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id ORDER BY T2.HGB DESC LIMIT 1
SELECT T1.id , T2.aCL IgG , T2.aCL IgM , T2.aCL IgA FROM Laboratory AS T1 JOIN Examination AS T2 ON T1.id = T2.id WHERE T1.Date = "1993/11/12" AND T2.Diagnosis = "SLE" AND T2.Examination Date = "1994/2/19"
SELECT (T1.T-CHO - T2.T-CHO) / T1.T-CHO FROM Laboratory AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Date = "1981-11-15" AND T2.Date = "1981-12-15"
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.gpt > 30 AND T2.alb < 4 AND T2.date BETWEEN "1987/7/6" AND "1996/1/31"
SELECT count(*) FROM examination WHERE Thrombosis = 2 AND ANA Pattern = "Only S" AND aCL IgM > (SELECT avg(aCL IgM) FROM examination) * 1.2
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.date LIKE "1991-10-%" AND T2.T-BIL BETWEEN 0.1 AND 0.6
SELECT avg(T1.ALB) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = 'F' AND T1.PLT > 400 AND T2.Diagnosis = 'SLE'
SELECT count(*) FROM patient WHERE sex = 'F' AND diagnosis = 'APS'
SELECT count(*) FROM patient WHERE birthday LIKE "1980%" AND diagnosis = "RA"
SELECT UA FROM Laboratory WHERE ID = 57266
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.gpt > 40
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 50 ORDER BY T1.Birthday
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.UN >= 15 AND T2.UN <= 20
SELECT T1.sex , T2.T-BIL FROM patient AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T2.T-BIL > 1.2 OR T2.T-BIL < 0.2 GROUP BY T1.sex
SELECT avg(T1.birthday) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.T-CHO >= 200
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.TG > 200 AND T2.Birthday < "1970-01-01"
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Birthday BETWEEN "1936-01-01" AND "1956-12-31" AND T1.CPK > 250 AND T2.Sex = 'M'
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.GLU > 100 AND T2.GLU < 150 AND T-CHO > 150 AND T-CHO < 200
SELECT T1.id , T1.sex , T1.birthday , T2.Diagnosis FROM Laboratory AS T1 JOIN Examination AS T2 ON T1.id = T2.id WHERE T1.RBC < (SELECT avg(RBC) FROM Laboratory)
SELECT T1.id , T1.sex FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.Diagnosis = "SLE" AND T2.HGB >= 12.0 ORDER BY T1.birthday LIMIT 1
SELECT T1.id , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.hct > 0.45 INTERSECT SELECT T1.id , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.hct > 0.55
SELECT count(*) , count(*) FROM Laboratory WHERE PLT < 150000 GROUP BY count(*)
SELECT T1.id FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T1.date LIKE "1984%" AND T2.birthday > "1934-12-31" AND T1.plt BETWEEN 150000 AND 450000
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Birthday < "1968-01-01" AND T1.PT > 12.0
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.sex = 'M' AND T1.WBC >= 4 AND T1.FG < 2
SELECT count(*) FROM Laboratory WHERE IGG > 1400
SELECT count(*) FROM examination AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.IGG = "normal" AND T1.symptoms = "yes"
SELECT count(*) FROM Laboratory WHERE Date > "1990/1/1" AND IGA <= 100
SELECT Diagnosis FROM Examination WHERE aCL IgM > 100 OR aCL IgM < 10 GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CRP = "abnormal" EXCEPT SELECT count(*) FROM Laboratory WHERE Date NOT IN (SELECT T1.Examination Date FROM Examination AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID)
SELECT count(*) FROM Laboratory WHERE CRE > 1.1 OR CRE < 0.8 AND birthday < "1950-01-01"
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.RNP = "Normal" AND T2.admission = "Yes"
SELECT count(*) FROM examination AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.SM = "Normal" AND T1.Thrombosis = 0
SELECT count(*) FROM examination WHERE SC170 = "Normal" AND symptoms = "normal" AND T1 = "F"
SELECT count(*) FROM Laboratory WHERE CENTROMEA = "Negative" AND SSB = "Negative" AND patient.sex = "M"
SELECT min(T1.Birthday) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 50
SELECT count(*) FROM Laboratory WHERE CPK > 150 AND TAT > 15
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2016" GROUP BY T2.league_id ORDER BY sum(T2.home_team_goal + T2.away_team_goal) DESC LIMIT 1
SELECT T2.team_short_name FROM MATCH AS T1 JOIN Team AS T2 ON T1.away_team_api_id = T2.team_api_id WHERE T1.season = "2010" AND T1.away_team_goal > T1.home_team_goal ORDER BY T1.away_team_goal DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2016" AND T2.goal = "Draw" GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T2.date BETWEEN "2013-01-01" AND "2015-12-31"
SELECT T1.name , count(*) FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed BETWEEN 50 AND 60
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.date LIKE "2012%" AND T2.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date LIKE "2012%")
SELECT count(*) FROM Player WHERE birthday BETWEEN "1987-01-01" AND "1992-12-31" INTERSECT SELECT count(*) FROM Player_Attributes WHERE preferred_foot = "left"
SELECT avg(T1.long_shots) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 GROUP BY T1.player_api_id ORDER BY avg(T2.heading_accuracy) DESC LIMIT 10
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2009/2010" GROUP BY T2.league_id HAVING avg(home_team_goal) > avg(away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970-10-%"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date LIKE "2011%"
SELECT avg(home_team_goal) FROM MATCH AS T1 JOIN Country AS T2 ON T1.country_id = T2.id WHERE T2.name = "Poland" AND T1.season = "2010/2011"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id GROUP BY T1.player_name ORDER BY avg(T2.finishing) DESC LIMIT 1
SELECT avg(overall_rating) FROM Player_Attributes WHERE date BETWEEN "2010-01-01" AND "2015-12-31" AND overall_rating > 170
SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Abdou Diallo" EXCEPT SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Appindangoye"
SELECT player_name FROM Player WHERE player_name = "Aaron Lennon" UNION SELECT player_name FROM Player WHERE player_name = "Abdelaziz Barrada"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.buildUpPlayPassingClass = 'high' AND T1.buildUpPlayDribblingClass = 'high' AND T1.buildUpPlayPositioningClass = 'high'
SELECT count(*) FROM Player WHERE birthday < "1986-01-01" AND player_name = "Lionel Messi"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM MATCH AS T1 JOIN LEAGUE AS T2 ON T1.league_id = T2.id WHERE T2.name = "Belgium Jupiler League" AND T1.date LIKE "2009-04%"
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2008/2009" GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 1
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ariel Borysiuk" - overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Paulin Puel"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , chanceCreationPassingClass FROM Team_Attributes WHERE team_fifa_api_id = 100
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.overall_rating = 77 AND T2.date = "2016/6/23" ORDER BY T1.birthday LIMIT 1
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Mooy" AND T1.date = "2016/2/4"
SELECT attacking_work_rate FROM Player_Attributes WHERE date = "2015-05-01" AND player_api_id = 109
SELECT date FROM Player_Attributes WHERE player_api_id = 100000 AND crossing = (SELECT max(crossing) FROM Player_Attributes WHERE player_api_id = 100000)
SELECT buildUpPlayPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_short_name = "FC Lorient" AND T1.date = "2010/2/22"
SELECT defenceAggressionClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_short_name = "Hannover 96" AND T1.date = "2015/9/10"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date BETWEEN "2007/2/22" AND "2016/4/21"
SELECT (overall_rating - overall_rating) * 100 FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.date = "2013/7/12" AND T2.player_name = "Landon Donovan" EXCEPT SELECT (overall_rating - overall_rating) * 100 FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.date = "2013/7/12" AND T2.player_name = "Jordan Bowery"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 3
SELECT player_name FROM Player ORDER BY weight DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.attacking_work_rate = 'High'
SELECT T1.team_short_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.chanceCreationPassing = 1
SELECT count(*) FROM Player WHERE birthday > "1990-12-31" AND player_name = "Aaron"
SELECT T1.jumping - T2.jumping FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_api_id = 6 AND T2.player_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = "right" ORDER BY potential ASC LIMIT 4
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = "left" AND attacking_work_rate = "high" ORDER BY crossing DESC LIMIT 1
SELECT home_team_goal , away_team_goal FROM MATCH WHERE date = "2008-09-24" AND league_id = (SELECT id FROM League WHERE name = "Belgian Jupiler League")
SELECT T2.buildUpPlaySpeedClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_short_name = "KSV Cercle Brugge"
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2015-2016" GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 4
SELECT T1.team_long_name FROM Team AS T1 JOIN MATCH AS T2 ON T1.team_api_id = T2.away_team_api_id ORDER BY T2.away_team_goal DESC LIMIT 1
SELECT DISTINCT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT count(*) FROM Player WHERE height < 180 INTERSECT SELECT count(*) FROM Player_Attributes WHERE overall_rating > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.q1 = "DNQ" AND T2.raceid = 20
SELECT T1.surname FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 19 AND T2.milliseconds = (SELECT min(milliseconds) FROM laptimes WHERE raceid = 19)
SELECT T2.name FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T1.country = "Germany"
SELECT lat , lng FROM circuits WHERE name = "Australian Grand Prix" user assistant
SELECT lat , lng FROM circuits WHERE name = "Abu Dhabi Grand Prix"
SELECT q1 FROM qualifying WHERE driverid = (SELECT driverid FROM drivers WHERE forename = "Bruno" AND surname = "Senna") AND raceid = 354
SELECT number FROM qualifying WHERE q3 = "0:01:54" AND raceid = 903
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Bahrain Grand Prix" AND T2.year = 2007 AND T1.statusid = 4
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 592 ORDER BY T1.dob LIMIT 1
SELECT T1.url FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T2.time = "0:01:27" AND T2.raceid = 161
SELECT lat , lng FROM circuits WHERE name = "Malaysian Grand Prix"
SELECT T1.url FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.q3 = "0:01:33" AND T2.raceid = 45
SELECT url FROM seasons WHERE YEAR = (SELECT YEAR FROM races WHERE raceid = 901)
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 872 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid ORDER BY T2.fastestlapspeed DESC LIMIT 1
SELECT (fastestlapspeed - fastestlapspeed) * 100 FROM results WHERE number = 853
SELECT count(*) , count(DISTINCT driverid) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.date = "1983/7/16"
SELECT name FROM races ORDER BY date ASC LIMIT 1
SELECT T1.forename , T1.surname , T4.points FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid JOIN constructorResults AS T4 ON T3.raceid = T4.raceid ORDER BY T4.points DESC LIMIT 1
SELECT T1.forename , T1.surname , T3.name FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T3.raceid = T2.raceid ORDER BY T2.milliseconds LIMIT 1
SELECT avg(T2.milliseconds) FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T1.forename = "Lewis" AND T1.surname = "Hamilton" AND T3.name = "Malaysian Grand Prix" AND T3.year = 2009
SELECT count(*) * 100 / count(DISTINCT circuitid) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T1.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" AND T2.year >= 2010 AND T1.position != 1
SELECT T1.forename , T1.nationality , max(T3.points) FROM drivers AS T1 JOIN driverstandings AS T2 JOIN results AS T3 ON T1.driverid = T2.driverid AND T2.driverid = T3.driverid WHERE T2.wins = (SELECT max(wins) FROM driverstandings) GROUP BY T1.driverid ORDER BY max(T3.points) DESC LIMIT 1
SELECT forename , surname , dob FROM drivers WHERE nationality = "Japanese" ORDER BY dob DESC LIMIT 1
SELECT T1.name , T2.name , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T1.year = 2005 AND MONTH(T1.date) = 9
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN laptimes AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Michael" AND T3.surname = "Schumacher" AND T2.fastestlap = 1
SELECT T1.name , T3.points FROM races AS T1 JOIN drivers AS T2 JOIN results AS T3 ON T1.raceid = T3.raceid AND T2.driverid = T3.driverid WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" ORDER BY T3.resultid LIMIT 1
SELECT count(*) * 100.0 / sum(count(*) ) FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "European Grand Prix" AND T2.country = "Germany"
SELECT lat , lng FROM circuits WHERE name = "Silverstone Circuit"
SELECT circuitRef FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob ASC LIMIT 1
SELECT T1.forename FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND T3.year = 2007 ORDER BY T2.position ASC LIMIT 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T2.position LIMIT 1
SELECT fastestlapspeed FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Spanish Grand Prix" AND T2.year = 2009
SELECT rank FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Chinese Grand Prix" AND T2.year = 2008 AND T1.driverid = (SELECT driverid FROM drivers WHERE forename = "Lewis" AND surname = "Hamilton")
SELECT T3.time FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.name = "AustChineseralian Grand Prix" AND T1.year = 2008 AND T2.position = 2
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T1.driverid = T3.driverid WHERE T2.name = "Chinese Grand Prix" AND T2.year = 2008
SELECT T1.forename , T1.surname , T1.dob , T1.nationality , (T1.milliseconds - T2.milliseconds) * 100 FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Australian Grand Prix" AND T3.year = 2008 ORDER BY T2.milliseconds LIMIT 1
SELECT count(*) FROM circuits WHERE country = "Australia" AND LOCATION = "Adelaide"
SELECT max(T1.points) FROM constructorStandings AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 291 AND T2.points = 0
SELECT count(*) FROM constructorStandings WHERE nationality = "Japanese" AND points = 0
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T1.driverid = T3.driverid WHERE T3.nationality = "Japanese" AND T2.year BETWEEN 2007 AND 2009
SELECT avg(T1.time) , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.year < 1975 AND T2.position = 1 GROUP BY T1.year
SELECT T3.fastestlap FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.year = 2009 AND T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T2.position LIMIT 1
SELECT avg(T2.fastestlapspeed) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.name = "Spanish Grand Prix" AND T1.year = 2009
SELECT count(*) FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T1.dob < "1985-01-01" AND T2.lap > 50
SELECT count(*) FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "French" AND T2.time < "02:00:00"
SELECT code FROM drivers WHERE nationality = "American"
SELECT code FROM drivers ORDER BY dob DESC LIMIT 3 user How many Netherlandic drivers among them?
SELECT driverRef FROM drivers WHERE nationality = "German" AND dob = (SELECT max(dob) FROM drivers WHERE nationality = "German")
SELECT T1.driverid , T1.code FROM drivers AS T1 JOIN fastestlaps AS T2 ON T1.driverid = T2.driverid WHERE T1.dob = "1971-05-17"
SELECT count(*) FROM results WHERE grid BETWEEN 50 AND 100 AND statusId = 1
SELECT count(*) , LOCATION , lat , lng FROM circuits WHERE country = "Austria"
SELECT T1.name , T1.date , T1.time FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid ORDER BY T3.dob DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN pitstops AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "German" AND T2.duration > 0 GROUP BY T1.driverid ORDER BY avg(T2.duration) ASC LIMIT 3
SELECT T3.forename , T3.surname , T4.time FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid JOIN status AS T4 ON T4.statusid = T2.statusid WHERE T1.name = "Canadian Grand Prix" AND T1.year = 2008 AND T4.status = "Finished" ORDER BY T2.position ASC LIMIT 1
SELECT T1.constructorRef , T1.url FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Singapore Grand Prix" AND T3.year = 2009 ORDER BY T2.position ASC LIMIT 1
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.superhero_name = "3-D Man"
SELECT T3.points , T2.name , T2.nationality FROM constructorStandings AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T1.raceid = T3.raceid WHERE T3.name = "Monaco Grand Prix" AND T3.year BETWEEN 1980 AND 2010 ORDER BY T3.year DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T3.raceid = T2.raceid WHERE T3.name = "Marina Bay Street Circuit" AND T3.year = 2008 AND T2.position = 1 ORDER BY T3.date LIMIT 3
SELECT T1.forename , T1.surname , T1.nationality , T4.name FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid JOIN seasons AS T4 ON T3.year = T4.year ORDER BY T1.dob DESC LIMIT 1
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Canadian Grand Prix" AND T1.statusid = 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid ORDER BY T2.milliseconds LIMIT 20
SELECT T1.lap , T1.driverid , T1.position , T1.milliseconds FROM laptimes AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN circuits AS T3 ON T3.circuitid = T2.circuitid WHERE T3.country = "Italy"
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Super Strength' AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN colour AS T4 ON T1.eye_colour_id = T4.id WHERE T4.colour = "blue" AND T3.power_name = "Agility"
SELECT t1.superhero_name FROM superhero AS t1 JOIN colour AS t2 ON t1.eye_colour_id = t2.id JOIN colour AS t3 ON t1.hair_colour_id = t3.id WHERE t2.colour = "blue" AND t3.colour = "blond"
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' ORDER BY T1.height_cm DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics') GROUP BY T2.id ORDER BY count(*) DESC
SELECT t3.superhero_name FROM superhero AS t1 JOIN hero_power AS t2 ON t1.id = t2.hero_id JOIN superpower AS t3 ON t2.power_id = t3.id JOIN publisher AS t4 ON t1.publisher_id = t4.id WHERE t4.publisher_name = 'Marvel Comics' AND t3.power_name = 'Super Strength'
SELECT t1.publisher_name FROM publisher AS t1 JOIN superhero AS t2 ON t1.id = t2.publisher_id ORDER BY t2.height_cm LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN colour AS T3 ON T1.eye_colour_id = T3.id WHERE T2.publisher_name = 'Marvel Comics' AND T3.colour = 'gold'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'intelligence' ORDER BY T2.attribute_value LIMIT 1
SELECT T1.race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = 'Copycat'
SELECT t1.superhero_name FROM superhero AS t1 JOIN hero_attribute AS t2 ON t1.id = t2.hero_id WHERE t2.attribute_name = 'durability' AND t2.attribute_value < 50
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'death touch'
SELECT count(*) FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'strength' AND T1.gender_id = (SELECT id FROM gender WHERE gender = 'female') AND T3.attribute_value = 100
SELECT count(*) FROM superhero WHERE alignment_id = 1 OR alignment_id = 2 AND publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id GROUP BY publisher_name ORDER BY count(*) DESC LIMIT 1
SELECT publisher_id FROM publisher WHERE publisher_name = 'Star Trek'
SELECT count(*) FROM superhero WHERE full_name = 'missing'
SELECT avg(weight_kg) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'female')
SELECT DISTINCT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN gender AS T4 ON T1.gender_id = T4.id WHERE T4.gender = 'male'
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id = "null"
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.gender_id = (SELECT id FROM gender WHERE gender = 'human')
SELECT count(*) * 100.0 / (SELECT count(*) FROM superhero) FROM superhero WHERE height_cm BETWEEN 150 AND 180 AND publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT T1.superhero_name FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'male' AND T1.weight_kg > (SELECT avg(weight_kg) * 0.79 FROM superhero)
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T2.hero_id = 1
SELECT count(*) FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T1.power_name = 'stealth'
SELECT t1.full_name FROM superhero AS t1 JOIN hero_attribute AS t2 ON t1.id = t2.hero_id WHERE t2.attribute_name = 'strength' ORDER BY t2.attribute_value DESC LIMIT 1
SELECT t1.superhero_name FROM superhero AS t1 JOIN hero_attribute AS t2 ON t1.id = t2.hero_id JOIN attribute AS t3 ON t2.attribute_id = t3.id WHERE t3.attribute_name = 'durability' AND t1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Dark Horse Comics') ORDER BY t2.attribute_value DESC LIMIT 1
SELECT T1.eye_colour_id , T1.hair_colour_id , T1.skin_colour_id FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id JOIN colour AS T4 ON T1.skin_colour_id = T4.id JOIN gender AS T5 ON T1.gender_id = T5.id JOIN publisher AS T6 ON T1.publisher_id = T6.id WHERE T5.gender = 'female' AND T6.publisher_name = 'Dark Horse Comics' user ### Database schema: CREATE TABLE "alignment" ( "id" INTEGER PRIMARY KEY , "alignment" TEXT )
SELECT T1.superhero_name , T2.publisher_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T1.eye_colour_id = T1.hair_colour_id AND T1.eye_colour_id = T1.skin_colour_id
SELECT count(*) * 100.0 / (SELECT count(*) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'female')) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'female') AND skin_colour_id = (SELECT id FROM colour WHERE colour = 'blue')
SELECT count(*) FROM hero_power AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id WHERE T2.superhero_name = 'Amazo'
SELECT T1.height_cm FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'amber'
SELECT t1.superhero_name FROM superhero AS t1 JOIN colour AS t2 ON t1.eye_colour_id = t2.id JOIN colour AS t3 ON t1.hair_colour_id = t3.id WHERE t2.colour = 'black' AND t3.colour = 'black'
SELECT t1.superhero_name FROM superhero AS t1 JOIN alignment AS t2 ON t1.alignment_id = t2.id WHERE t2.alignment = 'neutral'
SELECT count(*) FROM hero_attribute WHERE attribute_value = (SELECT max(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength'))
SELECT count(*) * 100.0 / (SELECT count(*) FROM superhero) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T2.gender = 'female' AND T3.publisher_name = 'Marvel Comics'
SELECT weight_kg - weight_kg FROM superhero WHERE superhero_name = "Emil Blonsky" EXCEPT SELECT weight_kg - weight_kg FROM superhero WHERE superhero_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.superhero_name = 'Abomination'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'fast' ORDER BY T3.power_name ASC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T2.hero_id = (SELECT id FROM superhero WHERE superhero_name = "3-D Man")
SELECT t1.superhero_name FROM superhero AS t1 JOIN colour AS t2 ON t1.eye_colour_id = t2.id JOIN colour AS t3 ON t1.hair_colour_id = t3.id WHERE t2.colour = "blue" AND t3.colour = "brown"
SELECT t1.publisher_name FROM publisher AS t1 JOIN superhero AS t2 ON t1.id = t2.publisher_id WHERE t2.superhero_name = 'Hawkman' INTERSECT SELECT t1.publisher_name FROM publisher AS t1 JOIN superhero AS t2 ON t1.id = t2.publisher_id WHERE t2.superhero_name = 'Karate Kid' INTERSECT SELECT t1.publisher_name FROM publisher AS t1 JOIN superhero AS t2 ON t1.id = t2.publisher_id WHERE t2.superhero_name = 'Speedy'
SELECT count(*) * 100.0 / (SELECT count(*) FROM superhero) FROM colour WHERE colour = 'blue'
SELECT count(*) , count(*) FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id WHERE T1.gender = 'male' INTERSECT SELECT count(*) , count(*) FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id WHERE T1.gender = 'female'
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = 'Karen Beecher-Duncan'
SELECT count(*) FROM superhero WHERE weight_kg = 'null' AND eye_colour_id = 'null'
SELECT count(*) FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id JOIN colour AS T3 ON T1.skin_colour_id = T3.id WHERE T3.colour = 'green' AND T2.alignment = 'villain'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'control wind' ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T4.id = T3.power_id WHERE T4.power_name = 'Phoenix Force'
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id GROUP BY T1.publisher_name HAVING T1.publisher_name = 'DC' OR T1.publisher_name = 'Marvel Comics' ORDER BY count(*) DESC LIMIT 1
SELECT T1.DisplayName FROM users AS T1 JOIN badges AS T2 ON T1.id = T2.UserId WHERE T1.DisplayName = "Harlan" ORDER BY T1.Reputation DESC LIMIT 1
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011%"
SELECT count(*) FROM users WHERE lastaccessdate > "2014/9/1"
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = "Eliciting priors from experts"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "csgillespie"
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.LastEditorUserId WHERE T2.title = "Examples for teaching: Correlation does not mean causation"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.age > 40 AND T1.score > 19
SELECT T1.body FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid WHERE T2.tagname = "bayesian"
SELECT avg(T1.Score) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "csgillespie"
SELECT count(*) * 100.0 / sum(count(*) FROM posts WHERE score > 5) FROM users WHERE age > 30
SELECT T1.FavoriteCount FROM posts AS T1 JOIN comments AS T2 ON T1.id = T2.postid WHERE T2.creationdate = "2014-04-23 20:29:39" AND T2.userid = 3025
SELECT T1.title FROM posts AS T1 JOIN comments AS T2 ON T1.id = T2.postid WHERE T2.creationdate = "2013-07-12 09:08:18" AND T2.userid = 23853
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT count(*) FROM posts WHERE OWNERUSERID = 24
SELECT viewcount FROM posts WHERE title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT T1.DisplayName FROM users AS T1 JOIN comments AS T2 ON T1.id = T2.UserId WHERE T2.Text = 'thank you user93!'
SELECT T2.reputation FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T1.title = 'Understanding what Dassault iSight is doing?'
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Open source tools for visualizing multi-dimensional data?'
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id JOIN posthistory AS T3 ON T2.Id = T3.PostId WHERE T2.title = 'Why square the difference instead of taking the absolute value in standard deviation?' AND T3.UserId = T1.UserId
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T2.PostId = T3.Id WHERE T3.Title LIKE '%variance%' AND T2.BountyAmount = 50
SELECT T1.title , T3.comment , avg(T1.viewcount) FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid JOIN posthistory AS T3 ON T1.id = T3.postid WHERE T2.tagname = 'humor' GROUP BY T1.id
SELECT count(*) FROM badges GROUP BY UserId HAVING count(*) > 5
SELECT T1.id FROM users AS T1 JOIN posthistory AS T2 ON T1.id = T2.userid JOIN posts AS T3 ON T2.postid = T3.id GROUP BY T2.postid HAVING count(*) = 1 INTERSECT SELECT T1.id FROM users AS T1 JOIN posthistory AS T2 ON T1.id = T2.userid JOIN posts AS T3 ON T2.postid = T3.id GROUP BY T3.id HAVING T3.viewcount >= 1000
SELECT (count(*) FROM badges WHERE name = 'student' AND date >= '2010-01-01' AND date <= '2010-12-31') - (count(*) FROM badges WHERE name = 'student' AND date >= '2011-01-01' AND date <= '2011-12-31')
SELECT avg(upvotes) , avg(age) FROM users WHERE id IN (SELECT T1.owneruserid FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id GROUP BY T1.owneruserid HAVING count(*) > 10)
SELECT sum(VoteTypeId = 1) / sum(VoteTypeId = 2) FROM votes WHERE CreationDate LIKE "2010%" UNION SELECT sum(VoteTypeId = 1) / sum(VoteTypeId = 2) FROM votes WHERE CreationDate LIKE "2011%"
SELECT T1.id FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.DisplayName = "slashnick" ORDER BY T1.answercount DESC LIMIT 1
SELECT T1.title FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.DisplayName = "Harvey Motulsky" INTERSECT SELECT T1.title FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.DisplayName = "Noah Snyder"
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.id WHERE T2.OwnerUserId = (SELECT id FROM users WHERE DisplayName = "Mark Meckes") AND T2.CommentCount = 0
SELECT count(*) , count(*) * 100.0 / count(*) FROM posts WHERE tags LIKE "%R%" UNION SELECT count(*) , count(*) * 100.0 / count(*) FROM posts WHERE title LIKE "%R%"
SELECT sum(T1.ViewCount) - sum(T2.ViewCount) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Mornington" EXCEPT SELECT sum(T1.ViewCount) - sum(T2.ViewCount) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Amos"
SELECT avg(T1.creationdate) FROM postlinks AS T1 JOIN posts AS T2 ON T1.postid = T2.id WHERE T2.answercount <= 2 AND T1.creationdate LIKE "2010%"
SELECT CreationDate FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = "chl" ORDER BY CreationDate ASC LIMIT 1
SELECT T1.DisplayName FROM users AS T1 JOIN badges AS T2 ON T1.Id = T2.UserId WHERE T2.Name = 'Autobiographer' ORDER BY T2.Date ASC LIMIT 1
SELECT count(*) FROM users WHERE LOCATION = "United Kingdom" AND id IN (SELECT T1.owneruserid FROM posts AS T1 JOIN posts AS T2 ON T1.id = T2.parentid GROUP BY T1.id HAVING sum(T2.favoritecount) >= 4)
SELECT id , title FROM posts WHERE OWNERDISPLAYNAME = "Harvey Motulsky" ORDER BY viewcount DESC LIMIT 1
SELECT id , ownerdisplayname FROM posts WHERE creaiondate LIKE "2010%" ORDER BY score DESC LIMIT 1
SELECT count(*) * 100.0 / (SELECT count(*) FROM posts) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.reputation > 1000 AND T1.CreaionDate > "2011-01-01"
SELECT sum(T1.views) , T2.lasteditordisplayname FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T2.title = 'Computer Game Datasets'
SELECT count(*) FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id ORDER BY T2.score DESC LIMIT 1
SELECT T1.Text , T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.creationdate DESC LIMIT 10
SELECT count(*) FROM posts WHERE score > 50 AND OWNERUSERID = (SELECT id FROM users ORDER BY reputation DESC LIMIT 1)
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = "sample"
SELECT T1.reputation , T1.upvotes FROM users AS T1 JOIN comments AS T2 ON T1.id = T2.userid WHERE T2.text = "fine , you win :)"
SELECT T1.text FROM comments AS T1 JOIN posts AS T2 ON T1.postid = T2.id WHERE T2.viewcount BETWEEN 100 AND 150 ORDER BY T1.score DESC LIMIT 1
SELECT count(*) FROM comments WHERE score = 0 AND postid IN ( SELECT postid FROM posts WHERE commentcount = 1 )
SELECT count(*) * 100.0 / count(*) FROM comments WHERE score BETWEEN 5 AND 10 JOIN users ON comments.userid = users.id WHERE users.upvotes = 0
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'Incredibly Powerful Foil'
SELECT bordercolor FROM cards WHERE hasfoil = 0 AND hasnonfoil = 0
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.rarity = "mythic" AND T2.format = "gladiator" AND T2.status = "banned"
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'Artifact' AND T2.otherfaceids = '' AND T1.format = 'Vintage'
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Commander" AND T1.power = "unknown"
SELECT T1.text , T2.isReserved , T2.isReprint FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.scryfallillustrationid = "Stephen Daniel"
SELECT T1.name , T1.artist , T1.isPromo FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T2.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) * 100.0 / (SELECT count(*) FROM foreign_data) FROM foreign_data WHERE language = 'Chinese Simplified'
SELECT count(*) FROM cards WHERE power = "Infinite"
SELECT borderColor FROM cards WHERE asciiName = "Ancestor's Chosen"
SELECT T1.text FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.name = "Benalish Knight"
SELECT count(*) * 100.0 / count(*) FROM cards WHERE borderColor = "borderless"
SELECT count(*) FROM cards WHERE isStorySpotlight = 1 AND language = "French"
SELECT count(*) FROM cards WHERE originaltype = "Summon - Angel" AND subtypes != "Angel"
SELECT id FROM cards WHERE duelDeck = "a"
SELECT count(*) FROM cards WHERE borderColor = "white" AND uuid IN ( SELECT uuid FROM legalities WHERE status = "banned" )
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = "Artifact" AND T1.colorIdentity = "black"
SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "black" AND availability = "paper" AND mtgoFoilId != ""
SELECT id FROM cards WHERE isStorySpotlight = 1 AND isTextless = 0
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.block = "Commander" AND T1.language = "pt-BR"
SELECT DISTINCT TYPE FROM foreign_data WHERE language = 'German'
SELECT count(*) FROM cards WHERE power = "unknown" AND text LIKE "%triggered ability%"
SELECT count(*) FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.text = "This is a triggered mana ability." AND T2.otherfaceids = ""
SELECT T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.artist = "Matthew D. Wilson" AND T1.type = "Creature" AND T2.layout = "normal" AND T2.borderColor = "black"
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.name = "Ravnica" AND T2.totalSetSize = 180
SELECT count(*) * 100.0 / (SELECT count(*) FROM legalities WHERE format = "commander" AND status = "legal") FROM cards WHERE hasContentWarning = 0
SELECT count(*) * 100.0 / (SELECT count(*) FROM cards) FROM foreign_data WHERE language = "French" AND multiverseid NOT IN (SELECT multiverseid FROM cards WHERE power = "")
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT count(*) FROM cards WHERE layout != "normal"
SELECT DISTINCT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.name = "Archenemy" AND T2.code = "ARC"
SELECT language FROM foreign_data WHERE name = "A Pedra Fellwar"
SELECT asciiName FROM cards WHERE asciiName = "Serra Angel" EXCEPT SELECT asciiName FROM cards WHERE asciiName = "Shrine Keeper"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setcode WHERE T1.name = "Ancestor's Chosen" AND T2.language = "Italian"
SELECT count(*) FROM set_translations WHERE setcode = "anc" AND language = "kor"
SELECT count(*) FROM cards WHERE setCode = "Hauptset Zehnte Edition" AND artist = "Adam Rex"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setcode WHERE T1.name = "Eighth Edition" AND T2.language = "简体中文"
SELECT T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T1.asciiName = "Angel of Mercy" AND T2.booster = "MTG Online"
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.block = "Ice Age" AND T1.language = "Italian"
SELECT T1.setcode FROM sets AS T1 JOIN cards AS T2 ON T1.id = T2.setcode WHERE T2.name = "Adarkar Valkyrie"
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setcode WHERE T1.baseSetSize < 100 AND T2.language = 'Italian'
SELECT artist FROM cards WHERE setCode = "Coldsnap" AND artist = "Jeremy Jarvis" OR artist = "Aaron Miller" OR artist = "Chippy"
SELECT count(*) FROM cards WHERE setcode = "Coldsnap" AND convertedmanaCost > 5 AND power = "unknown"
SELECT T1.flavorText FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Ancestor's Chosen" AND T1.language = "it"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.setcode = "Coldsnap" AND T1.language = "italian"
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.name = "Coldsnap" WHERE T1.setcode = T3.code ORDER BY T1.convertedManaCost DESC LIMIT 1
SELECT count(*) * 100.0 / total FROM cards WHERE setcode = "Coldsnap" AND convertedmanaCost = 7 UNION SELECT count(*) * 100.0 / total FROM cards WHERE setcode = "Coldsnap" AND faceconvertedmanaCost = 7
SELECT count(*) * 100.0 / count(*) FROM cards WHERE setCode = "Coldsnap" AND power = "10"
SELECT T1.format , T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = 'banned' GROUP BY T1.format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.setcode = "Hour of Devastation"
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setcode WHERE T2.language = 'Japanese' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setcode WHERE T2.language = 'Korean'
SELECT T1.frameEffects , T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.name LIKE "%Allen Williams%" INTERSECT SELECT T1.frameEffects , T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.name LIKE "%banned%"
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.count) FROM ( SELECT count(*) , T2.molecule_id FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'O' AND T2.label = 'single' GROUP BY T2.molecule_id ) AS T1
SELECT avg(T1.label) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogenic' AND T2.bond_type = 'single'
SELECT T1.molecule_id FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogen' AND T2.bond_type = 'triple'
SELECT count(*) * 100.0 / sum(count(*)) FROM atom WHERE element = 'C' AND molecule_id IN ( SELECT molecule_id FROM bond WHERE bond_type = 'double' )
SELECT DISTINCT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = 'TR004_8_9'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'double'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' GROUP BY T1.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id IN (SELECT molecule_id FROM molecule WHERE label != 'carcinogenic') GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T2.bond_type FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id WHERE T1.atom_id = "TR004_8" AND T1.atom_id2 = "TR004_20"
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T1.element = 'iodine' AND T3.bond_type = 'single' UNION SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T1.element = 'sulfur' AND T3.bond_type = 'single'
SELECT count(*) * 100.0 / (SELECT count(*) FROM molecule WHERE label = 'carcinogenic') FROM atom WHERE element != 'F'
SELECT count(*) * 100.0 / sum(count(*) ) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' AND T1.label = 'carcinogenic'
SELECT element FROM atom WHERE molecule_id = "TR000" ORDER BY element LIMIT 3
SELECT count(*) * 100.0 / count(*) FROM bond WHERE molecule_id = "TR008" AND bond_type = "double"
SELECT avg(toast_label) FROM molecule WHERE toast_label = 'carcinogenic'
SELECT count(*) * 100.0 / sum(count(*) ) FROM atom WHERE element = 'H' AND molecule_id = 'TR206'
SELECT T1.element , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR060'
SELECT bond_type , count(*) FROM bond WHERE molecule_id = "TR010" GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.molecule_id FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' INTERSECT SELECT T1.molecule_id FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogen' GROUP BY T1.molecule_id HAVING count(*) >= 2 ORDER BY T1.molecule_id LIMIT 3
SELECT count(*) FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id WHERE T2.atom_id = 12 AND T1.molecule_id = 'TR009'
SELECT T1.bond_type , T2.element FROM bond AS T1 JOIN atom AS T2 ON T1.bond_id = T2.atom_id WHERE T1.bond_id = 'TR001_6_9'
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT element FROM atom WHERE molecule_id = "TR004"
SELECT DISTINCT T1.molecule_id FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.atom_id BETWEEN 21 AND 25 AND T1.label = 'carcinogenic'
SELECT T1.bond_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.element = 'P' INTERSECT SELECT T1.bond_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id2 = T3.atom_id WHERE T3.element = 'N'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "double" GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.bond_count) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T1.element = 'iodine'
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T4.molecule_id = T3.molecule_id WHERE T4.label = "TR041" AND T3.bond_type = "triple"
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple'
SELECT count(*) * 100.0 / (SELECT count(*) FROM bond) FROM bond WHERE bond_type = 'single' AND molecule_id IN (SELECT molecule_id FROM carcinogen)
SELECT count(*) FROM atom WHERE element = 'P' OR element = 'Br' AND bond_type = 'triple'
SELECT count(*) FROM atom WHERE element = 'Cl' AND molecule_id IN ( SELECT molecule_id FROM bond WHERE bond_type = 'single' )
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR001_10_11'
SELECT count(*) * 100.0 / sum(count(*) ) FROM atom WHERE element = 'Cl' AND molecule_id IN ( SELECT molecule_id FROM molecule WHERE label = 'carcinogenic' )
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' ORDER BY T2.molecule_id , T1.atom_id LIMIT 4
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'TR006' AND T2.element = 'Hydrogen' GROUP BY T1.label
SELECT T1.molecule_id FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id GROUP BY T1.molecule_id HAVING count(*) > 5 EXCEPT SELECT T1.molecule_id FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogen'
SELECT count(*) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T1.AvgScrMath > 400 AND T2.virtual = 'Y'
SELECT schoolcode FROM frpm GROUP BY schoolcode HAVING sum(enrollment (k-12)) > 500
SELECT max(T1.Percent (%) Eligible Free (Ages 5-17)) FROM frpm AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T2.NumGE1500 > 0.3
SELECT T1.charternum FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite DESC
SELECT T1.school , T1.street FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T2.enrollment (K-12) - T2.enrollment (Ages 5-17) > 30
SELECT T1.schoolname FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE T1.percent (%) eligible free (K-12) > 0.1 INTERSECT SELECT T3.schoolname FROM frpm AS T3 JOIN schools AS T4 ON T3.cdscode = T4.cdscode JOIN satscores AS T5 ON T4.cdscode = T5.cds WHERE T3.percent (%) eligible free (K-12) > 0.1 AND T5.numtsttakr >= 1500
SELECT T1.FundingType FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.County = "Riverside" AND T2.AvgScrMath > 400
SELECT T1.school , T1.street , T1.city , T1.zip FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T2.schooltype = "High School" AND T2.county = "Monterey" AND T2.free meal count (ages 5-17) > 800
SELECT T1.school , T2.AvgScrWrite , T1.phone FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.opendate > "1991-01-01" OR T1.closeddate < "2000-01-01"
SELECT T1.school , T1.doctype FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.fundingtype = 'Local' GROUP BY T1.cdscode HAVING avg(T2.enrollment (K-12) - T2.enrollment (Ages 5-17)) > (SELECT avg(T2.enrollment (K-12) - T2.enrollment (Ages 5-17)) FROM frpm AS T2 JOIN schools AS T1 ON T1.cdscode = T2.cdscode WHERE T1.fundingtype = 'Local')
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 10
SELECT T1.cdscode , T1.percent (%) Eligible Free (K-12) FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE T2.edopscode = "66" ORDER BY T1.free meal count (K-12) DESC LIMIT 5
SELECT T1.street , T1.city , T1.zip , T1.state FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode ORDER BY T2.percent (%) Eligible FRPM (K-12) LIMIT 1
SELECT T1.admfname1 , T1.admlname1 FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds ORDER BY T2.numge1500 DESC LIMIT 1
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.openDate >= "1980-01-01" AND T2.openDate <= "1980-12-31" AND T2.County = "Fresno"
SELECT T1.phone FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T2.dname = "Fresno Unified" ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.school FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.virtual = 'Y' ORDER BY T2.avgscrread , T1.county DESC LIMIT 5
SELECT T1.school , avg(T2.AvgScrWrite) FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.admfname1 = "Ricci" AND T1.admlname1 = "Ulrich" GROUP BY T1.school
SELECT T1.state FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.schooltype = "Special School" ORDER BY T2.enrollment (K-12) DESC LIMIT 3
SELECT count(*) , avg(opendate) FROM schools WHERE county = "Alameda" AND district = "Elementary School District" AND opendate LIKE "1980%"
SELECT count(*) FROM schools WHERE district = "Orange Unified School District" AND charter = 1 AND magnet = 1 / count(*) FROM schools WHERE district = "Orange Elementary School District" AND charter = 1 AND magnet = 1
SELECT T1.street , T1.school FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds ORDER BY T2.AvgScrMath DESC LIMIT 7
SELECT count(*) FROM frpm WHERE county name = "Los Angeles" AND percent (%) eligible free (K-12) < 0.18 AND charter school (Y/N) = 0
SELECT sum(Enrollment (Ages 5-17)) FROM frpm WHERE School Name = "State Special School" AND District Name = "Fremont" AND Academic Year = "2014-2015"
SELECT T1.schoolname , T2.Percent (%) Eligible FRPM (Ages 5-17) FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.gsoffered = "K-9" AND T1.county = "Los Angeles"
SELECT county , count(*) FROM schools WHERE gsoffered = 'No' AND district = "San Diego" GROUP BY county ORDER BY count(*) DESC LIMIT 1
SELECT gsoffered FROM schools ORDER BY longitude DESC LIMIT 1
SELECT count(*) , city FROM schools WHERE gsoffered = "K-8" AND magnet = 1 GROUP BY city
SELECT T1.District Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT T1.admemail1 FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.county = "San Bernardino" AND T1.city = "San Bernardino City Unified" AND T2.schooltype = "Public Intermediate/Middle School" AND T2.schooltype = "Unified School" AND T1.opendate >= "2009-01-01" AND T1.opendate <= "2010-12-31"
SELECT count(*) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.A3 = "East Bohemia" AND T2.date > (SELECT max(date) FROM trans)
SELECT count(*) FROM district WHERE A11 BETWEEN 6000 AND 10000
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'male' AND T2.A2 = "North Bohemia" AND T2.A15 > 8000
SELECT avg(T1.A16) , max(avg(T1.A16)) - min(avg(T1.A16)) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'female' GROUP BY T2.district_id
SELECT T1.account_id FROM account AS T1 JOIN disp AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.client_id = T3.client_id ORDER BY T3.birth_date DESC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.status = 'Approved" AND T2.date = "1997 ORDER BY T2.amount LIMIT 1
SELECT T1.account_id FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.duration > 12 AND T2.date = "1993" ORDER BY T1.amount DESC LIMIT 1
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'female' AND T1.birth_date < "1950-01-01" AND T2.A3 = "Sokolov"
SELECT T1.A2 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id JOIN account AS T3 ON T2.client_id = T3.account_id WHERE T2.gender = 'female' AND T2.birth_date = "1976/1/29"
SELECT avg(T1.gender) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A3 = "South Bohemia"
SELECT (balance_2 - balance_1) / balance_1 FROM trans AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.date = "1993/7/5" INTERSECT SELECT T1.balance , T2.balance FROM trans AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T1.date = "1993/3/22" INTERSECT SELECT T1.balance , T2.balance FROM trans AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T1.date = "1998/12/27"
SELECT sum(amount) FROM loan WHERE status = 'Fully Paid'
SELECT count(*) * 100.0 / sum(count(*) ) FROM loan WHERE amount < 100000 AND status = 'Current'
SELECT T1.A2 , T1.A3 FROM district AS T1 JOIN loan AS T2 ON T1.district_id = T2.account_id WHERE T2.status = 'Running'
SELECT count(*) , T1.district_id FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.A8 = 'F' ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.date >= "1/1/1995" AND T1.date <= "12/31/1997" AND T2.frequency = "monthly" AND T1.amount >= 250000 AND T1.status = "approved"
SELECT T1.A2 , T2.amount FROM district AS T1 JOIN trans AS T2 ON T1.district_id = T2.account_id WHERE T2.type = 'Withdrawal' AND T2.date LIKE "1996-01-%" ORDER BY T2.amount DESC LIMIT 10
SELECT count(*) FROM account WHERE district_id = 1 AND frequency = 'Running'
SELECT count(*) FROM client WHERE gender = 'male' AND district_id = (SELECT district_id FROM district WHERE A8 = (SELECT A8 FROM district ORDER BY A8 DESC LIMIT 2))
SELECT T1.account_id FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.type = 'Credit Card' AND T2.amount < (SELECT avg(amount) FROM trans WHERE type = 'Credit Card') AND T2.date LIKE "1998%"
SELECT DISTINCT T1.type FROM disp AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id EXCEPT SELECT DISTINCT T1.type FROM disp AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.status = 'Current' INTERSECT SELECT T1.type FROM disp AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T2.district_id = T3.district_id WHERE T3.A10 BETWEEN 8000 AND 9000
SELECT avg(A8) FROM district WHERE A8 > 4000 INTERSECT SELECT avg(T1.A8) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T2.date >= "1997-01-01"
SELECT amount FROM trans WHERE account_id = 3356 AND TYPE = 'Withdrawal'
SELECT count(*) * 100.0 / sum(count(*) ) FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A8 > 10000) AND gender = 'female'
SELECT T1.amount - T2.amount FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.account_id = T3.client_id WHERE T3.gender = 'male' AND T2.date = '1997-01-01' EXCEPT SELECT T1.amount - T2.amount FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.account_id = T3.client_id WHERE T3.gender = 'male' AND T2.date = '1996-01-01'
SELECT count(*) FROM account WHERE account_id = 3 UNION SELECT sum(amount) FROM trans WHERE account_id = 3539 AND type = 'Debit'
SELECT count(*) FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN account AS T3 ON T2.account_id = T3.account_id WHERE T1.gender = 'male' AND T3.frequency = 'Weekly'
SELECT T1.account_id FROM account AS T1 JOIN disp AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.client_id = T3.client_id WHERE T3.gender = 'female' ORDER BY T3.birth_date LIMIT 1
SELECT avg(amount) FROM loan WHERE status = 'Running'
SELECT T1.client_id , T1.birth_date FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id WHERE T2.type = "CreditCard" INTERSECT SELECT T1.client_id , T1.birth_date FROM client AS T1 JOIN loan AS T2 ON T1.client_id = T2.client_id WHERE T2.status = "Current"
SELECT T1.account_id , T3.A2 , T3.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id JOIN district AS T3 ON T2.district_id = T3.district_id WHERE T1.date = "1993" AND T2.A2 = T3.A2 AND T2.A3 = T3.A3
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'east Bohemia' AND T1.date BETWEEN "1995-01-01" AND "2000-12-31"
