SELECT count(*) , Segment FROM customers WHERE Currency = 'EUR' INTERSECT SELECT count(*) , Segment FROM customers WHERE Currency = 'CZK'
SELECT CustomerID FROM yearmonth WHERE Date LIKE "2012/%" AND Consumption = (SELECT min(Consumption) FROM yearmonth WHERE Date LIKE "2012/%" AND Currency = "LAM")
SELECT avg(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Segment = 'SME' AND T2.Date LIKE '2013%'
SELECT sum(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'CZK' AND T2.Date LIKE '2012%'
SELECT T1.Date , sum(T2.Amount) FROM yearmonth AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Consumption = 'CZK' GROUP BY T1.Date ORDER BY sum(T2.Amount) DESC LIMIT 1
SELECT max(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Segment = 'SME' AND T2.Date LIKE '2013%'
SELECT avg(T1.Consumption) , T2.Segment FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' AND T1.Date LIKE '2013%' GROUP BY T2.Segment
SELECT T1.Segment , max(T2.Consumption) , min(T2.Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Date >= '2012-01-01' AND T2.Date <= '2013-12-31' GROUP BY T1.Segment
SELECT sum(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date BETWEEN '2013-08-01' AND '2013-11-01'
SELECT count(*) FROM gasstations WHERE Country = 'Czech Republic' AND Segment = 'discount' MINUS SELECT count(*) FROM gasstations WHERE Country = 'Slovakia' AND Segment = 'discount'
SELECT count(*) FROM customers WHERE Segment = 'SME' AND Currency = 'Czech koruna' SELECT count(*) FROM customers WHERE Segment = 'SME' AND Currency = 'EUR'
SELECT count(*) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'LAM' AND T1.Consumption > 46.73
SELECT count(*) FROM yearmonth WHERE Date = '2012-02' AND Consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012%"
SELECT T3.Description FROM yearmonth AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID JOIN products AS T3 ON T2.ProductID = T3.ProductID WHERE T1.Date = '2013-09'
SELECT DISTINCT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Date LIKE "6/2013"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Consumption > 1000
SELECT T3.Description FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID JOIN products AS T3 ON T2.ProductID = T3.ProductID WHERE T1.Country = "Czech Republic"
SELECT DISTINCT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.ChainID = 11
SELECT count(*) FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.Country = "Czech Republic" AND T2.Date > "2012/1/1"
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/24" AND T2.Time = "16:25:00"
SELECT T1.Segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/23" AND T2.Time = "21:20:00"
SELECT count(*) FROM transactions_1k WHERE Date = "2012/8/26" AND Time >= "8:00" AND Time <= "9:00"
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012/8/24' AND T2.Amount = 548.4
SELECT count(*) FROM customers WHERE Currency = 'EUR' AND CustomerID IN (SELECT CustomerID FROM yearmonth WHERE Date = '2012/8/25')
SELECT T1.CustomerID , T2.Consumption - T3.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012/8/25' AND T2.Consumption = 634.8 INTERSECT SELECT T1.CustomerID , T2.Consumption - T3.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2013/8/25'
SELECT count(*) FROM gasstations WHERE Country = "SVK" AND Segment = "premium"
SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.CustomerID = 38508 UNION SELECT sum(Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.CustomerID = 38508 AND T1.Date = "2012-01"
SELECT avg(T1.Price) , T2.Segment , T2.Currency FROM transactions_1k AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T1.CustomerID ORDER BY sum(T1.Amount) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.CustomerID IN (SELECT T3.CustomerID FROM transactions_1k AS T3 JOIN products AS T4 ON T3.ProductID = T4.ProductID WHERE T4.Description = 'Product No.5' AND T3.Price > 29.00) AND T1.Date = '2012-08'
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Angela" AND T1.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id JOIN major AS T4 ON T4.major_id = T1.link_to_major WHERE T3.event_name = "Women's Soccer" AND T4.major_name = "Student_Club" AND T1.t_shirt_size = "Medium"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T2.link_to_member = 'Student_Club' AND count(*) > 10 AND T1.type = 'meeting'
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 WHERE T1.type != "Fundraiser"
SELECT sum(T1.amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = 'Vice President'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = "Illinois"
SELECT expense_description FROM expense WHERE expense_date = "2019-10-08" AND approved = "Approved"
SELECT avg(T1.cost) FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Elijah" AND T2.last_name = "Allen" AND T1.expense_date LIKE "9/%" OR T1.expense_date LIKE "10/%"
SELECT sum(T1.amount) , T2.event_date FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Student_Club' AND T2.event_date LIKE '2019%' UNION SELECT sum(T1.amount) , T2.event_date FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Student_Club' AND T2.event_date LIKE '2020%'
SELECT notes FROM event WHERE event_date = "2019/9/14"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event JOIN expense AS T3 ON T2.budget_id = T3.link_to_budget WHERE T3.expense_description = "Post Cards, Posters" AND T3.expense_date = "2019/8/20"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Brent" AND T1.last_name = "Thomason"
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Business" AND T1.t_shirt_size = "Medium"
SELECT T2.department FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.position = "President"
SELECT date_received FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Connor" AND T2.last_name = "Hilton"
SELECT count(*) FROM budget WHERE amount > (SELECT min(amount) FROM budget WHERE category = 'Advertisement' AND event_status = 'October Meeting')
SELECT sum(T1.cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.event_id WHERE T1.expense_description = "Pizza"
SELECT count(DISTINCT city) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.phone = "809-555-3360"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.event_name = "Women's Soccer"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "School of Applied Sciences, Technology and Education"
SELECT T1.event_name , T2.spent / T2.amount FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = "Closed" ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(spent) FROM budget WHERE category = "Food"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T1.member_id HAVING count(*) > 7
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member JOIN budget AS T3 ON T2.link_to_budget = T3.budget_id JOIN event AS T4 ON T4.event_id = T3.link_to_event WHERE T4.event_name = "Yearly Kickoff"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event ORDER BY T2.amount ASC LIMIT 1
SELECT T1.event_name , T2.amount , T2.amount / (SELECT sum(amount) FROM budget) FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.event_name = "Yearly Kickoff"
SELECT source FROM income WHERE date_received LIKE "2019-09-%" GROUP BY source ORDER BY sum(amount) DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Physics Teaching' AND T1.position = 'Student_Club'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Advertisement" ORDER BY T2.amount DESC LIMIT 1
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.first_name = "Maya" AND T3.last_name = "Mclean" AND T1.event_name = "Women's Soccer"
SELECT T1.cost FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T3.budget_id JOIN budget AS T3 ON T3.link_to_event = T2.event_id WHERE T2.event_name = 'September Speaker' AND T1.expense_description = 'Posters'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' AND T2.spent > T2.amount ORDER BY T2.spent - T2.amount DESC LIMIT 1
SELECT T1.expense_description , sum(T1.cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T3.link_to_budget JOIN budget AS T3 ON T2.event_id = T3.link_to_event WHERE T2.event_name = 'October Meeting' AND T1.approved = 1 GROUP BY T1.expense_description
SELECT category FROM budget WHERE link_to_event = "April Speaker" ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v" GROUP BY T1.member_id
SELECT expense_description FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.first_name = "Sacha" AND T1.last_name = "Harrison"
SELECT type FROM event WHERE location = "MU 215"
SELECT T2.last_name , T1.department , T1.college FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "Environmental Engineering"
SELECT category FROM budget WHERE event_status = "MU 215" AND spent = 0 UNION SELECT category FROM budget WHERE event_status = "Guest Speaker" AND spent = 0
SELECT avg(T1.amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.t_shirt_size = "medium" AND T1.amount = 50 AND T1.source = "Student_Club"
SELECT event_name FROM event WHERE type = "game" AND status = "closed" AND event_date BETWEEN "3/15/2019" AND "3/20/2020"
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , T3.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member JOIN expense AS T3 ON T1.member_id = T3.link_to_member WHERE T2.expense_description = 'water' INTERSECT SELECT T1.first_name , T1.last_name , T3.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member JOIN expense AS T3 ON T1.member_id = T3.link_to_member WHERE T2.expense_description = 'veggie tray' INTERSECT SELECT T1.first_name , T1.last_name , T3.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member JOIN expense AS T3 ON T1.member_id = T3.link_to_member WHERE T2.expense_description = 'supplies'
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = "9/9/2019"
SELECT count(*) , SEX , Admission FROM Patient WHERE SEX = 'M' GROUP BY Admission
SELECT count(*) FROM Patient WHERE Birthday > "1930" AND SEX = 'F'
SELECT count(*) , sum(Admission = 'Outpatient') FROM Patient WHERE Diagnosis = 'SLE'
SELECT T1.Date FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = 30609
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.LDH > 220
SELECT ID , Birthday FROM Patient WHERE Admission = 'Positive degree of coagulation'
SELECT ID , SEX , Diagnosis FROM Patient WHERE ID IN (SELECT ID FROM Examination WHERE Thrombosis = 3)
SELECT count(*) FROM Patient WHERE SEX = 'F' AND Admission = '1997' AND Description = 'Outpatient'
SELECT count(*) FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.Examination Date LIKE "1997/%" AND T2.SEX = 'F' AND T1.Thrombosis = (SELECT max(Thrombosis) FROM Examination WHERE Examination Date LIKE "1997/%")
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.Date , T2.Birthday FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = "SJS" ORDER BY T2.Birthday DESC LIMIT 1
SELECT SEX , count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.UA > 7.0 OR T2.UA < 3.5 GROUP BY SEX
SELECT count(*) FROM Patient WHERE Birthday > '1973-12-31' AND First Date BETWEEN '1990-01-01' AND '1993-12-31'
SELECT T1.ID , T2.Diagnosis FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T1.HGB DESC LIMIT 1
SELECT aCL IgG , aCL IgM FROM Examination WHERE Examination Date = 1993/11/12 AND ID IN (SELECT ID FROM Patient WHERE Diagnosis = 'SLE' AND First Date = 1994/2/19)
SELECT T1.T-CHO , T2.T-CHO , T1.T-CHO - T2.T-CHO FROM Laboratory AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Date = '1981-11-01' AND T2.Date = '1981-12-01' JOIN Patient AS T3 ON T1.ID = T3.ID WHERE T3.Birthday = '1959-02-18'
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date >= '1987/7/6' AND T2.Date <= '1996/1/31' AND T2.GPT > 30 AND T2.ALB < 4
SELECT count(*) FROM Examination WHERE Thrombosis = 2 AND ANA Pattern = "S" AND aCL IgM > (SELECT avg(aCL IgM) FROM Examination)
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date = '1991-10-01' AND T2.T-BIL <= 1.2 AND T1.Admission = 'Outpatient'
SELECT avg(T2.ALB) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Diagnosis = "SLE" AND T2.PLT > 400 AND T1.SEX = "F"
SELECT count(*) FROM Patient WHERE Diagnosis = 'APS' AND SEX = 'F'
SELECT count(*) FROM Patient WHERE Birthday LIKE "1980%" AND Diagnosis = "RA" AND SEX = "F"
SELECT UA FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = 57266
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.GPT > 40
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 40 ORDER BY T1.Birthday
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.UN <= 40 AND T2.UN >= 30
SELECT T1.ID , T1.SEX , avg(T2.T-BIL) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.T-BIL > 2.0 GROUP BY T1.SEX
SELECT avg(T1.Birthday) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.T-CHO > 200
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.TG > 150 AND T1.Birthday < '1972-01-01'
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday BETWEEN '1936-01-01' AND '1956-12-31' AND T1.SEX = 'M' AND T2.CPK > 190
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU > 100 OR T2.GLU < 60 INTERSECT SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.T-CHO > 220 OR T2.T-CHO < 130
SELECT T1.ID , T1.Birthday , T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.RBC < 4.5 ORDER BY T2.RBC
SELECT ID , SEX FROM Patient WHERE Diagnosis = 'SLE' AND HGB >= 12 AND HGB <= 18 ORDER BY Birthday DESC LIMIT 1
SELECT T1.ID , T1.Birthday , count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.HCT > 0.45 GROUP BY T1.ID HAVING count(*) >= 2
SELECT count(*) , SEX , ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE PLT < 1.5E5 OR PLT > 4.5E5 GROUP BY SEX
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date = 1984 AND T1.Birthday > '1964-01-01' AND T2.PLT >= 150000
SELECT count(*) , SEX , PT FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday < "1968-01-01" AND T2.PT > 15 GROUP BY SEX
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.WBC <= 10 AND T2.FG < 2.0 OR T2.FG > 4.5
SELECT count(*) FROM Laboratory WHERE IGG > 150
SELECT count(*) FROM Examination WHERE aCL IgG <= 100 AND Symptoms != "null"
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGA < 150 AND T1.First Date > '1990/1/1'
SELECT Diagnosis FROM Patient WHERE ID IN (SELECT ID FROM Laboratory WHERE IGM != "normal") GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CRP != "normal" AND ID NOT IN (SELECT ID FROM Patient)
SELECT count(*) FROM Laboratory WHERE CRE != 0.7 AND CRE != "null"
SELECT count(*) FROM Patient WHERE ID IN (SELECT ID FROM Laboratory WHERE RNP = 'Normal') AND Admission = 'Admitted'
SELECT count(*) FROM Examination WHERE LAC = 'Normal' AND Thrombosis = 0
SELECT count(*) FROM Patient WHERE ID NOT IN (SELECT ID FROM Examination WHERE LAC = 'Positive') AND SEX = 'F'
SELECT count(*) FROM Patient WHERE ID NOT IN (SELECT ID FROM Laboratory WHERE CENTROMEA = 'Positive' OR SSA = 'Positive' OR SSB = 'Positive') AND SEX = 'M'
SELECT T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GOT > 40 ORDER BY T1.Birthday DESC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CPK <= 190 AND TAT > 0
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 GROUP BY T1.id ORDER BY sum(T2.home_team_goal) + sum(T2.away_team_goal) DESC LIMIT 1
SELECT away_team_api_id FROM Match WHERE league_id = 39 AND season = 2010 GROUP BY away_team_api_id ORDER BY count(*) DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 AND T2.home_team_goal = T2.away_team_goal GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT age FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T2.date BETWEEN 2013 AND 2015
SELECT T1.name , count(*) FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed > 50 AND buildUpPlaySpeed < 60
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.date = 2012 AND T2.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date = 2012)
SELECT count(*) FROM Player WHERE preferred_foot = 'left' AND birthday BETWEEN '1987' AND '1992'
SELECT avg(T1.long_shots) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 ORDER BY avg(T2.heading_accuracy) DESC LIMIT 10
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = "2009/2010" AND avg(T2.home_team_goal) > avg(T2.away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970-10-%"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date = 2011
SELECT avg(home_team_goal) FROM Match WHERE season = "2010/2011" AND country_id = (SELECT id FROM Country WHERE name = "Poland")
SELECT avg(finishing) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height = (SELECT max(height) FROM Player) INTERSECT SELECT avg(finishing) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height = (SELECT min(height) FROM Player)
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date BETWEEN '2010-01-01' AND '2015-12-31'
SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Abdou Diallo" INTERSECT SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Appindangoye"
SELECT player_name FROM Player ORDER BY birthday DESC LIMIT 2
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = 'left' AND positioning >= 80
SELECT count(*) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.birthday < "1986" AND T2.defensive_work_rate = "High"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T2.name = "Belgium Jupiler League" AND T1.season = 2009 AND T1.stage = "Regular Season" AND T1.date LIKE "4/%"
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = "2008/2009" GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ariel Borysiuk" UNION SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Paulin Puel"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , chanceCreationPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "Ajax"
SELECT player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.date = '2016/6/23' AND T2.overall_rating = 77 ORDER BY T1.birthday DESC LIMIT 1
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Mooy" AND T1.date = "2016/2/4"
SELECT attacking_work_rate FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Francesco Migliore" AND T1.date = "2015/5/1"
SELECT date FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Kevin Constant" AND crossing = (SELECT max(crossing) FROM Player_Attributes)
SELECT buildUpPlayPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "FC Lorient" AND T1.date = "2010/2/22"
SELECT defenceAggressionClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "Hannover 96" AND T1.date = "2015/9/10"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date >= "2007/2/22" AND T1.date <= "2016/4/21"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Landon Donovan' AND date = '2013/7/12' INTERSECT SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Jordan Bowery' AND date = '2013/7/12'
SELECT player_name FROM Player ORDER BY height DESC LIMIT 10
SELECT player_name FROM Player ORDER BY weight DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_1 OR T1.player_api_id = T2.home_player_2 OR T1.player_api_id = T2.home_player_3 OR T1.player_api_id = T2.home_player_4 OR T1.player_api_id = T2.home_player_5 OR T1.player_api_id = T2.home_player_6 OR T1.player_api_id = T2.home_player_7 OR T1.player_api_id = T2.home_player_8 OR T1.player_api_id = T2.home_player_9 OR T1.player_api_id = T2.home_player_10 OR T1.player_api_id = T2.home_player_11 WHERE T2.possession > 50
SELECT T1.team_short_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.chanceCreationPassing = 1 AND T2.defencePressure = 1
SELECT count(*) FROM Player WHERE player_name LIKE 'Aaron%' AND birthday > "1999-12-31"
SELECT jumping FROM Player_Attributes WHERE player_api_id = 6 MINUS jumping FROM Player_Attributes WHERE player_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE potential <= (SELECT avg(potential) FROM Player_Attributes) AND attacking_work_rate = 'High' AND preferred_foot = 'right' ORDER BY potential ASC LIMIT 4
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = 'left' AND crossing = (SELECT max(crossing) FROM Player_Attributes)
SELECT T1.team_long_name , T2.team_long_name , T1.home_team_goal , T2.away_team_goal FROM Team AS T1 JOIN Match AS T2 ON T1.team_api_id = T2.home_team_api_id JOIN League AS T3 ON T2.league_id = T3.id JOIN Country AS T4 ON T3.country_id = T4.id WHERE T4.name = "Belgium" AND T3.name = "Jupiler League" AND T2.date = "2008-09-24"
SELECT buildUpPlaySpeedClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "KSV Cercle Brugge"
SELECT finishing , curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name , count(*) FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = "2015-2016" GROUP BY T1.id ORDER BY count(*) DESC LIMIT 4
SELECT T1.team_long_name FROM Team AS T1 JOIN Match AS T2 ON T1.team_api_id = T2.away_team_api_id GROUP BY T2.away_team_api_id ORDER BY sum(T2.away_team_goal) DESC LIMIT 1
SELECT player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT count(*) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height < 180 AND T2.strength > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 20 AND T2.positionText = 'Eliminated'
SELECT T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 19 AND T2.q2 = (SELECT min(q2) FROM qualifying WHERE raceId = 19)
SELECT name FROM circuits WHERE country = "Germany"
SELECT lat , lng FROM circuits WHERE country = "Australia"
SELECT lat , lng FROM circuits WHERE name = "Abu Dhabi Grand Prix"
SELECT q1 FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T1.surname = "Senna" AND T2.raceId = 354
SELECT number FROM qualifying WHERE q3 = "0:01:54" AND raceId = 903
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = "Bahrain Grand Prix" AND T2.year = 2007 AND T1.positionText = "Did not finish"
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 592 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.url FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.time = "0:01:27" AND T2.raceId = 161
SELECT lat , lng FROM circuits WHERE name = "Malaysian Grand Prix"
SELECT T1.url FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.q3 = "0:01:33" AND T2.raceId = 45
SELECT T1.url FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year WHERE T2.raceId = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 872 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId ORDER BY T2.fastestLapSpeed DESC LIMIT 1
SELECT fastestLapSpeed FROM results WHERE raceId = 853 UNION SELECT fastestLapSpeed FROM results WHERE raceId = 854
SELECT count(*) , T1.driverId FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId IN (SELECT raceId FROM races WHERE date = "1983/7/16") GROUP BY T1.driverId
SELECT name FROM races WHERE year = (SELECT min(year) FROM races) AND month = (SELECT min(month) FROM races)
SELECT T1.forename , T1.surname , sum(T2.points) FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId GROUP BY T1.driverId ORDER BY sum(T2.points) DESC LIMIT 1
SELECT T1.forename , T1.surname , T3.name , T2.time FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T2.time = (SELECT min(time) FROM lapTimes)
SELECT avg(T1.time) FROM lapTimes AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" AND T1.raceId IN (SELECT raceId FROM races WHERE name = "Malaysian Grand Prix" AND year = 2009)
SELECT count(*) , 100 - count(*) FROM ( SELECT * FROM circuits WHERE name != "Monaco" AND year >= 2010 )
SELECT T1.forename , T1.surname , T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId GROUP BY T1.driverId ORDER BY max(T2.points) DESC LIMIT 1
SELECT forename , surname , dob FROM drivers WHERE nationality = 'Japanese' ORDER BY dob DESC LIMIT 1
SELECT T1.name , T2.name , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T1.year = 2005 AND T1.month = 9
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.grid < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Michael" AND T3.surname = "Schumacher" ORDER BY T2.fastestLapSpeed DESC LIMIT 1
SELECT T1.name , T2.points FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton"
SELECT count(*) , (count(*) * 100) / (SELECT count(*) FROM circuits WHERE country = 'Europe') FROM circuits WHERE country = 'Germany'
SELECT lat , lng FROM circuits WHERE name = 'Silverstone Circuit'
SELECT circuitRef FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob ASC LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Canadian Grand Prix' AND T3.year = 2007 AND T2.position = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T2.position ASC LIMIT 1
SELECT max(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = "2009 Spanish Grand Prix"
SELECT T1.rank FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.surname = 'Hamilton' AND T1.raceId IN (SELECT raceId FROM races WHERE name = 'Chinese Grand Prix' AND year = 2008)
SELECT time FROM results WHERE raceId IN (SELECT raceId FROM races WHERE year = 2008 AND name = "AustChineseralian Grand Prix" ) AND position = 2
SELECT count(DISTINCT driverId) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = "Chinese Grand Prix"
SELECT (1 - fastestLapSpeed / fastestLapSpeed) * 100 FROM results WHERE raceId = 571 AND position = 1 INTERSECT SELECT (1 - fastestLapSpeed / fastestLapSpeed) * 100 FROM results WHERE raceId = 571 AND position = 20
SELECT count(*) FROM circuits WHERE location = "Adelaide" AND country = "Australia"
SELECT max(T1.points) FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId WHERE T2.nationality = 'British'
SELECT T1.name FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 291 AND T2.points = 0
SELECT count(*) FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T1.nationality = 'Japanese' AND T2.points = 0
SELECT count(*) , sum(laps) , avg(laps) FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.nationality = 'Japanese' AND T1.raceId IN (SELECT raceId FROM races WHERE year >= 2007 AND year <= 2009)
SELECT avg(T1.milliseconds) , T2.year FROM lapTimes AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN results AS T3 ON T1.driverId = T3.driverId WHERE T2.year < 1975 AND T3.position = 1
SELECT fastestLap FROM results WHERE raceId = 605 AND position = 1
SELECT avg(fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = "2009 Spanish Grand Prix"
SELECT count(*) FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.dob < '1985' AND T1.laps > 50 AND T1.raceId IN (SELECT raceId FROM races WHERE year BETWEEN 2000 AND 2005)
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = 'French' AND T2.time < '02:00:00'
SELECT code FROM drivers WHERE nationality = 'American'
SELECT code FROM drivers ORDER BY dob DESC LIMIT 3
SELECT driverRef FROM drivers WHERE nationality = "German" AND dob = (SELECT max(dob) FROM drivers WHERE nationality = "German")
SELECT driverId , code FROM drivers WHERE dob LIKE "1971%" INTERSECT SELECT driverId , code FROM results WHERE fastestLapTime = ( SELECT fastestLapTime FROM results GROUP BY raceId ORDER BY max(fastestLapTime) LIMIT 1)
SELECT count(*) FROM results AS T1 JOIN status AS T2 ON T1.statusId = T2.statusId WHERE T1.raceId BETWEEN 50 AND 100 AND T2.status = 'Disqualified'
SELECT count(*) , T1.location , T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T1.country = 'Austria'
SELECT T1.year , T1.name , T1.date , T1.time FROM races AS T1 JOIN qualifying AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId ORDER BY T3.dob LIMIT 1
SELECT T1.forename , T1.surname , avg(T2.duration) FROM drivers AS T1 JOIN pitStops AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = 'German' AND T1.dob BETWEEN '1980-01-01' AND '1985-12-31' GROUP BY T1.driverId ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.surname , T1.forename , T2.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Canadian Grand Prix' AND T3.year = 2008
SELECT T2.url FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T3.year = 2009 AND T3.name = 'Singapore Grand Prix' ORDER BY T1.points DESC LIMIT 1
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = '3-D Man'
SELECT T1.points , T2.name , T2.nationality FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T3.raceId = T1.raceId WHERE T3.name = 'Monaco Grand Prix' AND T3.year BETWEEN 1980 AND 2010 GROUP BY T1.constructorId ORDER BY sum(T1.points) DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId JOIN circuits AS T4 ON T3.circuitId = T4.circuitId WHERE T4.name = 'Marina Bay Street Circuit' AND T3.year = 2008 AND T2.position = 1
SELECT T1.forename , T1.surname , T1.nationality , T4.name FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId JOIN circuits AS T4 ON T3.circuitId = T4.circuitId WHERE T1.dob = (SELECT max(dob) FROM drivers)
SELECT count(*) FROM results AS T1 JOIN status AS T2 ON T1.statusId = T2.statusId WHERE T2.status = 'Accident' AND raceId IN (SELECT raceId FROM races WHERE name = 'Canadian Grand Prix') ORDER BY count(*) DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.milliseconds ASC LIMIT 20
SELECT max(T1.alt) FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T1.country = 'Italy'
SELECT count(*) FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T1.power_name = "Super Strength" AND T3.height_cm > 200
SELECT count(*) FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T1.colour = "blue" AND T4.power_name = "Agility"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "blond"
SELECT full_name FROM superhero WHERE publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics') ORDER BY height_cm DESC
SELECT T1.superhero_name , T2.colour FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T3.publisher_name = "Marvel Comics" GROUP BY T2.colour ORDER BY COUNT(*) DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN publisher AS T4 ON T4.id = T1.publisher_id WHERE T3.power_name = 'Super Strength' AND T4.publisher_name = 'Marvel Comics'
SELECT publisher_id FROM superhero ORDER BY height_cm LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T2.colour = "gold" AND T3.publisher_name = "Marvel Comics"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'IQ' ORDER BY T2.attribute_value ASC LIMIT 1
SELECT T1.race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = 'Copycat'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'durability' AND T2.attribute_value < 50
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Death Touch'
SELECT count(*) FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T3.gender = 'Female' AND T2.attribute_value = 100 AND T2.attribute_id IN (SELECT id FROM attribute WHERE attribute_name = 'Strength')
SELECT count(*) , publisher_id FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = "self-serving" OR T2.alignment = "moralistic" JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T3.publisher_name = "Marvel Comics"
SELECT count(*) , publisher_id FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'DC Comics' INTERSECT SELECT count(*) , publisher_id FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics'
SELECT publisher_id FROM superhero WHERE full_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Female'
SELECT T3.power_name FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id WHERE T1.gender = 'M'
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id = "null"
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.race_id NOT IN (SELECT id FROM race WHERE race != 'Human')
SELECT count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.height_cm BETWEEN 150 AND 180 AND T1.publisher_name = "Marvel Comics"
SELECT T1.superhero_name FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'M' AND T1.weight_kg > (SELECT avg(weight_kg) FROM superhero) * 0.79
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T2.hero_id = 1
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = 'stealth'
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'strength' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN publisher AS T4 ON T4.id = T1.publisher_id WHERE T3.power_name = 'durability' AND T4.publisher_name = 'Dark Horse Comics'
SELECT T1.colour , T2.colour , T3.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id JOIN colour AS T3 ON T1.id = T2.hair_colour_id JOIN colour AS T4 ON T1.id = T2.skin_colour_id JOIN publisher AS T5 ON T5.id = T2.publisher_id JOIN gender AS T6 ON T6.id = T2.gender_id WHERE T5.publisher_name = "Dark Horse Comics" AND T6.gender = "Female"
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.eye_colour_id = T2.hair_colour_id AND T2.hair_colour_id = T2.skin_colour_id
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.skin_colour_id = T2.id JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T3.gender = 'Female' AND T2.colour = 'Blue'
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id JOIN superhero AS T3 ON T1.hero_id = T3.id WHERE T3.superhero_name = 'Amazo'
SELECT height_cm FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "amber"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "black" AND T3.colour = "black"
SELECT T1.superhero_name FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = 'neutral'
SELECT count(*) FROM hero_attribute AS T1 JOIN attribute AS T2 ON T1.attribute_id = T2.id WHERE T2.attribute_name = 'strength' AND T1.attribute_value = (SELECT max(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength' ) )
SELECT count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id JOIN gender AS T3 ON T2.gender_id = T3.id WHERE T3.gender = 'Female' AND T1.publisher_name = 'Marvel Comics'
SELECT weight_kg FROM superhero WHERE full_name = "Emil Blonsky" SUBTRACT weight_kg FROM superhero WHERE full_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = 'Abomination'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'speed' ORDER BY T3.power_name DESC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = "3-D Man"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "brown"
SELECT T2.publisher_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T1.superhero_name = 'Hawkman' INTERSECT SELECT T2.publisher_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T1.superhero_name = 'Karate Kid' INTERSECT SELECT T2.publisher_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T1.superhero_name = 'Speedy'
SELECT count(*) FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T1.colour = "blue"
SELECT count(*) , gender FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id GROUP BY T2.gender
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = "Karen Beecher-Duncan"
SELECT count(*) , T1.id FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T1.colour = "blue" AND T2.weight_kg = "null" INTERSECT SELECT count(*) , T1.id FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T1.colour = "no eye colour" AND T2.weight_kg = "null"
SELECT count(*) FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.skin_colour_id JOIN alignment AS T3 ON T3.id = T2.alignment_id WHERE T1.colour = "green" AND T3.alignment = "villain"
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'control wind' ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T4.power_name = 'Phoenix Force'
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'DC Comics' INTERSECT SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'Marvel Comics'
SELECT DisplayName , Reputation FROM users WHERE DisplayName = 'Harlan' INTERSECT SELECT DisplayName , Reputation FROM users WHERE DisplayName = 'Jarrod Dixon'
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011/%"
SELECT count(*) FROM users WHERE LastAccessDate > '2014/9/1'
SELECT OwnerDisplayName FROM posts WHERE Title = "Eliciting priors from experts"
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = 'csgillespie'
SELECT T1.LastEditorDisplayName FROM posts AS T1 JOIN users AS T2 ON T1.LastEditorUserId = T2.Id WHERE T1.Title = 'Examples for teaching: Correlation does not mean causation'
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.Age > 30 AND T2.Score > 19
SELECT T1.Body FROM posts AS T1 JOIN tags AS T2 ON T1.Id = T2.ExcerptPostId WHERE T2.TagName = 'bayesian'
SELECT avg(T1.Score) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'csgillespie'
SELECT count(*) FROM posts WHERE score > 5 AND owneruserid IN (SELECT id FROM users WHERE age > 25)
SELECT T1.FavoriteCount FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserDisplayName = 'user3025' AND T2.CreationDate LIKE '2014/4/23 20:29:39'
SELECT PostId FROM comments WHERE UserId = 23853 AND CreationDate = '2013-07-12 09:08:18' INTERSECT SELECT Id FROM posts WHERE AnswerCount > 0 AND CommentCount > 0
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT count(*) , sum(T1.BountyAmount) FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.Id = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT UserDisplayName FROM comments WHERE Text = 'thank you user93!'
SELECT T1.DisplayName , T1.Reputation FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Understanding what Dassault iSight is doing?'
SELECT OwnerDisplayName FROM posts WHERE Title = 'Open source tools for visualizing multi-dimensional data'
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T2.PostId = T3.Id WHERE T3.Title LIKE '%variance%' AND T2.BountyAmount = 50
SELECT avg(T1.ViewCount) , T1.Title , T2.Text FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId JOIN tags AS T3 ON T3.Id IN (SELECT Id FROM tags WHERE TagName = 'humor' INTERSECT SELECT Id FROM posts AS T4 JOIN tags AS T5 ON T4.Id = T5.ExcerptPostId WHERE TagName = 'humor') GROUP BY T1.Id
SELECT count(*) FROM badges GROUP BY UserId HAVING count(*) > 5
SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.PostId HAVING count(*) = 1 INTERSECT SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T1.Id HAVING sum(T2.ViewCount) >= 1000
SELECT Name , count(*) , count(*) * 100.0 / (SELECT count(*) FROM badges WHERE Date LIKE "2010%" ) FROM badges WHERE Date LIKE "2011%" AND Name = "Student"
SELECT avg(T1.UpVotes) , avg(T2.Age) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T1.Id HAVING count(*) > 10
SELECT count(*) , T1.VoteTypeId FROM votes AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.CreaionDate LIKE "2010%" UNION SELECT count(*) , T1.VoteTypeId FROM votes AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.CreaionDate LIKE "2011%"
SELECT Id FROM posts WHERE OwnerDisplayName = 'slashnick' ORDER BY AnswerCount DESC LIMIT 1
SELECT T1.Title , T1.ViewCount FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Harvey Motulsky' INTERSECT SELECT T1.Title , T1.ViewCount FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Noah Snyder' ORDER BY ViewCount DESC LIMIT 1
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id JOIN users AS T3 ON T2.OwnerUserId = T3.Id WHERE T3.DisplayName = 'Mark Meckes' AND T2.CommentCount = 0
SELECT count(*) , sum(T1.Count) FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T2.OwnerDisplayName = 'Community' AND T1.TagName = 'R'
SELECT sum(ViewCount) FROM posts WHERE OwnerDisplayName = 'Mornington' MINUS sum(ViewCount) FROM posts WHERE OwnerDisplayName = 'Amos'
SELECT avg(T1.PostId) FROM postLinks AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.AnswerCount <= 2 AND T1.CreationDate LIKE "2010/%"
SELECT CreationDate FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = 'chl'
SELECT T1.DisplayName FROM users AS T1 JOIN badges AS T2 ON T1.Id = T2.UserId WHERE T2.Name = 'Autobiographer' ORDER BY T2.Date DESC LIMIT 1
SELECT count(*) FROM users WHERE Location = 'United Kingdom' AND Id IN (SELECT OwnerUserId FROM posts GROUP BY OwnerUserId HAVING sum(FavoriteCount) >= 4)
SELECT id , title FROM posts WHERE ownerDisplayName = 'Harvey Motulsky' ORDER BY viewCount DESC LIMIT 1
SELECT Id , OwnerDisplayName FROM posts WHERE CreaionDate LIKE "2010/%" ORDER BY Score DESC LIMIT 1
SELECT count(*) , sum(PostTypeId = 1) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.Reputation > 1000 AND T2.CreaionDate LIKE "2011%"
SELECT sum(ViewCount) , OwnerDisplayName FROM posts WHERE Title = 'Computer Game Datasets'
SELECT count(*) FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Score = (SELECT max(Score) FROM posts)
SELECT T.Text , T.UserDisplayName FROM comments AS T JOIN posts AS P ON T.PostId = P.Id WHERE P.Title = 'Analysing wind data with R' ORDER BY T.CreationDate DESC LIMIT 10
SELECT count(*) , score FROM posts WHERE owneruserid = (SELECT id FROM users ORDER BY reputation DESC LIMIT 1) AND score > 50
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = 'sample'
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine , you win :)"
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) FROM comments WHERE Score = 0 AND PostId IN (SELECT PostId FROM comments GROUP BY PostId HAVING count(*) = 1)
SELECT count(*) FROM users WHERE UpVotes = 0 INTERSECT SELECT T1.UserId FROM comments AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Score BETWEEN 5 AND 10
SELECT name FROM cards WHERE hasFoil = 1 AND convertedManaCost > 5
SELECT * FROM cards WHERE borderColor = "borderless" AND hasFoil = 0
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Gladiator" AND T1.rarity = "Mythic Rare"
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'artifact' AND T2.layout != 'transform' ORDER BY T1.status
SELECT id , artist FROM cards WHERE power = "?" INTERSECT SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Commander"
SELECT T1.text , T2.id , T2.text FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.scryfallIllustrationId = "http://images.crystalbridge.co.uk/cards/130x195/stephen_daniel/stephen_daniel_001.png"
SELECT T1.name , T1.artist , T1.isPromo , count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM foreign_data WHERE language = "Chinese Simplified"
SELECT count(*) FROM cards WHERE power = "∞"
SELECT borderColor FROM cards WHERE name = "Ancestor's Chosen"
SELECT text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) , (SELECT count(*) FROM cards WHERE borderColor != "borderless" ) , (SELECT count(*) FROM cards) FROM cards WHERE borderColor = "borderless"
SELECT count(*) FROM cards WHERE isStorySpotlight = 1 INTERSECT SELECT count(*) FROM foreign_data WHERE language = 'French'
SELECT count(*) FROM cards WHERE originalType = "Summon - Angel" AND subtypes != "Angel"
SELECT id FROM cards WHERE duelDeck = "Duel Deck A"
SELECT count(*) FROM cards WHERE borderColor = "white" AND isReserved = 1
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.colorIdentity = "B" AND T1.type = "Artifact"
SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "black" INTERSECT SELECT manaCost FROM cards WHERE hasFoil = 1 AND hasNonFoil = 1
SELECT id FROM cards WHERE isStorySpotlight = 1 AND isTextless = 1 ORDER BY id
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = "brazilian portuguese" AND T1.block = "Commander"
SELECT T2.type FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.language = "Deutsch"
SELECT count(*) FROM cards WHERE power = "?" AND text LIKE "%triggered%"
SELECT count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = 'This is a triggered mana ability.' AND T1.layout = 'normal'
SELECT T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'Creature' AND T2.layout = 'normal' AND T2.borderColor = 'black' AND T2.artist = 'Matthew D. Wilson' AND T1.language = 'French'
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.totalSetSize = 180 AND T2.block = "Ravnica"
SELECT count(*) , percentage FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Commander" AND T1.hasContentWarning = 0
SELECT count(*) FROM foreign_data WHERE text = '' AND language = 'fr'
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT count(*) FROM cards WHERE layout != "normal"
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Archenemy' AND T2.code = 'ARC'
SELECT language FROM foreign_data WHERE name = "A Pedra Fellwar"
SELECT convertedManaCost FROM cards WHERE name = "Serra Angel" INTERSECT SELECT convertedManaCost FROM cards WHERE name = "Shrine Keeper"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Ancestor's Chosen"
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name LIKE "%Ancestor's Chosen%" AND T2.language = "Korean"
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Hauptset Zehnte Edition" AND T1.artist = "Adam Rex"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Eighth Edition" AND T2.language = "Simplified Chinese"
SELECT T1.id FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setCode WHERE T2.name = "Angel of Mercy" AND T1.isOnlineOnly = 1
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = "Ice Age" AND T1.language = "italian"
SELECT T1.name FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setCode WHERE T2.name = 'Adarkar Valkyrie' AND T1.isForeignOnly = 1
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'italian' AND T1.baseSetSize < 100
SELECT T1.artist FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Coldsnap' AND T1.artist IN ('Jeremy Jarvis' , 'Aaron Miller' , 'Chippy')
SELECT count(*) FROM cards WHERE convertedManaCost > 5 AND setCode = "Coldsnap" AND power = "?"
SELECT T1.flavorText FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Ancestor's Chosen" AND T1.language = "italian"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = T2.setCode WHERE T3.name = "Coldsnap" AND T1.text LIKE "%italiano%"
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.language = "italian" AND T1.setCode = "Coldsnap" ORDER BY T1.convertedManaCost DESC LIMIT 10
SELECT count(*) FROM cards WHERE convertedManaCost = 7 AND setCode = 'Coldsnap'
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Coldsnap" AND T1.text LIKE "%incredibly powerful%"
SELECT T1.format , T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = 'Banned' GROUP BY T1.format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = T1.setCode WHERE T3.name = 'Hour of Devastation'
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'Korean' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'Japanese'
SELECT T1.frameVersion , T2.name , T3.status FROM cards AS T1 JOIN set_translations AS T2 ON T1.setCode = T2.setCode JOIN legalities AS T3 ON T1.uuid = T3.uuid WHERE T1.artist = 'Allen Williams' INTERSECT SELECT T1.frameVersion , T2.name , 'Banned' FROM cards AS T1 JOIN set_translations AS T2 ON T1.setCode = T2.setCode JOIN legalities AS T3 ON T1.uuid = T3.uuid WHERE T3.status = 'Banned'
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.count) FROM (SELECT count(*) , T2.molecule_id FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'O' INTERSECT SELECT T3.atom_id , T2.molecule_id FROM connected AS T3 JOIN molecule AS T2 ON T2.molecule_id = T3.molecule_id JOIN atom AS T4 ON T4.atom_id = T3.atom_id2 WHERE T4.element = 'O' AND T3.bond_id IN (SELECT bond_id FROM bond WHERE bond_type = 'single')) AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id GROUP BY T1.molecule_id
SELECT avg(T1.count) FROM (SELECT count(*) , T2.molecule_id FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = 'single' AND T2.label = 'carcinogenic' GROUP BY T2.molecule_id) AS T1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' INTERSECT SELECT label FROM carcinogen
SELECT avg(T1.percent) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.bond_type = 'double' AND T1.element = 'C'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.molecule_id = 'TR004_8_9'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'double'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' GROUP BY T1.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM carcinogen) GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T3.bond_type FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id AND T1.atom_id = T2.atom_id2 JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T1.element = "C" AND T2.atom_id2 = "TR004_20"
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T3.molecule_id = T4.molecule_id WHERE T4.label = 'single' AND T1.element = 'Iodine' INTERSECT SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T3.molecule_id = T4.molecule_id WHERE T4.label = 'single' AND T1.element = 'Sulfur'
SELECT count(*) , count(*) - count(*) * (SELECT count(*) FROM atom WHERE element = 'F') FROM molecule WHERE label = 'Carcinogenic'
SELECT count(*) FROM bond WHERE bond_type = 'triple' INTERSECT SELECT count(*) FROM carcinogen
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR000' ORDER BY T1.element
SELECT count(*) , sum(bond_type = 'double') , sum(bond_type = 'double') / count(*) * 100 FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR008'
SELECT count(*) , avg(carcinogenic) FROM molecule
SELECT sum(T2.count) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN connected AS T3 ON T1.atom_id = T3.atom_id2 WHERE T1.element = 'H' AND T2.label = 'TR206'
SELECT T1.element , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR060"
SELECT T1.bond_type , T2.carcinogenic FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR010" GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN connected AS T3 ON T2.bond_id = T3.bond_id WHERE T2.bond_type = 'single' EXCEPT SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN connected AS T3 ON T2.bond_id = T3.bond_id WHERE T2.bond_type = 'single' AND T1.label = 'Carcinogenic' ORDER BY T1.label
SELECT count(*) FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.atom_id = 12 AND T1.molecule_id = "TR009"
SELECT T1.bond_type , T2.atom_id , T3.atom_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id2 = T3.atom_id WHERE T1.molecule_id = 'TR001_6_9'
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.atom_id BETWEEN 21 AND 25 AND T1.label = 'Carcinogenic'
SELECT T1.bond_type FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id JOIN atom AS T4 ON T2.atom_id2 = T4.atom_id WHERE T3.element = 'Phosphorus' AND T4.element = 'Nitrogen'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T2.count) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T1.element = "Iodine"
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T3.molecule_id = T4.molecule_id WHERE T4.label = "TR041" AND T3.bond_type = "triple"
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple'
SELECT count(*) FROM bond WHERE bond_type = 'single' AND carcinogenic = 1
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T3.molecule_id = T4.molecule_id WHERE T3.bond_type = 'triple' AND T1.element = 'phosphorus' OR T1.element = 'bromine'
SELECT avg(T1.chlorine) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.bond_type = 'single'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_id = 'TR001_10_11'
SELECT avg(T1.percentage) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'chlorine' AND T2.label = 'carcinogenic'
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' ORDER BY T2.molecule_id LIMIT 4
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.molecule_id = "TR006" AND T2.element = "H"
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id GROUP BY T1.molecule_id HAVING count(*) > 5 EXCEPT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'Carcinogenic'
SELECT count(*) FROM schools WHERE Virtual = 'Exclusively virtual' AND CDSCode IN (SELECT cds FROM satscores WHERE AvgScrMath > 400)
SELECT CDSCode FROM frpm GROUP BY CDSCode HAVING sum(Enrollment (K-12)) > 500
SELECT max(T1.Percent (%) Eligible Free (Ages 5-17)) FROM frpm AS T1 JOIN satscores AS T2 ON T1.School Code = T2.cds WHERE T2.NumGE1500 / T2.enroll12 > 0.3
SELECT T1.School , T1.CharterNum , T2.AvgScrWrite FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite
SELECT T1.School , T1.Street , T1.City , T1.State , T1.Zip , T2.School Name , T2.Enrollment (K-12) , T2.Enrollment (Ages 5-17) FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17) > 30
SELECT T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds JOIN frpm AS T3 ON T1.CDSCode = T3.CDSCode WHERE T3.Percent (%) Eligible Free (K-12) > 0.1 AND T2.NumGE1500 >= 1500
SELECT T1.FundingType FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.City = 'Riverside' AND T2.AvgScrMath > 400
SELECT T1.School , T1.Street , T1.City , T1.State , T1.Zip FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.State = 'CA' AND T1.City = 'Monterey' AND T2.Free Meal Count (Ages 5-17) > 800
SELECT T1.School , T2.AvgScrWrite , T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.OpenDate > 1991 OR T1.ClosedDate < 2000
SELECT T1.School , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Locally funded' AND T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17) > (SELECT avg(T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17)) FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Locally funded')
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 2
SELECT T1.Percent (%) Eligible Free (K-12) FROM frpm AS T1 JOIN schools AS T2 ON T1.School Code = T2.CDSCode WHERE T2.DOC = 66 ORDER BY T1.Free Meal Count (K-12) DESC LIMIT 5
SELECT Street , City , Zip , State FROM schools ORDER BY EdOpsName ASC LIMIT 1
SELECT T1.AdmFName1 , T1.AdmLName1 FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.NumGE1500 DESC LIMIT 1
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.State = 'CA' AND T2.City = 'Fresno' AND T2.OpenDate >= '1980-01-01' AND T2.OpenDate <= '1980-12-31'
SELECT T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.District = 'Fresno Unified' ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Virtual = 1 ORDER BY T2.AvgScrRead DESC LIMIT 5
SELECT T1.sname , avg(T1.AvgScrWrite) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.AdmFName1 = "Ricci" AND T2.AdmLName1 = "Ulrich" GROUP BY T1.cds
SELECT T1.State , T1.School , T2.Enrollment (K-12) FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.StatusType = 'Special' ORDER BY T2.Enrollment (K-12) DESC LIMIT 1
SELECT count(*) , avg(count(*)) , 1980 FROM schools WHERE County = "Alameda" AND District = "Elementary School District" AND OpenDate LIKE "1980%" GROUP BY month(OpenDate)
SELECT count(*) , count(*) / 1.0 FROM schools WHERE County = "Orange" AND StatusType = "Merged" AND District = "Unified School District" , "Elementary School District"
SELECT T1.School , T1.Street , T1.City , T1.State , T1.Zip FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrMath DESC LIMIT 7
SELECT count(*) FROM frpm WHERE County Name = "Los Angeles" AND Percent (%) Eligible Free (K-12) < 0.18 AND Charter School (Y/N) = 0
SELECT Enrollment (Ages 5-17) FROM frpm WHERE School Name = "State Special School" AND District Name = "Fremont" AND Academic Year = "2014-2015"
SELECT School Name , Percent (%) Eligible FRPM (Ages 5-17) FROM frpm WHERE County Name = "Los Angeles" AND Low Grade = "Kindergarten" AND High Grade = "9"
SELECT count(*) , T1.County FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.State = 'CA' AND T1.Virtual = 1 AND T1.County = 'San Diego' OR T1.County = 'Santa Barbara'
SELECT Low Grade , High Grade FROM schools ORDER BY Longitude DESC LIMIT 1
SELECT count(*) , T1.City FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.Magnet = 1 AND T2.Low Grade = "K" AND T2.High Grade = "8" GROUP BY T1.City
SELECT T1.District Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = 'Alusine'
SELECT T1.AdmEmail1 , T1.AdmEmail2 , T1.AdmEmail3 FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.County = 'San Bernardino' AND T1.District = 'San Bernardino City Unified' AND T1.StatusType = 'Public' AND T2.SchoolType = 'Public Intermediate/Middle Schools' OR T2.SchoolType = 'Unified Schools' AND T1.OpenDate >= '2009-01-01' AND T1.OpenDate <= '2010-12-31'
SELECT count(*) FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A3 = 'Východní' AND T1.frequency = 'Issued'
SELECT count(*) FROM district WHERE A8 > 6000 AND A8 < 10000
SELECT count(*) FROM client AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'M' AND T2.frequency > 8000 AND T2.district_id IN (SELECT district_id FROM district WHERE A2 = 'North Bohemia')
SELECT T1.account_id , T1.account_id FROM disp AS T1 JOIN client AS T2 ON T1.client_id = T2.client_id WHERE T2.gender = 'F' ORDER BY T2.birth_date DESC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id ORDER BY T2.birth_date DESC LIMIT 1
SELECT account_id , min(amount) FROM loan WHERE date LIKE "1997%" GROUP BY account_id ORDER BY min(amount) LIMIT 1 UNION SELECT account_id FROM account WHERE frequency = "Weekly"
SELECT account_id , amount FROM loan WHERE duration > 12 INTERSECT SELECT account_id FROM account WHERE date LIKE "1993%"
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'F' AND T1.birth_date < '1950' AND T2.A2 = 'Sokolov'
SELECT T2.district_id FROM disp AS T1 JOIN client AS T2 ON T1.client_id = T2.client_id WHERE T2.gender = 'F' AND T2.birth_date = '1976/1/29'
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A16 = 'south Bohemia' AND T2.A14 = (SELECT max(A14) FROM district WHERE A16 = 'south Bohemia') AND T1.gender = 'M'
SELECT T1.account_id , T2.balance - T3.balance FROM loan AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.date = '1998/12/27' INTERSECT SELECT T1.account_id , T2.balance - T3.balance FROM loan AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.date = '1993/3/22' AND T1.date = '1993/7/5'
SELECT sum(amount) FROM loan WHERE status = 'Fully Paid'
SELECT status , count(*) FROM loan WHERE amount < 100000 GROUP BY status
SELECT T1.A8 , T1.A10 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN loan AS T3 ON T2.account_id = T3.account_id WHERE T3.status = 'running' INTERSECT SELECT T1.A8 , T1.A10 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN loan AS T3 ON T2.account_id = T3.account_id WHERE T3.status = 'running' AND T3.amount > 0
SELECT T1.district_id , count(*) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN client AS T3 ON T1.district_id = T3.district_id WHERE T3.gender = 'F' GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.frequency = 'Monthly' AND T1.amount >= 250000 AND T1.date >= '1995-01-01' AND T1.date <= '1997-12-31'
SELECT T1.A1 , T2.account_id , sum(T2.amount) FROM district AS T1 JOIN trans AS T2 ON T1.district_id = T2.account_id WHERE T2.date LIKE "1996-01-%" AND T2.type = "W" GROUP BY T2.account_id ORDER BY sum(T2.amount) DESC LIMIT 10
SELECT count(*) FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T1.district_id = 1 AND T2.status = 'running'
SELECT count(*) FROM client WHERE district_id IN ( SELECT district_id FROM account WHERE date = 1995 ORDER BY frequency DESC LIMIT 1 ) AND gender = 'M'
SELECT account_id FROM trans WHERE date LIKE "1998/%" AND amount < (SELECT avg(amount) FROM trans WHERE date LIKE "1998/%")
SELECT T1.type FROM card AS T1 JOIN disp AS T2 ON T1.disp_id = T2.disp_id JOIN account AS T3 ON T2.account_id = T3.account_id JOIN district AS T4 ON T3.district_id = T4.district_id WHERE T4.A10 > 8000 AND T4.A10 <= 9000 AND T3.frequency = 'Monthly' EXCEPT SELECT type FROM card
SELECT avg(T1.A8) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T2.date >= 1997 AND T1.A8 > 4000
SELECT T1.operation FROM trans AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.district_id = T3.district_id WHERE T3.client_id = 3356 AND T1.type = 'Withdrawal'
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A8 > 10000 AND T1.gender = 'F'
SELECT avg(T1.amount) , T2.gender , T1.date FROM loan AS T1 JOIN client AS T2 ON T1.account_id IN (SELECT account_id FROM disp AS T3 JOIN client AS T4 ON T3.client_id = T4.client_id WHERE T4.gender = 'M' AND T3.type = 'loan') WHERE T1.date = 1996 INTERSECT SELECT avg(T1.amount) , T2.gender , T1.date FROM loan AS T1 JOIN client AS T2 ON T1.account_id IN (SELECT account_id FROM disp AS T3 JOIN client AS T4 ON T3.client_id = T4.client_id WHERE T4.gender = 'M' AND T3.type = 'loan') WHERE T1.date = 1997
SELECT frequency , sum(amount) FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.account_id = 3 GROUP BY T1.frequency
SELECT count(*) FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id JOIN client AS T3 ON T2.district_id = T3.district_id WHERE T3.gender = 'M' AND T1.frequency = 'Weekly'
SELECT T2.account_id FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id WHERE T1.gender = 'F' ORDER BY T1.birth_date , T2.type LIMIT 1
SELECT avg(amount) FROM loan WHERE status = 'running'
SELECT T1.client_id , T1.gender , T1.birth_date , T2.card_id FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN card AS T3 ON T2.disp_id = T3.disp_id WHERE T3.type = 'High' INTERSECT SELECT client_id FROM disp WHERE type = 'Loan'
SELECT T1.account_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.date = 1993 INTERSECT SELECT T1.account_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id JOIN card AS T3 ON T3.disp_id IN (SELECT T3.disp_id FROM disp AS T3 JOIN client AS T4 ON T3.client_id = T4.client_id WHERE T4.birth_date > 1993)
SELECT account_id , frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A3 = 'east Bohemia' AND T1.date BETWEEN '1995' AND '2000'
