SELECT (count(*) / (SELECT count(*) FROM customers WHERE currency = 'EUR') ) - (count(*) / (SELECT count(*) FROM customers WHERE currency = 'CZK'))
SELECT T1.CustomerID FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date LIKE "2012-12%" AND T1.segment = "LAM" ORDER BY T2.Consumption ASC LIMIT 1
SELECT avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE "2013-%"
SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "CZK" INTERSECT SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "EUR"
SELECT T1.yearmonth FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.currency = "CZK" GROUP BY T1.yearmonth ORDER BY sum(T1.consumption) DESC LIMIT 1
SELECT T1.Date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = "SME" AND T1.Date LIKE "2013%" GROUP BY T1.Date ORDER BY sum(T1.Consumption) DESC LIMIT 1
SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date LIKE "2013%" AND T2.Segment = "SME" EXCEPT SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date LIKE "2013%" AND T2.Segment = "LAM" EXCEPT SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date LIKE "2013%" AND T2.Segment = "KAM"
SELECT T1.segment , T2.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T2.date LIKE "2012%" INTERSECT SELECT T1.segment , T2.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T2.date LIKE "2013%" ORDER BY T2.Consumption DESC LIMIT 2
SELECT sum(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date BETWEEN "2013-08-01" AND "2013-11-30"
SELECT count(*) FROM gasstations WHERE country = "Czech Republic" UNION SELECT count(*) FROM gasstations WHERE country = "Slovakia"
SELECT count(*) , currency FROM customers WHERE segment = 'Small' GROUP BY currency HAVING currency = 'CZK' - SELECT count(*) , currency FROM customers WHERE segment = 'Small' GROUP BY currency HAVING currency = 'EUR'
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.segment = 'LAM' AND T2.consumption > 46.73
SELECT count(*) , sum(consumption) FROM yearmonth WHERE date LIKE "2012-02%" AND consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012-%"
SELECT T1.description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.productid = T2.productid JOIN customers AS T3 ON T2.customerid = T3.customerid JOIN yearmonth AS T4 ON T3.customerid = T4.customerid WHERE T4.date LIKE "2013-09%"
SELECT DISTINCT T1.country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.date LIKE "2013-06%"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "EUR" AND T2.consumption > 1000
SELECT T1.description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.productid = T2.productid JOIN gasstations AS T3 ON T2.gasstationid = T3.gasstationid WHERE T3.country = 'Czech Republic'
SELECT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.chainid = 11
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.country = 'Czech Republic' AND T1.date > '2012/01/01'
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Time = "16:25:00" AND T2.Date = "2012/8/24"
SELECT T1.segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid WHERE T2.date = "2012-08-23 21:20:00"
SELECT count(*) FROM transactions_1k WHERE Date = "2012/8/26" AND TIME LIKE "8:00-9:00" AND Currency = "CZK"
SELECT T1.country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.date = "2012/8/24" AND T2.amount = 548.4
SELECT count(*) FROM customers WHERE currency = "EUR" AND date = "2012/8/25"
SELECT T1.Consumption - T2.Consumption FROM yearmonth AS T1 JOIN yearmonth AS T2 ON T1.Date = T2.Date WHERE T1.Date = "2012/8/25" AND T2.Date = "2013/8/25" AND T1.CustomerID = T2.CustomerID
SELECT count(*) , sum(count(*)) FROM customers WHERE segment = "premium" AND country = "SVK"
SELECT sum(T1.amount) FROM transactions_1k AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.customerid = "38508" AND T1.date LIKE "2012-01%"
SELECT T1.currency , avg(T2.price) , T1.CustomerID FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T1.CustomerID ORDER BY sum(T2.amount) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date = "2012-08-01" AND T1.Consumption > 29.00
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Angela" AND T2.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T3.event_id = T2.link_to_event WHERE T3.event_name = "Women's Soccer" AND T1.t_shirt_size = "Medium"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = "Meeting" AND T1.event_name = "Student_Club" GROUP BY T1.event_id HAVING count(*) > 10
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_name HAVING count(*) > 20 EXCEPT SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = 'fundraiser'
SELECT sum(T1.amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = "Vice President"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Student Club" INTERSECT SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = "IL"
SELECT approved FROM expense WHERE expense_date = "2019-10-08" AND expense_description = "October Meeting"
SELECT avg(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_date LIKE "9/%" OR T3.event_date LIKE "10/%"
SELECT (SELECT sum(T2.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Student_Club' AND T2.event_date LIKE "2019%" UNION SELECT sum(T2.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Student_Club' AND T2.event_date LIKE "2020%" ) - (SELECT sum(T2.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Student_Club' AND T2.event_date LIKE "2020%" UNION SELECT sum(T2.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Student_Club' AND T
SELECT notes FROM event WHERE event_date = "2019/9/14" AND TYPE = "fundraising"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT status FROM event WHERE event_date = "2019/8/20" AND notes = "Post Cards , Posters"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Brent" AND T2.last_name = "Thomason"
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "Business" AND T2.t_shirt_size = "M"
SELECT department FROM major WHERE major_name = "President"
SELECT date_received FROM income WHERE link_to_member = "Connor Hilton"
SELECT count(*) FROM budget WHERE category = "Advertisement" AND event_status = "Approved" INTERSECT SELECT count(*) FROM budget WHERE category = "Advertisement" AND event_status = "Approved" AND link_to_event = "October Meeting"
SELECT sum(cost) FROM expense WHERE expense_description = "pizza"
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.phone = "809-555-3360"
SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Women's Soccer"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "School of Applied Sciences, Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT spent FROM budget GROUP BY link_to_event ORDER BY sum(spent) DESC LIMIT 1
SELECT sum(spent) FROM budget WHERE category = "food"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T1.member_id HAVING count(*) > 7
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN budget AS T2 ON T1.member_id = T2.link_to_member WHERE T2.category = "Yearly Kickoff" AND T2.event_status = "Completed"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event ORDER BY T2.spent LIMIT 1
SELECT sum(T1.cost) , T2.event_name FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.event_status = 'Yearly Kickoff'
SELECT source FROM income WHERE date_received LIKE "9/%" GROUP BY source ORDER BY sum(amount) DESC LIMIT 1
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = 'Physics Teaching'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Advertisement" ORDER BY T2.amount DESC LIMIT 1
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member WHERE T2.link_to_event = "Women's Soccer" AND T1.first_name = "Maya" AND T1.last_name = "Mclean"
SELECT T1.cost FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "September Speaker" AND T2.category = "posters"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.spent - T2.remaining DESC LIMIT 1
SELECT T1.expense_description , sum(T2.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "October Meeting" AND T1.approved = 'yes' GROUP BY T1.expense_description
SELECT category FROM budget WHERE event_status = 'Approved' AND link_to_event = 'April Speaker' ORDER BY amount
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v"
SELECT expense_description FROM expense WHERE link_to_member = "Sacha Harrison"
SELECT category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215"
SELECT T1.last_name , T2.department , T2.college FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Environmental Engineering"
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215" AND T1.spent = 0
SELECT count(*) , sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.t_shirt_size = 'Medium' AND T2.position = 'Student_Club'
SELECT event_name FROM event WHERE event_date BETWEEN "2019-03-15" AND "2020-03-20" AND TYPE = "game" AND status = "closed"
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "water" OR T2.expense_description = "veggie tray" OR T2.expense_description = "supplies"
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = "9/9/2019"
SELECT (count(*) - (SELECT count(*) FROM patient WHERE sex = 'Male') ) / (SELECT count(*) FROM patient WHERE sex = 'Male') FROM patient WHERE admission = 'Inpatient'
SELECT count(*) , sex FROM patient WHERE birthday > 1930 GROUP BY sex
SELECT count(*) , Admission FROM patient WHERE Diagnosis = 'SLE' GROUP BY Admission
SELECT T1.Date , T2.Diagnosis FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = "30609"
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.LDH > 180
SELECT T1.id , T1.birthday , T1.SEX FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.GOT = 1
SELECT T1.id , T1.sex , T1.diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.id = T2.id WHERE T2.Thrombosis = "Severe"
SELECT count(*) FROM patient WHERE Admission = "Outpatient" AND YEAR(Birthday) = 1997
SELECT count(*) FROM examination WHERE thrombosis = 1 AND examination_date LIKE "1997%" AND sex = "F"
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday LIMIT 1
SELECT T2.Date , T1.Age FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Admission = "SJS" ORDER BY T1.Age DESC LIMIT 1
SELECT sex , count(*) FROM patient WHERE hct > 1.05 GROUP BY sex
SELECT count(*) FROM examination AS T1 JOIN patient AS T2 ON T1.id = T2.id WHERE T2.admission = 'yes' AND T2.birthday > 1990 AND T2.birthday < 1993
SELECT T1.Diagnosis , T2.Age FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID ORDER BY T2.HGB DESC LIMIT 1
SELECT T1.aCLIgG FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = "SLE" AND T1.ExaminationDate = "1993/11/12"
SELECT T1.ALB - T1.ALB FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Birthday = "1959-02-18" AND T1.Date >= "1981-11-01" AND T1.Date <= "1981-12-31"
SELECT T1.ID FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.Date BETWEEN "1987-07-06" AND "1996-01-31" AND T1.GPT > 30 AND T1.ALB < 4
SELECT count(*) FROM examination WHERE thrombosis = 2 AND ANA Pattern = "S" AND aCL IgM >= (SELECT avg(aCL IgM) FROM examination WHERE ANA Pattern = "S") * 1.2
SELECT T1.Description FROM patient AS T1 JOIN laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Admission = "Outpatient" AND T2.Date LIKE "1991-10-%" AND T2.T-BIL <= 17
SELECT avg(ALB) FROM LABORATORY AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = "F" AND T2.Diagnosis = "SLE" AND T1.PLT > 400
SELECT count(*) FROM patient WHERE diagnosis = "APS" AND sex = "F"
SELECT count(*) , sex FROM patient WHERE birthday LIKE "1980%" AND diagnosis = "RA" GROUP BY sex
SELECT HCT FROM LABORATORY WHERE ID = 57266
SELECT T1.id FROM laboratory AS T1 JOIN patient AS T2 ON T1.id = T2.id WHERE T2.sex = 'M' AND T1.GPT > (SELECT avg(GPT) FROM laboratory WHERE sex = 'M')
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.ALP > 100 ORDER BY T1.Birthday
SELECT T1.id , T1.sex , T1.birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.id = T2.id WHERE T2.UN >= 10 AND T2.UN <= 20
SELECT T1.SEX , T2.T-BIL FROM patient AS T1 JOIN laboratory AS T2 ON T1.ID = T2.ID GROUP BY T1.SEX HAVING T2.T-BIL > 70 OR T2.T-BIL < 18
SELECT avg(T1.Birthday) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.sex = 'Male' AND T2.TP > 200
SELECT count(*) FROM laboratory WHERE TG > (SELECT avg(TG) FROM laboratory) AND birthday > (SELECT date(birthday) FROM patient WHERE age > 50)
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.CPK > (SELECT max(cpk) FROM laboratory)
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.GLU > 100 INTERSECT SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.T-CHO < 200
SELECT T1.ID , T1.Birthday , T2.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.Sex = "Male" AND T1.HGB < 20
SELECT T1.id , T1.sex FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.diagnosis = "SLE" AND T2.hgb = "normal" ORDER BY T1.birthday DESC LIMIT 1
SELECT T1.id , T1.birthday FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.HCT > (SELECT HCT FROM laboratory GROUP BY HCT HAVING count(*) >= 2)
SELECT count(*) , sum(CASE WHEN PLT < 240 ELSE 1 END) , sum(CASE WHEN PLT > 400 ELSE 1 END) FROM patient
SELECT T1.Description FROM LABORATORY AS T1 JOIN PATIENT AS T2 ON T1.ID = T2.ID WHERE T1.Date = "1984" AND T2.PLT < 100 AND T2.Age < 50
SELECT T1.Admission , T1.Diagnosis , T1.SEX , T1.PT FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = "F" AND T1.age > 55 GROUP BY T1.ID HAVING avg(T1.PT) > 1.5
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.WBC < 10 AND T2.FG > 100
SELECT count(*) FROM laboratory WHERE igg > (SELECT avg(igg) FROM laboratory)
SELECT count(*) FROM laboratory WHERE igg = "Normal" AND symptoms = "Yes"
SELECT count(*) FROM patient WHERE diagnosis = "Normal" AND firstdate > "1990-01-01"
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGM > 10 GROUP BY T1.Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM laboratory WHERE CRP = 'abnormal' AND id NOT IN (SELECT id FROM laboratory)
SELECT count(*) FROM laboratory WHERE CRE > 2.5 AND YEAR(birthday) - YEAR(date) > 69
SELECT count(*) FROM laboratory WHERE RNP = "Normal" AND Admission = "Yes"
SELECT count(*) FROM patient WHERE diagnosis = "Normal" AND thrombosis = 0
SELECT count(*) FROM examination WHERE aCL_IgG = "Normal" AND symptoms = "No symptoms" AND sex = "F"
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.sc170 = "Normal" AND T2.ssb = "Normal"
SELECT T1.Birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU < 10 GROUP BY T2.GLU ORDER BY T1.Birthday DESC LIMIT 1
SELECT count(*) FROM laboratory WHERE CRP = "positive" AND CRE >= 10
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2016" GROUP BY T1.id ORDER BY sum(T2.home_team_goal + T2.away_team_goal) DESC LIMIT 1
SELECT T1.team_short_name FROM Team AS T1 JOIN Match AS T2 ON T1.team_api_id = T2.away_team_api_id WHERE T2.season = "2010" AND T2.away_team_goal > T2.home_team_goal
SELECT T1.buildUpPlaySpeed FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id ORDER BY T1.buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2016" AND T2.goal = "D" GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T2.date BETWEEN "2013" AND "2015"
SELECT T1.name , count(*) FROM LEAGUE AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_api_id FROM Team_Attributes WHERE buildUpPlaySpeed BETWEEN 50 AND 60
SELECT T2.team_long_name FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.date = '2012-01-01' AND T1.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date = '2012-01-01')
SELECT count(*) , preferred_foot FROM player WHERE birthday BETWEEN "1987-01-01" AND "1992-12-31" GROUP BY preferred_foot
SELECT avg(T1.long_shots) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 ORDER BY avg(T2.heading_accuracy) DESC LIMIT 10
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2009/2010" AND T2.home_team_goal > T2.away_team_goal
SELECT player_name FROM Player WHERE YEAR(birthday) = 1970 AND MONTH(birthday) = 10
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date = "2011-01-01"
SELECT avg(home_team_goal) FROM MATCH WHERE season = "2010/2011" AND country_id = (SELECT id FROM Country WHERE name = "Poland")
SELECT avg(T1.finishing) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height = 477 ORDER BY T1.finishing DESC LIMIT 1, 1
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date BETWEEN "2010-01-01" AND "2015-12-31"
SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Abdou Diallo" INTERSECT Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Aaron Appindangoye"
SELECT player_name FROM Player WHERE player_name = "Aaron Lennon" UNION SELECT player_name FROM Player WHERE player_name = "Abdelaziz Barrada"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = "left" AND attacking_work_rate = "defensive"
SELECT count(*) FROM Player WHERE birthday < 1986 INTERSECT SELECT count(*) FROM Player_Attributes WHERE date = 'attack' AND preferred_foot = 'preferred_foot' AND defensive_work_rate = 'defensive'
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM MATCH WHERE league_id = (SELECT id FROM LEAGUE WHERE name = "Belgium Jupiler League") AND YEAR(date) = 2009 AND MONTH(date) = 4
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2008/2009" GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT overall_rating - (SELECT overall_rating FROM Player WHERE player_name = "Paulin Puel") FROM Player WHERE player_name = "Ariel Borysiuk"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT T1.team_long_name , T1.buildUpPlayPassing , T1.buildUpPlayPassingClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_short_name = 'Ajax' ORDER BY T1.buildUpPlayPassing DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.date = "2016-06-23" AND T2.overall_rating = 77 ORDER BY T1.birthday DESC LIMIT 1
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Mooy" AND T1.date = "2016/2/4"
SELECT attacking_work_rate FROM Player_Attributes WHERE date = "2015/05/01" AND player_name = "Francesco Migliore"
SELECT date FROM Player_Attributes WHERE player_name = "Kevin Constant" ORDER BY overall_rating DESC LIMIT 1
SELECT buildUpPlayPassingClass FROM Team_Attributes WHERE date = "2010/02/22" AND team_fifa_api_id = 1441
SELECT defenceAggressionClass FROM Team_Attributes WHERE date = "2015-09-10" AND buildUpPlaySpeedClass = "Class A" AND team_fifa_api_id = 1447
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date BETWEEN "2007/2/22" AND "2016/4/21"
SELECT T1.overall_rating - T2.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.date = "2013-07-12" AND T1.player_name = "Landon Donovan" AND T2.player_name = "Jordan Bowery"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.attacking_work_rate = 'Attack'
SELECT T2.team_short_name FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.defencePressureClass = "Safe" AND T1.chanceCreationPassing > 100
SELECT count(*) FROM player WHERE birthday > 1990 AND first_name = "Aaron"
SELECT overall_rating - potential FROM Player_Attributes WHERE player_api_id = 6 AND player_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = "right" AND potential <= 10 INTERSECT SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = "left" AND potential <= 10
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = "left" AND attacking_work_rate = "defensive" AND overall_rating = (SELECT max(overall_rating) FROM Player_Attributes WHERE preferred_foot = "left" AND attacking_work_rate = "defensive")
SELECT home_team_goal , away_team_goal FROM MATCH WHERE date = "2008-09-24" AND league_id = (SELECT id FROM LEAGUE WHERE name = "Belgian Jupiler League")
SELECT buildUpPlaySpeedClass FROM Team_Attributes WHERE team_fifa_api_id = 234
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM league AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = "2015-2016" GROUP BY T1.id ORDER BY count(*) DESC LIMIT 4
SELECT T2.team_long_name FROM MATCH AS T1 JOIN Team AS T2 ON T1.away_team_api_id = T2.team_api_id GROUP BY T1.away_team_api_id ORDER BY count(*) DESC LIMIT 1
SELECT DISTINCT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.overall_rating DESC LIMIT 1
SELECT count(*) FROM Player WHERE height < 180 AND overall_strength > 70
SELECT T1.driverref FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 20 AND T2.position = 16 AND T2.positionOrder = 1
SELECT T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.number = 2 AND T2.q2 = "yes" JOIN results AS T3 ON T3.driverid = T1.driverid AND T3.raceid = T2.raceid ORDER BY T3.milliseconds LIMIT 1
SELECT T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany"
SELECT T1.location FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "Australian Grand Prix"
SELECT lat , lng FROM circuits WHERE name = "Abu Dhabi Grand Prix"
SELECT q1 FROM qualifying WHERE qualifyid = 354 AND driverid = (SELECT driverid FROM drivers WHERE forename = "Bruno" AND surname = "Senna")
SELECT count(*) FROM (SELECT T1.driverid FROM qualifying AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.q3 = "Q3" AND T2.time = "0:01:54")
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year = 2007 AND T1.position > 100
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 592 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 161 AND T2.time = "0:01:27"
SELECT lat , lng FROM circuits WHERE name = "Malaysian Grand Prix"
SELECT T1.name FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.q3 = "0:01:33" AND T2.raceid = 45
SELECT T1.name FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T1.round = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T3.raceid = T2.raceid WHERE T3.round = 872 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid ORDER BY T2.fastestlapspeed DESC LIMIT 1
SELECT (T1.fastestlapspeed - T2.fastestlapspeed) FROM results AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.driverid = 853 ORDER BY T2.raceid LIMIT 1
SELECT count(*) , count(*) FROM races WHERE YEAR = 1983 AND date = "1983-07-16"
SELECT name FROM races WHERE YEAR = (SELECT min(YEAR) FROM races)
SELECT T1.forename , T1.surname , max(T2.points) FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid GROUP BY T1.driverid
SELECT T1.driverforename , T1.driverSurname , T2.name FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid ORDER BY T2.milliseconds LIMIT 1
SELECT avg(T1.milliseconds) FROM laptimes AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T1.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" AND T2.year = 2009 AND T2.name = "2009 Malaysian Grand Prix"
SELECT count(*) , count(*) * 100 FROM (SELECT DISTINCT T1.driverid FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.year = 2010 AND T2.position != 1) AS T1
SELECT T1.nationality , max(T1.points) FROM results AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid JOIN drivers AS T3 ON T1.driverid = T3.driverid GROUP BY T3.forename , T3.surname ORDER BY count(*) DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN seasons AS T2 ON T1.dob <= T2.year WHERE T1.nationality = "Japanese" ORDER BY T1.dob DESC LIMIT 1
SELECT T1.name , T1.location , T2.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T1.year = 2005 AND T1.date LIKE "9/%"
SELECT T1.name FROM races AS T1 JOIN qualifying AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.grid < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Michael" AND T3.surname = "Schumacher" ORDER BY T2.fastestlaptimerANK LIMIT 1
SELECT T1.name , T2.points FROM races AS T1 JOIN constructorStandings AS T2 ON T1.raceid = T2.raceid JOIN results AS T3 ON T1.raceid = T3.raceid JOIN drivers AS T4 ON T3.driverid = T4.driverid WHERE T4.forename = "Lewis" AND T4.surname = "Hamilton" AND T3.number = 1
SELECT count(*) , sum(count(*)) FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany" AND T2.location = "Germany"
SELECT lat , lng FROM circuits WHERE name = "Silverstone Circuit"
SELECT DISTINCT constructorRef FROM constructors WHERE name = "Marina Bay Street Circuit"
SELECT T1.country FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid JOIN results AS T3 ON T2.raceid = T3.raceid JOIN drivers AS T4 ON T3.driverid = T4.driverid WHERE T4.dob = (SELECT min(dob) FROM drivers)
SELECT T1.driverref FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T3.raceid = T2.raceid WHERE T3.year = 2007 AND T3.name = "Canadian Grand Prix" AND T2.rank = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Lewis" ORDER BY T2.rank LIMIT 1
SELECT max(T1.fastestlapspeed) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Spanish Grand Prix" AND T2.year = 2009
SELECT T1.rank FROM results AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T1.raceid = T3.raceid WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" AND T3.name = "2008 Chinese Grand Prix" AND T3.year = 2008 ORDER BY T1.rank DESC LIMIT 1
SELECT T1.time FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN results AS T3 ON T1.driverid = T3.driverid WHERE T2.name = "2008 AustChinesian Grand Prix" AND T3.rank = 2
SELECT count(*) FROM (SELECT DISTINCT T1.driverid FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Chinese Grand Prix" AND T2.year = 2008) AS T3 JOIN drivers AS T4 ON T3.driverid = T4.driverid WHERE T4.nationality = "British"
SELECT T1.fastestlaptimespeed - T2.fastestlapspeed FROM results AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid AND T1.position = 1 AND T2.position = 2 WHERE T1.year = 2008 AND T2.year = 2008 AND T1.name = "Australian Grand Prix"
SELECT count(*) FROM circuits WHERE location = "Adelaide" AND country = "Australia"
SELECT max(T1.points) FROM constructorStandings AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 291 AND T2.points = 0
SELECT count(*) FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorid = T2.constructorid WHERE T1.nationality = "Japanese" AND T2.points = 0 GROUP BY T2.raceid HAVING count(*) = 2
SELECT count(*) , sum(1) FROM drivers AS T1 JOIN races AS T2 ON T1.driverid = T2.driverid JOIN seasons AS T3 ON T2.year = T3.year WHERE T1.nationality = "Japanese" AND T3.year BETWEEN 2007 AND 2009
SELECT avg(T1.time) , T2.year FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year < 1975 GROUP BY T2.year
SELECT T1.number FROM results AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid JOIN seasons AS T3 ON T1.raceid = T3.raceid WHERE T2.name = "World Champion" AND T3.year = 2009 ORDER BY T1.fastestlaptimerANK LIMIT 1
SELECT avg(T1.fastestlapspeed) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year = 2009 AND T2.name = "2009 Spanish Grand Prix"
SELECT count(*) , sum(T1.number) FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T1.dob > "1985" AND T2.laps > 50 AND T2.year BETWEEN 2000 AND 2005
SELECT count(*) FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "French" AND T2.milliseconds < 120000
SELECT code FROM drivers WHERE nationality = "American"
SELECT count(*) FROM (SELECT driverId FROM drivers WHERE dob LIKE "%1995%" GROUP BY driverId ORDER BY count(*) DESC LIMIT 3) AS youngest_drivers
SELECT T1.constructorref FROM constructors AS T1 JOIN drivers AS T2 ON T1.constructorid = T2.constructorid WHERE T1.nationality = "German" ORDER BY T2.dob LIMIT 1
SELECT T1.driverid , T1.code FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T1.dob = "1971" AND T2.fastestlaptimerank = 1
SELECT count(*) FROM results WHERE raceId BETWEEN 50 AND 100 AND statusId = 1
SELECT count(*) , LOCATION , lat , lng FROM circuits WHERE country = "Austria"
SELECT T1.year , T2.name , T2.date , T2.time FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year JOIN qualifying AS T3 ON T2.raceid = T3.raceid JOIN drivers AS T4 ON T3.driverid = T4.driverid WHERE T4.dob = ( SELECT min(dob) FROM drivers )
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN pitstops AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "German" AND T1.dob BETWEEN "1980" AND "1985" ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.constructorname , T1.constructorref FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.year = 2008 AND T3.name = "Canadian Grand Prix" ORDER BY T2.position ASC LIMIT 1
SELECT T1.constructorref FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T3.raceid = T2.raceid WHERE T3.year = 2009 AND T3.name = "Singapore Grand Prix" AND T2.position = 1
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = "3-D Man"
SELECT T1.points , T2.name , T2.nationality FROM constructorStandings AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T1.raceid = T3.raceid WHERE T3.name = "Monaco Grand Prix" AND T3.year BETWEEN 1980 AND 2010 ORDER BY T1.points DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T3.raceid = T2.raceid WHERE T3.name = "2008-12-01 Singapore Grand Prix" ORDER BY T3.year , T2.position LIMIT 1
SELECT T1.forename , T1.surname , T1.nationality , T2.name FROM drivers AS T1 JOIN races AS T2 ON T1.driverid = T2.driverid WHERE T1.dob = (SELECT min(dob) FROM drivers)
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Canadian Grand Prix" AND T1.statusid = 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid ORDER BY T2.milliseconds LIMIT 20
SELECT T1.name FROM circuits AS T1 JOIN laptimes AS T2 ON T1.circuitid = T2.raceid WHERE T1.country = "Italy"
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T3.power_name = "Super Strength" AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T1.eye_colour_id = (SELECT id FROM colour WHERE colour = "Blue") AND T3.power_name = "Agility"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "blonde"
SELECT T2.superhero_name , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.height_cm DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id GROUP BY T2.colour ORDER BY count(*) DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN heropower AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Super Strength' AND T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.height_cm LIMIT 1
SELECT count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id JOIN eye_colour AS T3 ON T3.id = T2.eye_colour_id WHERE T1.publisher_name = "Marvel Comics" AND T3.colour = "gold"
SELECT superhero_name FROM superhero JOIN hero_attribute ON hero_attribute.hero_id = superhero.id JOIN attribute ON hero_attribute.attribute_id = attribute.id WHERE attribute_name = "intelligence" ORDER BY attribute_value ASC LIMIT 1
SELECT T1.race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = "Copycat"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = "durability") AND T2.attribute_value < 50
SELECT T2.superhero_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T1.power_name = "death touch"
SELECT count(*) FROM hero_attribute AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id JOIN attribute AS T3 ON T1.attribute_id = T3.id WHERE T2.gender_id = 1 AND T3.attribute_name = "strength" AND T3.attribute_value = 100
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.alignment_id = 2 GROUP BY T1.publisher_name
SELECT T1.publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'DC Comics' UNION SELECT T1.publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'Marvel Comics'
SELECT publisher_id FROM publisher WHERE publisher_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(weight_kg) FROM superhero WHERE gender_id = 2
SELECT T1.power_name FROM superpower AS T1 JOIN heropower AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.gender_id = (SELECT id FROM gender WHERE gender = 'male') LIMIT 5
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 EXCEPT SELECT superhero_name FROM superhero WHERE eye_colour_id = "null"
SELECT T1.hair_colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185
SELECT count(*) , publisher_id FROM superhero WHERE height_cm BETWEEN 150 AND 180 GROUP BY publisher_id HAVING publisher_id = "Marvel Comics"
SELECT superhero_name FROM superhero WHERE gender_id = 1 AND weight_kg > (SELECT avg(weight_kg) FROM superhero)
SELECT T1.power_name FROM superpower AS T1 JOIN heropower AS T2 ON T1.id = T2.power_id WHERE T2.hero_id = 1
SELECT count(*) FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T1.power_name = "stealth"
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = "strength" ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T2.superhero_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "Dark Horse Comics" ORDER BY T2.height_cm DESC LIMIT 1
SELECT T1.eye_colour_id , T1.hair_colour_id , T1.skin_colour_id FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = "Dark Horse Comics" AND T1.gender_id = (SELECT id FROM gender WHERE gender = "Female")
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.eye_colour_id = T2.hair_colour_id AND T2.hair_colour_id = T2.skin_colour_id
SELECT count(*) , gender_id FROM superhero WHERE gender_id = 2 GROUP BY gender_id HAVING count(*) * 100 / count(*) FROM superhero WHERE gender_id = 2
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id JOIN superhero AS T3 ON T1.hero_id = T3.id WHERE T3.superhero_name = "Amazo"
SELECT avg(T1.height_cm) FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "amber"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "black" AND T3.colour = "black"
SELECT superhero_name FROM superhero WHERE alignment_id = 3
SELECT count(*) FROM hero_attribute WHERE attribute_id = (SELECT attribute_id FROM hero_attribute ORDER BY attribute_value DESC LIMIT 1) AND attribute_value = (SELECT attribute_value FROM hero_attribute ORDER BY attribute_value DESC LIMIT 1)
SELECT count(*) , publisher_id FROM superhero WHERE gender_id = 2 AND publisher_id = 100 / 100
SELECT weight_kg - weight_kg FROM superhero WHERE superhero_name = "Emil Blonsky" UNION SELECT weight_kg - weight_kg FROM superhero WHERE superhero_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = "Abomination"
SELECT superhero_name FROM superhero ORDER BY height_cm ASC LIMIT 1
SELECT T2.attribute_name , T1.attribute_value FROM hero_attribute AS T1 JOIN attribute AS T2 ON T1.attribute_id = T2.id WHERE T1.hero_id = 3
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "brown"
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Hawkman" INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Karate Kid" INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Speedy"
SELECT count(*) , sum(count(*)) FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "blue"
SELECT count(*) , gender_id FROM superhero GROUP BY gender_id
SELECT T1.eye_colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = "Karen Beecher-Duncan"
SELECT count(*) FROM superhero WHERE eye_colour_id = "null" UNION SELECT count(*) FROM superhero WHERE eye_colour_id = "null"
SELECT count(*) FROM superhero WHERE skin_colour_id IN (SELECT id FROM colour WHERE colour = "green") AND alignment_id IN (SELECT id FROM alignment WHERE alignment = "villain")
SELECT T2.superhero_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T1.power_name = "wind" ORDER BY T2.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN heropower AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T4.power_name = "Phoenix Force"
SELECT publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id GROUP BY T1.publisher_name INTO DC , marvel_comics WHERE T1.publisher_name = "DC Comics" , T1.publisher_name = "Marvel Comics" SELECT count(*) - count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "DC Comics" UNION SELECT count(*) - count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "Marvel Comics"
SELECT reputation FROM users WHERE DisplayName = "Harlan" UNION SELECT reputation FROM users WHERE DisplayName = "Jarrod Dixon"
SELECT displayname FROM users WHERE creationdate LIKE "2011-%"
SELECT count(*) FROM users WHERE lastaccesstdate > 2014-09-01
SELECT ownerDisplayName FROM posts WHERE title = "Eliciting priors from experts"
SELECT count(*) FROM posts WHERE OWNERDISPLAYNAME = "csgillespie"
SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T3.Id = T2.PostId WHERE T3.Title = "Examples for teaching: Correlation does not mean causation" ORDER BY T2.LastEditDate DESC LIMIT 1
SELECT count(*) FROM posts WHERE OWNERDISPLAYNAME = "Elder" AND score > 19
SELECT T1.body FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.ExcerptPostId WHERE T2.TagName = "bayesian"
SELECT avg(T2.score) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.id = "csgillespie"
SELECT count(*) , sum(favoritecount) FROM posts WHERE score > 5 GROUP BY lasteditorid
SELECT T1.FavoriteCount FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.CreationDate = "2014/4/23" AND T2.UserId = 3025
SELECT T1.Comment FROM postHistory AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.UserId = 23853 AND T1.CreationDate = "2013-07-12 09:08:18" AND T1.Comment = "Yes"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.VoteTypeId = 6347
SELECT count(T2.id) , count(T1.id) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid JOIN votes AS T3 ON T2.id = T3.postid WHERE T1.id = 24
SELECT viewcount FROM posts WHERE title = "Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer"
SELECT Text FROM comments WHERE Score = 17
SELECT userDisplayName FROM comments WHERE Text = "thank you user93!"
SELECT T1.DisplayName , T1.Reputation FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = "Understanding what Dassault iSight is doing?"
SELECT ownerDisplayName FROM posts WHERE title = "Open source tools for visualizing multi-dimensional data?"
SELECT T2.Text FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T1.Title = "Why square the difference instead of taking the absolute value in standard deviation?"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T3.ID = T2.PostId WHERE T3.Title = "variance" AND T2.BountyAmount = 50
SELECT T1.title , T1.comment FROM postHistory AS T1 JOIN posts AS T2 ON T1.PostId = T2.id JOIN tags AS T3 ON T3.WikiPostId = T2.id WHERE T3.TagName = 'humor'
SELECT count(*) FROM users AS T1 JOIN badges AS T2 ON T1.id = T2.userid WHERE T2.name = "Award" GROUP BY T1.id HAVING count(*) > 5
SELECT T1.id , T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.id = T2.UserId GROUP BY T2.postid HAVING count(*) = 1 INTERSECT SELECT id , DisplayName FROM users WHERE views >= 1000
SELECT (student_badges_2011 - student_badges_2010) FROM (SELECT count(*) AS student_badges_2010 FROM badges WHERE date LIKE "2010%" UNION SELECT count(*) AS student_badges_2011 FROM badges WHERE date LIKE "2011%")
SELECT avg(T1.upvotes) , avg(T2.age) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T2.answercount > 10
SELECT (COUNT(*) FROM votes WHERE YEAR(CreationDate) = 2010) / (COUNT(*) FROM votes WHERE YEAR(CreationDate) = 2011)
SELECT id FROM posts WHERE OWNERDISPLAYNAME = "slashnick" ORDER BY answercount DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Harvey Motulsky" INTERSECT SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Noah Snyder" ORDER BY T1.FavoriteCount DESC LIMIT 1
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.Id = T2.Tags WHERE T2.OwnerDisplayName = "Mark Meckes" EXCEPT SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.Id = T2.Tags WHERE T2.CommentCount > 0
SELECT count(*) , (SELECT count(*) FROM tags AS T1 JOIN posts AS T2 ON T1.Id = T2.Id WHERE T2.Tags = "R") FROM posts AS T1 WHERE T1.CommunityOwnedDate = 1
SELECT (T1.viewcount - T2.viewcount) FROM posts AS T1 JOIN posts AS T2 ON T1.id = T2.id WHERE T1.ownerdisplayname = "Mornington" AND T2.ownerdisplayname = "Amos"
SELECT avg(creationdate) FROM postlinks WHERE creationdate LIKE "2010-%" AND postid NOT IN (SELECT id FROM posts WHERE answercount > 2)
SELECT T1.CreationDate FROM votes AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'chl' ORDER BY T1.CreationDate ASC LIMIT 1
SELECT T2.DisplayName FROM badges AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Name = "Autobiographer" ORDER BY T1.Date ASC LIMIT 1
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.location = "United Kingdom" AND T2.favoritecount >= 4
SELECT id , title FROM posts WHERE OWNERDISPLAYNAME = "Harvey Motulsky" ORDER BY viewcount DESC LIMIT 1
SELECT T1.id , T2.ownerdisplayname FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T1.creaciondate LIKE "2010%" ORDER BY T1.favoritecount DESC LIMIT 1
SELECT % FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.reputation > 1000 AND T1.creationdate = '2011'
SELECT T1.Title , T2.DisplayName FROM posts AS T1 JOIN users AS T2 ON T1.LastEditorUserId = T2.Id WHERE T1.Title = 'Computer Game Datasets'
SELECT count(*) FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id ORDER BY T2.Score DESC LIMIT 1
SELECT T2.Text , T1.DisplayName FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T3.Id = T2.PostId WHERE T3.Title = 'Analysing wind data with R' ORDER BY T2.CreationDate DESC LIMIT 10
SELECT % FROM posts WHERE OWNERDISPLAYNAME = "Most Influential User" AND score > 50
SELECT excerptpostId , wikipostid FROM tags WHERE tagname = "sample"
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine , you win :)"
SELECT T1.Comment FROM postHistory AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) FROM posts AS T1 JOIN comments AS T2 ON T1.id = T2.postid WHERE T1.commentcount = 1 AND T2.score = 0
SELECT T1.UserDisplayName , COUNT(*) , T2.UpVotes FROM comments AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Score >= 5 AND T1.Score <= 10 WHERE T2.UpVotes = 0 GROUP BY T1.UserDisplayName
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.multiverseid WHERE T1.hasFoil = 1 AND T1.power = 'X'
SELECT name FROM cards WHERE borderless = 1 AND hasFoil = 0
SELECT T1.name FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.rarity = "Mythic" AND T2.format = "Gladiator"
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = "artifact" AND T2.isAlternative = 0
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "commander" AND T1.power = "unknown"
SELECT T1.name , T2.text FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.name = "Stephen Daniel"
SELECT T1.name , T1.artist FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.name , T1.artist ORDER BY count(*) DESC LIMIT 1 SELECT T1.name , T1.artist FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.isPromo = '1'
SELECT count(*) , colors FROM cards WHERE coloridentity = 'zhs' GROUP BY colors
SELECT count(*) FROM cards WHERE power = "infinite"
SELECT borderColor FROM cards WHERE flavorName = "Ancestor's Chosen"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) , (count(*) * 100) / count(*) FROM cards WHERE borderColor = 'borderless'
SELECT count(*) , sum(count(*)) FROM foreign_data AS T1 JOIN rulings AS T2 JOIN cards AS T3 ON T1.multiverseid = T2.uuid AND T2.uuid = T3.uuid WHERE T3.isStorySpotlight = 1 AND T1.language = 'French'
SELECT count(*) FROM cards WHERE originaltype = "Summon - Angel" AND subtype != "Angel"
SELECT uuid FROM cards WHERE dueldeck = 'a'
SELECT count(*) FROM cards WHERE borderColor = 'white' AND isBanned = 1
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.multiverseid WHERE T1.coloridentity = 'black' AND T2.type = 'flavorText'
SELECT manaCost FROM cards WHERE layout = 'normal' AND frameVersion = '2003' AND borderColor = 'black' AND availability = 'paper' AND availability = 'mtgo'
SELECT count(*) , id FROM cards WHERE isStorySpotlight = 1 AND isTextless = 1 GROUP BY id
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'pt_BR' AND T1.name = 'Commander'
SELECT TYPE FROM cards WHERE flavorText IN (SELECT T1.text FROM foreign_data AS T1 JOIN cards AS T2 ON T1.multiverseid = T2.multiverseid WHERE T1.language = 'german')
SELECT count(*) FROM cards WHERE power = "unknown" AND flavorText LIKE "%triggered%"
SELECT count(*) FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "premodern" AND T1.text = "This is a triggered mana ability." EXCEPT SELECT count(*) FROM cards AS T1 WHERE T1.isAlternative = 1
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = "Creature" AND T1.borderColor = "black" AND T1.layout = "normal" AND T2.language = "French" AND T1.artist = "Matthew D. Wilson"
SELECT T2.language FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Ravnica" AND T1.totalsetsize = 180
SELECT count(*) , (count(*) / (SELECT count(*) FROM legalities WHERE format = 'commander' AND status = 'legal')) * 100 FROM cards WHERE hasContentWarning = 0
SELECT count(*) , language FROM cards WHERE power = 'French' AND power != 'English' GROUP BY language
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT count(*) , (SELECT count(*) FROM cards WHERE layout = 'normal') FROM cards WHERE layout != 'normal'
SELECT T1.language FROM foreign_data AS T1 JOIN sets AS T2 ON T1.multiverseid = T2.id WHERE T2.code = 'ARC'
SELECT language FROM foreign_data WHERE name = "A Pedra Fellwar"
SELECT faceConvertedManaCost FROM cards WHERE name = "Serra Angel" UNION SELECT faceConvertedManaCost FROM cards WHERE name = "Shrine Keeper"
SELECT T2.translation FROM cards AS T1 JOIN set_translations AS T2 ON T1.uuid = T2.uuid WHERE T1.name = "Ancestor's Chosen" AND T2.language = "italian"
SELECT count(*) FROM set_translations AS T1 JOIN cards AS T2 ON T1.translation = T2.name WHERE T2.name = "Ancestor's Chosen" AND T1.language = "ko"
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Hauptset Zehnte Edition" AND T1.designers LIKE "%Adam Rex%"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Eighth Edition" AND T2.language = "simplified"
SELECT T2.name FROM cards AS T1 JOIN sets AS T2 ON T1.scryfalloracleid = T2.mcmidextras WHERE T1.name = "Angel of Mercy" AND T2.name = "Magic: The Gathering Online"
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = 'Ice Age' AND T2.language = 'Italian'
SELECT name FROM sets WHERE name = "Adarkar Valkyrie" AND isOnlineOnly = 0
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'Italian' AND T1.baseSetSize < 100
SELECT T1.artist FROM cards AS T1 JOIN sets AS T2 ON T1.multiverseid = T2.id WHERE T2.name = 'Coldsnap, Jeremy Jarvis, Aaron Miller or Chippy'
SELECT count(*) FROM cards WHERE convertedManaCost > 5 AND setCode = 'Coldsnap' AND power = 'unknown'
SELECT T2.flavorText FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.name = "Ancestor's Chosen" AND T2.language = "italian"
SELECT T2.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.date = "2005-12-16" AND T2.name = "Coldsnap" AND T1.language = "Italian"
SELECT T2.name FROM sets AS T1 JOIN foreign_data AS T2 ON T1.code = T2.multiverseid WHERE T1.name = "Coldsnap" AND T2.language = "Italian" ORDER BY T2.convertedManaCost DESC LIMIT 1
SELECT count(*) , sum(1) FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setCode WHERE T1.name = "Coldsnap" AND T2.convertedManaCost = 7
SELECT avg(power) FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setCode WHERE T1.name = 'Coldsnap' AND T2.power = '10'
SELECT T1.format , T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = 'Banned' GROUP BY T1.format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T2.name FROM legality AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "Standard" INTERSECT SELECT T2.name FROM legality AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "Modern" INTERSECT SELECT T2.name FROM legality AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "Pioneer" INTERSECT SELECT T2.name FROM legality AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "Vintage"
SELECT name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE language = 'Japanese' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE language = 'Korean'
SELECT T1.frameEffects , T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.multiverseid WHERE T1.frameVersion = "Allen Williams" INTERSECT SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.status = "Banned"
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(T2.bond_type) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "single"
SELECT avg(T2.bond_type) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = "carcinogenic" AND T2.bond_type = "single"
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "triple" INTERSECT SELECT T1.label FROM molecule AS T1 JOIN connected AS T2 ON T1.molecule_id = T2.molecule_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id JOIN atom AS T4 ON T3.atom_id = T4.atom_id JOIN molecule AS T5 ON T4.atom_id = T5.molecule_id WHERE T5.label = "carcinogenic"
SELECT avg(T2.element) FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = "double"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = "TR004_8_9"
SELECT T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.atom_id2 WHERE T2.bond_type = 'double'
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' GROUP BY T1.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogen') GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T1.bond_type FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id JOIN atom AS T4 ON T2.atom_id2 = T4.atom_id WHERE T3.element = "TR004" AND T4.element = "TR004"
SELECT count(*) FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T1.molecule_id = T3.molecule_id WHERE T3.bond_type = "single" AND T2.element = "I" AND T2.element = "S"
SELECT count(*) , sum(count(*)) FROM molecule WHERE label = 'carcinogenic' EXCEPT SELECT count(*) , sum(count(*)) FROM molecule WHERE label = 'carcinogenic' AND element = 'fluorine'
SELECT count(*) , sum(count(*)) FROM bond WHERE bond_type = "triple"
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR000' ORDER BY T1.element
SELECT count(*) FROM bond WHERE bond_type = "double" AND molecule_id = "TR008"
SELECT count(*) , count(*) * 100.0 / count(*) FROM molecule WHERE label = 'carcinogenic'
SELECT count(*) FROM atom WHERE molecule_id = "TR206" AND element = "H"
SELECT T1.element , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "toxicology" AND T2.molecule_id = "TR060"
SELECT T1.bond_type , T2.label FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.molecule_id = "TR010" GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "single" EXCEPT SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "double" EXCEPT SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "triple" ORDER BY T1.label
SELECT count(*) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN atom AS T3 ON T2.bond_type = "single" AND T3.atom_id = 12 WHERE T1.label = "TR009"
SELECT T1.bond_type , T2.element FROM bond AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id WHERE T1.bond_id = "TR001_6_9"
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'O'
SELECT T1.bond_type FROM bond AS T1 JOIN atom AS T2 ON T1.bond_id = T2.bond_id WHERE T2.element = "P" INTERSECT SELECT T1.bond_type FROM bond AS T1 JOIN atom AS T2 ON T1.bond_id = T2.bond_id WHERE T2.element = "N"
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "double" GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.bond_type) FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "iodine"
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = "triple" AND T3.molecule_id = "TR041"
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.atom_id2 WHERE T2.bond_type = "triple"
SELECT count(*) , sum(count(*)) FROM bond WHERE bond_type = 'single'
SELECT count(*) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN atom AS T3 ON T2.bond_type = "triple" WHERE T1.label = "P" OR T1.label = "Br"
SELECT T1.label , T2.element FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' AND T2.element = 'chlorine'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_id = 'TR001_10_11'
SELECT count(*) , sum(T1.element) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogen' AND T1.element = 'chlorine'
SELECT T1.element , T1.molecule_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T1.molecule_id = T3.molecule_id WHERE T3.label = 'carcinogenic' ORDER BY T1.molecule_id LIMIT 4
SELECT count(*) , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = "H" AND T2.label = "TR006"
SELECT label FROM molecule EXCEPT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id GROUP BY T1.molecule_id HAVING count(*) > 5
SELECT count(*) FROM satscores WHERE avgScrMath > 400 AND rtype = 'Virtual'
SELECT cds FROM frpm GROUP BY cds HAVING sum(Enrollment (K-12)) > 500
SELECT max(t1.percent_eligible_frpm_ages_5_17) FROM satscores AS t1 JOIN frpm AS t2 ON t1.cds = t2.cds WHERE t1.avgscrread > 0.3
SELECT T1.CharterNum , T1.school FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite DESC
SELECT T1.school , T1.street FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.school = T2.school AND T1.
SELECT T1.schoolname FROM frpm AS T1 JOIN schools AS T2 ON T1.schoolcode = T2.cdscode WHERE T1.percent_eligible_free_k12 > 0.1 INTERSECT SELECT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cds WHERE T1.NumGE1500 >= 1500
SELECT T1.FundingType FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.County = "Riverside" AND T2.AvgScrMath > 400
SELECT T1.school , T1.street , T1.city , T1.state FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.schoolcode WHERE T1.schooltype = 'High' AND T1.county = 'Monterey' AND T2.FRPMCountAges1517 > 800
SELECT T1.school , T1.charternum FROM schools AS T1 JOIN satscores AS T2 ON T1.cds = T2.cds WHERE T1.opendate > 1991 OR T1.closeddate < 2000
SELECT T1.school , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = "Local" GROUP BY T1.school HAVING avg(T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17)) > (SELECT avg(T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17)) FROM frpm AS T2 JOIN schools AS T1 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = "Local")
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 10 UNION SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 11
SELECT Percent (%) Eligible FRPM (K-12) FROM frpm WHERE FRPM Count (K-12) >= (SELECT Percent (%) Eligible FRPM (K-12) FROM frpm WHERE District Type = "Magnet" AND SOCType = "High School" GROUP BY District Name ORDER BY FRPM Count (K-12) DESC LIMIT 5)
SELECT MailStreet , MailCity , MailZip , MailState FROM schools ORDER BY SOCType LIMIT 1
SELECT T1.AdmFName1 , T1.AdmLName1 FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.NumGE1500 DESC LIMIT 1
SELECT avg(numtsttakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.county = "Fresno" AND T2.opendate BETWEEN "1980-01-01" AND "1980-12-31"
SELECT T1.phone FROM schools AS T1 JOIN satscores AS T2 ON T1.cds = T2.cds WHERE T1.district = "Fresno Unified" ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.NCESDist , T1.NCESSchool FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrRead DESC LIMIT 5
SELECT T1.school , T2.AvgScrWrite FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.EdOpsName = "Ricci Ulrich"
SELECT state FROM schools WHERE doctype = 'Special' ORDER BY enroll12 DESC LIMIT 1
SELECT count(*) FROM schools WHERE county = "Alameda" AND district = "Elementary School District" AND openDate LIKE "1980-%"
SELECT count(*) , T1.District FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.District = "Merged Unified School District" AND T1.County = "Orange" INTERSECT SELECT count(*) , T1.District FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.District = "Merged Elementary School District" AND T1.County = "Orange"
SELECT T1.school FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode ORDER BY T1.AvgScrMath DESC LIMIT 7
SELECT count(*) FROM frpm WHERE countyname = "Los Angeles" AND percent (%) eligible free (K-12) < 0.18
SELECT count(*) FROM frpm AS T1 JOIN schools AS T2 ON T1.schoolname = T2.school WHERE T2.school = "State Special School" AND T2.city = "Fremont" AND T1.academicyear = "2014-15" AND T1.enrollment (Ages 5-17) >= 0
SELECT Percent (%) Eligible FRPM (Ages 5-17) FROM frpm AS T1 JOIN schools AS T2 ON T1.SchoolName = T2.School WHERE T2.County = "Los Angeles" AND T2.Magnet = 1
SELECT count(*) , county FROM schools WHERE doctype = 'Virtual' GROUP BY county ORDER BY count(*) DESC LIMIT 2
SELECT LowGrade , HighGrade FROM schools ORDER BY Longitude DESC LIMIT 1
SELECT count(*) , T1.city FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.Magnet = 1 AND T1.EdOpsCode = 'K-8' GROUP BY T1.city
SELECT T1.DistrictCode FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.EdOpsName = "Alusine"
SELECT AdmEmail1 FROM schools WHERE County = "San Bernardino" AND City = "San Bernardino City" AND OpenDate BETWEEN "2009-01-01" AND "2010-12-31" AND DOCType = "Public Intermediate/Middle Schools" OR DOCType = "Unified Schools"
SELECT count(*) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.A6 = 'East Bohemia' AND T2.date > (SELECT max(date) FROM trans AS T3 JOIN account AS T4 ON T3.account_id = T4.account_id WHERE T1.district_id = T4.district_id)
SELECT count(*) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T1.A16 > 6000 AND T1.A16 < 10000
SELECT count(*) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T1.A8 > 8000 AND T2.gender = 'Male'
SELECT avg(T1.A10) , T2.client_id FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' ORDER BY T1.A10 DESC LIMIT 1 UNION SELECT avg(T1.A10) , T2.client_id FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' ORDER BY T1.A10 ASC LIMIT 1
SELECT T1.account_id FROM trans AS T1 JOIN client AS T2 ON T1.account_id = T2.client_id WHERE T2.gender = 'Male' GROUP BY T1.account_id ORDER BY avg(T2.A10) DESC LIMIT 1
SELECT T1.account_id , T1.date FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.date = '1997-01-01' ORDER BY T2.amount LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.status = 'approved' AND T1.date LIKE "1993%" UNION SELECT T1.account_id FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.date > (SELECT date(T1.date) FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.status = 'approved' GROUP BY T1.account_id ORDER BY count(*) DESC LIMIT 1)
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'F' AND T1.birth_date < "1950" AND T2.A2 = "Sokolov"
SELECT T1.A8 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' AND T2.birth_date = '1976-01-29' JOIN account AS T3 ON T1.district_id = T3.district_id WHERE T3.date = (SELECT date FROM account WHERE client_id = T2.client_id ORDER BY date DESC LIMIT 1)
SELECT count(*) , gender FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A8 = "South Bohemia" GROUP BY gender
SELECT T1.balance FROM trans AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.date = '1993-03-22' UNION SELECT balance FROM trans AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.date = '1998-12-27'
SELECT sum(payments) , count(*) FROM loan WHERE status = 'OK'
SELECT count(*) , sum(amount) FROM loan WHERE amount < 100000 AND status = 'active'
SELECT T1.district_id , T1.A16 , T2.A16 FROM district AS T1 JOIN loan AS T2 ON T1.district_id = T2.district_id WHERE T2.status = 'active' INTERSECT SELECT T1.district_id , T1.A16 , T2.A16 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.birth_date < '1995-01-01'
SELECT count(*) , district_id FROM client WHERE gender = 'F' GROUP BY district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.date BETWEEN "1995-01-01" AND "1997-12-31" AND T2.frequency = "monthly" AND T1.status = "approved" AND T1.amount >= 250000
SELECT T1.A15 , T1.A16 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN trans AS T3 ON T2.account_id = T3.account_id WHERE T3.date LIKE "1996-01-%" AND T3.type = "withdrawal" GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 10
SELECT count(*) FROM (SELECT T1.account_id FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.district_id = 1 AND T1.status = 'running' ) AS T3
SELECT count(*) FROM client WHERE gender = 'Male'
SELECT T1.account_id FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.date LIKE "1998%" AND T2.type = "credit" AND T2.amount < (SELECT avg(amount) FROM trans WHERE date LIKE "1998%")
SELECT T1.type FROM card AS T1 JOIN account AS T2 ON T1.disp_id = T2.account_id EXCEPT SELECT T1.type FROM card AS T1 JOIN account AS T2 ON T1.disp_id = T2.account_id JOIN loan AS T3 ON T2.account_id = T3.account_id WHERE T2.balance > 8000 AND T2.balance <= 9000
SELECT avg(T1.A16) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.A16 > 4000 AND T2.date >= 1997
SELECT T1.operation FROM trans AS T1 JOIN client AS T2 ON T1.account_id = T2.client_id WHERE T2.client_id = 3356 AND T1.type = 'withdrawal'
SELECT count(*) , gender FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A10 > 10000 GROUP BY gender
SELECT T1.A15 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'Male' AND T2.birth_date >= '1996-01-01' AND T2.birth_date <= '1997-12-31' JOIN loan AS T3 ON T3.account_id = T1.account_id GROUP BY T1.A15 ORDER BY T1.A15 DESC LIMIT 1
SELECT count(*) , sum(amount) FROM trans WHERE account_id = 3 AND type = 'debit'
SELECT count(*) , gender FROM client WHERE frequency = 'weekly' GROUP BY gender
SELECT T1.account_id FROM trans AS T1 JOIN client AS T2 ON T1.account_id = T2.account_id WHERE T2.gender = 'F' ORDER BY T2.birth_date DESC LIMIT 1
SELECT avg(amount) FROM loan WHERE status = 'active'
SELECT T1.client_id , T2.age FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'M' AND T1.birth_date > (SELECT date(date , '1990-01-01') FROM client WHERE gender = 'M' AND birth_date > date(date , '1990-01-01') ORDER BY birth_date DESC LIMIT 1) JOIN card AS T3 ON T1.client_id = T3.disp_id WHERE T3.type = 'credit'
SELECT T1.district_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.date LIKE "1993%" INTERSECT SELECT T1.district_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.date > (SELECT max(date) FROM trans AS T3 JOIN account AS T4 ON T3.account_id = T4.account_id WHERE T4.date = T1.date)
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'east Bohemia' AND T1.date BETWEEN '1995-01-01' AND '2000-12-31'
