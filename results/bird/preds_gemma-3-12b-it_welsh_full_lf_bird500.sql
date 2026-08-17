SELECT count(*) , Currency FROM customers GROUP BY Currency
SELECT T1.CustomerID FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'LAM' AND T1.Date LIKE '2012%' ORDER BY T1.Consumption LIMIT 1
SELECT avg(Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE '2013%'
SELECT sum(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' AND T1.Date LIKE '2012%' GROUP BY T1.Date HAVING sum(T1.Consumption) - (SELECT sum(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'EUR' AND T1.Date LIKE '2012%' GROUP BY T1.Date)
SELECT T1.Date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' GROUP BY T1.Date ORDER BY sum(T1.Consumption) DESC LIMIT 1
SELECT Date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE '2013%' GROUP BY T1.Date ORDER BY sum(T1.Consumption) DESC LIMIT 1
SELECT avg(Consumption) FROM yearmonth WHERE Date = "2013-01-01" AND CustomerID IN (SELECT CustomerID FROM customers WHERE Currency = "CZK" ORDER BY avg(Consumption) LIMIT 1) INTERSECT SELECT avg(Consumption) FROM yearmonth WHERE Date = "2013-01-01" AND CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = "LAM") INTERSECT SELECT avg(Consumption) FROM yearmonth WHERE Date = "2013-01-01" AND CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = "KAM")
SELECT T1.Segment , T1.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Date = '2012' GROUP BY T1.Segment UNION SELECT T1.Segment , T1.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Date = '2013' GROUP BY T1.Segment
SELECT sum(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date BETWEEN "2013-08-01" AND "2013-11-30"
SELECT count(*) FROM gasstations WHERE Segment = 'discount' AND Country = 'Czech Republic' - count(*) FROM gasstations WHERE Segment = 'discount' AND Country = 'Slovakia'
SELECT count(*) FROM customers WHERE Currency = 'CZK' AND Segment = 'SME' - count(*) FROM customers WHERE Currency = 'EUR' AND Segment = 'SME'
SELECT count(*) , sum(Consumption) FROM yearmonth WHERE CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = 'LAM') AND Consumption > 46.73
SELECT count(*) / (SELECT count(*) FROM yearmonth WHERE Date = "2012-02") FROM yearmonth WHERE Consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012-%"
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID WHERE T2.Date = "2013-09-01"
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Date = "2013-06-01"
SELECT count(*) FROM customers WHERE Currency = "EUR" INTERSECT SELECT count(*) FROM yearmonth WHERE Consumption > 1000
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID JOIN gasstations AS T3 ON T2.GasStationID = T3.GasStationID WHERE T3.Country = 'Czech Republic'
SELECT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.ChainID = 11
SELECT count(*) FROM gasstations AS t1 JOIN transactions_1k AS t2 ON t1.GasStationID = t2.GasStationID WHERE t1.Country = "Czech Republic" AND t2.Date > "2012/1/1"
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Time = "16:25:00" AND T2.Date = "2012-08-24"
SELECT T1.Segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012-8-23' AND T2.Time = '21:20:00'
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.Date = "2012-08-26" AND T1.Time BETWEEN "08:00" AND "09:00" AND T2.Country = "CZE"
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Date = "2012/8/24" AND T2.Amount = 548.4
SELECT count(*) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "EUR" AND T1.Date = "2012/8/25"
SELECT (Consumption - (SELECT Consumption FROM yearmonth WHERE Date = "2013/8/25") ) / (SELECT Consumption FROM yearmonth WHERE Date = "2012/8/25") FROM yearmonth WHERE Date = "2012/8/25"
SELECT sum(CASE WHEN Segment = "premium" THEN 1 ELSE 0 END) * 100 / count(*) FROM gasstations WHERE Country = "SVK"
SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date = T2.Date AND T2.Date = "1/1/2012"
SELECT T1.CustomerID , avg(T2.Price) , T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T1.CustomerID ORDER BY sum(T2.Amount) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.ProductID = 5 AND T2.Price > 29.00 AND T1.Date = "2012-08"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Angela" AND T1.last_name = "Sanders"
SELECT count(*) FROM attendance AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = "Student_Club" AND T2.t_shirt_size = "medium" AND T1.link_to_event IN (SELECT event_id FROM event WHERE event_name = "Women's Soccer")
SELECT count(*) FROM (SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.position = 'Student_Club' GROUP BY T1.event_id HAVING count(*) > 10)
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T1.type != "fundraiser" GROUP BY T1.event_id HAVING count(*) > 20
SELECT sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = "Vice President"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = "IL"
SELECT T1.approved FROM expense AS T1 JOIN event AS T2 ON T1.link_to_member = T2.event_id WHERE T2.event_name = "October Meeting" AND T2.event_date = "2019-10-08"
SELECT avg(T1.cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.event_id WHERE T2.event_date LIKE "Sep%" OR T2.event_date LIKE "Oct%"
SELECT sum(T1.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Student_Club" AND T1.event_status = "Ongoing" AND T2.event_date LIKE "2019%" UNION SELECT sum(T1.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Student_Club" AND T1.event_status = "Ongoing" AND T2.event_date LIKE "2020%"
SELECT notes FROM event WHERE event_date = "2019/9/14" AND event_name = "Fundraising"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Post Cards, Posters" AND T1.event_date = "2019/8/20"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Brent" AND T1.last_name = "Thomason"
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Business" AND T1.t_shirt_size = "Medium"
SELECT T1.department FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.position = "President"
SELECT date_received FROM income WHERE source = "Dues" AND link_to_member = (SELECT member_id FROM member WHERE first_name = "Connor" AND last_name = "Hilton")
SELECT count(*) FROM budget WHERE category = "Advertisement" AND event_status > (SELECT min(event_status) FROM budget WHERE category = "October Meeting")
SELECT sum(cost) FROM expense WHERE expense_description = 'Pizza'
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "VA"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.phone = "809-555-3360"
SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Women's Soccer"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "School of Applied Sciences, Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(spent) FROM budget WHERE category = "Food"
SELECT T2.first_name , T2.last_name FROM attendance AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id GROUP BY T2.member_id HAVING count(*) > 7
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member JOIN budget AS T3 ON T2.link_to_budget = T3.budget_id JOIN event AS T4 ON T3.link_to_event = T4.event_id WHERE T4.event_name = "Yearly Kickoff"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event ORDER BY T2.amount LIMIT 1
SELECT sum(T1.cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.event_id WHERE T2.event_name = "Yearly Kickoff"
SELECT source FROM income WHERE date_received LIKE "9/1/2019" GROUP BY source ORDER BY sum(amount) DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Physics Teaching"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Advertisement" ORDER BY T2.spent DESC LIMIT 1
SELECT T2.first_name , T2.last_name FROM attendance AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id JOIN event AS T3 ON T1.link_to_event = T3.event_id WHERE T3.event_name = "Women'SELECT T2.first_name , T2.last_name FROM attendance AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id JOIN event AS T3 ON T1.link_to_event = T3.event_id WHERE T3.event_name = "Women's Soccer" AND T2.first_name = "Maya" AND T2.last_name = "Mclean"
SELECT cost FROM expense WHERE expense_description = "Posters" AND link_to_event = (SELECT event_id FROM event WHERE event_name = "September Speaker")
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' ORDER BY T2.spent - T2.amount DESC LIMIT 1
SELECT T1.expense_description , sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "October Meeting" GROUP BY T1.expense_description
SELECT category FROM budget WHERE event_status = "April Speaker" ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT sum(T1.cost) FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.member_id = "rec4BLdZHS2Blfp4v"
SELECT T1.expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Sacha" AND T2.last_name = "Harrison"
SELECT type FROM event WHERE location = "MU 215"
SELECT T1.last_name , T2.department , T2.college FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Environmental Engineering"
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215" AND T2.type = "guest speaker" AND T1.spent = 0
SELECT sum(T1.amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.t_shirt_size = 'medium'
SELECT event_name FROM event WHERE type = "game" AND status = "closed" AND event_date BETWEEN "3/15/2019" AND "3/20/2020"
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member GROUP BY T2.link_to_member HAVING avg(T2.cost) > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "water" OR T2.expense_description = "veggie tray" OR T2.expense_description = "supplies"
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = "9/9/2019"
SELECT (Admission = 'In-patient') AND (SEX = 'M') FROM Patient GROUP BY Admission HAVING Admission = 'In-patient' UNION SELECT (Admission = 'Out-patient') AND (SEX = 'M') FROM Patient GROUP BY Admission HAVING Admission = 'Out-patient'
SELECT count(*) , SEX FROM Patient WHERE Birthday > "1930-01-01" GROUP BY SEX
SELECT count(*) , Admission FROM Patient WHERE Diagnosis = "SLE" GROUP BY Admission
SELECT T1.Diagnosis , T2.Date FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Diagnosis = "SLE"
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.LDH > 150
SELECT T1.ID , T1.Birthday FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.RVVT = "Positive"
SELECT T1.ID , T1.SEX , T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 3
SELECT count(*) FROM Patient WHERE SEX = 'F' AND First Date LIKE "1997%" AND Admission = 'Outpatient'
SELECT count(*) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 1 AND T2.Examination Date LIKE "1997%" AND T1.SEX = "F"
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday LIMIT 1
SELECT T1.Date , T2.Admission FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = "SJS" ORDER BY T2.Birthday ASC LIMIT 1
SELECT count(*) , avg(UA) FROM Laboratory GROUP BY UA
SELECT count(*) FROM Patient WHERE Birthday > "1990-01-01" AND Birthday < "1993-01-01"
SELECT T1.Diagnosis , T1.Birthday , T2.HGB FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID ORDER BY T2.HGB DESC LIMIT 1
SELECT aCL IgG FROM Examination WHERE ID = (SELECT ID FROM Patient WHERE Diagnosis = "SLE" AND First Date = "1994/2/19") AND Examination Date = "1993/11/12"
SELECT (T-CHO) FROM Laboratory WHERE Date = '1981-11-15' INTERSECT (SELECT (T-CHO) FROM Laboratory WHERE Date = '1981-12-15')
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date BETWEEN "1987-07-06" AND "1996-01-31" AND T2.GPT > 30 AND T2.ALB < 4 ORDER BY T1.ID
SELECT count(*) FROM Examination WHERE Thrombosis = 2 AND ANA Pattern = "S" AND aCL IgM > (SELECT avg(aCL IgM) FROM Examination) + (SELECT avg(aCL IgM) FROM Examination) * 0.2
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date LIKE "10/%" AND T2.T-BIL BETWEEN 0.2 AND 1.2
SELECT avg(ALB) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = "SLE" AND T1.PLT > 400 AND T2.SEX = "F"
SELECT count(*) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = "F" AND T2.Diagnosis = "APS"
SELECT count(*) FROM Patient WHERE Birthday LIKE "1980%" AND Diagnosis = "RA" AND SEX = "F"
SELECT UA FROM Laboratory WHERE ID = 57266 ORDER BY Date DESC LIMIT 1
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 40 AND T1.SEX = "M"
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 40 ORDER BY T1.Birthday
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.UN BETWEEN 25 AND 35
SELECT T-BIL , AVG(T-BIL) , T-BIL - AVG(T-BIL) FROM Laboratory GROUP BY T-BIL
SELECT avg(T1.Birthday) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.T-CHO > 200 AND T1.SEX = "M"
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.TG > 150 AND T1.Birthday < "1974-01-01"
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday BETWEEN "1936-01-01" AND "1956-12-31" AND T1.SEX = "M" AND T2.CPK > 200
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU NOT IN (200 , 250) AND T2.T-CHO IN (200 , 220)
SELECT T1.Diagnosis , T1.ID , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.RBC < 4.5
SELECT T1.ID , T1.SEX FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Diagnosis = "SLE" AND T2.HGB BETWEEN 12 AND 16 GROUP BY T1.ID ORDER BY T1.Birthday LIMIT 1
SELECT T1.ID , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.HCT > 45 GROUP BY T1.ID HAVING count(*) >= 2
SELECT count(*) , avg(PLT) FROM Laboratory
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date = 1984 AND T1.Birthday < 1984 AND T2.PLT <= 300
SELECT count(*) , AVG(PT) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday < DATE('now', '-55 years') AND T1.SEX = 'F'
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = "M" AND T2.WBC <= 10 AND T2.FG > 400
SELECT count(*) FROM Laboratory WHERE IGG > 1000
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.IGG = (SELECT min(IGG) FROM Laboratory) AND T1.Symptoms = "symptoms"
SELECT count(*) FROM Laboratory WHERE IGA = "Normal" AND Date > "1990-01-01"
SELECT Diagnosis FROM Patient WHERE ID IN (SELECT ID FROM Laboratory WHERE IGM > 400) GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CRP = "Abnormal" EXCEPT SELECT count(*) FROM Laboratory
SELECT count(*) FROM Patient WHERE ID NOT IN (SELECT ID FROM Laboratory WHERE CRE > 1.5)
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.RNP = "N" AND T1.Admission = "Y"
SELECT count(*) FROM Examination WHERE SM = "N" AND Thrombosis = 0
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.SC170 = "N" AND T1.Diagnosis = "SLE"
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.CENTROMEA = "N" AND T2.SSB = "N" AND T1.SEX = "M"
SELECT T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GOT > 40 ORDER BY T1.Birthday LIMIT 1
SELECT count(*) FROM Laboratory WHERE CPK BETWEEN 50 AND 200 INTERSECT SELECT count(*) FROM Laboratory WHERE TAT > 100
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 GROUP BY T1.id ORDER BY sum(T2.away_team_goal) DESC LIMIT 1
SELECT T1.team_short_name FROM Team AS T1 JOIN Match AS T2 ON T1.team_api_id = T2.away_team_api_id WHERE T2.season = 2010 GROUP BY T1.team_short_name ORDER BY count(*) DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 AND T2.home_team_goal = T2.away_team_goal GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T1.player_name , T1.birthday FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T2.date BETWEEN "2013-01-01" AND "2015-12-31"
SELECT T1.name , count(*) FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes GROUP BY team_fifa_api_id HAVING avg(buildUpPlaySpeed) > 50 AND avg(buildUpPlaySpeed) < 60
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.date = "2012-01-01" AND buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date = "2012-01-01")
SELECT count(*) , (count(*) / (SELECT count(*) FROM Player)) FROM Player WHERE preferred_foot = 'Left' AND birthday BETWEEN '1987-01-01' AND '1992-12-31'
SELECT avg(T1.long_shots) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 GROUP BY T1.player_api_id ORDER BY avg(T2.heading_accuracy) DESC LIMIT 10
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = 2009/2010 GROUP BY T1.id HAVING avg(home_team_goal) > avg(away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970-10%"
SELECT overall_rating FROM Player_Attributes WHERE date = "2011-01-01" AND player_name = "Gabriel Tamas"
SELECT avg(T1.home_team_goal) FROM Match AS T1 JOIN Country AS T2 ON T1.country_id = T2.id WHERE T2.name = 'Poland' AND T1.season = '2010/2011'
SELECT T2.finishing FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T1.height DESC LIMIT 1
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date BETWEEN "2010-01-01" AND "2015-12-31"
SELECT T1.ball_control - T2.ball_control FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 ON T1.date = T2.date WHERE T1.player_name = "Abdou Diallo" AND T2.player_name = "Aaron Appindangoye"
SELECT player_name FROM Player WHERE birthday = (SELECT min(birthday) FROM Player WHERE player_name = "Aaron Lennon" OR player_name = "Abdelaziz Barrada")
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.preferred_foot = "Left" AND T2.player_name LIKE '%(ST)%'
SELECT count(*) FROM Player WHERE birthday < "1986"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE volleys > 70 AND dribbling > 70
SELECT count(*) FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T1.name = "Jupiler League" AND T2.date LIKE "4/%/2009"
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = "2008/2009" GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT (T1.overall_rating - T2.overall_rating) * 100 / T2.overall_rating FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 ON T1.date = T2.date WHERE T1.player_fifa_api_id = 188060 AND T2.player_fifa_api_id = 188058
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_fifa_api_id = T2.player_fifa_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , chanceCreationPassingClass FROM Team_Attributes WHERE team_long_name = 'Ajax' GROUP BY chanceCreationPassingClass
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.overall_rating = 77 AND T2.date = "2016/6/23" ORDER BY T1.birthday ASC LIMIT 1
SELECT overall_rating FROM Player_Attributes WHERE date = "2016/2/4" AND player_name = "Aaron Mooy"
SELECT attacking_work_rate FROM Player_Attributes WHERE date = "2015/5/1" AND player_name = "Francesco Migliore"
SELECT date FROM Player_Attributes WHERE player_name = "Kevin Constant" AND crossing = (SELECT max(crossing) FROM Player_Attributes WHERE player_name = "Kevin Constant")
SELECT buildUpPlayPassingClass FROM Team_Attributes WHERE team_long_name = "FC Lorient" AND date = "2010/2/22"
SELECT defenceAggressionClass FROM Team_Attributes WHERE date = "2015-9-10" AND team_long_name = "Hannover 96"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date BETWEEN "2007-02-22" AND "2016-04-21"
SELECT (T1.overall_rating - T2.overall_rating) * 100.0 / T2.overall_rating FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 ON T1.date = T2.date WHERE T1.player_name = "Landon Donovan" AND T2.player_name = "Jordan Bowery"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT player_name FROM Player WHERE weight = (SELECT max(weight) FROM Player)
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.attacking_work_rate = "Attack" INTERSECT SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.defensive_work_rate = "Defence"
SELECT T1.team_short_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.chanceCreationPassingClass = 'Safe'
SELECT count(*) FROM Player WHERE player_name LIKE "Aaron%" AND birthday > "1990-12-31"
SELECT T1.jumping - T2.jumping FROM Player_Attributes AS T1 JOIN Player_Attributes AS T2 ON T1.player_fifa_api_id = T2.player_fifa_api_id WHERE T1.date = T2.date AND T1.player_api_id = 6 AND T2.player_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = 'Right' ORDER BY potential LIMIT 4
SELECT count(*) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.crossing = (SELECT max(crossing) FROM Player_Attributes) AND T2.player_name LIKE '%L%'
SELECT home_team_goal , away_team_goal FROM Match WHERE date = '2008-09-24' AND league_id = (SELECT id FROM League WHERE name = 'Belgian Jupiler League')
SELECT buildUpPlaySpeedClass FROM Team_Attributes WHERE team_long_name = "KSV Cercle Brugge"
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = 2015 GROUP BY T1.id ORDER BY count(*) DESC LIMIT 4
SELECT T1.team_long_name FROM Team AS T1 JOIN Match AS T2 ON T1.team_api_id = T2.away_team_api_id GROUP BY T2.away_team_api_id ORDER BY sum(T2.away_team_goal) DESC LIMIT 1
SELECT player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY overall_rating DESC LIMIT 1
SELECT count(*) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height < 180 AND T2.strength > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 20 AND T2.position > 14
SELECT T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 19 AND T2.number = 2 ORDER BY T2.q2 DESC LIMIT 1
SELECT T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = "Germany"
SELECT lat , lng FROM circuits WHERE name = "Australian Grand Prix"
SELECT lat , lng FROM circuits WHERE name = "Yas Marina Circuit"
SELECT T1.q1 FROM qualifying AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'German Grand Prix' AND T1.driverId = (SELECT driverId FROM drivers WHERE forename = 'Bruno' AND surname = 'Senna')
SELECT T1.number FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 903 AND T2.q3 = "0:01:54"
SELECT count(*) FROM results WHERE raceId IN ( SELECT raceId FROM races WHERE name = "Bahrain Grand Prix" AND year = 2007 ) AND statusId NOT IN ( SELECT statusId FROM status WHERE status = "Finished" )
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 592 ORDER BY T1.dob ASC LIMIT 1
SELECT T1.url FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 161 AND T2.time = "0:01:27"
SELECT lat , lng FROM circuits WHERE name = "Malaysian Grand Prix"
SELECT T1.url FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 45 AND T2.q3 = "0:01:33"
SELECT T1.url FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T1.raceId = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 872 ORDER BY T1.dob DESC
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId ORDER BY T2.fastestLapSpeed DESC LIMIT 1
SELECT (T1.fastestLapSpeed - T2.fastestLapSpeed) / T2.fastestLapSpeed FROM results AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T1.driverId = (SELECT driverId FROM drivers WHERE forename = "Paul" AND surname = "di Resta") AND T1.number = 853 ORDER BY T1.fastestLapSpeed DESC LIMIT 1
SELECT count(*) FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T3.date = "1983-7-16"
SELECT name FROM races ORDER BY year ASC, date ASC LIMIT 1
SELECT T1.forename , T1.surname , sum(T2.points) FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId GROUP BY T1.driverId ORDER BY sum(T2.points) DESC LIMIT 1
SELECT T1.forename , T1.surname , T2.raceId , min(T2.time) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId GROUP BY T2.raceId ORDER BY min(T2.time) LIMIT 1
SELECT avg(T1.time) FROM pitStops AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" AND T3.name = "Malaysian Grand Prix" AND T3.year = 2009
SELECT count(*) FROM (SELECT T1.name , T1.circuitId FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId JOIN drivers AS T3 ON T3.driverId = T2.driverId WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" AND T2.year >= 2010 EXCEPT SELECT T1.name , T1.circuitId FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId JOIN drivers AS T3 ON T3.driverId = T2.driverId WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" AND T2.year >= 2010 AND T2.round = 1)
SELECT T1.forename , T1.surname , T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId GROUP BY T1.driverId ORDER BY count(*) DESC LIMIT 1
SELECT forename , surname , dob FROM drivers WHERE nationality = "Japanese" ORDER BY dob DESC LIMIT 1
SELECT T1.name , T2.circuitRef , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T1.date LIKE "2005-09%"
SELECT T1.name FROM races AS T1 JOIN drivers AS T2 ON T1.raceId = T2.driverId WHERE T2.forename = "Alex" AND T2.surname = "Yoong" AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Michael" AND T3.surname = "Schumacher" AND T2.fastestLap = 1 ORDER BY T2.fastestLapTime LIMIT 1
SELECT T1.name , T2.points FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T1.date ASC LIMIT 1
SELECT count(DISTINCT T1.name) * 100.0 / count(DISTINCT T1.name) FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.location = "Europe" AND T2.country = "Germany"
SELECT lat , lng FROM circuits WHERE name = "Silverstone"
SELECT circuitRef FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob ASC LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = "Canadian Grand Prix" AND T2.year = 2007 AND T2.position = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T2.rank LIMIT 1
SELECT max(fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2009 AND T2.name = "Spanish Grand Prix"
SELECT rank FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" AND T1.raceId = (SELECT raceId FROM races WHERE name = "Chinese Grand Prix" AND year = 2008)
SELECT time FROM results WHERE raceId = ( SELECT T1.raceId FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T1.year = 2008 AND T1.name = "AustChineseralian Grand Prix" AND T2.position = 2 )
SELECT count(*) FROM (SELECT T1.driverId FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = "Chinese Grand Prix" INTERSECT SELECT T1.driverId FROM drivers AS T1 JOIN races AS T2 ON T1.driverId = T2.driverId GROUP BY T1.driverId HAVING count(*) > 1)
SELECT (T1.fastestLapSpeed - T2.fastestLapSpeed) * 100 / T2.fastestLapSpeed FROM results AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T1.raceId = 1 AND T1.position = 1 JOIN results AS T3 ON T1.raceId = T3.raceId AND T2.raceId = T3.raceId AND T1.position = 1 AND T2.position = 10 AND T3.year = 2008
SELECT count(*) FROM circuits WHERE location = "Adelaide" AND country = "Australia"
SELECT max(T1.points) FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 291 AND T2.points = 0
SELECT count(*) FROM (SELECT T1.constructorId FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T1.nationality = "Japanese" AND T2.points = 0 GROUP BY T1.constructorId HAVING count(*) = 2)
SELECT count(*) FROM (SELECT T1.driverId FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = "Japanese" AND T2.raceId IN (SELECT T3.raceId FROM races AS T3 WHERE T3.year >= 2007 AND T3.year <= 2009) GROUP BY T1.driverId HAVING count(*) = 3)
SELECT avg(T1.time) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year < 1975 AND T1.position = 1
SELECT T1.lap FROM pitStops AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T3.year = 2009 AND T2.nationality = "British"
SELECT avg(fastestLapSpeed) FROM results WHERE raceId IN (SELECT raceId FROM races WHERE year = 2009 AND name = "Spanish Grand Prix")
SELECT count(*) FROM drivers WHERE dob < "1985-01-01" INTERSECT SELECT count(*) FROM lapTimes WHERE lap > 50
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = "French" AND T2.time < "02:00.00"
SELECT code FROM drivers WHERE nationality = "American"
SELECT code FROM drivers ORDER BY dob DESC LIMIT 3 WHERE nationality = "Netherlands"
SELECT driverRef FROM drivers WHERE nationality = "German" AND dob = (SELECT min(dob) FROM drivers WHERE nationality = "German")
SELECT T1.driverId , T1.code FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T1.dob = "1971-05-23" INTERSECT SELECT T2.driverId , T2.code FROM drivers AS T2 JOIN results AS T3 ON T2.driverId = T3.driverId ORDER BY T3.fastestLapTime LIMIT 1
SELECT count(*) FROM races WHERE round BETWEEN 50 AND 100
SELECT count(*) , T1.location , T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T1.country = "Austria"
SELECT T1.year , T2.name , T2.date , T2.time FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year JOIN drivers AS T3 ON T2.driverId = T3.driverId ORDER BY T3.dob ASC LIMIT 1
SELECT avg(T2.duration) , T1.forename , T1.surname FROM drivers AS T1 JOIN pitStops AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = "German" AND T1.dob BETWEEN "1980-01-01" AND "1985-12-31" GROUP BY T1.driverId ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.forename , T1.surname , T2.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T3.raceId = T2.raceId WHERE T3.name = "Canadian Grand Prix" AND T2.year = 2008
SELECT T1.constructorRef , T1.url FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.year = 2009 AND T3.name = "Singapore Grand Prix" AND T2.positionText = "1st"
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = "3-D Man"
SELECT T1.points , T2.name , T2.nationality FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T3.name = "Monaco Grand Prix" AND T3.year BETWEEN 1980 AND 2010 GROUP BY T1.constructorId ORDER BY sum(T1.points) DESC LIMIT 1
SELECT T3.forename , T3.surname FROM races AS T1 JOIN qualifying AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId JOIN circuits AS T4 ON T1.circuitId = T4.circuitId WHERE T4.name = "Marina Bay Street Circuit" AND T1.year = 2008 AND T2.position = 1 ORDER BY T2.number ASC LIMIT 1
SELECT T1.forename , T1.surname , T1.nationality , T2.name FROM drivers AS T1 JOIN races AS T2 ON T1.driverId = T2.driverId ORDER BY T1.dob DESC LIMIT 1
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = "Canadian Grand Prix"
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.time LIMIT 20
SELECT T1.name , T1.circuitId , min(T3.milliseconds) FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId JOIN lapTimes AS T3 ON T2.raceId = T3.raceId GROUP BY T1.circuitId
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = "Super Strength" AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN colour AS T4 ON T1.eye_colour_id = T4.id WHERE T4.colour = "blue" AND T3.power_name = "Agility"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "blue" INTERSECT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T2.colour = "blond"
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = "Marvel Comics" ORDER BY T1.height_cm DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T3.publisher_name = "Marvel Comics" GROUP BY T2.colour ORDER BY count(*) DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN hero_power AS T3 ON T1.id = T3.hero_id JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T2.publisher_name = 'Marvel Comics' AND T4.power_name = 'Super Strength'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.height_cm ASC LIMIT 1
SELECT count(*) FROM superhero WHERE publisher_id = ( SELECT id FROM publisher WHERE publisher_name = "Marvel Comics" ) AND eye_colour_id = ( SELECT id FROM colour WHERE colour = "Gold" )
SELECT superhero_name FROM superhero ORDER BY intelligence ASC LIMIT 1
SELECT T2.race FROM superhero AS T1 JOIN race AS T2 ON T1.race_id = T2.id WHERE T1.superhero_name = "Copycat"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'Durability' AND T2.attribute_value < 50
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Death Touch'
SELECT count(*) FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_attribute AS T3 ON T2.id = T3.hero_id WHERE T1.gender = "Female" AND T3.attribute_id = (SELECT id FROM attribute WHERE attribute_name = "Strength") AND T3.attribute_value = 100
SELECT count(*) , alignment , publisher_name FROM alignment AS T1 JOIN superhero AS T2 ON T1.id = T2.alignment_id JOIN publisher AS T3 ON T2.publisher_id = T3.id WHERE T1.alignment = "Chaotic" GROUP BY T1.alignment , T3.publisher_name
SELECT count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "DC Comics" EXCEPT SELECT count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "Marvel Comics"
SELECT id FROM publisher WHERE publisher_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = "Female"
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN gender AS T4 ON T1.gender_id = T4.id WHERE T4.gender = 'Male' LIMIT 5
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id = "null"
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.race_id = (SELECT id FROM race WHERE race = 'Human')
SELECT count(*) , (count(*) / (SELECT count(*) FROM publisher WHERE publisher_name = "Marvel Comics")) FROM superhero WHERE height_cm BETWEEN 150 AND 180
SELECT T1.superhero_name FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Male' AND T1.weight_kg > (SELECT avg(weight_kg) FROM superhero)
SELECT T2.power_name FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T1.hero_id = 1
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = "Stealth"
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_id = (SELECT attribute_id FROM attribute WHERE attribute_name = "Strength") ORDER BY T2.attribute_value DESC LIMIT SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_id = (SELECT attribute_id FROM attribute WHERE attribute_name = "Strength") ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = "Dark Horse Comics" ORDER BY T1.weight_kg DESC LIMIT 1
SELECT T1.colour , T2.colour , T3.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id JOIN superhero AS T3 ON T3.id = T2.skin_colour_id JOIN publisher AS T4 ON T4.id = T2.publisher_id WHERE T4.publisher_name = "Dark Horse Comics" AND T2.gender_id = (SELECT id FROM gender WHERE gender = "Female")
SELECT T1.publisher_id , T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id JOIN colour AS T4 ON T1.skin_colour_id = T4.id WHERE T2.colour = T3.colour AND T3.colour = T4.colour
SELECT count(*) , (count(*) * 100.0) / (SELECT count(*) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Female')) FROM superhero WHERE skin_colour_id = (SELECT id FROM colour WHERE colour = 'Blue') AND gender_id = (SELECT id FROM gender WHERE gender = 'Female')
SELECT count(*) FROM hero_power AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id WHERE T2.superhero_name = "Amazo"
SELECT T1.height_cm FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "amber"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "black" INTERSECT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T2.colour = "black"
SELECT T1.superhero_name FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = "Neutral"
SELECT count(*) FROM hero_attribute WHERE attribute_id = (SELECT attribute_id FROM attribute WHERE attribute_name = "Strength") AND attribute_value = (SELECT max(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT attribute_id FROM attribute WHERE attribute_name = "Strength"))
SELECT count(*) , gender , publisher_name FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN publisher AS T3 ON T2.publisher_id = T3.id WHERE T1.gender = "Female" AND T3.publisher_name = "Marvel Comics" GROUP BY T1.gender , T3.publisher_name
SELECT weight_kg FROM superhero WHERE superhero_name = "Emil Blonsky" EXCEPT SELECT weight_kg FROM superhero WHERE superhero_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = "Abomination"
SELECT superhero_name FROM superhero ORDER BY height_cm ASC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = "3-D Man"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "blue" INTERSECT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T2.colour = "brown"
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Hawkman" INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Karate Kid" INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Speedy"
SELECT count(*) , (count(*) * 100) / (SELECT count(*) FROM superhero) FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T1.colour = "blue"
SELECT count(*) , gender FROM superhero GROUP BY gender
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = "Karen Beecher-Duncan"
SELECT count(*) FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = "blue") - (SELECT count(*) FROM superhero WHERE eye_colour_id = "null")
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.skin_colour_id = T2.id JOIN alignment AS T3 ON T1.alignment_id = T3.id WHERE T2.colour = "green" AND T3.alignment = "villain"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Wind Control' ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T4.power_name = "Phoenix Force"
SELECT count(*) FROM publisher WHERE publisher_name = "DC Comics" EXCEPT SELECT count(*) FROM publisher WHERE publisher_name = "Marvel Comics"
SELECT DisplayName FROM users WHERE Reputation > (SELECT Reputation FROM users WHERE DisplayName = "Jarrod Dixon")
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011%"
SELECT count(*) FROM users WHERE LastAccessDate > "2014-09-01"
SELECT OwnerDisplayName FROM posts WHERE Title = "Eliciting priors from experts"
SELECT count(*) FROM posts WHERE OwnerDisplayName = "csgillespie"
SELECT T2.DisplayName FROM posts AS T1 JOIN users AS T2 ON T1.LastEditorUserId = T2.Id WHERE T1.Title = "Examples for teaching: Correlation does not mean causation"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Age > 30 AND T1.Score > 19
SELECT T1.Body FROM posts AS T1 JOIN tags AS T2 ON T1.Id = T2.ExcerptPostId WHERE T2.TagName = "bayesian"
SELECT avg(T1.Score) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'csgillespie'
SELECT count(*) , (SELECT avg(T1.Age) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId) FROM posts AS T1 WHERE T1.Score > 5
SELECT T1.FavoriteCount FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserId = 3025 AND T2.CreationDate = "2014-04-23 20:29:39"
SELECT T1.Score FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserId = 23853 AND T2.CreationDate = "2013-07-12 09:08:18"
SELECT count(*) FROM posts WHERE OwnerDisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT count(*) FROM posts WHERE OwnerUserId = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT UserDisplayName FROM comments WHERE Text = "thank you user93!"
SELECT T2.Reputation , T1.OwnerUserId FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = 'Understanding what Dassault iSight is doing?'
SELECT OwnerUserId FROM posts WHERE Title = "Open source tools for visualizing multi-dimensional data?"
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T2.PostId = T3.Id WHERE T3.Title LIKE '%variance%' AND T2.BountyAmount = 50
SELECT T1.Title , T1.CommentCount FROM posts AS T1 JOIN tags AS T2 ON T1.Id = T2.ExcerptPostId WHERE T2.TagName = 'humor'
SELECT count(DISTINCT UserId) FROM badges GROUP BY UserId HAVING count(*) > 5
SELECT T1.UserDisplayName FROM postHistory AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount >= 1000 GROUP BY T1.PostId HAVING count(*) = 1
SELECT sum(CASE WHEN T1.Date LIKE "2010" THEN 1 ELSE 0 END) / sum(CASE WHEN T1.Date LIKE "2011" THEN 1 ELSE 0 END) FROM badges AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Name = "Teaching"
SELECT avg(T1.UpVotes) , avg(T2.Age) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T2.OwnerUserId HAVING count(*) > 10
SELECT VoteTypeId , count(*) FROM votes WHERE CreationDate BETWEEN "2010-01-01" AND "2010-12-31" UNION SELECT VoteTypeId , count(*) FROM votes WHERE CreationDate BETWEEN "2011-01-01" AND "2011-12-31"
SELECT T1.Id FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "slashnick" ORDER BY T1.AnswerCount DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Harvey Motulsky" UNION SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Noah Snyder" ORDER BY T1.ViewCount DESC LIMIT 1
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id JOIN users AS T3 ON T2.OwnerUserId = T3.Id WHERE T3.DisplayName = "Mark Meckes" EXCEPT SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id JOIN comments AS T4 ON T2.Id = T4.PostId
SELECT count(*) , (count(*) * 100.0) / count(DISTINCT T1.Id) FROM posts AS T1 JOIN tags AS T2 ON T1.Tags = T2.TagName WHERE T1.OwnerDisplayName = "Community" AND T2.TagName = "R"
SELECT avg(T1.ViewCount) - avg(T2.ViewCount) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Mornington" AND T2.Id = T1.OwnerUserId - T2.Id = T1.OwnerUserId AND T2.DisplayName = "Amos"
SELECT avg(count(*) ) FROM postLinks WHERE count(*) <= 2 AND CreationDate LIKE "2010%"
SELECT T1.CreationDate FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T1.DisplayName = "chl" ORDER BY T2.CreationDate ASC LIMIT 1
SELECT T1.DisplayName FROM users AS T1 JOIN badges AS T2 ON T1.Id = T2.UserId WHERE T2.Name = 'Autobiographer' ORDER BY T2.Date LIMIT 1
SELECT count(*) FROM users WHERE Location = "United Kingdom" INTERSECT SELECT count(DISTINCT T1.Id) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId JOIN votes AS T3 ON T2.Id = T3.PostId WHERE T3.VoteTypeId = 2 GROUP BY T1.Id HAVING count(T3.VoteTypeId) >= 4
SELECT T1.Id , T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Harvey Motulsky" ORDER BY T1.ViewCount DESC LIMIT 1
SELECT T1.Id , T1.OwnerDisplayName FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.CreaionDate BETWEEN "2010-01-01" AND "2010-12-31" ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Reputation > 1000 AND T2.CreationDate LIKE "2011%"
SELECT T1.views , T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Computer Game Datasets'
SELECT T1.CommentCount FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T1.Score = (SELECT max(Score) FROM posts)
SELECT T1.Text , T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT count(*) , (count(*) * 100) / (SELECT count(*) FROM posts WHERE OwnerUserId = (SELECT Id FROM users ORDER BY Reputation DESC LIMIT 1)) FROM posts WHERE OwnerUserId = (SELECT Id FROM users ORDER BY Reputation DESC LIMIT 1) AND Score > 50
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = "sample"
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine, you win :)"
SELECT max(T1.Score) FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150
SELECT count(*) FROM comments WHERE Score = 0 AND PostId IN (SELECT Id FROM posts WHERE CommentCount = 1)
SELECT count(*) FROM comments WHERE Score BETWEEN 5 AND 10
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.status = 'Banned'
SELECT availability FROM cards WHERE frameEffects = 'borderless' AND hasFoil = 0
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.status = 'Banned' AND T1.rarity = 'Mythic'
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'Artifact' AND T2.layout != 'Double-faced card'
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = 'Commander' AND T1.power = 'Unknown'
SELECT T1.text , T1.uuid FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.artist = 'Stephen Daniel'
SELECT T1.name , T1.artist , count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM foreign_data WHERE language = 'Chinese Simplified'
SELECT count(*) FROM cards WHERE power = "∞"
SELECT borderColor FROM cards WHERE name = "Ancestor's Chosen"
SELECT text FROM rulings WHERE uuid = "3b22d06e-1111-4001-9188-33c663123113"
SELECT count(*) * 100.0 / (SELECT count(*) FROM cards) FROM cards WHERE frameVersion = '2015'
SELECT count(*) FROM foreign_data WHERE language = "fr" AND uuid IN (SELECT uuid FROM cards WHERE isStorySpotlight = 1)
SELECT count(*) FROM cards WHERE originalType = 'Summon - Angel' AND subtypes != 'Angel'
SELECT id FROM cards WHERE duelDeck = 'Duel Deck: Anthology'
SELECT count(*) FROM cards WHERE availability = 'Banlist' AND borderColor = 'white'
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = 'Artifact' AND T1.colors = 'B'
SELECT manaCost FROM cards WHERE layout = 'normal' AND frameVersion = 2003 AND borderColor = 'black' AND availability = 'paper' AND mtgoAvailability = 'mtgo'
SELECT count(*) , id FROM cards WHERE isStorySpotlight = 1 AND text = '' GROUP BY id
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = 'Commander' AND T1.language = 'Portuguese (Brazil)'
SELECT translation FROM set_translations WHERE language = 'de'
SELECT count(*) FROM cards WHERE power = 'unknown' AND keywords LIKE '%trigger%'
SELECT count(*) FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN rulings AS T3 ON T2.uuid = T3.uuid WHERE T1.format = 'Premodern' AND T3.text = 'This is a triggered mana ability.' AND T2.layout != 'double-faced_card'
SELECT T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.artist = 'Matthew D. Wilson' AND T2.type = 'Creature' AND T2.layout = 'Normal' AND T2.borderColor = 'Black' AND T1.language = 'fr'
SELECT translation FROM set_translations WHERE code = 'RAV' AND language = 'ja'
SELECT count(*) * 100.0 / (SELECT count(*) FROM legalities WHERE format = "Commander") FROM cards WHERE hasContentWarning = 0 AND uuid IN (SELECT uuid FROM legalities WHERE format = "Commander")
SELECT count(*) FROM foreign_data WHERE language = 'fr' AND uuid NOT IN (SELECT uuid FROM cards WHERE power != 'null')
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT count(*) FROM cards WHERE layout != 'normal'
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Archenemy'
SELECT language FROM foreign_data WHERE name = "A Pedra Fellwar"
SELECT convertedManaCost FROM cards WHERE name = "Serra Angel" UNION SELECT convertedManaCost FROM cards WHERE name = "Shrine Keeper"
SELECT T1.translation FROM set_translations AS T1 JOIN cards AS T2 ON T1.setCode = T2.setCode WHERE T2.name = 'Ancestor''s Chosen'
SELECT T1.id FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.language = 'ko' AND T1.name = 'Ancestor''s Chosen'
SELECT count(*) FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setCode WHERE T1.name = "Hauptset Zehnte Edition" AND T2.artist = "Adam Rex"
SELECT translation FROM set_translations WHERE language = "zh-CN" AND setCode = "8ED"
SELECT T1.name FROM sets AS T1 JOIN legalities AS T2 ON T1.code = T2.setCode WHERE T2.status = 'Online' AND T1.name = 'Angel of Mercy'
SELECT count(*) FROM set_translations WHERE language = "it" AND code = (SELECT code FROM sets WHERE block = "Ice Age")
SELECT T1.id FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.status = 'Not Legal' AND T1.name = 'Adarkar Valkyrie'
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = 'it' AND T2.baseSetSize < 100
SELECT artist FROM cards WHERE setCode = 'Coldsnap' AND artist = 'Jeremy Jarvis' OR artist = 'Aaron Miller' OR artist = 'Chippy'
SELECT count(*) FROM cards WHERE convertedManaCost > 5 AND setCode = 'Coldsnap' AND power = 'Unknown'
SELECT T1.flavorText FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.language = 'it' AND T2.name = 'Ancestor''s Chosen'
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T2.setCode = T3.code WHERE T3.name = 'Coldsnap' AND T1.date = (SELECT min(date) FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T2.setCode = T3.code WHERE T3.name = 'Coldsnap')
SELECT T1.translation FROM set_translations AS T1 JOIN cards AS T2 ON T1.setCode = T2.setCode AND T1.language = 'it' WHERE T2.setCode = 'Coldsnap' ORDER BY T2.convertedManaCost DESC LIMIT 1
SELECT count(*) * 100.0 / (SELECT count(*) FROM cards WHERE setCode = 'Coldsnap') FROM cards WHERE convertedManaCost = 7
SELECT count(DISTINCT T1.id) * 100.0 / T2.totalSetSize FROM legalities AS T1 JOIN sets AS T2 ON T1.uuid = T2.code WHERE T2.name = 'Coldsnap' AND T1.status = 'Banned'
SELECT format , T1.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE status = 'Banned' GROUP BY format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1 AND T2.status = 'Banned'
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.setCode = 'HOU'
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'ko' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'ja'
SELECT T1.frameVersion , T1.id , T1.name , T2.status FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.artist = 'Allen Williams'
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.count) FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T3.molecule_id = T1.molecule_id AND T3.bond_type = 'single' WHERE T2.element = 'O'
SELECT avg(T1.count_single) FROM (SELECT T2.label , count(*) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' GROUP BY T2.label) AS T1 JOIN molecule AS T2 ON T1.label = T2.label WHERE T2.label = 'carcinogenic'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' INTERSECT SELECT label FROM molecule WHERE label = 'carcinogenic'
SELECT count(*) FROM atom WHERE element = "C" AND molecule_id IN (SELECT molecule_id FROM bond WHERE bond_type = "double")
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = "TR004_8_9"
SELECT T3.element FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T1.bond_type = "double"
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = "H" GROUP BY T2.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM molecule WHERE label = "carcinogen") GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T2.bond_type FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id WHERE T1.atom_id = "TR004_8" AND T1.atom_id2 = "TR004_20"
SELECT count(*) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id JOIN connected AS T4 ON T3.bond_id = T4.bond_id AND T4.atom_id = T1.atom_id WHERE T1.element = "I" AND T3.bond_type = "single"
SELECT count(*) , (count(*) / (SELECT count(*) FROM molecule WHERE label = "carcinogenic")) FROM atom WHERE element != "F"
SELECT count(*) , sum(CASE WHEN T1.label = "carcinogenic" THEN 1 ELSE 0 END) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "triple"
SELECT element FROM atom WHERE molecule_id = "TR000" ORDER BY element LIMIT 3
SELECT count(*) * 100.0 / (SELECT count(*) FROM bond WHERE molecule_id = "TR008") FROM bond WHERE molecule_id = "TR008" AND bond_type = "double"
SELECT count(*) , (count(*) / (SELECT count(*) FROM molecule)) FROM molecule WHERE label = "carcinogenic"
SELECT count(*) * 100.0 / (SELECT count(*) FROM atom WHERE molecule_id = "TR206" AND element = "H") FROM atom WHERE molecule_id = "TR206" AND element = "H"
SELECT T1.element , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR060'
SELECT T1.bond_type , T2.carcinogenic FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.molecule_id = "TR010" GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' EXCEPT SELECT label FROM molecule WHERE label = 'carcinogen' ORDER BY T1.label LIMIT 3
SELECT count(*) FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id = 12 AND T1.bond_id IN (SELECT T1.bond_id FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T3.molecule_id = T2.molecule_id WHERE T3.label = "TR009")
SELECT T1.bond_type , T2.atom_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id WHERE T2.atom_id2 = 'TR001_6_9'
SELECT count(*) FROM connected WHERE atom_id = "19"
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.atom_id BETWEEN 21 AND 25
SELECT T1.bond_id FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id WHERE T2.element = 'P' INTERSECT SELECT T1.bond_id FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id2 = T2.atom_id WHERE T2.element = 'N'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T2.count_bonds) FROM atom AS T1 JOIN (SELECT T1.atom_id , count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id GROUP BY T1.atom_id) AS T2 ON T1.atom_id = T2.atom_id WHERE T1.element = "I"
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T4.molecule_id = T3.molecule_id WHERE T4.label = "TR041" AND T3.bond_type = "triple"
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple'
SELECT count(*) * 100.0 / (SELECT count(*) FROM bond WHERE bond_type = 'single') FROM bond WHERE bond_type = 'single' AND molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic')
SELECT count(*) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.bond_type = 'triple' AND T1.element = 'P' OR T1.element = 'Br'
SELECT count(*) , sum(T1.element = 'Cl') FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T3.molecule_id = T2.molecule_id WHERE T3.bond_type = 'single'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = "TR001_10_11"
SELECT count(*) , sum(CASE WHEN T1.element = "Cl" THEN 1 ELSE 0 END) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "carcinogen"
SELECT count(*) FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = "carcinogenic"
SELECT count(*) , "TR006" FROM atom WHERE element = "H" AND molecule_id = "TR006" GROUP BY molecule_id
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label != "carcinogen" GROUP BY T1.molecule_id HAVING count(*) > 5
SELECT count(*) FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Virtual = 'Y' AND T2.AvgScrMath > 400
SELECT CDSCode FROM frpm WHERE Enrollment (K-12) > 500
SELECT max(T1.Percent (%) Eligible FRPM (Ages 5-17)) FROM frpm AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.NumGE1500 / T2.enroll12 > 0.3
SELECT T1.CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite ASC
SELECT T1.School , T1.Street + ", " + T1.StreetAbr + ", " + T1.City + ", " + T1.Zip FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17) > 30
SELECT T1.SchoolName FROM frpm AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Percent (%) Eligible Free (K-12) > 0.1 INTERSECT SELECT T1.SchoolName FROM frpm AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.NumGE1500 > 0
SELECT T1.FundingType FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.County = "Riverside" AND T2.AvgScrMath > 400
SELECT T1.School , T1.Street , T1.City , T1.Zip , T1.MailStreet , T1.MailCity , T1.MailZip FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.County = 'Monterey' AND T2.FRPM Count (Ages 5-17) > 800
SELECT T1.School , T1.AvgScrWrite , T1.NumGE1500 FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.OpenDate > 1991 OR T2.ClosedDate < 2000
SELECT T1.School , T1.DOC , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Local' AND T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17) > (SELECT avg(Enrollment (K-12) - Enrollment (Ages 5-17)) FROM frpm WHERE CDSCode IN (SELECT CDSCode FROM schools WHERE FundingType = 'Local'))
SELECT T1.Percent (%) Eligible Free (K-12) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode ORDER BY T2.Enrollment (K-12) DESC LIMIT 10
SELECT T1.Percent (%) Eligible FRPM (K-12) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.DOC = '66' ORDER BY T1.FRPM Count (K-12) DESC LIMIT 5
SELECT Street , City , Zip , State FROM schools ORDER BY EILName ASC LIMIT 1
SELECT T1.AdmFName1 , T1.AdmLName1 FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.NumGE1500 DESC LIMIT 1
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.County = "Fresno" AND T2.OpenDate BETWEEN "1980-01-01" AND "1980-12-31"
SELECT T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.District = 'Fresno Unified' ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Virtual = 'Y' ORDER BY T2.AvgScrRead DESC LIMIT 5
SELECT T1.School , avg(T1.AvgScrWrite) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.AdmFName1 = "Ricci" AND T2.AdmEmail1 = "ulrich@example.com" GROUP BY T1.cds
SELECT T1.State FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.StatusType = 'Special School' GROUP BY T1.State ORDER BY sum(T2.enroll12) DESC LIMIT 1
SELECT avg(count(*)) FROM schools WHERE County = "Alameda" AND District = "Elementary School District" AND OpenDate LIKE "1980%"
SELECT count(*) FROM schools WHERE County = "Orange" AND District = "Unified School District"
SELECT T1.MailStreet , T1.MailCity , T1.MailZip , T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrMath DESC LIMIT 7
SELECT count(*) FROM frpm WHERE County Name = "Los Angeles" AND Percent (%) Eligible Free (K-12) < 0.18 AND Charter School (Y/N) = "N"
SELECT sum(T1.Enrollment (Ages 5-17)) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.School = 'State Special School' AND T2.City = 'Fremont' AND T1.Academic Year = '2014-2015'
SELECT T1.School , T1.Percent (%) Eligible FRPM (Ages 5-17) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.County = "Los Angeles" AND T1.Low Grade = "K" AND T1.High Grade = "9"
SELECT count(*) , T1.County FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.Virtual = 'Y' AND T1.County = 'San Diego' INTERSECT SELECT count(*) , T1.County FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.Virtual = 'Y' AND T1.County = 'Santa Barbara'
SELECT GSoffered FROM schools ORDER BY Longitude DESC LIMIT 1
SELECT count(*) , T1.City FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.Low Grade = 'K' AND T2.High Grade = '8' AND T1.Magnet = 1 GROUP BY T1.City
SELECT T1.District_Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT T1.AdmEmail1 FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.County = 'San Bernardino' AND T1.District = 'San Bernardino City Unified' AND T1.OpenDate BETWEEN '2009-01-01' AND '2010-12-31' AND T2.School Type = 'Public Intermediate/Middle' AND T2.School Type = 'Unified'
SELECT count(*) FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = "East Bohemia" AND T1.frequency = "Issuance"
SELECT count(*) FROM (SELECT T1.A2 , avg(T2.amount) FROM district AS T1 JOIN loan AS T2 ON T1.A11 = T2.duration GROUP BY T1.A2 HAVING avg(T2.amount) BETWEEN 6000 AND 10000)
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = "North Bohemia" AND T1.gender = "male"
SELECT T1.A10 , T1.A10 - (SELECT max(A10) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'f') FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'f' ORDER BY T2.birth_date LIMIT 1
SELECT T1.account_id FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id GROUP BY T1.client_id ORDER BY avg(T2.type) DESC LIMIT 1
SELECT T1.account_id FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.date LIKE "1997%" ORDER BY T1.amount LIMIT 1
SELECT T1.account_id FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.duration > 12 AND T2.date = "1993-01-01" GROUP BY T1.account_id ORDER BY sum(T1.amount) DESC LIMIT 1
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = "Sokolov" AND T1.gender = "F" AND T1.birth_date < "1950-01-01"
SELECT T1.district_id FROM client AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = "F" AND T1.birth_date = "1976-01-29"
SELECT T1.A2 , T1.A8 , T2.gender , count(*) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T1.A6 = "South Bohemia" GROUP BY T2.gender
SELECT sum(T2.amount) FROM loan AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.status = 'Approved' AND T1.date = "1993/7/5"
SELECT sum(amount) FROM loan WHERE status = 'Completed'
SELECT count(*) , amount FROM loan WHERE amount < 100000 GROUP BY amount
SELECT T1.A2 , T1.A10 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id JOIN loan AS T3 ON T3.account_id = T3.account_id WHERE T3.status = "running"
SELECT T1.A2 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T2.frequency = 'F' GROUP BY T1.A2 ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.amount >= 250000 AND T2.frequency = 'monthly' AND T1.date BETWEEN "1995-01-01" AND "1997-12-31"
SELECT T1.A2 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN trans AS T3 ON T2.district_id = T3.account_id WHERE T3.date = "1996-01-01" AND T3.type = "withdrawal" LIMIT 10
SELECT count(*) FROM account WHERE district_id = 1
SELECT count(*) FROM client WHERE district_id = (SELECT T1.district_id FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.date = "1995" GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 1 OFFSET 1)
SELECT T1.account_id FROM trans AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.type = 'credit' AND T1.amount < (SELECT avg(amount) FROM trans WHERE type = 'credit' AND date = "1998-01-01")
SELECT T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A10 > 8000 AND T2.A10 <= 9000 EXCEPT SELECT frequency FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id
SELECT avg(T1.A15) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.A15 > 4000 AND T2.date >= "1997-01-01"
SELECT T1.date , T1.amount FROM trans AS T1 JOIN disp AS T2 ON T1.account_id = T2.account_id WHERE T2.client_id = 3356 AND T1.type = "withdrawal"
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A10 > 10000 AND T1.gender = "F"
SELECT sum(T1.amount) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.district_id = T3.district_id WHERE T3.gender = "M" AND T1.date >= "1996-01-01" AND T1.date <= "1997-12-31"
SELECT count(*) FROM trans WHERE account_id = 3
SELECT count(*) FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id WHERE T1.gender = "male" AND T2.type = "weekly"
SELECT T1.account_id FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id WHERE T1.gender = "F" ORDER BY T1.birth_date ASC LIMIT 1
SELECT avg(amount) FROM loan WHERE status = 'Running'
SELECT T1.client_id , T1.birth_date FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id WHERE T2.type = "credit card" INTERSECT SELECT T1.client_id , T1.birth_date FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id WHERE T2.type = "loan"
SELECT T1.account_id , T3.A2 , T3.A3 FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T1.date = 1993 AND T2.date > T1.date
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = "east Bohemia" AND T1.date BETWEEN "1995-01-01" AND "2000-12-31"
