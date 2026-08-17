SELECT count(*) * 1.0 / count(*) FROM customers WHERE Currency = 'EUR' - customers WHERE Currency = 'CZK'
SELECT T1.CustomerID FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date LIKE "2012%" ORDER BY T2.Consumption LIMIT 1
SELECT avg(T2.Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Segment = 'SME' AND T2.Date LIKE "2013%"
SELECT avg(Consumption) - avg(Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' EXCEPT SELECT avg(Consumption) - avg(Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'EUR'
SELECT T1.Date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' GROUP BY T1.Date ORDER BY sum(T1.Consumption) DESC LIMIT 1
SELECT max(T2.Consumption) , T1.Date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE "2013%"
SELECT avg(T1.Consumption) - avg(T2.Consumption) , avg(T2.Consumption) - avg(T3.Consumption) , avg(T3.Consumption) - avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "CZK" AND T2.Segment = "SME" INTERSECT SELECT avg(T1.Consumption) - avg(T2.Consumption) , avg(T2.Consumption) - avg(T3.Consumption) , avg(T3.Consumption) - avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "CZK" AND T2.Segment = "LAM" INTERSECT SELECT avg(T1.Consumption) - avg(T2.Consumption) , avg(T2.Consumption) - avg(T3.Consumption) , avg(T3.Consumption) - avg(T1.Consumption) FROM yearmonth AS T1 JOIN
SELECT Segment , max(Consumption) , min(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Date LIKE '2013%' INTERSECT SELECT Segment , max(Consumption) , min(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Date LIKE '2012%' GROUP BY Segment HAVING Segment = 'SME' INTERSECT SELECT Segment , max(Consumption) , min(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Date LIKE '2013%' EXCEPT SELECT Segment , max(Consumption) , min(Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Date LIKE '
SELECT sum(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date BETWEEN "2013-08-01" AND "2013-11-30"
SELECT count(*) FROM gasstations WHERE Country = 'Czech Republic' AND Segment = 'discount' - count(*) FROM gasstations WHERE Country = 'Slovakia' AND Segment = 'discount'
SELECT count(*) - 1 FROM customers WHERE Segment = 'SME' AND Currency = 'CZK'
SELECT count(*) * 100.0 / count(*) FROM yearmonth WHERE Consumption > 46.73 AND CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = 'LAM')
SELECT count(*) * 100.0 / count(*) FROM yearmonth WHERE Date LIKE "2012-02/%" AND Consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012%"
SELECT T2.Description FROM transactions_1k AS T1 JOIN products AS T2 ON T1.ProductID = T2.ProductID WHERE T1.Date LIKE "2013-09-%"
SELECT T2.Country FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.Date LIKE "2013-06%"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Consumption > 1000
SELECT T3.Description FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID JOIN products AS T3 ON T1.ProductID = T3.ProductID WHERE T2.Country = 'Czech Republic'
SELECT DISTINCT Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.ChainID = 11
SELECT count(*) FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.Country = 'Czech Republic' AND T2.Date > '2012/1/1'
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/24" AND T2.Time = "16:25:00"
SELECT T1.Segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/23" AND T2.Time = "21:20:00"
SELECT count(*) FROM transactions_1k WHERE Date = "2012/8/26" AND Time BETWEEN "8:00" AND "9:00" AND GasStationID IN (SELECT GasStationID FROM gasstations WHERE Country = "CZE")
SELECT T1.Currency FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012/8/24' AND T2.Consumption = 548.4
SELECT count(*) FROM customers WHERE Currency = 'EUR' AND CustomerID IN (SELECT CustomerID FROM yearmonth WHERE Date = '2012/8/25')
SELECT (Consumption - avg(Consumption)) / avg(Consumption) FROM yearmonth WHERE Date LIKE "2012/8/25"
SELECT avg(Case When Segment = "premium" Then 1 Else 0 End) FROM gasstations WHERE Country = "SVK"
SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.CustomerID = 38508 UNION SELECT sum(T3.Consumption) FROM yearmonth AS T3 JOIN customers AS T4 ON T3.CustomerID = T4.CustomerID WHERE T4.CustomerID = 38508 AND T3.Date LIKE "2012-01%"
SELECT T1.CustomerID , avg(T2.Price) , T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T1.CustomerID ORDER BY avg(T2.Price) DESC LIMIT 1
SELECT T2.Consumption FROM transactions_1k AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.ProductID = 5 AND T1.Price > 29.00 AND T2.Date LIKE "8/2012"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Angela" AND T1.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN major AS T3 ON T1.link_to_major = T3.major_id JOIN event AS T4 ON T4.event_id = T2.link_to_event WHERE T3.major_name = 'Student_Club' AND T4.event_name = 'Women''s Soccer' AND T1.t_shirt_size = 'medium'
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.position = 'Student_Club' AND T1.type = 'Meeting' GROUP BY T1.event_id HAVING count(*) > 10
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 EXCEPT SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = 'Fundraiser'
SELECT sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = 'Vice President'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = 'Illinois'
SELECT approved FROM expense WHERE expense_date = "2019-10-08"
SELECT avg(T1.cost) FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Elijah" AND T2.last_name = "Allen" AND T1.expense_date LIKE "9/%"
SELECT sum(T1.spent) - sum(T2.spent) FROM budget AS T1 JOIN event AS T3 ON T1.link_to_event = T3.event_id WHERE T3.type = 'Student_Club' AND T3.event_date LIKE "2019%" UNION SELECT sum(T1.spent) - sum(T2.spent) FROM budget AS T1 JOIN event AS T3 ON T1.link_to_event = T3.event_id WHERE T3.type = 'Student_Club' AND T3.event_date LIKE "2020%"
SELECT notes FROM event WHERE event_date = "2019/9/14" AND type = "Fundraiser"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.expense_description = "Post Cards, Posters" AND T1.event_date = "2019/8/20"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Brent" AND T1.last_name = "Thomason"
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "Business" AND T1.t_shirt_size = "Medium"
SELECT T2.department FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.position = 'President'
SELECT date_received FROM income WHERE amount = 10 AND link_to_member = (SELECT member_id FROM member WHERE first_name = "Connor" AND last_name = "Hilton")
SELECT count(*) FROM budget WHERE category = "Advertisement" AND event_status = "Yearly Kickoff" AND amount > (SELECT max(amount) FROM budget WHERE category = "Advertisement" AND event_status = "October Meeting")
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.category = "Pizzas"
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.phone = "809-555-3360"
SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Women's Soccer"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "School of Applied Sciences, Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.spent / T2.remaining DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(spent) FROM budget WHERE category = "Food"
SELECT T2.first_name , T2.last_name FROM attendance AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id GROUP BY T2.member_id HAVING count(*) > 7
SELECT T2.first_name , T2.last_name FROM budget AS T1 JOIN member AS T2 ON T1.link_to_event = T2.member_id WHERE T1.event_status = "Yearly Kickoff"
SELECT event_name FROM event ORDER BY cost ASC LIMIT 1
SELECT avg(cost) FROM expense WHERE expense_date LIKE "2020%"
SELECT source FROM income WHERE date_received LIKE "9/2019%" GROUP BY source ORDER BY sum(amount) DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Physics Teaching' AND T1.position = 'Student_Club'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = "Advertisement" ORDER BY T2.spent DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T3.event_id = T2.link_to_event WHERE T3.event_name = "Women's Soccer" AND T1.first_name = "Maya" AND T1.last_name = "Mclean"
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "September Speaker"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.spent - T2.remaining DESC LIMIT 1
SELECT sum(T1.cost) , T1.approved FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'October Meeting'
SELECT category FROM budget WHERE link_to_event = "April Speaker" ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v"
SELECT expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Sacha" AND T2.last_name = "Harrison"
SELECT category FROM budget WHERE link_to_event IN (SELECT event_id FROM event WHERE location = "MU 215")
SELECT T1.last_name , T2.department , T2.college FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Environmental Engineering'
SELECT category FROM budget WHERE link_to_event IN (SELECT event_id FROM event WHERE location = "MU 215" AND type = "Guest Speaker") AND spent = 0
SELECT avg(amount) FROM income WHERE source = 'Student_Club' AND link_to_member IN (SELECT member_id FROM member WHERE t_shirt_size = 'medium')
SELECT event_name FROM event WHERE type = "game" AND status = "closed" AND event_date BETWEEN "3/15/2019" AND "3/20/2020"
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member GROUP BY T2.link_to_member HAVING avg(T2.cost) > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "water" INTERSECT SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "veggie tray" INTERSECT SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = "supplies"
SELECT T2.first_name , T2.last_name , T1.amount FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T1.date_received = "9/9/2019"
SELECT count(*) , (count(*) - (SELECT count(*) FROM Patient WHERE Admission = 'Outpatient' AND SEX = 'M') ) FROM Patient WHERE SEX = 'M'
SELECT count(*) * 100.0 / count(*) FROM Patient WHERE SEX = 'F' AND Birthday > "1930-01-01"
SELECT count(*) , Admission FROM Patient WHERE Diagnosis = 'SLE' GROUP BY Admission
SELECT T1.Diagnosis , T2.Date FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.ID = 30609
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.LDH > 250
SELECT T1.ID , T1.Birthday FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.RVVT = 'Positive'
SELECT T1.ID , T1.SEX , T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 2
SELECT count(*) FROM Patient WHERE SEX = "F" AND Admission = "1997" AND First Date = "1997-01-01"
SELECT count(*) FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.Thrombosis = 1 AND T2.SEX = 'F' AND T1.Examination Date LIKE "1997%"
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.Date , T2.Birthday - T2.First Date FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = "SJS" ORDER BY T2.Birthday DESC LIMIT 1
SELECT SEX , COUNT(*) FROM Patient WHERE UA > 5 GROUP BY SEX
SELECT count(*) FROM Patient WHERE Birthday > "1990-01-01" AND Birthday < "1993-12-31"
SELECT T1.Description , T2.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID ORDER BY T2.HGB DESC LIMIT 1
SELECT aCL IgG FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = "SLE" AND T2.Birthday = "1994/2/19" AND T1.Examination Date = "1993/11/12"
SELECT (T1.T-CHO - T2.T-CHO) / T1.T-CHO FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Birthday = "1959/2/18" AND T1.Date LIKE "1981-11/%" INTERSECT SELECT (T1.T-CHO - T2.T-CHO) / T1.T-CHO FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Birthday = "1959/2/18" AND T1.Date LIKE "1981-12/%"
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date BETWEEN "1987/7/6" AND "1996/1/31" AND T2.GPT > 30 AND T2.ALB < 4
SELECT count(*) FROM Examination WHERE Thrombosis = 2 AND ANA Pattern = 'S' AND aCL IgM > (SELECT avg(aCL IgM) FROM Examination) * 1.2
SELECT T1.Description FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date LIKE "1991-10/%" AND T2.T-BIL BETWEEN 0.1 AND 0.2
SELECT avg(ALB) FROM Laboratory WHERE SEX = "F" AND PLT > 400 AND Diagnosis = "SLE"
SELECT count(*) FROM Patient WHERE SEX = "F" AND Diagnosis = "APS"
SELECT count(*) * 100.0 / (SELECT count(*) FROM Patient WHERE Birthday LIKE "1980%" AND Diagnosis = "RA") AND SEX = "F" FROM Patient
SELECT UA FROM Laboratory WHERE ID = 57266 AND UA BETWEEN 200.0 AND 400.0
SELECT ID FROM Laboratory WHERE GPT > 40 INTERSECT SELECT ID FROM Patient WHERE SEX = 'M'
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 40 ORDER BY T1.Birthday
SELECT ID , SEX , Birthday FROM Patient WHERE ID IN (SELECT ID FROM Laboratory WHERE UN BETWEEN 14 AND 20)
SELECT SEX , AVG(T-BIL) FROM Laboratory GROUP BY SEX HAVING AVG(T-BIL) NOT BETWEEN 0.1 AND 1.2
SELECT avg(T1.Birthday) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.T-CHO > 200
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.TG > 150 AND T2.Birthday < "1970-01-01"
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday BETWEEN "1936-01-01" AND "1956-12-31" AND T1.SEX = "M" AND T2.CPK > 190
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU < 70 OR T2.GLU > 100 INTERSECT SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.T-CHO BETWEEN 150 AND 200
SELECT T1.ID , T1.Description FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID ORDER BY T2.RBC LIMIT 1
SELECT T1.ID , T1.SEX FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Diagnosis = 'SLE' AND T2.HGB = 'normal' ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.ID , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.HCT > 40 INTERSECT SELECT T1.ID , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.HCT > 40 GROUP BY T1.ID HAVING COUNT(*) >= 2
SELECT count(*) , avg(PLT) FROM Laboratory WHERE PLT < 150000 UNION SELECT count(*) , avg(PLT) FROM Laboratory WHERE PLT > 400000
SELECT * FROM Laboratory WHERE Date LIKE "1984%" AND PLT BETWEEN 150000 AND 450000 AND HGB < 50
SELECT count(*) FROM Patient WHERE Birthday < "1968-01-01" AND SEX = "F" AND PT > 12.0
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = 'M' AND T1.WBC = 'normal' AND T1.FG != 'normal'
SELECT count(*) FROM Laboratory WHERE IGG > 1000
SELECT count(*) FROM Laboratory WHERE IGG = "normal" AND CRP = "symptoms"
SELECT count(*) FROM Laboratory WHERE Date > "1990/1/1" AND IGA = "Normal"
SELECT Diagnosis FROM Examination WHERE aCL IgM > 100 GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CRP != "Normal" EXCEPT SELECT count(*) FROM Laboratory WHERE CRP != "Normal" AND CRP != "Missing"
SELECT count(*) FROM Laboratory WHERE CRE > 110 AND Birthday < "1970-01-01"
SELECT count(*) FROM Laboratory WHERE RNP = "Normal" INTERSECT SELECT count(*) FROM Patient WHERE Admission = "Yes"
SELECT count(*) FROM Examination WHERE LAC = 'Normal' AND Thrombosis = 0
SELECT count(*) FROM Examination WHERE LAC = "Normal" AND Symptoms = "None" AND SEX = "F"
SELECT count(*) FROM Laboratory WHERE CENTROMEA = 'Normal' AND SSB = 'Normal' AND SEX = 'M'
SELECT Birthday FROM Laboratory WHERE GOT > 40 INTERSECT SELECT Birthday FROM Patient ORDER BY Birthday ASC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CPK <= 240 AND TAT > 100
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = "2016" GROUP BY T1.league_id ORDER BY sum(T1.home_team_goal) + sum(T1.away_team_goal) DESC LIMIT 1
SELECT T2.team_short_name FROM Match AS T1 JOIN Team AS T2 ON T1.away_team_api_id = T2.team_api_id WHERE T1.season = "2010" AND T1.away_team_goal > T1.home_team_goal GROUP BY T2.id ORDER BY count(*) DESC LIMIT 1
SELECT team_api_id FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = "2016" AND T1.goal = "Draw" GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 1
SELECT T1.birthday FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T2.date BETWEEN "2013" AND "2015"
SELECT T2.name , count(*) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed BETWEEN 50 AND 60
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.date LIKE "2012%" AND T2.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date LIKE "2012%")
SELECT count(*) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.birthday BETWEEN "1987-01-01" AND "1992-12-31" AND T2.preferred_foot = "Left"
SELECT avg(T1.long_shots) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 ORDER BY T2.heading_accuracy DESC LIMIT 10
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = "2009/2010" AND T1.home_team_goal > T1.away_team_goal
SELECT player_name FROM Player WHERE birthday LIKE "1970-10-%"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date LIKE "2011%"
SELECT avg(home_team_goal) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id JOIN Country AS T3 ON T2.country_id = T3.id WHERE T3.name = 'Poland' AND T1.season = '2010/2011'
SELECT avg(T1.finishing) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.height DESC LIMIT 1
SELECT avg(overall_rating) FROM Player_Attributes WHERE date BETWEEN "2010-01-01" AND "2015-12-31" AND potential > 170
SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Abdou Diallo" UNION SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Appindangoye"
SELECT player_name FROM Player WHERE birthday < (SELECT birthday FROM Player WHERE player_name = 'Aaron Lennon')
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE attacking_work_rate = 'Left' AND defensive_work_rate = 'Stay'
SELECT count(*) FROM Player AS T1 JOIN Team_Attributes AS T2 ON T1.id = T2.id WHERE T1.birthday LIKE "1986%" AND T2.defenceAggression = 1 AND T2.chanceCreationPassing = 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T2.name = 'Belgium Jupiler League' AND T1.season = "2009" AND T1.date LIKE "April"
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = "2008/2009" GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.overall_rating) - avg(T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ariel Borysiuk" UNION SELECT avg(T1.overall_rating) - avg(T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Paulin Puel"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , chanceCreationPassingClass FROM Team_Attributes WHERE team_fifa_api_id = 1000
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.date = "2016/6/23" AND T2.overall_rating = 77 ORDER BY T1.birthday LIMIT 1
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Mooy" AND T1.date = "2016/2/4"
SELECT attacking_work_rate FROM Player_Attributes WHERE date = "2015/5/1" AND player_api_id = 1000
SELECT date FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Kevin Constant" AND crossing = (SELECT max(crossing) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Kevin Constant")
SELECT buildUpPlayPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_short_name = "FC Lorient" AND T1.date = "2010/2/22"
SELECT defenceAggressionClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_short_name = "Hannover 96" AND T1.date = "2015/9/10"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date BETWEEN "2007/2/22" AND "2016/4/21"
SELECT avg(T1.overall_rating) - avg(T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Landon Donovan" AND T1.date = "2013/7/12" UNION SELECT avg(T1.overall_rating) - avg(T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Jordan Bowery" AND T1.date = "2013/7/12"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 3
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_1 INTERSECT SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_2
SELECT T1.team_short_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.chanceCreationPassingClass = 'Safe'
SELECT count(*) FROM Player WHERE birthday LIKE "199%" AND player_name LIKE "%Aaron%"
SELECT jumping FROM Player_Attributes WHERE player_api_id = 6 EXCEPT SELECT jumping FROM Player_Attributes WHERE player_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE potential = (SELECT min(potential) FROM Player_Attributes) AND preferred_foot = 'Right'
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = 'L' AND attacking_work_rate = 'Advanced' AND crossing = (SELECT max(crossing) FROM Player_Attributes WHERE preferred_foot = 'L' AND attacking_work_rate = 'Advanced')
SELECT home_team_goal , away_team_goal FROM Match WHERE date = "2008-09-24" AND league_id = (SELECT id FROM League WHERE name = "Belgian Jupiler League")
SELECT buildUpPlaySpeedClass FROM Team_Attributes WHERE team_fifa_api_id = 100
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = "2015-2016" GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 4
SELECT T1.team_long_name FROM Team AS T1 JOIN Match AS T2 ON T1.team_api_id = T2.away_team_api_id GROUP BY T2.away_team_api_id ORDER BY sum(T2.away_team_goal) DESC LIMIT 1
SELECT player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT count(*) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height < 180 AND T2.strength > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 20 AND T2.lap = 1
SELECT T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 19 AND T2.lap = (SELECT max(lap) FROM lapTimes WHERE raceId = 19)
SELECT name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = 'Germany'
SELECT lat , lng FROM circuits WHERE country = 'Australia'
SELECT lat , lng FROM circuits WHERE name = "Abu Dhabi Grand Prix"
SELECT q1 FROM qualifying WHERE raceId = 354 AND driverId = (SELECT driverId FROM drivers WHERE forename = "Bruno" AND surname = "Senna")
SELECT number FROM qualifying WHERE q3 = "0:01:54" AND raceId = 903
SELECT count(*) FROM results AS T1 JOIN status AS T2 ON T1.statusId = T2.statusId WHERE T2.status = 'DNQ' AND T1.raceId IN (SELECT raceId FROM races WHERE name = 'Bahrain Grand Prix' AND year = 2007)
SELECT T1.forename , T1.surname , T1.dob FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 592 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.url FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.time = "0:01:27" AND T2.raceId = 161
SELECT lat , lng FROM circuits WHERE name = 'Malaysian Grand Prix'
SELECT T2.url FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId WHERE T1.raceId = 9 ORDER BY T1.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.q3 = "0:01:33" AND T2.position = 45
SELECT T1.url FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year WHERE T2.round = 901
SELECT T1.forename , T1.surname , T1.dob FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 872 ORDER BY T1.dob LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId ORDER BY T2.fastestLapSpeed DESC LIMIT 1
SELECT (fastestLapSpeed - (SELECT max(fastestLapSpeed) FROM results WHERE raceId = (SELECT raceId FROM results WHERE position = 853))) FROM results WHERE position = 853
SELECT T1.code , T1.surname , T2.laps / T2.positionOrder FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId IN (SELECT raceId FROM races WHERE date = "1983/7/16")
SELECT name FROM races ORDER BY date LIMIT 1
SELECT T1.forename , T1.surname , T2.points FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId ORDER BY T2.points DESC LIMIT 1
SELECT T1.driverRef , T2.name FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.milliseconds LIMIT 1
SELECT avg(T1.time) FROM lapTimes AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T1.driverId = T3.driverId WHERE T3.forename = 'Lewis' AND T3.surname = 'Hamilton' AND T2.name = 'Malaysian Grand Prix' AND T2.year = 2009
SELECT count(*) * 100.0 / (SELECT count(*) FROM races) FROM races AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.forename = 'Lewis' AND T2.surname = 'Hamilton' AND T1.year >= 2010 AND T1.position != 1
SELECT T1.surname , T1.nationality , max(T3.points) FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Monaco Grand Prix' GROUP BY T1.driverId ORDER BY max(T3.points) DESC LIMIT 1
SELECT dob , forename , surname FROM drivers WHERE nationality = 'Japanese' ORDER BY dob DESC LIMIT 1
SELECT T1.name , T2.name , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T1.year = 2005 AND T1.date LIKE "9/%"
SELECT T2.name FROM drivers AS T1 JOIN races AS T2 ON T1.driverId = T2.driverId WHERE T1.forename = 'Alex' AND T1.surname = 'Yoong' AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN lapTimes AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.code = 'MS' AND T2.fastestLap = 1
SELECT T1.name , T2.points FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = 'Lewis' AND T3.surname = 'Hamilton' ORDER BY T1.date LIMIT 1
SELECT count(*) * 100.0 / (SELECT count(*) FROM races WHERE name LIKE '%European Grand Prix%') FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = 'Germany'
SELECT lat , lng FROM circuits WHERE name = 'Silverstone'
SELECT circuitRef FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob DESC LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Canadian Grand Prix' AND T3.year = 2007 AND T2.position = 1
SELECT T1.name FROM races AS T1 JOIN driverStandings AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = 'Lewis' AND T3.surname = 'Hamilton' ORDER BY T2.position LIMIT 1
SELECT max(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.circuitId = (SELECT circuitId FROM circuits WHERE name = 'Spanish Grand Prix') AND T2.year = 2009
SELECT rank FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Chinese Grand Prix' AND T2.year = 2008 AND T1.driverId = (SELECT driverId FROM drivers WHERE forename = 'Lewis' AND surname = 'Hamilton')
SELECT time FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = 'Australian Grand Prix' AND T1.position = 2
SELECT count(DISTINCT driverId) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = 'Chinese Grand Prix'
SELECT (1 - T1.points/T2.points) * 100 FROM driverStandings AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = 'Australian Grand Prix' ORDER BY T1.position LIMIT 1
SELECT count(*) FROM circuits WHERE location = "Adelaide" AND country = "Australia"
SELECT max(T2.points) FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T1.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 291 AND T2.points = 0
SELECT count(*) FROM constructorStandings AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId WHERE T2.nationality = 'Japan' AND T1.points = 0
SELECT avg(T2.laps) , avg(T2.fastestLap) FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.nationality = 'Japanese' AND T1.year BETWEEN 2007 AND 2009
SELECT avg(T1.milliseconds) , T2.year FROM lapTimes AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year < 1975
SELECT T1.fastestLap FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2009 AND T1.position = 1
SELECT avg(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Spanish Grand Prix' AND T2.year = 2009
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.dob < "1985-01-01" AND T2.lap > 50
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = 'French' AND T2.time < '02:00:00'
SELECT code FROM drivers WHERE nationality = 'American'
SELECT code FROM drivers ORDER BY dob DESC LIMIT 3
SELECT driverRef FROM drivers WHERE nationality = "GER" ORDER BY dob LIMIT 1
SELECT driverId , code FROM drivers WHERE dob = "1971-01-01" INTERSECT SELECT driverId , code FROM drivers JOIN lapTimes ON drivers.driverId = lapTimes.driverId ORDER BY lapTimes.milliseconds LIMIT 1
SELECT count(*) FROM results WHERE position = "DNQ" AND laps >= 50 AND laps <= 100
SELECT count(*) , location , lat , lng FROM circuits WHERE country = 'Austria' GROUP BY location
SELECT T1.year , T3.name , T3.date , T3.time FROM races AS T1 JOIN drivers AS T2 JOIN qualifying AS T3 ON T1.raceId = T3.raceId AND T3.driverId = T2.driverId ORDER BY T2.dob DESC LIMIT 1
SELECT T1.forename , T1.surname , T1.dob FROM drivers AS T1 JOIN pitStops AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = 'Germany' GROUP BY T1.driverId ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.forename , T1.surname , T2.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Canadian Grand Prix' AND T3.year = 2008 AND T2.position = 1
SELECT T2.url FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T3.year = 2009 AND T3.name = 'Singapore Grand Prix' ORDER BY T1.points DESC LIMIT 1
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.superhero_name = '3-D Man'
SELECT T3.points , T2.name , T2.nationality FROM races AS T1 JOIN constructorResults AS T2 ON T1.raceId = T2.raceId JOIN constructors AS T3 ON T2.constructorId = T3.constructorId WHERE T1.year BETWEEN 1980 AND 2010 AND T1.name = 'Monaco Grand Prix' ORDER BY T2.points DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T3.raceId = T2.raceId JOIN circuits AS T4 ON T4.circuitId = T3.circuitId WHERE T4.name = 'Marina Bay Street Circuit' AND T3.year = 2008 AND T2.position = 1
SELECT T1.forename , T1.surname , T1.nationality , T2.name FROM drivers AS T1 JOIN races AS T2 ON T1.driverId = T2.driverId ORDER BY T1.dob DESC LIMIT 1
SELECT count(*) FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.nationality = 'Canadian' AND T1.raceId = (SELECT raceId FROM races WHERE name = 'Canadian Grand Prix')
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.milliseconds LIMIT 20
SELECT T1.lap , T1.time FROM lapTimes AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN circuits AS T3 ON T2.circuitId = T3.circuitId WHERE T3.country = 'Italy'
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T3.power_name = 'Super Strength' AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN colour AS T4 ON T1.eye_colour_id = T4.id WHERE T4.colour = "Blue" AND T3.power_name = "Agility"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "blond"
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' ORDER BY T1.height_cm DESC
SELECT T1.superhero_name , T2.colour FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics') ORDER BY T2.id DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id JOIN publisher AS T4 ON T1.publisher_id = T4.id WHERE T4.publisher_name = 'Marvel' AND T3.power_name = 'Super Strength'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.height_cm DESC LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T2.colour = 'Gold' AND T3.publisher_name = 'Marvel Comics'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'intelligence' ORDER BY T2.attribute_value ASC LIMIT 1
SELECT T2.race FROM superhero AS T1 JOIN race AS T2 ON T1.race_id = T2.id WHERE T1.superhero_name = 'Copycat'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'Durability' AND T2.attribute_value < 50
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T3.power_name = 'Death touch'
SELECT count(*) FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'strength' AND T2.attribute_value = 100 AND T1.gender_id = (SELECT id FROM gender WHERE gender = 'Female')
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.alignment_id = 1 GROUP BY T1.publisher_name
SELECT T1.publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id GROUP BY T1.id HAVING T1.publisher_name = 'DC' OR T1.publisher_name = 'Marvel Comics'
SELECT publisher_id FROM superhero WHERE superhero_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(T1.weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Female'
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T1.gender_id = (SELECT id FROM gender WHERE gender = 'Male')
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id = "null"
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.race_id = (SELECT id FROM race WHERE race = 'Human')
SELECT count(*) * 100.0 / (SELECT count(*) FROM superhero WHERE height_cm BETWEEN 150 AND 180) FROM superhero WHERE publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT T1.superhero_name FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Male' AND T1.weight_kg > (SELECT avg(weight_kg) FROM superhero WHERE gender_id = 1) * 0.79
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T2.hero_id = 1
SELECT count(*) FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T1.power_name = 'Stealth'
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T3.id = T2.attribute_id WHERE T3.attribute_name = 'strength' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Dark Horse Comics' ORDER BY T1.weight_kg DESC LIMIT 1
SELECT T1.colour , T2.colour , T3.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id JOIN superhero AS T3 ON T3.id = T2.id AND T3.skin_colour_id = T2.skin_colour_id JOIN gender AS T4 ON T2.gender_id = T4.id JOIN publisher AS T5 ON T2.publisher_id = T5.id WHERE T4.gender = 'Female' AND T5.publisher_name = 'Dark Horse Comics'
SELECT T1.superhero_name , T4.publisher_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id JOIN colour AS T4 ON T1.skin_colour_id = T4.id WHERE T2.colour = T3.colour AND T3.colour = T4.colour
SELECT count(*) * 100.0 / (SELECT count(*) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = "Female")) AND eye_colour_id = (SELECT id FROM colour WHERE colour = "Blue")
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = 'Amazo'
SELECT T1.height_cm FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'Amber'
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "Black" AND T3.colour = "Black"
SELECT T1.superhero_name FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = 'neutral'
SELECT count(*) FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T1.attribute_name = 'strength' AND T2.attribute_value = (SELECT max(attribute_value) FROM hero_attribute AS T3 JOIN attribute AS T4 ON T3.attribute_id = T4.id WHERE T4.attribute_name = 'strength')
SELECT count(*) * 100.0 / (SELECT count(*) FROM superhero) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T1.gender_id = (SELECT id FROM gender WHERE gender = 'Female') AND T2.publisher_name = 'Marvel Comics'
SELECT weight_kg FROM superhero WHERE full_name = "Emil Blonsky" - weight_kg FROM superhero WHERE full_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T2.power_name FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id JOIN superhero AS T3 ON T1.hero_id = T3.id WHERE T3.superhero_name = 'Abomination'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T3.power_name = 'Speed'
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = "3-D Man"
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = "blue" AND T3.colour = "brown"
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Hawkman" INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Karate Kid" INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Speedy"
SELECT count(*) * 100.0 / (SELECT count(*) FROM superhero) FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = "blue")
SELECT count(*) , gender_id FROM superhero GROUP BY gender_id
SELECT T2.colour FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T1.full_name = "Karen Beecher-Duncan"
SELECT count(*) - count(*) FROM superhero WHERE weight_kg = "null"
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.skin_colour_id = T2.id WHERE T2.colour = 'green' AND T1.alignment_id IN (SELECT id FROM alignment WHERE alignment = 'villain')
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T3.id = T2.power_id WHERE T3.power_name = 'Control wind' ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T4.id = T3.power_id WHERE T4.power_name = 'Phoenix Force'
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'DC' - count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics'
SELECT Reputation FROM users WHERE DisplayName = 'Harlan' INTERSECT SELECT Reputation FROM users WHERE DisplayName = 'Jarrod Dixon'
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011%"
SELECT count(*) FROM users WHERE LastAccessDate > "2014/9/1"
SELECT OwnerDisplayName FROM posts WHERE Title = "Eliciting priors from experts"
SELECT count(*) FROM posts WHERE OwnerUserId = (SELECT Id FROM users WHERE DisplayName = 'csgillespie' )
SELECT T2.DisplayName FROM posts AS T1 JOIN users AS T2 ON T1.LastEditorUserId = T2.Id WHERE T1.Title = 'Examples for teaching: Correlation does not mean causation'
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Age > 30 AND T1.Score > 19
SELECT T1.Body FROM posts AS T1 JOIN tags AS T2 ON T2.ExcerptPostId = T1.Id WHERE T2.TagName = "bayesian"
SELECT avg(T2.Score) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = 'csgillespie'
SELECT count(*) * 100.0 / count(*) FROM posts WHERE Score > 5 AND OwnerUserId IN (SELECT Id FROM users WHERE Age > 30)
SELECT T2.FavoriteCount FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.UserId = 3025 AND T1.CreationDate LIKE "2014/4/23 20:29:39"
SELECT T1.Score FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.CreationDate = "2013-07-12 09:08:18" AND T2.Id = 23853
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT count(*) FROM posts WHERE OwnerUserId = 24 UNION SELECT count(*) FROM votes WHERE UserId = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT UserDisplayName FROM comments WHERE Text = 'thank you user93!'
SELECT T2.Reputation FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = 'Understanding what Dassault iSight is doing?'
SELECT OwnerDisplayName FROM posts WHERE Title = 'Open source tools for visualizing multi-dimensional data'
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T2.PostId = T3.Id WHERE T3.Title LIKE '%variance%' AND T2.BountyAmount = 50
SELECT T1.Title , T2.Comment , avg(T1.ViewCount) FROM posts AS T1 JOIN postHistory AS T2 ON T1.Id = T2.PostId JOIN tags AS T3 ON T1.Tags LIKE '%,%' WHERE T3.TagName = 'humor' GROUP BY T1.Id
SELECT count(*) FROM badges GROUP BY UserId HAVING count(*) > 5
SELECT T1.Id FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T1.Id HAVING count(*) <= 1 INTERSECT SELECT T1.Id FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T1.Id HAVING T2.ViewCount >= 1000
SELECT (count(*) FROM badges WHERE Date LIKE "2010%" ) - (count(*) FROM badges WHERE Date LIKE "2011%" )
SELECT avg(T1.UpVotes) , avg(T2.Age) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T2.OwnerUserId HAVING count(*) > 10
SELECT avg(BountyAmount) FROM votes WHERE CreationDate LIKE "2010%" UNION SELECT avg(BountyAmount) FROM votes WHERE CreationDate LIKE "2011%"
SELECT T1.Id FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'slashnick' ORDER BY T1.AnswerCount DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Harvey Motulsky' INTERSECT SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Noah Snyder'
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T2.OwnerUserId = 10000000 AND T2.CommentCount = 0
SELECT count(*) * 100.0 / sum(count(*)) FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T2.Tags LIKE '%R%'
SELECT avg(T1.ViewCount) - avg(T2.ViewCount) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Mornington' EXCEPT SELECT avg(T1.ViewCount) - avg(T2.ViewCount) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Amos'
SELECT avg(T1.Count) FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T2.AnswerCount <= 2 AND T2.CreaionDate LIKE "2010%"
SELECT CreationDate FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = 'chl' ORDER BY CreationDate LIMIT 1
SELECT T2.DisplayName FROM badges AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Name = 'Autobiographer' AND T1.Date = (SELECT min(Date) FROM badges WHERE Name = 'Autobiographer')
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.Location = "United Kingdom" AND T2.FavoriteCount >= 4
SELECT Id , Title FROM posts WHERE OwnerDisplayName = 'Harvey Motulsky' ORDER BY ViewCount DESC LIMIT 1
SELECT Id , OwnerDisplayName FROM posts WHERE CreaionDate LIKE "2010%" ORDER BY Score DESC LIMIT 1
SELECT count(*) * 100.0 / (SELECT count(*) FROM posts) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Reputation > 1000 AND T2.CreationDate LIKE "2011%"
SELECT T2.ViewCount , T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Computer Game Datasets'
SELECT CommentCount FROM posts ORDER BY Score DESC LIMIT 1
SELECT T1.Text , T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT count(*) * 100.0 / count(*) FROM posts WHERE Score > 50 AND OwnerUserId = (SELECT OwnerUserId FROM posts ORDER BY Score DESC LIMIT 1)
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = 'sample'
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine, you win :)"
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) FROM comments WHERE Score = 0 AND PostId IN (SELECT PostId FROM posts WHERE CommentCount = 1)
SELECT count(*) * 100.0 / count(*) FROM comments WHERE Score BETWEEN 5 AND 10 JOIN users ON users.Id = comments.UserId WHERE users.UpVotes = 0
SELECT name FROM cards WHERE hasFoil = 1 AND hasNonFoil = 0
SELECT name FROM cards WHERE borderColor = "colorless" AND hasFoil = 0
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.rarity = 'Mythic' AND T2.format = 'Gladiator' AND T2.status = 'Banned'
SELECT status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'Artifact' AND T2.otherFaceIds = "null" AND T1.format = 'Vintage'
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = 'Commander' AND T1.power = 'Unknown'
SELECT T1.text , T1.uuid FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.artist = "Stephen Daniel"
SELECT T1.name , T1.artist , T1.isPromo FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM set_translations WHERE language = "zh-Hans"
SELECT count(*) FROM cards WHERE power = 'T'
SELECT borderColor FROM cards WHERE asciiName = "Ancestor's Chosen"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) * 100.0 / count(*) FROM cards WHERE borderColor = "borderless"
SELECT count(*) FROM cards WHERE isStorySpotlight = 1 AND language = "French"
SELECT count(*) FROM cards WHERE originalType = "Summon - Angel" AND subtypes != "Angel"
SELECT id FROM cards WHERE duelDeck = "a"
SELECT count(*) FROM cards WHERE borderColor = "White" AND uuid IN (SELECT uuid FROM legalities WHERE status = "Banned")
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = 'Artifact' AND T2.language = 'foreign' AND T1.colorIdentity = 'Black'
SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "black" AND availability = "paper" INTERSECT SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "black" AND availability = "mtgo"
SELECT id FROM cards WHERE isStorySpotlight = 1 AND isTextless = 0
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = "pt-BR" AND T2.block = "Commander"
SELECT DISTINCT T2.type FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = "german"
SELECT count(*) FROM cards WHERE power = "Unknown" AND text LIKE "%triggered ability%"
SELECT count(*) FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.text = "This is a triggered mana ability." AND T2.type = "Sorcery" AND T2.otherFaceIds = "null"
SELECT T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = 'Creature' AND T1.layout = 'Normal' AND T1.borderColor = 'Black' AND T1.artist = 'Matthew D. Wilson' AND T2.language = 'French'
SELECT T2.language FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.block = 'Ravnica' AND T1.totalSetSize = 180
SELECT count(*) FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = 'Commander' AND T2.hasContentWarning = 0
SELECT count(*) FROM cards WHERE power = "null" INTERSECT SELECT count(*) FROM foreign_data WHERE language = "fr"
SELECT T1.language FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.multiverseId = 149934
SELECT count(*) FROM cards WHERE layout != "Normal" AND text = "No text box"
SELECT T2.language FROM set_translations AS T1 JOIN set_translations AS T2 ON T1.setCode = T2.setCode JOIN sets AS T3 ON T3.code = T1.setCode WHERE T3.name = 'Archenemy' AND T3.code = 'ARC'
SELECT language FROM foreign_data WHERE text = "A Pedra Fellwar"
SELECT convertedManaCost FROM cards WHERE name = "Serra Angel" INTERSECT SELECT convertedManaCost FROM cards WHERE name = "Shrine Keeper"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = "Ancestor's Chosen"
SELECT T2.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Ancestor's Chosen" AND T1.language = "kor"
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Hauptset Zehnte Edition" AND T1.artist = "Adam Rex"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = 'Eighth Edition' AND T2.language = 'simplified chinese'
SELECT T1.isOnlineOnly FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Angel of Mercy"
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = "Ice Age" AND T1.language = "italian"
SELECT T2.isForeignOnly FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.name = "Adarkar Valkyrie"
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'italian' AND T1.baseSetSize < 100
SELECT artist FROM cards WHERE setCode = "Coldsnap" AND artist = "Jeremy Jarvis" OR artist = "Aaron Miller" OR artist = "Chippy"
SELECT count(*) FROM cards WHERE setCode = "Coldsnap" AND convertedManaCost > 5 AND power = "Unknown"
SELECT T1.flavorText FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Ancestor's Chosen" AND T1.language = "it"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.setCode = "Coldsnap"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = 'Coldsnap' ORDER BY T1.totalSetSize DESC LIMIT 1
SELECT count(*) * 100.0 / (SELECT count(*) FROM cards WHERE setCode = 'Coldsnap') FROM cards WHERE convertedManaCost = 7
SELECT count(*) * 100.0 / total FROM (SELECT count(*) FROM cards WHERE setCode = "Coldsnap" AND power = "Incredible") AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE setCode = "Coldsnap"
SELECT format , T1.uuid FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = 'Banned' GROUP BY format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name , T3.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = T1.setCode WHERE T3.name = 'Hour of Devastation'
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'kor' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'jpn'
SELECT frameVersion , T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.artist = 'Allen Williams' AND T2.status = 'banned'
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY COUNT(*) DESC LIMIT 1
SELECT avg(T1.element) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T3.bond_id = T2.bond_id WHERE T3.bond_type = "single" AND T1.element = "O"
SELECT avg(T1.label) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "single" AND T1.label LIKE "%carcinogenic%"
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "triple" INTERSECT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = "C"
SELECT count(*) * 100.0 / (SELECT count(*) FROM molecule) FROM atom WHERE element = 'C' AND molecule_id IN (SELECT molecule_id FROM bond WHERE bond_type = 'double')
SELECT element FROM atom WHERE atom_id IN (SELECT atom_id FROM connected WHERE bond_id = "TR004_8_9")
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = "double"
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'H' GROUP BY T2.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic') GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T2.bond_type FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id WHERE T1.atom_id = "TR004_8" AND T1.atom_id2 = "TR004_20"
SELECT count(*) FROM atom AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN connected AS T3 ON T3.bond_id = T2.bond_id WHERE T1.element = 'I' AND T2.bond_type = 'single' UNION SELECT count(*) FROM atom AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN connected AS T3 ON T3.bond_id = T2.bond_id WHERE T1.element = 'S' AND T2.bond_type = 'single'
SELECT count(*) * 100.0 / (SELECT count(*) FROM molecule WHERE label LIKE '%carcinogenic%') FROM atom WHERE element != 'F' AND molecule_id IN (SELECT molecule_id FROM molecule WHERE label LIKE '%carcinogenic%')
SELECT count(*) * 100.0 / (SELECT count(*) FROM bond WHERE bond_type = "triple") FROM molecule WHERE label LIKE "%carcinogenic%"
SELECT element FROM atom WHERE molecule_id = 'TR000' ORDER BY element LIMIT 3
SELECT avg(bond_type = "double") FROM bond WHERE molecule_id = "TR008"
SELECT count(*) * 100.0 / (SELECT count(*) FROM molecule) FROM molecule WHERE label LIKE '%carcinogenic%'
SELECT count(*) * 100.0 / (SELECT count(*) FROM atom WHERE molecule_id = 'TR206') FROM atom WHERE element = 'H' AND molecule_id = 'TR206'
SELECT T1.element , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR060'
SELECT bond_type , count(*) FROM bond WHERE molecule_id = 'TR010' GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1 UNION SELECT label , 'carcinogenic' FROM molecule WHERE molecule_id = 'TR010'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' INTERSECT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'C' ORDER BY T1.label LIMIT 3
SELECT count(*) FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.label = 'TR009' AND T2.atom_id = '12'
SELECT T1.bond_type , T3.atom_id , T4.atom_id2 FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id JOIN atom AS T4 ON T2.atom_id2 = T4.atom_id WHERE T1.bond_id = "TR001_6_9"
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT element FROM atom WHERE molecule_id = "TR004"
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element BETWEEN "C" AND "M"
SELECT T2.bond_type FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T1.atom_id = T3.atom_id JOIN atom AS T4 ON T2.bond_id = T4.atom_id2 WHERE T3.element = 'P' AND T4.element = 'N'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "double" GROUP BY T1.label ORDER BY count(*) DESC LIMIT 1
SELECT avg(T2.bond_id) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T1.element = 'iodine'
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = "Triple" AND T1.molecule_id = "TR041"
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = "Triple"
SELECT avg(T1.bond_type) FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label LIKE '%carcinogenic%'
SELECT count(*) FROM atom AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' AND T1.element = 'P' OR T1.element = 'Br'
SELECT avg(T1.element) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T3.bond_id = T2.bond_id WHERE T3.bond_type = "single" AND T1.element = "Cl"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T3.bond_id = T2.bond_id WHERE T3.bond_id = 'TR001_10_11'
SELECT avg(T1.element) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label LIKE '%carcinogenic%' AND T1.element = 'Cl'
SELECT T2.element FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id ORDER BY T1.label , T2.atom_id LIMIT 4
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'Hydrogen' AND T1.label = 'TR006' GROUP BY T1.label
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label NOT LIKE '%carcinogenic%' GROUP BY T1.molecule_id HAVING count(*) > 5
SELECT count(*) FROM satscores WHERE AvgScrMath > 400 AND Virtual = 'Y'
SELECT CDSCode FROM frpm WHERE Enrollment (K-12) > 500
SELECT max(T1.Percent (%) Eligible Free (Ages 5-17)) FROM frpm AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.NumGE1500 > 0.3
SELECT T1.CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.rtype = 'Write' AND T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite DESC
SELECT T1.School , T1.Street , T1.City FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17) > 30
SELECT T1.School Name FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode JOIN satscores AS T3 ON T2.CDSCode = T3.cds WHERE T1.Percent (%) Eligible Free (K-12) > 0.1 AND T3.NumGE1500 >= 1500
SELECT T1.FundingType FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.County = "Riverside" AND T2.AvgScrMath > 400
SELECT T1.School , T1.Street , T1.City , T1.Zip FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.District Type = 'High' AND T2.County = 'Monterey' AND T2.Free Meal Count (Ages 5-17) > 800
SELECT T1.School , T2.AvgScrWrite , T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.OpenDate > "1991-01-01" OR T1.ClosedDate < "2000-01-01"
SELECT T1.School , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Local' GROUP BY T1.DOCType HAVING avg(T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17)) > (SELECT avg(Enrollment (K-12) - Enrollment (Ages 5-17)) FROM frpm WHERE School Type = 'Local')
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 10
SELECT Percent (%) Eligible Free (K-12) FROM frpm WHERE County Code = 66 ORDER BY Free Meal Count (K-12) DESC LIMIT 5
SELECT T1.Street , T1.City , T1.Zip , T1.State FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode ORDER BY T2.IRC LIMIT 1
SELECT T1.AdmFName1 , T1.AdmLName1 FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.NumGE1500 = (SELECT max(NumGE1500) FROM satscores)
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.OpenDate BETWEEN "1980-01-01" AND "1980-12-31" AND T2.City = "Fresno"
SELECT T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.District = 'Fresno Unified' ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Virtual = 1 GROUP BY T2.cds ORDER BY AVG(T2.AvgScrRead) DESC LIMIT 5
SELECT T2.School , T1.AvgScrWrite FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.AdmFName1 = "Ricci" AND T2.AdmLName1 = "Ulrich"
SELECT T1.State FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.StatusType = 'Special' ORDER BY T2.Enrollment (K-12) DESC LIMIT 1
SELECT avg(1) FROM schools WHERE County = "Alameda" AND District = "Elementary School District" AND OpenDate LIKE "1980%"
SELECT count(*) FROM schools WHERE County = "Orange County" AND DistrictType = "Unified School District" / count(*) FROM schools WHERE County = "Orange County" AND DistrictType = "Elementary School District"
SELECT T1.Street , T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrMath DESC LIMIT 7
SELECT count(*) FROM frpm WHERE County Name = "Los Angeles" AND NSLP Provision Status = "Non-Charter" AND Percent (%) Eligible Free (K-12) < 0.18
SELECT count(*) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.School = 'State Special School' AND T2.City = 'Fremont' AND T1.Academic Year = '2014-2015'
SELECT T1.School Name , T2.Percent (%) Eligible FRPM (Ages 5-17) FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.County = "Los Angeles" AND T1.GSoffered = "K-9"
SELECT count(*) , County FROM schools WHERE Virtual = 1 GROUP BY County ORDER BY count(*) DESC LIMIT 2
SELECT gsoffered FROM schools ORDER BY Longitude DESC LIMIT 1
SELECT count(*) , City FROM schools WHERE Magnet = 1 AND GSoffered = 'K-8' GROUP BY City
SELECT T1.District Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT AdmEmail1 FROM schools WHERE County = "San Bernardino" AND City = "San Bernardino" AND OpenDate BETWEEN "2009-01-01" AND "2010-12-31" AND School = "City Unified" AND StatusType = "Public Intermediate/Middle School" UNION SELECT AdmEmail1 FROM schools WHERE County = "San Bernardino" AND City = "San Bernardino" AND OpenDate BETWEEN "2009-01-01" AND "2010-12-31" AND School = "City Unified" AND StatusType = "Unified School"
SELECT count(*) FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.frequency = 'Issuance' AND T2.type = 'Transaction' JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T3.A2 = 'East Bohemia'
SELECT count(*) FROM district WHERE A10 BETWEEN 6000 AND 10000
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'North Bohemia' AND T1.gender = 'M' AND T2.A10 > 8000
SELECT T1.account_id , T2.A10 , T2.A10 - (SELECT max(A10) FROM district) FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.frequency = 'F' ORDER BY T2.A10 DESC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.birth_date = (SELECT max(birth_date) FROM client) ORDER BY T1.account_id LIMIT 1
SELECT account_id FROM loan WHERE date LIKE "1997%" ORDER BY amount ASC LIMIT 1 UNION SELECT account_id FROM account WHERE frequency = 'weekly'
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.duration > 12 INTERSECT SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.amount = (SELECT max(amount) FROM loan AS T3 JOIN account AS T4 ON T3.account_id = T4.account_id WHERE T4.date LIKE "1993%" )
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id JOIN disp AS T3 ON T1.client_id = T3.client_id JOIN account AS T4 ON T4.account_id = T3.account_id WHERE T2.A2 = 'Sokolov' AND T1.gender = 'F' AND T1.birth_date < '1950-01-01'
SELECT T2.A2 FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'F' AND T1.birth_date = '1976/1/29'
SELECT T1.gender FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = "South Bohemia" GROUP BY T1.gender ORDER BY T2.A8 DESC LIMIT 1
SELECT (balance FROM trans WHERE account_id = (SELECT account_id FROM loan WHERE date = '1993/7/5' ORDER BY loan_id LIMIT 1) AND date = '1998/12/27') - (balance FROM trans WHERE account_id = (SELECT account_id FROM loan WHERE date = '1993/7/5' ORDER BY loan_id LIMIT 1) AND date = '1993/3/22')
SELECT avg(amount) FROM loan WHERE status = 'Paid'
SELECT count(*) * 100.0 / (SELECT count(*) FROM loan) FROM loan WHERE amount < 100000 AND status = 'Running'
SELECT T2.A2 , T2.A3 FROM loan AS T1 JOIN district AS T2 ON T2.district_id = T1.account_id WHERE T1.status = 'Running' INTERSECT SELECT T2.A2 , T2.A3 FROM loan AS T1 JOIN district AS T2 ON T2.district_id = T1.account_id WHERE T1.status = 'Default'
SELECT T2.A2 , count(*) FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.frequency = 'F' GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.date BETWEEN "1995-01-01" AND "1997-12-31" AND T1.amount >= 250000 AND T2.frequency = "monthly"
SELECT T1.A2 , T2.amount FROM district AS T1 JOIN trans AS T2 ON T1.district_id = T2.account_id WHERE T2.type = 'Withdrawal' AND T2.date LIKE "1996-01%" ORDER BY T2.amount DESC LIMIT 10
SELECT count(*) FROM account WHERE frequency = 'Running' AND district_id = 1
SELECT count(*) FROM client WHERE gender = 'M' AND district_id IN ( SELECT district_id FROM account WHERE date LIKE "1995%" ORDER BY count(*) DESC LIMIT 2 )
SELECT account_id FROM trans WHERE type = 'Credit Card' AND amount < (SELECT avg(amount) FROM trans WHERE type = 'Credit Card' AND date LIKE "1998/%")
SELECT T1.type FROM disp AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T2.district_id = T3.district_id WHERE T3.A10 BETWEEN 8000 AND 9000 EXCEPT SELECT type FROM disp WHERE type = 'Loan'
SELECT avg(A8) FROM district WHERE A8 > 4000 INTERSECT SELECT T1.A8 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T2.date LIKE "1997%"
SELECT amount FROM trans WHERE account_id = 3356 AND type = 'Withdrawal' AND operation = 'Cash'
SELECT count(*) * 100.0 / (SELECT count(*) FROM client) FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A16 > 10000) AND gender = 'F'
SELECT avg(T1.amount) - avg(T2.amount) FROM loan AS T1 JOIN account AS T3 ON T1.account_id = T3.account_id JOIN client AS T2 ON T3.account_id = T2.client_id WHERE T2.gender = 'M' AND T3.date BETWEEN "1996-01-01" AND "1997-12-31"
SELECT count(*) , sum(amount) FROM trans WHERE account_id = 3 AND type = 'debit'
SELECT count(*) FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN account AS T3 ON T2.account_id = T3.account_id WHERE T1.gender = 'M' AND T3.frequency = 'Weekly'
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' ORDER BY T2.birth_date DESC LIMIT 1
SELECT avg(amount) FROM loan WHERE status = 'Running'
SELECT T1.client_id , T2.A8 FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id JOIN disp AS T3 ON T3.client_id = T1.client_id WHERE T3.type = 'High' INTERSECT SELECT account_id FROM loan
SELECT T1.account_id , T3.A2 , T3.A3 FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T1.date LIKE "1993%" AND T2.date > T1.date
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'east Bohemia' AND T1.date BETWEEN "1995-01-01" AND "2000-12-31"
