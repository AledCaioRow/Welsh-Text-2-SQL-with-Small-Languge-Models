SELECT count(*) , Segment FROM customers WHERE Currency = 'EUR' UNION SELECT count(*) , Segment FROM customers WHERE Currency = 'CZK'
SELECT T1.CustomerID FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date LIKE "2012-%" ORDER BY T2.Consumption ASC LIMIT 1
SELECT avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE '2013%'
SELECT avg(Consumption) FROM yearmonth WHERE Date LIKE "2012%" AND Currency = "CZK" - avg(Consumption) FROM yearmonth WHERE Date LIKE "2012%" AND Currency = "EUR"
SELECT T1.Date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' GROUP BY T1.Date ORDER BY sum(T1.Consumption) DESC LIMIT 1
SELECT max(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE '2013%'
SELECT avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' AND T1.Date LIKE '2013%' AND T2.Segment = 'SME' GROUP BY T2.Segment HAVING count(*) = 1 UNION SELECT avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' AND T1.Date LIKE '2013%' AND T2.Segment = 'LAM' GROUP BY T2.Segment HAVING count(*) = 1 UNION SELECT avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' AND T1.Date LIKE '2013%' AND T2.Segment = 'KAM' GROUP BY T2.Segment HAVING count(*) =
SELECT T1.Segment , T1.Currency , T2.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date = '2012-12-31' INTERSECT SELECT T1.Segment , T1.Currency , T2.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date = '2013-12-31'
SELECT sum(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date LIKE "2013-08/%" UNION SELECT sum(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date LIKE "2013-09/%" UNION SELECT sum(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date LIKE "2013-10/%" UNION SELECT sum(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date LIKE "2013-11/%"
SELECT count(*) FROM gasstations WHERE Country = "Czech Republic" AND Segment = "Discount" EXCEPT SELECT count(*) FROM gasstations WHERE Country = "Slovakia" AND Segment = "Discount"
SELECT count(*) FROM customers WHERE Currency = 'CZK' AND Segment = 'SME' - count(*) FROM customers WHERE Currency = 'EUR' AND Segment = 'SME'
SELECT count(*) FROM yearmonth WHERE Consumption > 46.73 AND Segment = 'LAM'
SELECT count(*) FROM yearmonth WHERE Date LIKE "2012-02-%" AND Consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012-%"
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID WHERE T2.Date LIKE "09/%" AND T2.Date = "2013-09-01"
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Date LIKE "6/%"
SELECT count(*) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "EUR" AND T1.Consumption > 1000
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID JOIN gasstations AS T3 ON T2.GasStationID = T3.GasStationID WHERE T3.Country = 'Czech Republic'
SELECT Time FROM transactions_1k WHERE GasStationID IN (SELECT GasStationID FROM gasstations WHERE ChainID = 11)
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Country = "Czech Republic" AND T1.Date > "2012-01-01"
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/24" AND T2.Time = "16:25:00"
SELECT T1.Segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012/8/23 21:20:00'
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.Date = '2012-08-26' AND T1.Time BETWEEN '08:00' AND '09:00' AND T2.Country = 'CZE'
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID JOIN yearmonth AS T3 ON T2.CustomerID = T3.CustomerID WHERE T3.Date = '2012/8/24' AND T2.Amount = 548.4
SELECT count(*) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date = '2012-8-25' AND T2.Currency = 'EUR'
SELECT T1.Consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'USD' AND T1.Date = '2012-08-25' INTERSECT SELECT T1.Consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'USD' AND T1.Date = '2013-08-25'
SELECT Segment , COUNT(*) FROM gasstations WHERE Country = "SVK" AND Segment = "Premium" GROUP BY Segment
SELECT sum(Amount) FROM transactions_1k WHERE CustomerID = 38508 UNION SELECT sum(Consumption) FROM yearmonth WHERE Date LIKE "2012-01/%"
SELECT avg(T1.Price) , T2.Currency FROM transactions_1k AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T2.Currency ORDER BY sum(T1.Amount) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'USD' AND T1.Date LIKE '8/%' AND T1.Date < '2012-09-01' INTERSECT SELECT T1.Consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'USD' AND T1.Date LIKE '8/%' AND T1.Date >= '2012-09-01'
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Angela" AND T1.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Women''s Soccer' AND T1.t_shirt_size = 'M'
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = 'meeting' INTERSECT SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T2.link_to_member IN (SELECT link_to_member FROM attendance GROUP BY link_to_member HAVING count(*) > 10)
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T2.link_to_event HAVING count(*) > 20 EXCEPT SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = 'Fundraiser'
SELECT sum(T1.amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = 'Vice President'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = 'IL'
SELECT count(*) FROM expense WHERE expense_date LIKE "10/8/2019" AND approved = 'Y'
SELECT avg(T1.cost) FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Elijah" AND T2.last_name = "Allen" AND T1.expense_date LIKE "9/%" OR T1.expense_date LIKE "10/%"
SELECT sum(T1.amount) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_date LIKE "2019%" UNION SELECT sum(T1.amount) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_date LIKE "2020%"
SELECT notes FROM event WHERE event_date = "2019/9/14"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event JOIN expense AS T3 ON T2.budget_id = T3.link_to_budget WHERE T3.expense_description = 'Post Cards, Posters' AND T3.expense_date = '2019/8/20'
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Brent" AND T1.last_name = "Thomason"
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Business' AND T1.t_shirt_size = 'medium'
SELECT T2.department FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.position = "President"
SELECT T1.date_received FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Connor" AND T2.last_name = "Hilton"
SELECT count(*) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Yearly Kickoff" EXCEPT SELECT count(*) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "October Meeting"
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.category = "Pizza"
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.phone = "809-555-3360"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T1.event_name = 'Women''s Soccer'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "School of Applied Sciences, Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.amount LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.category = 'Food'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T2.link_to_member HAVING count(*) > 7
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Yearly Kickoff'
SELECT T1.event_id FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event ORDER BY T2.amount LIMIT 1
SELECT event_status FROM budget WHERE link_to_event = 'Yearly Kickoff' GROUP BY event_status
SELECT source FROM income WHERE date_received LIKE "9/%" GROUP BY source ORDER BY sum(amount) DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Physics Teaching' AND T1.position = 'Student_Club'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = 'advertisement' GROUP BY T1.event_id ORDER BY sum(T2.amount) DESC LIMIT 1
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Women''s Soccer' AND T1.first_name = 'Maya' AND T1.last_name = 'McLean'
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'September Speaker'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.event_status = 'closed' GROUP BY T1.event_id ORDER BY sum(T2.amount) DESC LIMIT 1
SELECT sum(T1.cost) , T1.expense_description FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'October Meeting' GROUP BY T1.expense_description
SELECT category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'April Speaker' ORDER BY T1.amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = 'rec4BLdZHS2Blfp4v' GROUP BY T1.member_id
SELECT expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Sacha" AND T2.last_name = "Harrison"
SELECT T2.type FROM location AS T1 JOIN event AS T2 ON T1.location_id = T2.location_id WHERE T1.location = "MU 215"
SELECT T1.last_name , T2.department , T2.college FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'environmental engineering'
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = "MU 215" INTERSECT SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = "Guest Speaker" AND T1.spent = 0
SELECT count(*) FROM member WHERE t_shirt_size = 'medium' AND email = 'Student_Club@hotmail.com'
SELECT event_name FROM event WHERE type = 'game' AND event_date BETWEEN '3/15/2019' AND '3/20/2020' AND status = 'closed'
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , T1.email , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'water' INTERSECT SELECT T1.first_name , T1.last_name , T1.email , T1.email , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'veggie tray' INTERSECT SELECT T1.first_name , T1.last_name , T1.email , T1.email , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'supplies'
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = '9/9/2019'
SELECT Admission , SEX FROM Patient GROUP BY Admission , SEX ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM Patient WHERE SEX = 'F' AND Birthday > '1930-12-31'
SELECT count(*) , Admission FROM Patient WHERE Diagnosis = 'SLE' GROUP BY Admission
SELECT T1.Description , T2.Date FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.ID = 30609
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.LDH > 200
SELECT ID , SEX , Birthday FROM Patient WHERE Admission = 'Positive'
SELECT ID , SEX , Diagnosis FROM Patient WHERE ID IN (SELECT ID FROM Examination WHERE Thrombosis = 1)
SELECT count(*) FROM Patient WHERE SEX = 'F' AND First Date = '1997'
SELECT count(*) FROM Patient WHERE SEX = 'F' AND Admission = '1997' AND Diagnosis = 'Thrombosis'
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday LIMIT 1
SELECT T1.Date , T2.Birthday FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Description = 'SJS' ORDER BY T1.Date LIMIT 1
SELECT count(*) FROM Patient WHERE UA != "Normal" AND SEX = 'M' / count(*) FROM Patient WHERE UA != "Normal" AND SEX = 'F'
SELECT count(*) FROM Patient WHERE Birthday < '1993-12-31' AND Birthday > '1990-12-31'
SELECT T1.Description , T2.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID ORDER BY T2.HGB DESC LIMIT 1
SELECT T2.aCL IgG FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.First Date = '1994/2/19' AND T1.Diagnosis = 'SLE'
SELECT T2.T-CHO FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday = '1959/2/18' AND T2.Date = '1981/11' INTERSECT SELECT T2.T-CHO FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday = '1959/2/18' AND T2.Date = '1981/12'
SELECT ID FROM Laboratory WHERE Date BETWEEN '1987-07-06' AND '1996-01-31' AND GPT > 30 AND ALB < 4
SELECT count(*) FROM Examination WHERE Thrombosis = 2 AND ANA Pattern = 'S' AND aCL IgM >= (SELECT avg(aCL IgM) FROM Examination)
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.First Date = '1991-10-01' AND T2.T-BIL BETWEEN 0.2 AND 1.2
SELECT avg(T1.ALB) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = 'F' AND T2.Diagnosis = 'SLE' AND T1.PLT > 400
SELECT count(*) FROM Patient WHERE SEX = 'F' AND Diagnosis = 'APS'
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday = '1980-01-01' AND T2.RA = 'RA' AND T1.SEX = 'F'
SELECT UA FROM Laboratory WHERE ID = 57266
SELECT ID FROM Patient WHERE SEX = 'M' INTERSECT SELECT ID FROM Laboratory WHERE GPT > 40
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GOT > 40 ORDER BY T1.Birthday ASC
SELECT ID , SEX , Birthday FROM Patient WHERE UN <= 120
SELECT T1.SEX , count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.T-BIL > 1.2 OR T2.T-BIL < 0.3 GROUP BY T1.SEX
SELECT avg(T1.Birthday) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.T-CHO > 250
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.TG > 150 AND T1.Birthday > '1973-01-01'
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday BETWEEN "1936-01-01" AND "1956-12-31" AND T1.SEX = "M" AND T2.CPK > 100
SELECT T1.ID , T1.SEX , T2.Date FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU NOT IN (50 , 100) AND T2.T-CHO BETWEEN 120 AND 240
SELECT T1.ID , T2.Birthday FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.RBC < 3.5
SELECT ID , SEX FROM Patient WHERE Diagnosis = 'SLE' AND HGB > 12 ORDER BY Birthday DESC LIMIT 1
SELECT T1.ID , T2.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID GROUP BY T1.ID HAVING count(*) >= 2 AND T2.HCT > 40
SELECT count(*) , PLT FROM Laboratory WHERE PLT < 300 UNION SELECT count(*) , PLT FROM Laboratory WHERE PLT > 500
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.Date LIKE "1984%" AND T1.Birthday < '1984-12-31' AND T2.PLT = 15000
SELECT count(*) , avg(T1.SEX) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday < '1968-01-01' AND T2.PT > 12.5 GROUP BY T1.SEX
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.WBC <= 11.0 AND T2.FG != "normal"
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGG > 1000
SELECT count(*) FROM Patient WHERE ID IN (SELECT ID FROM Laboratory WHERE IGG = 1000) AND Symptoms = 'Yes'
SELECT count(*) FROM Patient WHERE Admission > '1990-01-01' AND ID NOT IN (SELECT ID FROM Laboratory WHERE IGA < 100)
SELECT Diagnosis FROM Patient WHERE ID IN (SELECT ID FROM Laboratory WHERE IGM != 100) GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM Patient WHERE ID NOT IN (SELECT ID FROM Laboratory WHERE CRP = 'Abnormal')
SELECT count(*) FROM Patient WHERE ID IN ( SELECT ID FROM Laboratory WHERE CRE > 1.2 ) AND Birthday < '1970-01-01'
SELECT count(*) FROM Patient WHERE ID IN ( SELECT ID FROM Laboratory WHERE RNP = 'Negative' ) AND Admission = 'Yes'
SELECT count(*) FROM Patient WHERE ID NOT IN ( SELECT ID FROM Examination WHERE SM = 'Normal' INTERSECT SELECT ID FROM Examination WHERE Thrombosis = 1 )
SELECT count(*) FROM Patient WHERE ID NOT IN (SELECT ID FROM Laboratory WHERE SSA = 'Positive') AND SEX = 'F' AND ID NOT IN (SELECT ID FROM Examination WHERE Symptoms = 'Yes')
SELECT count(*) FROM Patient WHERE ID NOT IN (SELECT ID FROM Laboratory WHERE CENTROMEA = 'Positive' OR SSA = 'Positive') AND SEX = 'M'
SELECT T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GOT != 40
SELECT count(*) FROM Patient WHERE CPK BETWEEN 20 AND 190 AND ID NOT IN (SELECT ID FROM Laboratory WHERE CPK > 190)
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = 2016 GROUP BY T1.league_id ORDER BY sum(T1.home_team_goal) + sum(T1.away_team_goal) DESC LIMIT 1
SELECT T1.team_long_name FROM Team AS T1 JOIN Match AS T2 ON T1.team_api_id = T2.away_team_api_id JOIN League AS T3 ON T3.id = T2.league_id JOIN Country AS T4 ON T4.id = T3.country_id WHERE T4.name = 'Scotland' AND T2.season = 2010 GROUP BY T2.away_team_api_id ORDER BY count(*) DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 AND T2.home_team_goal = T2.away_team_goal
SELECT sprint_speed FROM Player_Attributes WHERE date BETWEEN '2013-01-01' AND '2015-12-31' AND sprint_speed >= 97
SELECT T1.name , count(*) FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed BETWEEN 50 AND 60
SELECT T2.team_long_name FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.date = "2012" AND T1.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date = "2012")
SELECT count(*) , player_name FROM Player WHERE preferred_foot = 'left' AND birthday BETWEEN '1987-01-01' AND '1992-12-31' GROUP BY player_name
SELECT avg(T1.long_shots) FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_11 WHERE T2.home_player_11 = T1.player_api_id AND T1.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 ORDER BY T2.heading_accuracy DESC LIMIT 10
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = "2009/2010" AND avg(T1.home_team_goal) > avg(T1.away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970-10-%"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date LIKE "2011%"
SELECT avg(home_team_goal) FROM Match WHERE season = "2010/2011" AND country_id = (SELECT id FROM Country WHERE name = "Poland")
SELECT T1.player_name , avg(T2.finishing) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height = (SELECT max(height) FROM Player) AND T1.height = (SELECT min(height) FROM Player) GROUP BY T1.player_api_id
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date LIKE "2010%" UNION SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date LIKE "2011%" UNION SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date LIKE "2012%" UNION SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date LIKE "2013%" UNION SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1
SELECT abs(T1.ball_control - T2.ball_control) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Abdou Diallo" INTERSECT SELECT abs(T1.ball_control - T2.ball_control) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Aaron Appindangoye"
SELECT T1.birthday FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Aaron Lennon" INTERSECT SELECT T1.birthday FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Abdelaziz Barrada"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = 'left' AND attacking_work_rate = 'high'
SELECT count(*) FROM Player WHERE birthday < 1986 AND player_api_id IN ( SELECT T1.id FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.preferred_foot = 'right' AND T2.defensive_work_rate = 'high' )
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id JOIN Country AS T3 ON T2.country_id = T3.id WHERE T3.name = "Belgium" AND T2.name = "Jupiler League" AND T1.date LIKE "4/%2009"
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = "2008/2009" GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 1
SELECT (T1.overall_rating - T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ariel Borysiuk" INTERSECT SELECT (T1.overall_rating - T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Paulin Puel"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , chanceCreationPassingClass FROM Team_Attributes WHERE team_fifa_api_id = "Ajax"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.date = '2016/6/23' AND T2.overall_rating = 77 ORDER BY T1.birthday DESC LIMIT 1
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.birthday = "2016/2/4" AND T2.player_name = "Aaron Mooy"
SELECT T1.attacking_work_rate FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Francesco Migliore" AND T1.date = "2015/5/1"
SELECT T1.date FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Kevin Constant" ORDER BY T1.crossing DESC LIMIT 1
SELECT T2.buildUpPlayPassingClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_long_name = "FC Lorient" AND T2.date = "2010/2/22"
SELECT T2.defenceAggressionClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_long_name = "Hannover 96" AND T2.date = "2015/9/10"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date BETWEEN "2007-02-22" AND "2016-04-21"
SELECT (T1.overall_rating - T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.date = '2013/7/12' AND T2.player_name = 'Landon Donovan' AND T2.player_fifa_api_id = T1.player_fifa_api_id AND T2.player_name = 'Jordan Bowery'
SELECT player_name FROM Player ORDER BY height DESC LIMIT 10
SELECT player_name FROM Player ORDER BY strength DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_1 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_2 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_3 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_4 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_5 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_6 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_7 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_8 UNION SELECT T1.player_name FROM Player AS
SELECT T2.team_short_name FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.chanceCreationPassingClass = "Safe"
SELECT count(*) FROM Player WHERE birthday LIKE "%1990%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1991%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1992%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1993%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1994%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1995%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1996%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1997%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1998%" UNION SELECT count(*) FROM Player WHERE birthday LIKE "%1999%" WHERE player_name LIKE "%Aaron%"
SELECT jumping FROM Player_Attributes WHERE id = 6 EXCEPT SELECT jumping FROM Player_Attributes WHERE id = 23
SELECT player_api_id FROM Player_Attributes WHERE potential = 400 AND preferred_foot = 'right'
SELECT count(*) FROM Player_Attributes WHERE potential = 99 AND crossing = 100 AND preferred_foot = 'left' AND attacking_work_rate = 'high'
SELECT home_team_goal , away_team_goal FROM Match WHERE date = "2008-09-24" AND league_id IN (SELECT id FROM League WHERE name = "Belgian Jupiler League")
SELECT buildUpPlaySpeedClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "KSV Cercle Brugge"
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT league_id FROM Match WHERE season = "2015-2016" GROUP BY league_id ORDER BY count(*) DESC LIMIT 4
SELECT T2.team_long_name FROM Match AS T1 JOIN Team AS T2 ON T1.away_team_api_id = T2.team_api_id GROUP BY T1.away_team_api_id ORDER BY count(*) DESC LIMIT 1
SELECT player_name FROM Player WHERE strength = (SELECT max(strength) FROM Player)
SELECT count(*) , avg(overall_rating) FROM Player WHERE height < 180 AND strength > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 20 AND T2.position = "Eliminated"
SELECT T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 19 AND T2.q2 = '1:19.999'
SELECT T2.name FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T1.country = "Germany"
SELECT lat , lng FROM circuits WHERE country = 'Australia'
SELECT lat , lng FROM circuits WHERE name = "Abu Dhabi Grand Prix"
SELECT T2.q1 FROM races AS T1 JOIN qualifying AS T2 ON T1.raceId = T2.raceId WHERE T1.round = 354 AND T2.driverId IN (SELECT driverId FROM drivers WHERE forename = "Bruno" AND surname = "Senna")
SELECT T1.number FROM qualifying AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.date = '2003-09-13' AND T2.time = '01:54:00' AND T1.position = 903
SELECT count(*) FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T1.name = "Bahrain Grand Prix" AND T2.statusId = (SELECT statusId FROM status WHERE status = "Did not finish") AND T1.year = 2007
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 592 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.forename , T1.surname , T1.url FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.time = '0:01:27' AND T2.raceId = 161
SELECT lat , lng FROM circuits WHERE country = "Malaysia" AND name = "Malaysian Grand Prix"
SELECT T2.url FROM races AS T1 JOIN constructorResults AS T2 ON T1.raceId = T2.raceId WHERE T1.round = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 45 AND T2.q3 = '0:01:33'
SELECT T2.url FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T1.round = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 872 ORDER BY T1.dob LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId ORDER BY T2.fastestLapSpeed DESC LIMIT 1
SELECT (fastestLapSpeed - 853) / 853 FROM results WHERE driverId = (SELECT driverId FROM results WHERE number = 853 AND forename = "Paul" AND surname = "di Resta")
SELECT T1.forename , T1.surname , T2.position FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId IN (SELECT raceId FROM races WHERE year = 1983 AND date = '1983/7/16')
SELECT name FROM races WHERE year = (SELECT year FROM races ORDER BY year ASC LIMIT 1) AND month = (SELECT month FROM races ORDER BY year ASC , month ASC LIMIT 1)
SELECT T1.forename , T1.surname , T2.points FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId ORDER BY T2.points DESC LIMIT 1
SELECT T1.forename , T1.surname , T2.raceId FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.milliseconds ASC LIMIT 1
SELECT avg(T1.time) FROM lapTimes AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" AND T1.raceId IN (SELECT raceId FROM races AS T3 JOIN status AS T4 ON T3.statusId = T4.statusId WHERE T3.year = 2009 AND T3.name = "Malaysian Grand Prix" AND T4.status = "Qualifying")
SELECT count(*) , 100.0 * count(*) / (SELECT count(*) FROM drivers WHERE nationality = 'UK' AND forename = 'Lewis') FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T1.year >= 2010 AND T2.position > 1
SELECT T1.forename , T1.surname , T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId GROUP BY T1.driverId ORDER BY count(*) DESC LIMIT 1
SELECT forename , surname , dob FROM drivers WHERE nationality = 'Japanese' ORDER BY dob ASC LIMIT 1
SELECT T2.name , T1.name , T1.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T1.year = 2005 AND T1.month = 9
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = "Michael" AND T2.fastestLap = 1
SELECT T1.forename , T1.surname , T2.points FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId IN ( SELECT raceId FROM results WHERE position = 1 ORDER BY year , round LIMIT 1 )
SELECT count(*) , (SELECT count(*) FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = 'Germany' AND T2.location = 'Europe') FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = 'Europe'
SELECT lat , lng FROM circuits WHERE name = 'Silverstone'
SELECT circuitRef FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.year = 2007 AND T3.name = 'Canadian Grand Prix' ORDER BY T2.position LIMIT 1
SELECT raceId FROM results WHERE driverId = (SELECT driverId FROM drivers WHERE forename = "Lewis" AND surname = "Hamilton") ORDER BY position DESC LIMIT 1
SELECT max(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2009 AND T2.name = 'Spanish Grand Prix'
SELECT T1.rank FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" AND T1.raceId IN (SELECT raceId FROM races WHERE year = 2008 AND name = "Chinese Grand Prix")
SELECT T1.time FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = 'AustChineseralian Grand Prix' ORDER BY T2.position LIMIT 1
SELECT count(DISTINCT driverId) FROM results WHERE raceId IN (SELECT raceId FROM races WHERE year = 2008 AND name = 'Chinese Grand Prix')
SELECT (fastestLapTime - time) / time FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Australian Grand Prix' AND T1.year = 2008 ORDER BY T1.position LIMIT 1 - fastestLapTime
SELECT count(*) FROM circuits WHERE location = "Adelaide" AND country = "Australia"
SELECT max(T1.points) FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 291 AND T2.points = 0
SELECT count(*) FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorId = T2.constructorId WHERE T2.nationality = "Japanese" AND T1.points = 0 GROUP BY T1.raceId HAVING count(*) = 2
SELECT count(*) , sum(T1.laps) FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.nationality = 'Japanese' AND T1.year BETWEEN 2007 AND 2009
SELECT avg(T1.time) FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T2.year < 1975
SELECT max(T1.fastestLap) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2009
SELECT avg(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2009 AND T2.name = 'Spanish Grand Prix'
SELECT count(*) FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T1.dob < '1985-01-01' INTERSECT SELECT count(*) FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.laps > 50
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = "French" AND T2.time < "02:00:00"
SELECT code FROM drivers WHERE nationality = 'American'
SELECT code FROM drivers WHERE dob = (SELECT max(dob) FROM drivers) LIMIT 3
SELECT driverRef FROM drivers WHERE nationality = "German" AND dob = (SELECT min(dob) FROM drivers WHERE nationality = "German")
SELECT driverId , code FROM drivers WHERE dob = '1971-01-01' INTERSECT SELECT driverId , code FROM results ORDER BY fastestLapTime LIMIT 1
SELECT count(*) FROM results WHERE raceId BETWEEN 50 AND 100 AND statusId = (SELECT statusId FROM status WHERE status = 'Disqualified')
SELECT count(*) , T1.location , T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T1.country = 'Austria' GROUP BY T1.circuitId
SELECT T1.year , T2.name , T2.date , T2.time FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year JOIN qualifying AS T3 ON T2.raceId = T3.raceId JOIN drivers AS T4 ON T3.driverId = T4.driverId WHERE T4.dob = (SELECT min(dob) FROM drivers)
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN pitStops AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = "German" AND T2.duration LIKE "1980-%" AND T2.duration LIKE "%-1985" GROUP BY T1.driverId ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.forename , T1.surname , T2.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Canadian Grand Prix' AND T2.year = 2008 ORDER BY T2.position LIMIT 1
SELECT T3.url FROM races AS T1 JOIN constructorResults AS T2 ON T1.raceId = T2.raceId JOIN constructors AS T3 ON T2.constructorId = T3.constructorId WHERE T1.year = 2009 AND T1.name = 'Singapore Grand Prix' ORDER BY T2.points DESC LIMIT 1
SELECT T2.power_name FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T1.hero_id = 3
SELECT T1.name , T1.nationality , sum(T2.points) FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Monaco Grand Prix' AND T3.year BETWEEN 1980 AND 2010 GROUP BY T1.constructorId ORDER BY sum(T2.points) DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId JOIN circuits AS T4 ON T3.circuitId = T4.circuitId WHERE T3.year = 2008 AND T4.name = 'Marina Bay Street Circuit' AND T2.position = 1 AND T2.lap = 3
SELECT T1.forename , T1.surname , T1.nationality , T2.name FROM drivers AS T1 JOIN races AS T2 ON T1.driverId = T2.raceId WHERE T1.dob = (SELECT max(dob) FROM drivers)
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Canadian Grand Prix' AND T1.statusId = (SELECT statusId FROM results GROUP BY statusId ORDER BY count(*) DESC LIMIT 1)
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.milliseconds ASC LIMIT 20
SELECT T1.lap , T1.time , T2.name FROM lapTimes AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN circuits AS T3 ON T2.circuitId = T3.circuitId WHERE T3.country = 'Italy'
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = "Super Strength" AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.eye_colour_id IN (SELECT id FROM colour WHERE colour = 'Blue') AND T3.power_name = 'Agility'
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'blue' AND T3.colour = 'blond'
SELECT full_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = "Marvel Comics" ORDER BY height_cm DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN publisher AS T3 ON T3.id = T1.publisher_id WHERE T3.publisher_name = 'Marvel Comics' GROUP BY T2.colour ORDER BY count(*) DESC LIMIT 1
SELECT T1.full_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Super Strength' AND T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.weight_kg ASC LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN colour AS T3 ON T3.id = T1.eye_colour_id WHERE T2.publisher_name = 'Marvel Comics' AND T3.colour = 'gold'
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = "intelligence" ORDER BY T2.attribute_value LIMIT 1
SELECT T1.race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = 'Copycat'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'durability' AND T2.attribute_value < 50
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = "Death Touch"
SELECT count(*) FROM hero_attribute AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id JOIN gender AS T3 ON T2.gender_id = T3.id WHERE T3.gender = 'Female' AND T1.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'Strength') AND T1.attribute_value = 100
SELECT count(*) , publisher_id FROM superhero WHERE alignment_id = (SELECT id FROM alignment WHERE alignment = "Self-interest" OR alignment = "Moral code") GROUP BY publisher_id
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "DC Comics" INTERSECT SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = "Marvel Comics"
SELECT publisher_id FROM superhero WHERE superhero_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(T1.weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = "Female"
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.gender_id = (SELECT id FROM gender WHERE gender = 'Male')
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id = "null"
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.height_cm BETWEEN 150 AND 180 GROUP BY T1.publisher_name
SELECT superhero_name FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Male') AND weight_kg > (SELECT avg(weight_kg) FROM superhero)
SELECT T2.power_name FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T1.hero_id = 1
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = "stealth"
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_id = (SELECT attribute_id FROM hero_attribute GROUP BY attribute_id ORDER BY max(attribute_value) LIMIT 1)
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'durability' AND T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Dark Horse Comics')
SELECT T1.colour , T2.colour , T3.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id JOIN superhero AS T3 ON T1.id = T3.hair_colour_id JOIN superhero AS T4 ON T1.id = T4.skin_colour_id JOIN publisher AS T5 ON T5.id = T4.publisher_id WHERE T5.publisher_name = "Dark Horse Comics" AND T4.gender_id IN (2)
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.eye_colour_id = T2.hair_colour_id = T2.skin_colour_id
SELECT count(*) * 100 FROM superhero AS T1 JOIN colour AS T2 ON T1.skin_colour_id = T2.id JOIN gender AS T3 ON T3.id = T1.gender_id WHERE T2.colour = 'blue' AND T3.gender = 'female'
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T1.hero_id = (SELECT id FROM superhero WHERE superhero_name = 'Amazo')
SELECT height_cm FROM superhero WHERE eye_colour_id IN (SELECT id FROM colour WHERE colour = 'Amber')
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id AND T1.hair_colour_id = T2.id WHERE T2.colour = 'black'
SELECT T2.superhero_name FROM alignment AS T1 JOIN superhero AS T2 ON T1.id = T2.alignment_id WHERE T1.alignment = "Neutral"
SELECT count(*) FROM hero_attribute AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id JOIN attribute AS T3 ON T1.attribute_id = T3.id WHERE T3.attribute_name = 'strength' AND T1.attribute_value = (SELECT max(attribute_value) FROM hero_attribute AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id JOIN attribute AS T3 ON T1.attribute_id = T3.id WHERE T3.attribute_name = 'strength')
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id JOIN gender AS T3 ON T2.gender_id = T3.id WHERE T3.gender = 'Female' GROUP BY T1.publisher_name
SELECT weight_kg FROM superhero WHERE full_name = "Emil Blonsky" EXCEPT SELECT weight_kg FROM superhero WHERE full_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = "Abomination"
SELECT full_name FROM superhero ORDER BY height_cm DESC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T2.hero_id = 3
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'blue' AND T3.colour = 'brown'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Hawkman" INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Karate Kid" INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = "Speedy"
SELECT count(*) , T2.colour FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'blue' GROUP BY T2.colour
SELECT count(*) , gender_id FROM superhero GROUP BY gender_id HAVING gender_id = (SELECT id FROM gender WHERE gender = 'Male') INTERSECT SELECT count(*) , gender_id FROM superhero GROUP BY gender_id HAVING gender_id = (SELECT id FROM gender WHERE gender = 'Female')
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = "Karen Beecher-Duncan"
SELECT count(*) FROM superhero WHERE eye_colour_id = "null" EXCEPT SELECT count(*) FROM superhero WHERE eye_colour_id IN (SELECT id FROM colour WHERE colour = "blue")
SELECT count(*) FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.skin_colour_id JOIN alignment AS T3 ON T2.alignment_id = T3.id WHERE T1.colour = 'green' AND T3.alignment = 'villain'
SELECT T1.full_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Wind control' ORDER BY T1.full_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T4.id = T3.power_id WHERE T4.power_name = 'Phoenix Force'
SELECT publisher_id , count(*) FROM superhero GROUP BY publisher_id HAVING publisher_name = 'DC' INTERSECT SELECT publisher_id , count(*) FROM superhero GROUP BY publisher_id HAVING publisher_name = 'Marvel Comics'
SELECT Reputation FROM users WHERE DisplayName = 'Harlan' INTERSECT SELECT Reputation FROM users WHERE DisplayName = 'Jarrod Dixon'
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011%"
SELECT count(*) FROM users WHERE LastAccessDate > '2014-09-01'
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = "Eliciting priors from experts"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'csgillespie'
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.LastEditorUserId WHERE T2.Title = "Examples for teaching: Correlation does not mean causation"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Age > 19 AND T1.Score > 19
SELECT T1.Body FROM posts AS T1 JOIN tags AS T2 ON T1.Id = T2.ExcerptPostId WHERE T2.TagName = 'bayesian'
SELECT avg(T1.Score) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'csgillespie'
SELECT count(*) , T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Score > 5 GROUP BY T1.DisplayName ORDER BY T1.Age DESC
SELECT count(*) FROM votes AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.CreationDate = '2014-04-23 20:29:39' AND T2.FavoriteCount = 3025
SELECT T2.Title FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.CreationDate = '2013-07-12 09:08:18' AND T1.UserId = 23853
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT count(*) , sum(*) FROM votes AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.UserId = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT T1.DisplayName FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = 'thank you user93!'
SELECT T1.Reputation , T2.OwnerUserId FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Understanding what Dassault iSight is doing'
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Open source tools for visualizing multi-dimensional data'
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T2.PostId = T3.Id WHERE T3.Title LIKE '%variance%' AND T2.BountyAmount = 50
SELECT T1.Title , T1.ViewCount , T2.Text FROM posts AS T1 JOIN postHistory AS T2 ON T1.Id = T2.PostId JOIN tags AS T3 ON T1.Id = T3.ExcerptPostId WHERE T3.TagName = 'humor'
SELECT count(*) FROM badges AS T1 JOIN users AS T2 ON T1.UserId = T2.Id GROUP BY T1.UserId HAVING count(*) > 5
SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.UserId HAVING count(*) = 1 INTERSECT SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T1.Id HAVING sum(T2.ViewCount) >= 1000
SELECT count(*) , Date FROM badges WHERE Name = 'Student' AND Date LIKE '2010%' GROUP BY Date UNION SELECT count(*) , Date FROM badges WHERE Name = 'Student' AND Date LIKE '2011%' GROUP BY Date
SELECT avg(T1.UpVotes) , avg(T2.Age) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T1.Id HAVING count(*) > 10
SELECT count(*) , CreationDate FROM votes WHERE CreationDate LIKE "2010%" GROUP BY CreationDate - SELECT count(*) , CreationDate FROM votes WHERE CreationDate LIKE "2011%" GROUP BY CreationDate
SELECT T1.Id FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'slashnick' GROUP BY T1.Id ORDER BY count(*) DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Harvey Motulsky' INTERSECT SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Noah Snyder'
SELECT DISTINCT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id JOIN users AS T3 ON T2.OwnerUserId = T3.Id WHERE T3.DisplayName = 'Mark Meckes' EXCEPT SELECT DISTINCT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id JOIN comments AS T3 ON T2.Id = T3.PostId
SELECT count(*) , T1.Title FROM posts AS T1 JOIN tags AS T2 ON T1.Id = T2.ExcerptPostId WHERE T2.TagName = 'R' GROUP BY T1.Title
SELECT T1.ViewCount - T2.ViewCount FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Mornington' INTERSECT SELECT T1.ViewCount - T2.ViewCount FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Amos'
SELECT avg(T1.ViewCount) FROM posts AS T1 JOIN postLinks AS T2 ON T1.Id = T2.PostId WHERE T2.CreationDate LIKE "2010-%" AND T1.AnswerCount <= 2
SELECT creation_date FROM votes AS T1 JOIN users AS T2 ON T1.user_id = T2.id WHERE T2.display_name = 'chl'
SELECT T2.DisplayName FROM badges AS T1 JOIN users AS T2 ON T1.UserId = T2.Id ORDER BY T1.Date LIMIT 1
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.Location = 'United Kingdom' AND T2.FavoriteCount >= 4
SELECT T1.Id , T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Harvey Motulsky' ORDER BY T1.ViewCount DESC LIMIT 1
SELECT Id , OwnerDisplayName FROM posts WHERE CreaionDate LIKE "2010%" ORDER BY Score DESC LIMIT 1
SELECT count(*) , avg(T1.Score) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Reputation > 1000 AND T1.CreaionDate LIKE "2011%"
SELECT T1.ViewCount , T2.DisplayName FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = 'Computer Game Datasets' ORDER BY T1.CreaionDate DESC LIMIT 1
SELECT count(*) FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id ORDER BY T2.Score DESC LIMIT 1
SELECT T1.Text , T1.CreationDate , T2.UserDisplayName FROM comments AS T1 JOIN users AS T2 ON T1.UserId = T2.Id JOIN posts AS T3 ON T3.Id = T1.PostId WHERE T3.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT count(*) , avg(Score) FROM posts WHERE OwnerUserId = (SELECT Id FROM users ORDER BY Reputation DESC LIMIT 1) AND Score > 50
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = 'sample'
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = 'fine , you win :)'
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) FROM comments WHERE PostId IN ( SELECT PostId FROM comments GROUP BY PostId HAVING count(*) = 1 ) AND Score = 0
SELECT count(*) , avg(T1.Reputation) FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Score BETWEEN 5 AND 10 AND T1.UpVotes = 0
SELECT T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.isFoilOnly = 1
SELECT count(*) FROM cards WHERE borderColor = "null" AND hasFoil = 0
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Gladiator" AND T1.rarity = "Mythic"
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = "Artifact" AND T2.isFoil = 0
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Commander" AND T1.power = "unknown"
SELECT T1.text , T2.name , T2.uuid FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.scryfallIllustrationId = "Stephen Daniel"
SELECT T1.name , T1.artist , T1.isPromo FROM cards AS T1 JOIN rulings AS T2 ON T2.uuid = T1.uuid GROUP BY T2.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) , avg(edhrecRank) FROM cards WHERE availability = 'chinese simplified'
SELECT count(*) FROM cards WHERE power = "∞"
SELECT borderColor FROM cards WHERE asciiName = "Ancestor's Chosen"
SELECT text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) , borderColor FROM cards GROUP BY borderColor HAVING count(*) = 0
SELECT count(*) FROM cards WHERE isStorySpotlight = 1 AND asciiName LIKE '%fr%'
SELECT count(*) FROM cards WHERE originalType = "Summon - Angel" AND subtypes != "Angel"
SELECT id FROM cards WHERE duelDeck = "A"
SELECT count(*) FROM cards WHERE borderColor = "white" AND availability = "banned"
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.colors = "Black" INTERSECT SELECT T3.name FROM cards AS T3 JOIN set_translations AS T4 ON T3.uuid = T4.uuid WHERE T4.language != "english"
SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "black" AND availability = "paper" INTERSECT SELECT manaCost FROM cards WHERE availability = "mtgo"
SELECT id FROM cards WHERE isStorySpotlight = 1 AND isTextless = 1
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = "pt-BR" AND T2.block = "Commander"
SELECT DISTINCT T1.type FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.language = "german"
SELECT count(*) FROM cards WHERE power = "?" AND text != "null"
SELECT count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = 'This is a triggered mana ability.' AND T1.isTextless = 1
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = "Creature" AND T1.layout = "normal" AND T1.borderColor = "black" AND T2.language = "french" AND T1.artist = "Matthew D. Wilson"
SELECT T2.language FROM cards AS T1 JOIN set_translations AS T2 ON T1.setCode = T2.setCode WHERE T1.totalSetSize = 180 AND T2.language = 'english'
SELECT count(*) FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "commander" AND T2.hasContentWarning = 0
SELECT count(*) FROM cards WHERE power = "null" UNION SELECT count(*) FROM foreign_data WHERE language = "fr"
SELECT T1.language FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.multiverseId = 149934
SELECT count(*) FROM cards WHERE layout != "normal"
SELECT language FROM set_translations WHERE setCode = "ARC" AND translation = "Archenemy"
SELECT T1.language FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "A Pedra Fellwar"
SELECT convertedManaCost FROM cards WHERE name = "Serra Angel" INTERSECT SELECT convertedManaCost FROM cards WHERE name = "Shrine Keeper"
SELECT T1.translation FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code JOIN cards AS T3 ON T3.setCode = T2.code AND T3.name = 'Ancestor's Chosen' WHERE T1.language = 'italian'
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name LIKE '%Ancestor%Chosen%' AND T1.language = 'kor'
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Hauptset Zehnte Edition" AND T1.artist = "Adam Rex"
SELECT translation FROM set_translations WHERE language = 'simplified chinese' AND setCode = '8ed'
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.translation = 'Angel of Mercy' AND T1.type = 'Online'
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = 'Ice Age' AND T1.language = 'italian'
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language != 'english' AND T1.name = 'Adarkar Valkyrie'
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = "italian" AND T2.baseSetSize < 100
SELECT T1.artist FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Coldsnap' AND T1.artist = 'Jeremy Jarvis' OR T1.artist = 'Aaron Miller' OR T1.artist = 'Chippy'
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.convertedManaCost > 5 AND T2.name = 'Coldsnap' AND T1.power = '?'
SELECT T2.flavorText FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.name = "Ancestor's Chosen" AND T2.language = "italian"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN set_translations AS T3 ON T2.setCode = T3.setCode WHERE T3.language = 'italian' AND T2.name = 'Coldsnap'
SELECT T1.translation FROM set_translations AS T1 JOIN cards AS T2 ON T2.uuid = T1.uuid JOIN sets AS T3 ON T3.code = T1.setCode WHERE T3.name = 'Coldsnap' ORDER BY T2.convertedManaCost DESC LIMIT 1
SELECT count(*) , avg(T1.convertedManaCost) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.convertedManaCost = 7 AND T2.name = 'Coldsnap'
SELECT avg(T1.life) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Coldsnap'
SELECT T1.format , T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = "banned" GROUP BY T1.format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.status = "Banned" ORDER BY T2.id LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T1.setCode = T3.code WHERE T3.name = 'Hour of Devastation'
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'korean' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'japanese'
SELECT T1.frameEffects , T2.name FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text LIKE "%Allen Williams%" UNION SELECT T1.frameEffects , T2.name FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text LIKE "%banned%"
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY COUNT(*) DESC LIMIT 1
SELECT avg(T1.element) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'single' AND T1.element = 'O'
SELECT avg(T1.label) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' INTERSECT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'carcinogenic'
SELECT avg(T1.element) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'double'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR004_8_9'
SELECT element FROM atom WHERE molecule_id IN (SELECT molecule_id FROM bond WHERE bond_type = "double")
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'H' GROUP BY T2.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM atom WHERE element = 'carcinogen') GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T2.bond_type FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T1.atom_id = T3.atom_id WHERE T3.atom_id = 'TR004_8' INTERSECT SELECT T2.bond_type FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T1.atom_id2 = T3.atom_id WHERE T3.atom_id = 'TR004_20'
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'single' AND T1.element = 'iodine' OR T1.element = 'sulfur'
SELECT count(*) FROM molecule WHERE label LIKE '%carcinogenic%' EXCEPT SELECT count(*) FROM molecule WHERE label LIKE '%carcinogenic%' AND fluorine IN (atom.element)
SELECT count(*) FROM bond WHERE bond_type = 'triple' INTERSECT SELECT molecule_id FROM molecule WHERE label LIKE '%carcinogenic%'
SELECT element FROM atom WHERE molecule_id = 'TR000' ORDER BY element ASC LIMIT 3
SELECT count(*) * 100 FROM bond WHERE molecule_id = 'TR008' AND bond_type = 'double'
SELECT count(*) * 100.0 / sum(1) FROM molecule WHERE carcinogenic = 1
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T1.element = 'H' AND T2.atom_id2 IN (SELECT atom_id FROM atom WHERE element = 'C' AND molecule_id = 'TR206')
SELECT T2.element , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'TR060'
SELECT T1.bond_type , T2.label FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.molecule_id = 'TR010' GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' EXCEPT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'carcinogenic' ORDER BY T1.label
SELECT count(*) FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.atom_id = 12 AND T1.molecule_id = 'TR009'
SELECT T1.bond_type , T2.element FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_id = 'TR001_6_9'
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT DISTINCT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T3.molecule_id = T2.molecule_id WHERE T3.label = 'TR004'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.atom_id BETWEEN 21 AND 25 AND T1.label LIKE '%carcinogenic%'
SELECT T1.bond_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.element = 'P' INTERSECT SELECT T1.bond_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id2 = T3.atom_id WHERE T3.element = 'N'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T2.bond_id) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T1.element = 'I'
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T4.molecule_id = T3.molecule_id WHERE T4.label = "TR041" AND T3.bond_type = "triple"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T3.molecule_id = T2.molecule_id WHERE T3.label = 'TR144_8_19'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple'
SELECT count(*) * 100.0 / sum(1) FROM bond WHERE bond_type = 'single'
SELECT count(*) FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = "triple" AND T2.element = "phosphorus" OR T2.element = "bromine"
SELECT avg(T1.bond_type) FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'Cl'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR001_10_11'
SELECT count(*) FROM (SELECT * FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'Cl')
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = (SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = (SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = (SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = (SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = (SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = (SELECT T1.atom_id FROM atom AS T1 JOIN
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' AND T1.label = 'TR006' GROUP BY T1.label
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element != 'Carcinogen' GROUP BY T1.molecule_id HAVING count(*) > 5
SELECT count(*) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T1.AvgScrMath > 400 AND T2.Virtual = 'Y'
SELECT CDSCode FROM frpm GROUP BY CDSCode HAVING sum(Enrollment (K-12)) > 500
SELECT max(T1.Percent (%) Eligible Free (Ages 5-17)) FROM frpm AS T1 JOIN schools AS T2 ON T1.SchoolCode = T2.CDSCode WHERE T2.GSoffered > 300
SELECT T1.School , T1.CDSCode , T1.CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrWrite > 499
SELECT T2.sname , T1.Street FROM frpm AS T1 JOIN schools AS T2 ON T1.SchoolCode = T2.CDSCode WHERE T1.Enrollment (K-12) - T1.Enrollment (Ages 5-17) > 30
SELECT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.enroll12 > 1000 AND T1.NumGE1500 >= 1500
SELECT T2.School , T2.FundingType FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T1.AvgScrMath > 400 AND T2.County = 'Riverside'
SELECT T2.School , T2.Street , T2.StreetAbr , T2.City , T2.Zip FROM frpm AS T1 JOIN schools AS T2 ON T1.SchoolCode = T2.CDSCode WHERE T1.CountyName = "Monterey" AND T1.FRPM Count (Ages 5-17) > 800
SELECT T2.sname , T2.dname , T2.AvgScrWrite , T1.CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.OpenDate > '1991' OR T1.ClosedDate < '2000'
SELECT T1.sname , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.SchoolCode WHERE T1.FundingType = 'Local' AND T2.Enrollment(K-12) - T2.Enrollment(Ages 5-17) > (SELECT avg(T2.Enrollment(K-12) - T2.Enrollment(Ages 5-17)) FROM frpm AS T2 JOIN schools AS T1 ON T1.CDSCode = T2.SchoolCode WHERE T1.FundingType = 'Local')
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 10
SELECT Percent (%) Eligible Free (K-12) FROM frpm WHERE Educational Option Type = "66" ORDER BY Free Meal Count (K-12) DESC LIMIT 5
SELECT Street , City , Zip , State FROM schools ORDER BY GSoffered LIMIT 1
SELECT T1.AdmFName1 , T1.AdmLName1 FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.enroll12 >= 1500 ORDER BY T2.enroll12 DESC LIMIT 1
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.County = 'Fresno' AND T2.OpenDate BETWEEN '1980-01-01' AND '1980-12-31'
SELECT T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrRead = (SELECT Min(AvgScrRead) FROM satscores WHERE T2.cds IN (SELECT T1.CDSCode FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrRead <= (SELECT AvgScrRead FROM satscores WHERE T2.cds IN (SELECT T1.CDSCode FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrRead <= (SELECT AvgScrRead FROM satscores WHERE T2.cds IN (SELECT T1.CDSCode FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrRead <= (SELECT AvgScrRead FROM satscores WHERE T2.cds IN (SELECT T1.CDSCode FROM schools AS T
SELECT T2.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T1.AvgScrRead >= (SELECT avg(AvgScrRead) FROM satscores WHERE County = T2.County) AND T2.Virtual = 'Y'
SELECT T1.sname , avg(T2.AvgScrWrite) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.AdmFName1 = "Ricci" AND T2.AdmLName1 = "Ulrich" GROUP BY T1.sname
SELECT state FROM schools WHERE StatusType = 'Special' GROUP BY state ORDER BY sum(enroll12) DESC LIMIT 1
SELECT avg(Enrollment) FROM schools WHERE County = "Alameda" AND District = "Elementary School District" AND OpenDate LIKE "1980%"
SELECT count(*) FROM schools WHERE County = "Orange" AND StatusType = "Unified" UNION SELECT count(*) FROM schools WHERE County = "Orange" AND StatusType = "Elementary"
SELECT T1.MailStreet , T1.MailCity , T2.sname FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrMath DESC LIMIT 7
SELECT count(*) FROM frpm WHERE County Name = "Los Angeles" AND Percent (%) Eligible Free (K-12) < 0.18 AND Charter School (Y/N) = 'N'
SELECT sum(T1.Enrollment (Ages 5-17)) FROM frpm AS T1 JOIN schools AS T2 ON T1.SchoolCode = T2.CDSCode WHERE T2.School = 'State Special School' AND T1.Academic Year = '2014-2015' AND T1.CountyName = 'Fremont'
SELECT T1.School , T1.County , T2.Percent (%) Eligible FRPM (Ages 5-17) FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.County = "Los Angeles" AND T2.Low Grade = "Kindergarten" AND T2.High Grade = "9th"
SELECT count(*) FROM schools WHERE County = "San Diego" AND Virtual = 'Y' UNION SELECT count(*) FROM schools WHERE County = "Santa Barbara" AND Virtual = 'Y'
SELECT Low Grade , High Grade FROM frpm ORDER BY Longitude DESC LIMIT 1
SELECT count(*) , T1.City FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.SchoolCode WHERE T2.Low Grade = 'Kindergarten' AND T2.High Grade = '8th' GROUP BY T1.City
SELECT T1.Percent (%) Eligible Free (K-12) , T2.District Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT AdmEmail1 FROM schools WHERE County = "San Bernardino" AND City = "San Bernardino" AND OpenDate BETWEEN "2009-01-01" AND "2010-12-31" AND SchoolType = "Public Intermediate/Middle Schools" INTERSECT SELECT AdmEmail2 FROM schools WHERE County = "San Bernardino" AND City = "San Bernardino" AND OpenDate BETWEEN "2009-01-01" AND "2010-12-31" AND SchoolType = "Unified Schools"
SELECT count(*) FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.date > T1.date AND T1.district_id IN (SELECT district_id FROM district WHERE A8 > 100)
SELECT count(*) FROM district WHERE avg(A8) > 6000 AND avg(A8) < 10000
SELECT count(*) FROM client WHERE gender = 'M' AND district_id IN (SELECT district_id FROM district WHERE A8 > 8000)
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' ORDER BY T2.birth_date DESC LIMIT 1 UNION SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'M' ORDER BY T2.birth_date ASC LIMIT 1 SELECT avg(T1.A10) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id GROUP BY T1.district_id ORDER BY avg(T1.A10) LIMIT 1 SELECT avg(T1.A10) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id GROUP BY T1.district_id ORDER BY avg(T1.A10) DESC LIMIT 1 SELECT avg(T1.A10) FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id GROUP BY T1.district_id ORDER BY avg(T1.A10) LIMIT
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id ORDER BY T2.birth_date LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.date LIKE "1997%" ORDER BY T2.amount LIMIT 1 INTERSECT SELECT account_id FROM trans WHERE type = "weekly"
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.duration > 12 AND T1.date = '1993-01-01' GROUP BY T1.account_id ORDER BY sum(T2.amount) DESC LIMIT 1
SELECT count(*) FROM client WHERE gender = 'F' AND birth_date < '1950' AND district_id IN (SELECT district_id FROM account WHERE frequency = 'Sokolov')
SELECT T1.A2 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.birth_date = '1976-01-29' AND T2.gender = 'F'
SELECT gender = 'M' , count(*) FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A8 = 'Czech Republic' ORDER BY A10 DESC LIMIT 1) GROUP BY gender
SELECT T1.balance FROM trans AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.date = '1993-03-22' INTERSECT SELECT T1.balance FROM trans AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.date = '1998-12-27'
SELECT amount FROM loan WHERE status = 'Paid'
SELECT count(*) FROM loan WHERE amount < 100000 AND status = 'Running'
SELECT T1.A2 , T1.A9 FROM district AS T1 JOIN loan AS T2 ON T2.account_id = T2.account_id WHERE T2.status = 'running' ORDER BY T2.amount DESC
SELECT T1.A2 , T1.A3 , T1.A4 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.date BETWEEN '1995-01-01' AND '1997-12-31' AND T1.amount >= 250000 AND T2.frequency = 'Monthly'
SELECT T1.A2 , T2.amount FROM district AS T1 JOIN trans AS T2 ON T1.district_id = T2.account_id WHERE T2.date LIKE "1996-01-%d" GROUP BY T2.account_id ORDER BY T2.amount DESC LIMIT 10
SELECT count(*) FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A8 = 1
SELECT count(*) FROM client WHERE gender = 'M' AND district_id IN (SELECT district_id FROM district WHERE A8 = 2 AND A9 = 1995)
SELECT account_id FROM trans WHERE amount < (SELECT avg(amount) FROM trans WHERE date LIKE "1998%")
SELECT T1.type FROM card AS T1 JOIN disp AS T2 ON T1.disp_id = T2.disp_id EXCEPT SELECT T2.type FROM card AS T1 JOIN disp AS T2 ON T1.disp_id = T2.disp_id WHERE T2.account_id NOT IN (SELECT account_id FROM loan) INTERSECT SELECT T3.type FROM account AS T3 JOIN district AS T4 ON T3.district_id = T4.district_id WHERE T4.A10 BETWEEN 8000 AND 9000
SELECT avg(A8) FROM district WHERE A8 > 4000 INTERSECT SELECT T1.A8 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T2.date LIKE "1997%"
SELECT T1.amount FROM trans AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.client_id = 3356 AND T1.type = 'Withdrawal' AND T1.operation = 'Cash'
SELECT count(*) * 100 FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A10 > 10000) AND gender = 'F'
SELECT avg(T1.amount) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.client_id = T3.client_id WHERE T3.gender = 'M' AND T1.date >= '1996-01-01' AND T1.date <= '1997-12-31'
SELECT count(*) , sum(amount) FROM trans WHERE account_id = 3
SELECT count(*) FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id WHERE T1.gender = 'M' AND T2.type = 'weekly'
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' ORDER BY T2.birth_date ASC LIMIT 1 INTERSECT SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' GROUP BY T1.account_id ORDER BY avg(T1.frequency) ASC LIMIT 1
SELECT avg(T1.amount) FROM loan AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.date > T1.date
SELECT T1.client_id , T2.gender , T2.birth_date FROM disp AS T1 JOIN client AS T2 ON T1.client_id = T2.client_id JOIN card AS T3 ON T3.disp_id = T1.disp_id WHERE T3.type = 'credit' INTERSECT SELECT T1.client_id , T2.gender , T2.birth_date FROM disp AS T1 JOIN client AS T2 ON T1.client_id = T2.client_id JOIN loan AS T3 ON T3.account_id = T1.account_id
SELECT T1.account_id , T4.A2 , T4.A3 FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.date > T1.date AND T1.date LIKE "1993%"
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'east Bohemia' AND T1.date BETWEEN '1995-01-01' AND '2000-12-31'
