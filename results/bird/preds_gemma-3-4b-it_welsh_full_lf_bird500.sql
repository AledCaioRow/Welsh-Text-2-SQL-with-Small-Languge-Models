SELECT Currency FROM customers GROUP BY Currency HAVING COUNT(*) <= 1
SELECT T1.CustomerID FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'LAM' AND T1.Date LIKE '2012%' GROUP BY T1.CustomerID ORDER BY sum(T1.Consumption) ASC LIMIT 1
SELECT avg(T2.Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Segment = 'SME' AND T2.Date LIKE '2013%'
SELECT avg(T2.Consumption) , T1.Currency FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'CZK' INTERSECT SELECT avg(T2.Consumption) , T1.Currency FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR'
SELECT T1.Date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "CZK" GROUP BY T1.Date ORDER BY sum(T1.Consumption) DESC LIMIT 1
SELECT max(T1.Consumption) , T2.Date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE '2013%' GROUP BY T1.Date
SELECT avg(Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' AND T1.Date LIKE "2013%" GROUP BY T2.Segment
SELECT T1.Segment , T2.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Date BETWEEN '2012-01-01' AND '2013-12-31' GROUP BY T1.Segment ORDER BY AVG(T2.Consumption) DESC LIMIT 3
SELECT sum(Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.CustomerID = 6 AND T1.Date BETWEEN "2013-08-01" AND "2013-11-30"
SELECT count(*) FROM gasstations WHERE Country = 'Czech Republic' UNION SELECT count(*) FROM gasstations WHERE Country = 'Slovakia'
SELECT count(*) FROM customers WHERE Segment = 'Small' AND Currency = 'CZK' UNION SELECT count(*) FROM customers WHERE Segment = 'Small' AND Currency = 'EUR'
SELECT count(*) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = "LAM" AND T1.Consumption > 46.73
SELECT count(*) FROM yearmonth WHERE Date LIKE "2012-02%" AND Consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012/%"
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID WHERE T2.Date LIKE "2013-09-%"
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Date LIKE "6/%" AND T2.Date LIKE "2013/%"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = "EUR" AND T2.Consumption > 1000
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID JOIN gasstations AS T3 ON T2.GasStationID = T3.GasStationID WHERE T3.Country = 'Czech Republic'
SELECT DISTINCT Time FROM transactions_1k WHERE GasStationID IN (SELECT GasStationID FROM gasstations WHERE ChainID = 11)
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Country = "Czech Republic" AND T1.Date > "2012/01/01"
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/24" AND T2.Time = "16:25:00"
SELECT T1.Segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012-08-23 21:20:00"
SELECT count(*) FROM transactions_1k WHERE Date LIKE "2012/8/26%" AND Time BETWEEN "8:00" AND "9:00" AND Currency = "CZK"
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID JOIN customers AS T3 ON T2.CustomerID = T3.CustomerID WHERE T2.Date = "2012/8/24" AND T2.Amount = 548.4 AND T3.Currency = "USD"
SELECT count(*) FROM customers WHERE Currency = 'EUR' AND Date = '2012/08/25'
SELECT T1.Consumption - T2.Consumption FROM yearmonth AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date = "2012/8/25" AND T2.Date = "2013/8/25"
SELECT sum(T2.Consumption) , T1.Segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = "EUR" AND T1.Segment = "premium" AND T2.Date LIKE "2023/%" GROUP BY T1.Segment
SELECT sum(Amount) FROM transactions_1k WHERE CustomerID = 38508 UNION SELECT sum(Amount) FROM transactions_1k WHERE CustomerID = 38508 AND Date LIKE "2012-01%"
SELECT T1.Currency , avg(T2.Price) FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T1.CustomerID ORDER BY sum(T2.Amount) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'USD' AND T1.Date LIKE "2012-08-%" AND T1.Consumption > 29.00
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Angela" AND T1.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "Women's Soccer" AND T1.t_shirt_size = "Medium"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = "Meeting" AND T2.link_to_member IN (SELECT member_id FROM member WHERE position = "Student_Club" GROUP BY member_id HAVING count(*) > 10)
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T2.link_to_event HAVING count(*) > 20 EXCEPT SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = 'fundraiser'
SELECT sum(amount) FROM income WHERE source = 'Vice President'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = 'Illinois'
SELECT approved FROM expense WHERE expense_date = "2019-10-08" AND expense_description = "October Meeting"
SELECT avg(T1.cost) FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id JOIN event AS T3 ON T1.link_to_event = T3.event_id WHERE T2.first_name = "Elijah" AND T2.last_name = "Allen" AND T3.event_date LIKE "9/%" OR T3.event_date LIKE "10/%"
SELECT sum(T1.amount) , T1.event_status FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Student_Club' AND T1.event_status = 'Completed' AND T2.event_date LIKE "2019%" UNION SELECT sum(T1.amount) , T1.event_status FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Student_Club' AND T1.event_status = 'Completed' AND T2.event_date LIKE "2020%"
SELECT notes FROM event WHERE event_date = "2019/9/14" AND type = "fundraising"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Post Cards , Posters" AND T1.event_date = "2019/8/20"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Brent" AND T1.last_name = "Thomason"
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "Business" AND T2.t_shirt_size = "Medium"
SELECT T2.department FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.position = 'President'
SELECT T1.date_received FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Connor" AND T2.last_name = "Hilton"
SELECT count(*) FROM budget WHERE category = "Advertisement" AND event_status = "Approved" AND link_to_event = "Yearly Kickoff" AND amount > (SELECT max(amount) FROM budget WHERE category = "Advertisement" AND event_status = "Approved" AND link_to_event = "October Meeting")
SELECT sum(cost) FROM expense WHERE expense_description = 'pizza'
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.phone = "809-555-3360"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.event_name = "Women's Soccer"
SELECT T2.first_name , T2.last_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.department = 'School of Applied Sciences, Technology and Education'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(spent) FROM budget WHERE category = 'Food'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T1.member_id HAVING count(*) > 7
SELECT T1.link_to_budget FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Yearly Kickoff' AND T1.category = 'Management'
SELECT event_name FROM budget ORDER BY cost LIMIT 1
SELECT sum(T1.cost) , T2.event_name FROM expense AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Yearly Kickoff' GROUP BY T2.event_name
SELECT source FROM income WHERE date_received LIKE "2019-09/%" GROUP BY source ORDER BY sum(amount) DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Physics Teaching'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = 'Advertisement' ORDER BY T2.spent DESC LIMIT 1
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.first_name = "Maya" AND T3.last_name = "Mclean" AND T1.event_name = "Women's Soccer"
SELECT T1.cost FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'September Speaker' AND T2.category = 'Posters'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.spent DESC LIMIT 1
SELECT T1.expense_description , sum(T2.cost) FROM expense AS T1 JOIN budget AS T2 ON T2.budget_id = T1.link_to_budget WHERE T2.event_status = 'Approved' AND T2.link_to_event = 'October Meeting' GROUP BY T1.expense_description
SELECT category FROM budget WHERE link_to_event = "April Speaker" ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT sum(T1.cost) , T2.first_name , T2.last_name FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T1.link_to_member = "rec4BLdZHS2Blfp4v"
SELECT expense_description FROM expense WHERE link_to_member = "Sacha Harrison"
SELECT type FROM event WHERE location = "MU 215"
SELECT T2.last_name , T1.department , T1.college FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "Environmental Engineering"
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215" INTERSECT SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = "Guest Speaker" AND T1.spent = 0
SELECT sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.t_shirt_size = 'medium' AND T1.source = 'Student_Club'
SELECT event_name FROM event WHERE type = 'game' AND event_date BETWEEN '2019-03-15' AND '2020-03-20' AND status = 'closed'
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member GROUP BY T2.link_to_member HAVING avg(T2.cost) > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'water' OR T2.expense_description = 'veggie tray' OR T2.expense_description = 'supplies' GROUP BY T1.member_id
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = "9/9/2019"
SELECT (COUNT(DISTINCT Admission) - COUNT(DISTINCT First Date)) FROM Patient WHERE SEX = 'Male'
SELECT count(*) , AVG(T1.Birthday) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'F' AND T1.Birthday > "1930-01-01"
SELECT Admission FROM Patient WHERE Diagnosis = 'SLE' GROUP BY Admission HAVING COUNT(*) >= 2
SELECT T1.Date FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = "30609"
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.LDH > 100
SELECT T1.ID , T1.Birthday FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.RVVT = 'Positive'
SELECT T1.ID , T1.SEX , T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = "Severe"
SELECT COUNT(*) FROM Patient WHERE SEX = 'F' AND Admission = '1997' AND Diagnosis = 'Outpatient'
SELECT count(*) FROM Examination WHERE Thrombosis = 1 AND Examination Date LIKE "1997/%" AND SEX = "F"
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID ORDER BY T1.Birthday LIMIT 1
SELECT T1.Date , T2.Description FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.SEX , COUNT(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.UA > 20 GROUP BY T1.SEX
SELECT count(*) FROM Examination WHERE Examination Date BETWEEN "1990-01-01" AND "1993-12-31" AND Patient.Age < 18
SELECT T1.Diagnosis , T2.SEX FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T1.HGB DESC LIMIT 1
SELECT T2.aCL IgG FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.Diagnosis = "SLE" AND T1.First Date = "1994/02/19"
SELECT T1.TP - T2.TP FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday = "1959/02/18" AND T2.Date BETWEEN "1981/11/01" AND "1981/12/31"
SELECT T1.ID FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID JOIN Laboratory AS T3 ON T1.ID = T3.ID WHERE T3.Date BETWEEN "1987-07-06" AND "1996-01-31" AND T3.GPT > 30 AND T3.ALB < 4
SELECT T1.ID FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 2 AND T2.ANA Pattern = "S" AND T2.aCL IgM >= (SELECT avg(aCL IgM) FROM Examination WHERE aCL IgM >= 20)
SELECT T1.Description FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Admission = 'Outpatient' AND T2.Date LIKE "1991-10/%" AND T2.T-BIL <= 1.0
SELECT AVG(ALB) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = 'F' AND T1.PLT > 400 AND T2.Diagnosis = 'SLE'
SELECT COUNT(*) FROM Patient WHERE SEX = 'F' AND Diagnosis = 'APS'
SELECT PERCENT_RANK() FROM Patient WHERE SEX = 'F' AND Diagnosis = 'RA' AND Birthday LIKE "1980/%"
SELECT UA FROM Laboratory WHERE ID = 57266 AND UA < 20
SELECT ID FROM Laboratory WHERE GOT = "Normal" AND GPT > "Normal" INTERSECT SELECT ID FROM Patient WHERE SEX = "Male"
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.ALP > 45 ORDER BY T1.Birthday
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.UN = 10
SELECT T1.SEX , AVG(T2.T-BIL) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID GROUP BY T1.SEX
SELECT AVG(T1.Birthday - T1.First Date) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Male' AND T2.LAC = 'High'
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.TG > 150 AND T2.Birthday BETWEEN T2.First Date AND T2.Description AND T2.Birthday - T2.First Date > 50
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = 'M' AND T1.CPK > 100 AND T2.Birthday BETWEEN "1936-01-01" AND "1956-12-31"
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE GLU > 3.5 AND T-CHO < 6.2
SELECT T1.ID , T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.RBC < (SELECT avg(RBC) FROM Patient)
SELECT ID , SEX FROM Patient WHERE Diagnosis = 'SLE' AND HGB = (SELECT max(HGB) FROM Patient WHERE Diagnosis = 'SLE')
SELECT T1.ID , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.HCT > (SELECT avg(HCT) FROM Laboratory) GROUP BY T1.ID HAVING COUNT(*) >= 2
SELECT count(*) , AVG(PLT) FROM Laboratory WHERE PLT < 300
SELECT * FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Birthday BETWEEN "1934-01-01" AND "1984-01-01" AND T1.PLT = "Normal"
SELECT T1.SEX , T1.PT FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.Birthday > 55 GROUP BY T1.SEX HAVING AVG(T2.PT) > 15
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = 'Male' AND T1.WBC = "Normal" AND T1.FG = "Abnormal"
SELECT count(*) FROM Laboratory WHERE IGG > (SELECT avg(IGG) FROM Laboratory)
SELECT count(*) FROM Laboratory WHERE IGG = "Normal" AND Symptoms = "Present"
SELECT COUNT(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.IGM = "Normal" AND T2.First Date > "1990-01-01"
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.IGM = "Abnormal" GROUP BY T1.Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CRP = 'Abnormal' AND ID NOT IN (SELECT ID FROM Patient)
SELECT count(*) FROM Laboratory WHERE CRE > 2.0 AND Birthday NOT LIKE "70/%"
SELECT COUNT(*) FROM Patient WHERE ID IN (SELECT ID FROM Laboratory WHERE RNP = "Normal")
SELECT count(*) FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.Diagnosis = "Normal" AND T1.Thrombosis = 0
SELECT COUNT(*) FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = 'F' AND T1.Symptoms = "null" AND T1.KCT = "Normal"
SELECT count(*) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.CENTROMEA = "Normal" AND T2.SSB = "Normal"
SELECT T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU > 100 ORDER BY T1.Birthday LIMIT 1
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.CPK = "Normal" AND T1.APTT = "Positive"
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = 2016 GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 1
SELECT T2.team_short_name FROM Match AS T1 JOIN Team AS T2 ON T1.away_team_api_id = T2.team_api_id WHERE T1.season = "2010" AND T1.away_team_goal > T1.home_team_goal
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = 2016 AND T1.goal = 0
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T1.birthday BETWEEN "2013-01-01" AND "2015-12-31"
SELECT T2.name , count(*) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id GROUP BY T2.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed BETWEEN 50 AND 60
SELECT T2.team_long_name FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.date = "2012" AND T1.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date = "2012")
SELECT avg(T2.potential) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.birthday BETWEEN "1987-01-01" AND "1992-12-31" AND T2.preferred_foot = "Left"
SELECT avg(T2.long_shots) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 ORDER BY T2.heading_accuracy DESC LIMIT 10
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = "2009/2010" AND T2.home_team_goal > T2.away_team_goal
SELECT player_name FROM Player WHERE birthday LIKE "1970-10-%"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date = "2011-01-01"
SELECT avg(home_team_goal) FROM Match WHERE season = "2010/2011" AND country_id = (SELECT id FROM Country WHERE name = "Poland")
SELECT avg(T1.finishing) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height = (SELECT min(height) FROM Player) INTERSECT SELECT avg(finishing) FROM Player_Attributes WHERE player_api_id IN (SELECT player_api_id FROM Player WHERE height = (SELECT max(height) FROM Player))
SELECT avg(T2.overall_rating) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 170 AND T2.date BETWEEN "2010-01-01" AND "2015-12-31"
SELECT avg(T2.ball_control) - avg(T1.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Abdou Diallo" INTERSECT SELECT avg(T2.ball_control) - avg(T1.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Appindangoye"
SELECT player_name FROM Player WHERE birthday < (SELECT max(birthday) FROM Player) AND player_name = 'Aaron Lennon' OR player_name = 'Abdelaziz Barrada'
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_X1 WHERE T1.preferred_foot = "left" AND T2.home_player_X1 = T1.player_api_id
SELECT count(*) FROM Player WHERE birthday < "1986-01-01"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id JOIN Country AS T3 ON T2.country_id = T3.id WHERE T3.name = "Belgium" AND T2.name = "Jupiler League" AND strftime('%Y', T1.date) = 2009 AND strftime('%m', T1.date) = 4
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = "2008/2009" GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 1
SELECT (SELECT overall_rating FROM Player_Attributes WHERE player_api_id = "Ariel Borysiuk") - (SELECT overall_rating FROM Player_Attributes WHERE player_api_id = "Paulin Puel")
SELECT avg(T2.overall_rating) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Pietro Marino"
SELECT max(buildUpPlayPassing) , buildUpPlayPassingClass FROM Team_Attributes WHERE team_short_name = "Ajax"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.overall_rating = 77 AND T2.date = "2016/6/23" ORDER BY T1.birthday DESC LIMIT 1
SELECT T2.overall_rating FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Aaron Mooy" AND T2.date = "2016/02/04"
SELECT attacking_work_rate FROM Player_Attributes WHERE player_api_id = 24755 AND date = "2015/05/01"
SELECT date FROM Player_Attributes WHERE player_api_id = "Kevin Constant" AND crossing = (SELECT max(crossing) FROM Player_Attributes WHERE player_api_id = "Kevin Constant")
SELECT buildUpPlayPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_short_name = "FC Lorient" AND T1.date = "2010/2/22"
SELECT defenceAggressionClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_short_name = "Hannover 96" AND T1.date = "2015/09/10"
SELECT avg(T2.overall_rating) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Marko Arnautovic" AND T2.date BETWEEN "2007/02/22" AND "2016/04/21"
SELECT T1.overall_rating , T2.overall_rating , T1.player_name , T2.player_name FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.date = "2013-07-12" AND T1.player_name = "Landon Donovan" AND T2.player_name = "Jordan Bowery"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 3
SELECT player_name FROM Player ORDER BY weight DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_X1 JOIN Match AS T3 ON T1.player_api_id = T3.home_player_X2 WHERE T2.stage = 1 AND T3.stage = 1
SELECT T2.team_short_name FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.buildUpPlayPassingClass = "Safe"
SELECT count(*) FROM Player WHERE birthday > "1990-01-01" AND player_name LIKE "Aaron%"
SELECT jumping - jumping FROM Player_Attributes WHERE player_api_id = 6 INTERSECT SELECT jumping - jumping FROM Player_Attributes WHERE player_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = 'right' INTERSECT SELECT player_api_id FROM Player_Attributes WHERE potential = (SELECT min(potential) FROM Player_Attributes WHERE preferred_foot = 'right')
SELECT count(*) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'João Félix' AND T1.preferred_foot = 'left' AND T1.crossing = T2.potential
SELECT T1.home_team_goal , T1.away_team_goal FROM Match AS T1 JOIN Team AS T2 ON T1.home_team_api_id = T2.team_api_id JOIN League AS T3 ON T3.id = T1.league_id WHERE T1.date = "2008-09-24" AND T3.name = "Belgian Jupiler League"
SELECT buildUpPlaySpeedClass FROM Team_Attributes WHERE team_short_name = "KSV Cercle Brugge"
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = "2015-2016" GROUP BY T1.id ORDER BY count(*) DESC LIMIT 4
SELECT T1.team_long_name FROM Team AS T1 JOIN Match AS T2 ON T1.team_api_id = T2.away_team_api_id GROUP BY T2.away_team_api_id ORDER BY count(*) DESC LIMIT 1
SELECT player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT avg(T2.weight) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height < 180 AND T2.overall_rating > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 20 AND T2.q1 = 'E'
SELECT T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.round = 19 AND T3.date LIKE "2008-07-07%" AND T2.q2 = "Q2" ORDER BY T2.time LIMIT 1
SELECT T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = "Germany"
SELECT T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T2.name = "Australian Grand Prix"
SELECT lat , lng FROM circuits WHERE name = "Abu Dhabi"
SELECT q1 FROM qualifying AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.forename = "Bruno" AND T2.surname = "Senna" AND T1.raceId = 354
SELECT T1.number FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.q3 = "0:01:54" AND T2.raceId = 903
SELECT count(*) FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T1.raceId = (SELECT raceId FROM races WHERE name = "Bahrain Grand Prix" AND year = 2007) AND T1.position = "Not Finished"
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 592 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.url FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.time = "0:01:27" AND T2.raceId = 161
SELECT lat , lng FROM circuits WHERE name = "Malaysia Grand Prix"
SELECT T1.url FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 45 AND T2.q3 = "0:01:33"
SELECT T2.url FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T1.round = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 872 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.time LIMIT 1
SELECT (T2.fastestLapSpeed - T1.fastestLapSpeed) / T1.fastestLapSpeed * 100 FROM results AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T1.driverId = 853 AND T2.driverId = 854
SELECT T1.driverId , T1.number FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId IN ( SELECT T3.raceId FROM races AS T3 WHERE T3.date = "1983-07-16" )
SELECT T1.name FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T2.url = (SELECT min(url) FROM seasons)
SELECT T1.forename , T1.surname , T2.points FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId ORDER BY T2.points DESC LIMIT 1
SELECT T1.driverId , T2.raceId FROM lapTimes AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId ORDER BY T1.time LIMIT 1
SELECT avg(T1.time) FROM lapTimes AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" AND T3.year = 2009 AND T3.name = "Malaysian Grand Prix"
SELECT count(*) , avg(T1.points) FROM constructorStandings AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN constructors AS T3 ON T1.constructorId = T3.constructorId WHERE T3.name = "Mercedes-AMG Petronas" AND T2.year > 2010
SELECT T1.forename , T1.surname , T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId GROUP BY T2.driverId ORDER BY T2.wins DESC LIMIT 1
SELECT min(T1.dob) , T2.forename , T2.surname FROM drivers AS T1 JOIN constructors AS T2 ON T1.nationality = T2.nationality WHERE T2.nationality = "Japanese"
SELECT T1.name , T2.circuitRef , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T1.year = 2005 AND T1.date LIKE "9/%"
SELECT T1.name FROM races AS T1 JOIN qualifying AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Michael" AND T3.surname = "Schumacher" ORDER BY T1.year DESC LIMIT 1
SELECT T1.year , T1.points FROM races AS T1 JOIN driverStandings AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T1.year LIMIT 1
SELECT count(*) , avg(T1.alt) FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T1.country = 'Germany'
SELECT lat , lng FROM circuits WHERE name = "Silverstone"
SELECT circuitRef FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT T1.nationality FROM drivers AS T1 JOIN seasons AS T2 ON T1.dob BETWEEN T2.year AND T2.year + 1 ORDER BY T2.year LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId IN (SELECT T3.raceId FROM races AS T3 JOIN seasons AS T4 ON T3.year = T4.year WHERE T4.url = '2007 Canadian Grand Prix') AND T2.rank = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Lewis" ORDER BY T2.position LIMIT 1
SELECT max(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2009 AND T2.name = "Spanish Grand Prix"
SELECT rank FROM results WHERE driverId = 1 AND raceId = 16 WHERE position = 1 AND positionOrder = 1
SELECT T1.time FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T1.year = 2008 AND T1.name = "AustChinesian Grand Prix" AND T2.rank = 2
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.year = 2008 AND T3.name = "Chinese Grand Prix"
SELECT (T1.time - T2.time) / T2.time * 100 FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T1.raceId IN (SELECT raceId FROM races WHERE year = 2008 AND round = 1) ORDER BY T1.time DESC LIMIT 1 UNION SELECT (T1.time - T2.time) / T2.time * 100 FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T1.raceId IN (SELECT raceId FROM races WHERE year = 2008 AND round = 1) ORDER BY T1.time ASC LIMIT 1
SELECT count(*) FROM circuits WHERE location = "Adelaide" AND country = "Australia"
SELECT max(T1.points) FROM constructorStandings AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 291 AND T2.points = 0
SELECT count(*) FROM constructors WHERE nationality = 'Japan' AND constructorId NOT IN (SELECT constructorId FROM constructorResults WHERE points = 0 AND raceId IN (SELECT raceId FROM races WHERE year = 2000 AND round = 2) )
SELECT avg(T1.laps) FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.nationality = "Japanese" AND T1.year BETWEEN 2007 AND 2009
SELECT avg(T1.time) FROM races AS T1 JOIN constructorStandings AS T2 ON T1.raceId = T2.raceId WHERE T2.constructorId IN (SELECT T1.constructorId FROM constructors AS T3 JOIN constructorResults AS T4 ON T3.constructorId = T4.constructorId WHERE T4.points = 1000 AND T3.nationality = 'Great Britain') AND T1.year < 1975
SELECT T1.fastestLap FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId JOIN constructors AS T3 ON T1.constructorId = T3.constructorId WHERE T3.name = 'Red Bull Racing' AND T2.dob LIKE "2009%" AND T1.fastestLap = 1
SELECT avg(fastestLapSpeed) FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T1.year = 2009 AND T1.name = "Spanish Grand Prix"
SELECT count(*) , avg(T1.number) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.dob < "1985-01-01" AND T2.lap > 50 INTERSECT SELECT count(*) , avg(T1.number) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.dob < "1985-01-01" AND T2.lap > 50
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = "French" AND T2.time < "02:00.00"
SELECT code FROM drivers WHERE nationality = "American"
SELECT code FROM drivers WHERE dob BETWEEN (SELECT min(dob) FROM drivers) AND (SELECT min(dob) FROM drivers) + 3 UNION SELECT code FROM drivers WHERE dob BETWEEN (SELECT min(dob) FROM drivers) AND (SELECT min(dob) FROM drivers) + 6 UNION SELECT code FROM drivers WHERE dob BETWEEN (SELECT min(dob) FROM drivers) AND (SELECT min(dob) FROM drivers) + 9 GROUP BY code HAVING count(*) <= 3
SELECT driverRef FROM drivers WHERE nationality = "German" ORDER BY dob DESC LIMIT 1
SELECT T1.driverId , T1.code FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.dob = "1971" AND T2.time = (SELECT fastestLapTime FROM results AS T3 JOIN races AS T4 ON T3.raceId = T4.raceId WHERE T4.date = "2005-03-13")
SELECT count(*) FROM results WHERE raceId BETWEEN 50 AND 100 AND statusId = 2
SELECT count(*) , location , lat , lng FROM circuits WHERE country = "Austria" GROUP BY location
SELECT T1.year , T2.name , T2.date , T2.time FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year WHERE T2.qualifyId = (SELECT max(qualifyId) FROM qualifying WHERE driverId = (SELECT driverId FROM drivers ORDER BY dob ASC LIMIT 1))
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN pitStops AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = 'German' AND T1.dob BETWEEN '1980-01-01' AND '1985-12-31' ORDER BY T2.duration LIMIT 3
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId IN (SELECT raceId FROM races WHERE name = 'Canadian Grand Prix' AND year = 2008) ORDER BY T2.position ASC LIMIT 1
SELECT T1.constructorRef , T1.url FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T3.raceId = T2.raceId WHERE T3.year = 2009 AND T3.name = 'Singapore' AND T2.points = 198 ORDER BY T2.points DESC LIMIT 1
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.superhero_name = "3-D Man"
SELECT T1.points , T1.constructorRef , T1.constructorId , T2.name , T2.nationality FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T3.name = 'Monaco Grand Prix' AND T3.year BETWEEN 1980 AND 2010 ORDER BY T1.points DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = (SELECT T3.raceId FROM races AS T3 JOIN seasons AS T4 ON T3.year = T4.year WHERE T4.url = "2008" AND T3.name = "Singapore") AND T2.q3 = "1" AND T2.number = 1
SELECT T1.forename , T1.surname , T1.nationality , T2.name FROM drivers AS T1 JOIN races AS T2 ON T1.driverId = T2.driverId ORDER BY T1.dob DESC LIMIT 1
SELECT T1.number FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = "Canadian Grand Prix" GROUP BY T1.number ORDER BY count(*) DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.time LIMIT 20
SELECT T1.time FROM lapTimes AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN circuits AS T3 ON T2.circuitId = T3.circuitId WHERE T3.country = "Italy"
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T3.power_name = "Super Strength" AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.eye_colour_id = (SELECT id FROM colour WHERE colour = 'Blue') AND T3.power_name = 'Agility'
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "blonde"
SELECT T2.superhero_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.height_cm DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id GROUP BY T2.colour ORDER BY count(*) DESC
SELECT T2.superhero_name FROM superhero AS T1 JOIN hero_power AS T3 ON T1.id = T3.hero_id JOIN superpower AS T4 ON T4.id = T3.power_id WHERE T4.power_name = "Super Strength" AND T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = "Marvel Comics")
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.height_cm LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "gold" AND T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = "Marvel Comics")
SELECT superhero_name FROM superhero ORDER BY height_cm ASC LIMIT 1
SELECT race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = "Copycat"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_value < 50
SELECT T2.superhero_name FROM superpower AS T1 JOIN hero_power AS T3 ON T1.id = T3.power_id JOIN superhero AS T2 ON T2.id = T3.hero_id WHERE T1.power_name = "death touch"
SELECT count(*) FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T1.gender_id = 2 AND T2.attribute_value = 100
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = "Marvel Comics" AND T1.alignment_id = 2
SELECT T1.publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'DC Comics' INTERSECT SELECT T1.publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'Marvel Comics'
SELECT publisher_id FROM superhero WHERE superhero_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(weight_kg) FROM superhero WHERE gender_id = 2
SELECT T1.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T1.gender_id = 2 GROUP BY T1.id HAVING count(*) >= 5
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 EXCEPT SELECT superhero_name FROM superhero WHERE eye_colour_id = "null"
SELECT T1.hair_colour FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T1.height_cm = 185
SELECT T2.publisher_name , T2.publisher_id , count(*) , T1.height_cm FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T1.height_cm BETWEEN 150 AND 180 GROUP BY T2.publisher_id
SELECT superhero_name FROM superhero WHERE gender_id = 2 AND weight_kg > (SELECT avg(weight_kg) FROM superhero WHERE gender_id = 2)
SELECT T2.power_name FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T1.hero_id = 1
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = "stealth"
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = "strength" ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T2.superhero_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "Dark Horse Comics" ORDER BY T2.height_cm DESC LIMIT 1
SELECT T1.eye_colour_id , T1.hair_colour_id , T1.skin_colour_id FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T3.publisher_name = "Dark Horse Comics" AND T2.gender = "Female"
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.eye_colour_id = T2.hair_colour_id AND T2.eye_colour_id = T2.skin_colour_id
SELECT T2.percentage FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id WHERE T1.gender = 'Female' INTERSECT SELECT T2.percentage FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id WHERE T1.gender = 'Blue'
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = "Amazo"
SELECT height_cm FROM superhero WHERE eye_colour_id IN (SELECT id FROM colour WHERE colour = "amber")
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "black" AND T3.colour = "black"
SELECT superhero_name FROM superhero WHERE alignment_id = (SELECT id FROM alignment WHERE alignment = 'Neutral')
SELECT count(*) FROM hero_attribute AS T1 JOIN attribute AS T2 ON T1.attribute_id = T2.id WHERE T2.attribute_name = "strength" ORDER BY T1.attribute_value DESC LIMIT 1
SELECT count(*) , publisher_id FROM superhero WHERE gender_id = 2 GROUP BY publisher_id HAVING publisher_id = 1
SELECT weight_kg - weight_kg FROM superhero WHERE full_name = "Emil Blonsky" INTERSECT SELECT weight_kg - weight_kg FROM superhero WHERE full_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T3 ON T1.id = T3.hero_id JOIN superpower AS T2 ON T2.id = T3.power_id WHERE T1.superhero_name = "Abomination"
SELECT superhero_name FROM superhero ORDER BY height_cm ASC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T2.hero_id = 3
SELECT superhero_name FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = 'blue') AND hair_colour_id = (SELECT id FROM colour WHERE colour = 'brown')
SELECT publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Hawkman" INTERSECT SELECT publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Karate Kid" INTERSECT SELECT publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Speedy"
SELECT count(*) , count(DISTINCT superhero_name) FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = 'blue')
SELECT count(*) , gender FROM superhero GROUP BY gender
SELECT eye_colour_id FROM superhero WHERE full_name = "Karen Beecher-Duncan"
SELECT count(*) FROM superhero WHERE eye_colour_id = "null"
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.skin_colour_id = T2.id WHERE T2.colour = "green" AND T1.alignment_id = "id"
SELECT superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE power_name = "wind control" ORDER BY superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T4.id = T3.power_id WHERE T4.power_name = 'Phoenix Force'
SELECT count(*) FROM publisher WHERE publisher_name = 'DC Comics' UNION SELECT count(*) FROM publisher WHERE publisher_name = 'Marvel Comics'
SELECT DisplayName FROM users WHERE Reputation > (SELECT max(Reputation) FROM users WHERE DisplayName = 'Harlan' OR DisplayName = 'Jarrod Dixon')
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011/%"
SELECT COUNT(*) FROM users WHERE LastAccessDate > "2014-09-01"
SELECT OwnerDisplayName FROM posts WHERE Title = "Eliciting priors from experts"
SELECT count(*) FROM posts WHERE OwnerDisplayName = 'csgillespie'
SELECT T1.UserDisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.LastEditorUserId WHERE T2.Title = "Examples for teaching: Correlation does not mean causation"
SELECT count(*) FROM posts WHERE OwnerUserId = (SELECT Id FROM users WHERE Age > 30) AND Score > 19
SELECT T2.Body FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T1.TagName = "bayesian"
SELECT avg(Score) FROM posts WHERE OwnerUserId = 1000
SELECT (COUNT(*) / (SELECT COUNT(*) FROM posts WHERE score > 5)) * 100 FROM posts WHERE OwnerUserId = (SELECT LastEditorUserId FROM posts WHERE score > 5 GROUP BY LastEditorUserId ORDER BY COUNT(*) DESC LIMIT 1)
SELECT T1.FavoriteCount FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserId = 3025 AND T2.CreationDate = "2014/4/23 20:29:39"
SELECT T1.Comment FROM postHistory AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = "No.23853" AND T1.CreationDate = "2013/7/12 9:08:18"
SELECT count(*) FROM posts WHERE OwnerDisplayName = "Tiago Pasqualini"
SELECT T2.UserDisplayName FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Id = 6347
SELECT T1.Views FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId JOIN votes AS T3 ON T2.Id = T3.PostId WHERE T1.Id = 24 GROUP BY T1.Id ORDER BY count(*) DESC LIMIT 1
SELECT ViewCount FROM posts WHERE Title = "Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer"
SELECT Text FROM comments WHERE Score = 17
SELECT UserDisplayName FROM comments WHERE Text LIKE '%thank you user93%'
SELECT T1.DisplayName , T1.Reputation FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Understanding what Dassault iSight is doing?'
SELECT OwnerDisplayName FROM posts WHERE Title = "Open source tools for visualizing multi-dimensional data"
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.BountyAmount = 50 AND T2.PostId IN (SELECT T4.PostId FROM posts AS T3 JOIN postLinks AS T4 ON T3.Id = T4.RelatedPostId WHERE T3.Title LIKE '%variance%')
SELECT T1.Title , T1.Comment FROM postHistory AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id JOIN tags AS T3 ON T2.Id = T3.ExcerptPostId WHERE T3.TagName = 'humor'
SELECT count(*) FROM users WHERE Id IN (SELECT UserId FROM badges GROUP BY UserId HAVING count(*) > 5)
SELECT T1.Id FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.PostId HAVING COUNT(*) = 1 INTERSECT SELECT T1.Id FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId WHERE T1.Views >= 1000
SELECT (badges.Count - badges.Count) / badges.Count * 100 FROM badges WHERE Date BETWEEN "2010-01-01" AND "2011-12-31"
SELECT AVG(T1.UpVotes) , AVG(T2.Age) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T2.OwnerUserId HAVING COUNT(*) > 10
SELECT (COUNT(*) FROM votes WHERE CreationDate LIKE "2010%") + (COUNT(*) FROM votes WHERE CreationDate LIKE "2011%") FROM votes
SELECT T1.Id FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'slashnick' ORDER BY T1.AnswerCount DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Harvey Motulsky' INTERSECT SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Noah Snyder' ORDER BY T1.Score DESC LIMIT 1
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.Id = T2.Tags WHERE T2.OwnerDisplayName = "Mark Meckes" AND T2.CommentCount = 0
SELECT (COUNT(*) * 100) / (SELECT COUNT(*) FROM posts WHERE OwnerDisplayName = 'Community') FROM posts WHERE Tags LIKE '%R%'
SELECT (T2.ViewCount - T1.ViewCount) FROM posts AS T1 JOIN posts AS T2 ON T1.Id = T2.ParentId WHERE T1.OwnerDisplayName = 'Mornington' AND T2.OwnerDisplayName = 'Amos'
SELECT avg(T1.Count) FROM postLinks AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.AnswerCount <= 2 AND T1.CreationDate LIKE "2010-%"
SELECT CreationDate FROM votes WHERE PostId IN (SELECT T1.Id FROM posts AS T1 JOIN votes AS T2 ON T1.Id = T2.PostId WHERE T2.VoteTypeId = 1 AND T2.UserId = 1000) WHERE UserId = 1000 ORDER BY CreationDate ASC LIMIT 1
SELECT T1.DisplayName FROM users AS T1 JOIN badges AS T2 ON T1.Id = T2.UserId WHERE T2.Name = 'Autobiographer' AND T2.Date = (SELECT min(Date) FROM badges WHERE Name = 'Autobiographer')
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.Location = "United Kingdom" AND T2.FavoriteCount >= 4
SELECT T1.Id , T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Harvey Motulsky" ORDER BY T1.ViewCount DESC LIMIT 1
SELECT T1.Id , T1.OwnerDisplayName FROM posts AS T1 JOIN votes AS T2 ON T1.Id = T2.PostId WHERE T1.CreaionDate LIKE "2010%" ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) , (SELECT count(*) FROM users WHERE Reputation > 1000 AND CreationDate LIKE "2011%") FROM posts WHERE OwnerUserId IN (SELECT LastEditorUserId FROM posts WHERE LastEditDate LIKE "2011%")
SELECT T1.ViewCount , T1.OwnerDisplayName FROM posts AS T1 JOIN postLinks AS T2 ON T1.Id = T2.PostId WHERE T2.RelatedPostId = 100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
SELECT count(*) FROM comments WHERE PostId = (SELECT Id FROM posts ORDER BY Score DESC LIMIT 1)
SELECT T1.Text , T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT % FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Most Influential User" AND T1.Score > 50
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = 'sample'
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine , you win :)"
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) FROM comments WHERE PostId IN (SELECT T1.Id FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId GROUP BY T1.Id HAVING count(*) = 1) WHERE Score = 0
SELECT T1.AccountId , T2.Reputation FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN comments AS T3 ON T3.UserId = T2.UserId WHERE T3.Score BETWEEN 5 AND 10 INTERSECT SELECT AccountId FROM votes WHERE UpVotes = 0
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.hasFoil = 1 AND T2.text = 'This card is incredibly powerful'
SELECT name FROM cards WHERE borderless = 1 EXCEPT SELECT name FROM cards WHERE hasFoil = 1 AND colorIndicator = 'Powerful'
SELECT T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "Gladiator" AND T2.rarity = "Mythic Rare"
SELECT status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE type = "artifact" AND T2.isAlternative = 0
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Commander" AND T1.power = "Unknown"
SELECT T1.name , T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.artist = "Stephen Daniel"
SELECT T1.name , T1.artist , T1.isPromo FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.name ORDER BY count(*) DESC LIMIT 1
SELECT count(*) , language FROM foreign_data WHERE language = "Chinese Simplified" GROUP BY language
SELECT count(*) FROM cards WHERE power = 'infinite'
SELECT borderColor FROM cards WHERE name = "Ancestor's Chosen"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) , avg(borderColor) FROM cards WHERE borderColor = "Borderless"
SELECT T2.language , T1.id , T1.name FROM rulings AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.language = "French" AND T1.type = "Story Spotlight"
SELECT count(*) FROM cards WHERE originalType = "Summon - Angel" AND subtype != "Angel"
SELECT id FROM cards WHERE duelDeck = "a"
SELECT count(*) FROM cards WHERE borderColor = "White" AND availability = "banned"
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.colorIdentity = 'Black' AND T2.language = 'Foreign'
SELECT manaCost FROM cards WHERE layout = 'normal' AND frameVersion = '2003' AND borderColor = 'black' AND availability IN ('paper', 'mtgo')
SELECT percentage FROM cards WHERE isStorySpotlight = 1 AND isTextless = 0 ORDER BY id
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = "Portuguese" AND T1.block = "Commander"
SELECT types FROM cards WHERE colorIndicator = "German"
SELECT count(*) FROM cards WHERE power = 'unknown' AND flavorText LIKE '%triggered ability%'
SELECT count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = "This is a triggered mana ability." AND T1.type = "Pre-modern" EXCEPT SELECT count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = "This is a triggered mana ability." AND T1.type = "Modern"
SELECT T1.flavorText FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.language = "French" AND T2.type = "Creature" AND T2.layout = "normal" AND T2.borderColor = "Black" AND T2.artist = "Matthew D. Wilson"
SELECT T2.language FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Ravnica" AND T1.totalSetSize = 180
SELECT count(*) , format , uuid FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "Commander" AND T1.status = "Legal" EXCEPT SELECT count(*) , format , uuid FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "Commander" AND T1.status = "Legal" AND T2.hasContentWarning = 1 GROUP BY T2.uuid
SELECT count(*) , language FROM cards WHERE power = 'French' AND type = 'Creature' GROUP BY language
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT count(*) , type FROM cards WHERE type != "text" AND layout != "normal" GROUP BY type
SELECT T1.language FROM foreign_data AS T1 JOIN sets AS T2 ON T1.multiverseid = T2.mcmIdExtras WHERE T2.code = "ARC"
SELECT language FROM foreign_data WHERE name = "A Pedra Fellwar"
SELECT cardKingdomFoilId FROM cards WHERE name = "Serra Angel" UNION SELECT cardKingdomFoilId FROM cards WHERE name = "Shrine Keeper" ORDER BY convertedManaCost DESC LIMIT 1
SELECT T2.translation FROM cards AS T1 JOIN set_translations AS T2 ON T1.uuid = T2.uuid WHERE T1.name = "Ancestor's Chosen" AND T2.language = "Italian"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Ancestor's Chosen" AND T2.language = "Korean"
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.mcmId = T2.mcmIdExtras WHERE T2.name = "Hauptset Zehnte Edition" AND T1.artist = "Adam Rex"
SELECT translation FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE name = "Eighth Edition" AND language = "Simplified"
SELECT T2.name FROM cards AS T1 JOIN sets AS T2 ON T1.mcmId = T2.mcmId WHERE T1.name = "Angel of Mercy" AND T2.mtgoCode = "ENG"
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Ice Age" AND T2.language = "Italian"
SELECT T1.name FROM sets AS T1 JOIN cards AS T2 ON T1.mcmId = T2.cardKingdomId WHERE T2.name = 'Adarkar Valkyrie' AND T1.isForeignOnly = 1
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = "Italian" AND T1.baseSetSize < 100
SELECT T1.artist FROM cards AS T1 JOIN sets AS T2 ON T1.mcmId = T2.mcmId WHERE T2.name = "Coldsnap" AND T1.artist = "Jeremy Jarvis" OR T1.artist = "Aaron Miller" OR T1.artist = "Chippy"
SELECT count(*) FROM cards WHERE convertedManaCost > 5 AND type = 'Creature' AND power = 'Unknown' AND setCode = 'CSO'
SELECT T2.translation FROM foreign_data AS T1 JOIN set_translations AS T2 ON T1.uuid = T2.uuid WHERE T1.name = "Ancestor's Chosen" AND T2.language = "Italian"
SELECT T3.text FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode JOIN rulings AS T3 ON T3.uuid = T2.uuid WHERE T1.name = "Coldsnap" AND T2.language = "Italian"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Coldsnap" ORDER BY T2.translation LIMIT 1
SELECT sum(T2.totalSetSize) , T1.name FROM sets AS T1 JOIN cards AS T2 ON T1.mcmId = T2.mcmId WHERE T1.name = "Coldsnap" AND T2.convertedManaCost = 7 GROUP BY T1.name
SELECT sum(T2.baseSetSize) , T1.name FROM sets AS T1 JOIN sets AS T2 ON T1.id = T2.id WHERE T1.name = 'Coldsnap' AND T2.type = 'Limited' GROUP BY T1.name
SELECT format , uuid FROM legalities GROUP BY format ORDER BY count(*) DESC LIMIT 1
SELECT name , format FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.edhrecRank = 1
SELECT T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = 'Hour of Devastation'
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'Korean' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'Japanese'
SELECT T1.frameVersion FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = "Allen Williams" UNION SELECT T1.name FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = "Banned"
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY COUNT(*) DESC LIMIT 1
SELECT avg(count(T1.molecule_id)) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single'
SELECT avg(T1.molecule_id) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "single" INTERSECT SELECT molecule_id FROM molecule WHERE label = "carcinogenic"
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "triple" INTERSECT SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN atom AS T3 ON T2.molecule_id = T3.molecule_id JOIN atom AS T4 ON T3.atom_id = T4.atom_id WHERE T4.element = "arsenic"
SELECT avg(T2.bond_type) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label LIKE '%C%' AND T2.bond_type = 'double'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR004_8_9'
SELECT T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.bond_id WHERE T2.bond_type = "double"
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' GROUP BY T1.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic') GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT bond_type FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id JOIN molecule AS T4 ON T4.molecule_id = T1.molecule_id WHERE T3.element = 'TR004' AND T3.atom_id = 'TR004_8' INTERSECT SELECT bond_type FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id2 = T3.atom_id WHERE T3.element = 'TR004' AND T3.atom_id = 'TR004_20'
SELECT count(*) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN atom AS T3 ON T1.molecule_id = T3.molecule_id WHERE T3.element = 'I' AND T3.element = 'S' AND T2.bond_type = 'single'
SELECT count(*) , molecule_id FROM molecule WHERE label = 'carcinogenic' EXCEPT SELECT molecule_id FROM atom WHERE element = 'fluorine' GROUP BY molecule_id
SELECT count(*) , T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "triple" INTERSECT SELECT count(*) , T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "triple" AND T1.label = "carcinogenic"
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR000' ORDER BY T1.element
SELECT count(*) FROM bond WHERE molecule_id = "TR008" AND bond_type = "double"
SELECT count(*) , molecule_id FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN atom AS T3 ON T1.molecule_id = T3.molecule_id JOIN atom AS T4 ON T3.atom_id = T4.atom_id JOIN molecule AS T5 ON T4.molecule_id = T5.molecule_id WHERE T5.label = 'carcinogenic' GROUP BY T1.molecule_id
SELECT count(*) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR206" AND T1.element = "H"
SELECT T2.element , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = "TR060"
SELECT T2.bond_type , T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'TR010' GROUP BY T2.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' EXCEPT SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' EXCEPT SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' ORDER BY T1.label
SELECT count(*) FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR009' AND T1.bond_id IN (SELECT bond_id FROM connected AS T3 JOIN atom AS T4 ON T3.atom_id = T4.atom_id WHERE T4.atom_id = 12)
SELECT bond_type FROM bond WHERE bond_id = "TR001_6_9"
SELECT count(*) FROM connected WHERE atom_id = 19 OR atom_id2 = 19
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element IN ("C", "H", "N") AND T1.atom_id BETWEEN 21 AND 25
SELECT T1.bond_type FROM bond AS T1 JOIN atom AS T2 ON T1.bond_id = T2.atom_id JOIN molecule AS T3 ON T3.molecule_id = T1.molecule_id WHERE T2.element = 'P' INTERSECT SELECT T1.bond_type FROM bond AS T1 JOIN atom AS T2 ON T1.bond_id = T2.atom_id JOIN molecule AS T3 ON T3.molecule_id = T1.molecule_id WHERE T2.element = 'N'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "double" GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T2.bond_id) FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.bond_id WHERE T1.element = 'iodine'
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id IN (SELECT T3.bond_id FROM bond AS T3 JOIN molecule AS T4 ON T3.molecule_id = T4.molecule_id WHERE T4.label = 'TR041' AND T3.bond_type = 'triple')
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.bond_id WHERE T2.bond_type = "triple"
SELECT count(*) , bond_type FROM bond WHERE bond_type = 'single' INTERSECT SELECT count(*) , bond_type FROM bond WHERE bond_type = 'double' INTERSECT SELECT count(*) , bond_type FROM bond WHERE bond_type = 'triple'
SELECT count(*) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN atom AS T3 ON T1.molecule_id = T3.molecule_id WHERE T2.bond_type = "triple" AND T3.element = "P" OR T3.element = "Br"
SELECT T2.bond_type , T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.bond_id WHERE T2.bond_type = 'single' AND T1.element = 'chlorine'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR001_10_11'
SELECT T2.element , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'Carcinogen' AND T2.element = 'chlorine'
SELECT T3.element FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN atom AS T3 ON T1.molecule_id = T3.molecule_id WHERE T2.bond_type = "carcinogenic" ORDER BY T1.label LIMIT 4
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' AND T1.label = 'TR006'
SELECT label FROM molecule EXCEPT SELECT label FROM atom GROUP BY label HAVING count(*) > 5
SELECT count(*) FROM satscores WHERE AvgScrMath > 400 AND Virtual = 'Y'
SELECT CDSCode FROM frpm GROUP BY CDSCode HAVING AVG(Enrollment (K-12)) > 500
SELECT max(T1.PercentEligibleFRPM) FROM frpm AS T1 JOIN satscores AS T2 ON T1.cds = T2.cds WHERE T2.AvgScrWrite > 0.3 AND T1.Enrollment (Ages 5-17) > 0
SELECT T1.CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite DESC
SELECT T1.School , T1.Street FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17) > 30
SELECT T1.SchoolName FROM frpm AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Percent (%) Eligible Free (K-12) > 0.1 INTERSECT SELECT T1.SchoolName FROM frpm AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.NumGE1500 >= 1500
SELECT FundingType FROM schools WHERE County = "Riverside" AND AvgScrMath > 400
SELECT T1.School , T1.MailStreet , T1.MailCity , T1.MailState FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.County = "Monterey" AND T2.FRPM Count (Ages 5-17) > 800
SELECT T1.sname , T1.AvgScrWrite , T1.cds , T2.CharterNum FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.OpenDate > '1991-01-01' OR T2.ClosedDate < '2000-01-01'
SELECT T1.School , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Local' GROUP BY T1.CDSCode HAVING AVG(T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17)) > (SELECT AVG(T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17)) FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Local')
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 10
SELECT Percent (%) Eligible FRPM (K-12) FROM frpm WHERE Low Grade = '1' INTERSECT SELECT Percent (%) Eligible FRPM (K-12) FROM frpm WHERE Low Grade = '2' INTERSECT SELECT Percent (%) Eligible FRPM (K-12) FROM frpm WHERE Low Grade = '3' INTERSECT SELECT Percent (%) Eligible FRPM (K-12) FROM frpm WHERE Low Grade = '4' INTERSECT SELECT Percent (%) Eligible FRPM (K-12) FROM frpm WHERE Low Grade = '5' ORDER BY FRPM Count (K-12) DESC LIMIT 5
SELECT Street , City , Zip , State FROM schools ORDER BY DOC LIMIT 1
SELECT T1.AdmFName1 , T1.AdmLName1 FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.NumGE1500 >= 1 GROUP BY T1.CDSCode ORDER BY count(*) DESC LIMIT 1
SELECT avg(NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.County = "Fresno" AND T2.OpenDate BETWEEN "1980-01-01" AND "1980-12-31"
SELECT T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.District = "Fresno" AND T1.School = "Unified" ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Virtual = "Yes" ORDER BY T2.AvgScrRead DESC LIMIT 5
SELECT T1.sname , T1.AvgScrWrite FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.EdOpsName = "Ricci Ulrich"
SELECT T1.State FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds GROUP BY T1.State ORDER BY sum(T2.enroll12) DESC LIMIT 1
SELECT AVG(T1.Charter) FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.County = "Alameda" AND T1.District = "Elementary School District" AND T1.OpenDate LIKE "1980/%"
SELECT (SELECT count(*) FROM schools WHERE County = 'Orange' AND DOC = 'Unified') / (SELECT count(*) FROM schools WHERE County = 'Orange' AND DOC = 'Elementary')
SELECT T1.Street FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY AvgScrMath DESC LIMIT 7
SELECT count(*) FROM frpm WHERE County Name = "Los Angeles" AND Percent (%) Eligible Free (K-12) < 0.18
SELECT sum(T1.Enrollment (Ages 5-17)) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.School = "State Special School" AND T2.County = "Fremont" AND T1.Academic Year = "2014-2015"
SELECT Percent (%) Eligible FRPM (Ages 5-17) FROM frpm WHERE County Name = "Los Angeles" AND Low Grade = "Kindergarten" AND High Grade = "9"
SELECT count(*) FROM schools WHERE County = 'San Diego' INTERSECT SELECT count(*) FROM schools WHERE County = 'Santa Barbara'
SELECT High Grade , Low Grade FROM frpm ORDER BY Longitude DESC LIMIT 1
SELECT count(*) , T1.City FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.Magnet = 1 AND T2.Educational Option Type = 'Multiple' AND T2.Low Grade = 'Kindergarten' AND T2.High Grade = '8th' GROUP BY T1.City
SELECT T1.DistrictCode FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT AdmEmail1 FROM schools WHERE County = "San Bernardino" AND City = "San Bernardino" AND OpenDate BETWEEN "2009-01-01" AND "2010-12-31" AND DOCType = "Public Intermediate/Middle School" OR DOCType = "Unified School"
SELECT count(*) FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.district_id = "East Bohemia" AND T2.operation = "issuance"
SELECT count(*) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' AND T1.A11 BETWEEN 6000 AND 10000
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'M' AND T2.A2 = 'North Bohemia' AND T1.birth_date IN (SELECT birth_date FROM client AS T3 JOIN account AS T4 ON T3.client_id = T4.account_id WHERE T4.frequency = 'North Bohemia' AND T4.date BETWEEN "2010-01-01" AND "2015-12-31" GROUP BY T3.client_id ORDER BY avg(T4.amount) DESC LIMIT 3)
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'Female' ORDER BY T2.birth_date DESC LIMIT 1 INTERSECT SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'Female' ORDER BY T2.birth_date ASC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.birth_date = (SELECT min(birth_date) FROM client) INTERSECT SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id GROUP BY T1.account_id ORDER BY avg(T1.amount) DESC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.date LIKE "1997/%" ORDER BY T2.amount ASC LIMIT 1
SELECT account_id FROM loan WHERE duration > 12 AND account_id IN (SELECT account_id FROM account WHERE date LIKE "1993/%") ORDER BY amount DESC LIMIT 1
SELECT count(*) FROM client AS T1 JOIN account AS T2 ON T1.client_id = T2.district_id WHERE T1.gender = 'F' AND T1.birth_date < '1950' AND T2.frequency = 'Sokolov'
SELECT T1.district_id FROM client AS T1 JOIN account AS T2 ON T1.client_id = T2.account_id WHERE T1.gender = 'Female' AND T1.birth_date = '1976-01-29'
SELECT T2.A15 , COUNT(*) , T1.district_id FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A8 = "South Bohemia" GROUP BY T1.district_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.amount FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.date = "1993-07-05" AND T2.date BETWEEN "1993-03-22" AND "1998-12-27"
SELECT (SELECT count(*) FROM loan WHERE status = 'Paid') * 100 / (SELECT count(*) FROM loan)
SELECT count(*) , sum(amount) FROM loan WHERE amount < 100000 AND status = 'Running'
SELECT T1.district_id , T1.A2 , T1.A3 , T1.A4 , T1.A5 , T1.A6 , T1.A7 , T1.A8 , T1.A9 , T1.A10 , T1.A11 , T1.A12 , T1.A13 , T1.A14 , T1.A15 , T1.A16 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'M' AND T2.birth_date BETWEEN "1995-01-01" AND "1996-01-01" AND T2.district_id IN (SELECT T4.district_id FROM account AS T3 JOIN loan AS T4 ON T3.account_id = T4.account_id WHERE T4.status = 'Running')
SELECT count(*) , district_id FROM account WHERE frequency = 'female' GROUP BY district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.frequency = 'monthly' AND T1.amount >= 250000 AND T1.status = 'approved' AND T1.date BETWEEN '1995-01-01' AND '1997-12-31'
SELECT T1.A2 , T1.A3 , T1.A4 , T1.A5 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T2.frequency = 'withdrawal' AND T2.date LIKE "1996-01-%" GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 10
SELECT count(*) FROM account WHERE account_id IN (SELECT account_id FROM loan WHERE status = 'running' AND account_id IN (SELECT account_id FROM trans WHERE bank = 'Branch 1'))
SELECT count(*) FROM client WHERE gender = 'M' AND district_id IN (SELECT district_id FROM trans WHERE date LIKE "1995/%" GROUP BY district_id ORDER BY count(*) DESC LIMIT 2)
SELECT T1.account_id FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.amount < (SELECT avg(amount) FROM trans WHERE date LIKE "1998%")
SELECT T1.type FROM card AS T1 JOIN account AS T2 ON T1.card_id = T2.account_id EXCEPT SELECT T1.type FROM card AS T1 JOIN account AS T2 ON T1.card_id = T2.account_id WHERE T2.district_id IN ( SELECT district_id FROM client WHERE birth_date BETWEEN "1990-01-01" AND "2000-01-01" GROUP BY district_id HAVING avg(A16) BETWEEN 8000 AND 9000 )
SELECT avg(T1.A15) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.A15 > 4000 AND T2.date >= "1997-01-01"
SELECT T1.operation FROM trans AS T1 JOIN client AS T2 ON T1.account_id = T2.client_id WHERE T2.client_id = 3356 AND T1.type = "Withdrawal"
SELECT T1.gender FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A10 > 10000
SELECT T1.amount FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T3.client_id = T2.district_id WHERE T3.gender = 'Male' AND T1.date BETWEEN '1996-01-01' AND '1997-12-31'
SELECT count(*) , sum(amount) FROM trans WHERE account_id = 3539
SELECT count(*) , gender FROM client WHERE frequency = 'weekly' GROUP BY gender
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'Female' AND T2.birth_date = (SELECT max(birth_date) FROM client WHERE gender = 'Female') ORDER BY T1.frequency ASC LIMIT 1
SELECT avg(amount) FROM loan WHERE status = 'active'
SELECT T1.client_id , T1.gender FROM client AS T1 JOIN card AS T2 ON T1.client_id = T2.disp_id WHERE T2.type = 'high' INTERSECT SELECT T1.loan_id , T1.account_id FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.frequency = 'high'
SELECT T1.account_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.date LIKE "1993%" AND T1.frequency = "statement" AND T1.date > (SELECT min(date) FROM trans AS T3 JOIN account AS T4 ON T3.account_id = T4.account_id WHERE T4.date LIKE "1993%")
SELECT account_id , frequency FROM account WHERE date BETWEEN "1995-01-01" AND "2000-12-31" AND district_id = (SELECT district_id FROM district WHERE A8 = 'east Bohemia')
