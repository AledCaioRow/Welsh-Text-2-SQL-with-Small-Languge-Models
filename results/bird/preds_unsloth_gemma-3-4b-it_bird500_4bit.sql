SELECT (CAST(COUNT(CASE WHEN customers.Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) / COUNT(customers.CustomerID)) FROM customers
SELECT c.CustomerID FROM customers AS c JOIN yearmonth AS ym ON c.CustomerID = ym.CustomerID WHERE c.Segment = 'LAM' AND ym.Date LIKE '2012%' ORDER BY ym.Consumption ASC LIMIT 1
SELECT avg(Consumption) FROM yearmonth WHERE CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = 'SME') AND strftime('%Y', Date) = '2013'
SELECT SUM(t1.Consumption) FROM yearmonth AS t1 JOIN customers AS t2 ON t1.CustomerID = t2.CustomerID WHERE t2.Currency = 'CZK' INTERSECT SELECT SUM(t1.Consumption) FROM yearmonth AS t1 JOIN customers AS t2 ON t1.CustomerID = t2.CustomerID WHERE t2.Currency = 'EUR'
SELECT STRFTIME('%Y', Date) FROM yearmonth WHERE Consumption > 0 GROUP BY STRFTIME('%Y', Date) ORDER BY SUM(Consumption) DESC LIMIT 1
SELECT max(Date) FROM yearmonth WHERE CustomerID IN ( SELECT CustomerID FROM customers WHERE Segment = 'SME' ) AND strftime('%Y', Date) = '2013'
SELECT ( SELECT AVG(Consumption) FROM yearmonth WHERE CustomerID IN ( SELECT CustomerID FROM yearmonth WHERE SUBSTR(Date, 1, 4) = '2013' ORDER BY Consumption LIMIT 1 ) ) AS difference FROM ( SELECT CASE WHEN Segment = 'SME' THEN 1 WHEN Segment = 'LAM' THEN 2 WHEN Segment = 'KAM' THEN 3 ELSE 4 END AS group FROM customers ) AS groups
SELECT segment FROM yearmonth WHERE STRFTIME('%Y', Date) BETWEEN '2012' AND '2013' GROUP BY segment ORDER BY (Consumption - lag(Consumption) over (partition by segment)) / lag(Consumption) over (partition by segment) DESC LIMIT 1 UNION SELECT segment FROM yearmonth WHERE STRFTIME('%Y', Date) BETWEEN '2012' AND '2013' GROUP BY segment ORDER BY (Consumption - lag(Consumption) over (partition by segment)) / lag(Consumption) over (partition by segment) ASC LIMIT 1
SELECT SUM(Amount) FROM transactions_1k WHERE CustomerID = 6 AND Date BETWEEN '2013-08-01' AND '2013-11-30'
SELECT (SELECT COUNT(GasStationID) FROM gasstations WHERE Country = 'Czech Republic') - (SELECT COUNT(GasStationID) FROM gasstations WHERE Country = 'Slovakia')
SELECT COUNT(CASE WHEN customers.Segment = 'SME' AND customers.Currency = 'CZK' THEN 1 ELSE NULL END) - COUNT(CASE WHEN customers.Segment = 'SME' AND customers.Currency = 'EUR' THEN 1 ELSE NULL END) FROM customers
SELECT CAST(SUM(CASE WHEN y.Consumption > 46.73 THEN 1 ELSE 0 END) AS REAL) / COUNT(DISTINCT y.CustomerID) * 100 FROM yearmonth AS y WHERE y.Date = '2023-01-01'
SELECT CAST(SUM(CASE WHEN y.Consumption > 528.3 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(y.CustomerID) FROM yearmonth AS y WHERE y.Date LIKE '2012-02%'
SELECT max(Consumption) FROM yearmonth WHERE substr(Date, 1, 4) = '2012'
SELECT T1."Description" FROM products AS T1 JOIN transactions_1k AS T2 ON T1."ProductID" = T2."ProductID" JOIN yearmonth AS T3 ON T2."CustomerID" = T3."CustomerID" WHERE T3."Date" LIKE '2013-09%'
SELECT DISTINCT gasstations.Country FROM gasstations JOIN transactions_1k ON gasstations.GasStationID = transactions_1k.GasStationID WHERE transactions_1k.Date LIKE '2013-06%'
SELECT COUNT(DISTINCT T1.CustomerID) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'EUR' AND T1.Consumption > 1000
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID WHERE T2.GasStationID IN (SELECT GasStationID FROM gasstations WHERE Country = 'Czech Republic')
SELECT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.ChainID = 11
SELECT COUNT(TransactionID) FROM transactions_1k JOIN gasstations ON transactions_1k.GasStationID = gasstations.GasStationID WHERE gasstations.Country = 'Czech Republic' AND transactions_1k.Date > '2012/01/01'
SELECT T1.Currency FROM transactions_1k AS T1 INNER JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Time = '16:25:00' AND T1.Date = '20120824'
SELECT T1.Segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '20120823' AND T2.Time = '21:20:00'
SELECT COUNT(*) FROM transactions_1k WHERE Date = '20120826' AND Time BETWEEN '08:00:00' AND '09:00:00' AND GasStationID IN (SELECT GasStationID FROM gasstations WHERE Country = 'CZE')
SELECT T1.Country FROM gasstations AS T1 INNER JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID INNER JOIN customers AS T3 ON T2.CustomerID = T3.CustomerID WHERE T2.Date = '20120824' AND T2.Amount = 548.4
SELECT CAST(SUM(CASE WHEN customers.Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(DISTINCT yearmonth.CustomerID) FROM yearmonth AS yearmonth INNER JOIN customers AS customers ON yearmonth.CustomerID = customers.CustomerID WHERE yearmonth.Date = '20120825'
SELECT T1.Consumption - T2.Consumption AS decrease_rate FROM yearmonth AS T1 INNER JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date = '2012/8/25' AND T2.Date = '2013/8/25' ORDER BY T1.CustomerID
SELECT CAST(SUM(CASE WHEN customers.Segment = 'premium' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(DISTINCT customers.Segment) FROM customers WHERE customers.Country = 'SVK'
SELECT SUM(Amount) FROM transactions_1k WHERE CustomerID = 38508
SELECT c.CustomerID, SUM(t.Amount) AS total_spent, AVG(t.Price) AS average_price, c.Currency FROM customers AS c JOIN transactions_1k AS t ON c.CustomerID = t.CustomerID GROUP BY c.CustomerID ORDER BY total_spent DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 INNER JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID INNER JOIN transactions_1k AS T3 ON T1.CustomerID = T3.CustomerID INNER JOIN products AS T4 ON T3.ProductID = T4.ProductID WHERE T3.Price > 29.00 AND T1.Date = '2012-08-01' LIMIT 1
SELECT major_name FROM major WHERE major_id = (SELECT link_to_major FROM member WHERE member_id = (SELECT member_id FROM member WHERE first_name = 'Angela' AND last_name = 'Sanders'))
SELECT COUNT(*) FROM member AS m INNER JOIN attendance AS a ON m.member_id = a.link_to_member WHERE m.position = 'Student_Club' AND a.link_to_event = 'Women\'s Soccer' AND m.t_shirt_size = 'Medium'
SELECT COUNT(DISTINCT event_name) FROM event AS e JOIN attendance AS a ON e.event_id = a.link_to_event WHERE e.type = 'meeting' GROUP BY e.event_name HAVING COUNT(DISTINCT a.link_to_member) > 10
SELECT event_name FROM event WHERE status = 'attended' AND type != 'fundraiser'
SELECT T1.amount FROM budget AS T1 INNER JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.notes = 'Vice President'
SELECT first_name, last_name FROM member WHERE zip LIKE '62%' OR zip LIKE '63%' OR zip LIKE '64%' OR zip LIKE '65%' OR zip LIKE '66%' OR zip LIKE '67%' OR zip LIKE '68%' OR zip LIKE '69%'
SELECT approved FROM expense WHERE expense_date = '2019-10-08' AND expense_description = 'October Meeting'
SELECT SUM(e.cost) / COUNT(e.cost) AS average_cost FROM expense AS e JOIN event AS en ON e.link_to_budget = en.event_id WHERE en.event_date LIKE '%September%' OR en.event_date LIKE '%October%' GROUP BY e.expense_description
SELECT SUM(T1.spent) - SUM(T2.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name LIKE '%Student_Club%' AND strftime('%Y', T2.event_date) = '2019' INTERSECT SELECT SUM(T1.spent) - SUM(T2.spent) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name LIKE '%Student_Club%' AND strftime('%Y', T2.event_date) = '2020'
SELECT notes FROM event WHERE event_date = "2019/9/14"
SELECT T1.phone FROM member AS T1 WHERE T1.first_name = "Carlo" AND T1.last_name = "Jacobs"
SELECT T1.status FROM event AS T1 INNER JOIN expense AS T2 ON T1.event_id = T2.link_to_event WHERE T2.expense_description = 'Post Cards, Posters' AND T1.event_date = '2019/8/20'
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Brent" AND T2.last_name = "Thomason"
SELECT COUNT(member_id) FROM member WHERE link_to_major = (SELECT major_id FROM major WHERE major_name = "Business") AND t_shirt_size = "medium"
SELECT T1.department FROM major AS T1 INNER JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.position = 'President'
SELECT T1.date_received FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Connor" AND T2.last_name = "Hilton"
SELECT COUNT(budget.budget_id) FROM budget AS b JOIN event AS e ON b.link_to_event = e.event_id WHERE e.event_name = "Yearly Kickoff" AND b.category = "Advertisement" AND b.spent > (SELECT spent FROM budget WHERE category = "October Meeting")
SELECT SUM(cost) FROM expense WHERE expense_description LIKE '%pizza%'
SELECT COUNT(DISTINCT city) FROM zip_code WHERE county = 'Orange' AND state = 'Virginia'
SELECT major_name FROM major WHERE major_id = ( SELECT major_id FROM member WHERE phone = '809-555-3360' )
SELECT COUNT(link_to_member) FROM attendance WHERE link_to_event = 'Women\'s Soccer'
SELECT T1.first_name, T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "School of Applied Sciences, Technology and Education"
SELECT event_name FROM event WHERE status = 'Closed' ORDER BY (SELECT SUM(spent) FROM budget WHERE link_to_event = event.event_id) / (SELECT amount FROM budget WHERE link_to_event = event.event_id) DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT SUM(cost) FROM expense WHERE expense_description LIKE '%food%'
SELECT T1.first_name, T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T1.member_id HAVING COUNT(T2.link_to_event) > 7
SELECT T1.first_name, T1.last_name FROM member AS T1 INNER JOIN budget AS T2 ON T1.member_id = T2.link_to_member INNER JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Yearly Kickoff'
SELECT event_name FROM event ORDER BY cost ASC LIMIT 1
SELECT CAST((SELECT SUM(spent) FROM budget WHERE event_status = 'Yearly Kickoff') AS REAL) * 100 / (SELECT SUM(spent) FROM budget)
SELECT T1.source FROM income AS T1 WHERE T1.date_received LIKE '%2019-09-%' ORDER BY T1.amount DESC LIMIT 1
SELECT COUNT(member_id) FROM major WHERE major_name = 'Physics Teaching'
SELECT event_name FROM event JOIN budget ON event.event_id = budget.link_to_event WHERE budget.category = 'advertisement' ORDER BY budget.amount DESC LIMIT 1
SELECT CASE WHEN T1.link_to_member = 'Maya Mclean' THEN 'Yes' ELSE 'No' END FROM attendance AS T1 INNER JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Women''s Soccer'
SELECT T1.cost FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'September Speaker'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.cost DESC LIMIT 1
SELECT expense_description, SUM(cost) FROM expense WHERE link_to_event = 'October Meeting' AND approved = 'Yes' GROUP BY expense_description
SELECT category, spent FROM budget WHERE link_to_event = 'April Speaker' ORDER BY spent ASC
SELECT SUM(cost) FROM expense WHERE expense_date = '2019-08-20'
SELECT T1.first_name, T1.last_name, SUM(T2.cost) FROM member AS T1 INNER JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v" GROUP BY T1.first_name, T1.last_name
SELECT expense_description FROM expense WHERE link_to_member = 'Sacha Harrison'
SELECT T1.category FROM budget AS T1 INNER JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215'
SELECT T1.last_name, T2.department, T3.college FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id JOIN major AS T3 ON T2.major_id = T3.major_id
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215' AND T1.category IN (SELECT category FROM budget WHERE event_status = 'approved')
SELECT CAST(SUM(income.amount) AS REAL) * 100 / SUM(income.amount) FROM income INNER JOIN member ON income.link_to_member = member.member_id WHERE member.t_shirt_size = 'medium' AND income.source = 'Student_Club'
SELECT event_name FROM event WHERE status = 'closed' AND event_date BETWEEN '2019-03-15' AND '2020-03-20'
SELECT T1.first_name, T1.last_name, T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > (SELECT AVG(cost) FROM expense)
SELECT m.first_name, m.last_name FROM member AS m JOIN expense AS e ON m.member_id = e.link_to_member WHERE e.expense_description = 'water' OR e.expense_description = 'veggie tray' OR e.expense_description = 'supplies' LIMIT 1
SELECT member.first_name, member.last_name FROM member JOIN income ON member.member_id = income.link_to_member WHERE income.date_received = '2019-09-09' LIMIT 10
SELECT CAST((COUNT(CASE WHEN T1.Admission = 'In-patient' THEN 1 ELSE 0 END) AS REAL) / (SELECT COUNT(DISTINCT T2.ID) FROM Patient AS T2 WHERE T2.SEX = 'Male') * 100) AS percentage FROM Examination AS T1 WHERE T1.Admission = 'In-patient' AND T1.Patient.SEX = 'Male'
SELECT COUNT(CASE WHEN T1.SEX = 'Female' AND STRFTIME('%Y', T2.Birthday) > '1930' THEN 1 ELSE 0 END) * 100.0 / COUNT(CASE WHEN T1.SEX = 'Female' THEN 1 ELSE 0 END) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID
SELECT SUM(CASE WHEN T1.Admission = 'Outpatient' THEN 1 ELSE 0 END) / SUM(CASE WHEN T1.Admission = 'Inpatient' THEN 1 ELSE 0 END) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = 'SLE'
SELECT T1.Diagnosis FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.ID = 30609
SELECT T1.ID, T1.SEX, T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.LDH > 190
SELECT T1.ID, T1.Birthday FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 1
SELECT T1.ID, T1.SEX, T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 1
SELECT COUNT(Patient.ID) FROM Patient JOIN Examination ON Patient.ID = Examination.ID WHERE Patient.SEX = 'Female' AND Examination.KCT = 'Yes' AND STRFTIME('%Y', Examination.Examination Date) = '1997'
SELECT COUNT(T1.ID) FROM "Examination" AS T1 INNER JOIN "Patient" AS T2 ON T1.ID = T2.ID WHERE T1.Thrombosis = 1 AND STRFTIME('%Y', T1.Examination Date) = '1997' AND T2.SEX = 'Female'
SELECT T1.Diagnosis FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID ORDER BY T1.Birthday LIMIT 1
SELECT L.Date, strftime('%Y', 'SELECT STRFTIME("%Y", P.Birthday) - STRFTIME("%Y", P.FirstDate) + (STRFTIME("%m", P.FirstDate) < STRFTIME("%m", P.Birthday)) FROM Patient WHERE ID = E.ID LIMIT 1') AS patient_age FROM Laboratory AS L JOIN Patient AS P ON L.ID = P.ID JOIN Examination AS E ON P.ID = E.ID WHERE E.Symptoms = 'SJS' ORDER BY L.Date DESC LIMIT 1
SELECT COUNT(CASE WHEN T1.SEX = 'Male' THEN 1 ELSE NULL END), COUNT(CASE WHEN T1.SEX = 'Female' THEN 1 ELSE NULL END) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.UA > 20
SELECT count(*) FROM Examination WHERE STRFTIME('%Y', Examination Date) BETWEEN '1990' AND '1993' AND STRFTIME('%Y', Birthday) < '1990'
SELECT T1.Diagnosis, T2.Description FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T1.HGB DESC LIMIT 1
SELECT E.aCL IgG FROM Examination AS E JOIN Patient AS P ON E.ID = P.ID WHERE P.Diagnosis = 'SLE' AND E.Examination Date = '1993/11/12'
SELECT T1.TP - T2.TP FROM "Laboratory" AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Birthday = '1959-02-18' AND T1.Date BETWEEN '1981-11-01' AND '1981-12-31'
SELECT T1.ID FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID INNER JOIN Laboratory AS T3 ON T1.ID = T3.ID WHERE T2.Examination Date BETWEEN '1987-07-06' AND '1996-01-31' AND T3.GPT > 30 AND T3.ALB < 4
SELECT COUNT(ID) FROM Examination WHERE Thrombosis = 2 AND ANA_Pattern = 'S' AND aCL_IgM * 1.2 > ( SELECT AVG(aCL_IgM) FROM Examination )
SELECT DISTINCT p.ID FROM Patient AS p JOIN Examination AS e ON p.ID = e.ID JOIN Laboratory AS l ON e.ID = l.ID WHERE l.Date LIKE '1991-10%' AND l.T-BIL IS NULL
SELECT AVG(ALB) FROM "Laboratory" WHERE SEX = 'Female' AND PLT > 400 AND Diagnosis = 'SLE'
SELECT count(T1.ID) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Female' AND T2.Diagnosis = 'APS'
SELECT COUNT(CASE WHEN T1.SEX = 'Female' THEN 1 END) * 100.0 / COUNT(T1.ID) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.Birthday LIKE '1980%' AND T2.Symptoms = 'RA'
SELECT T1.UA FROM Laboratory AS T1 INNER JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = 57266 AND T1.UA BETWEEN 38.0 AND 67.0
SELECT T1.ID FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Male' AND T2.GPT > 35
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.KCT LIKE '%ALT%'
SELECT T1.ID, T1.SEX, T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.UN = 1
SELECT P.SEX, T_BIL.T_BIL FROM "Patient" AS P JOIN "Examination" AS E ON P.ID = E.ID JOIN "Laboratory" AS T_BIL ON E.ID = T_BIL.ID WHERE T_BIL.T_BIL > 40.8 OR T_BIL.T_BIL < 17.2 GROUP BY P.SEX
SELECT avg(CAST(strftime('%J', 'Birthday') - strftime('%J', 'Description') AS INTEGER) / 365.25) FROM Patient WHERE SEX = 'Male' AND UA > 200
SELECT count(ID) FROM Patient WHERE Birthday < strftime('%Y', 'now') - 50
SELECT count(ID) FROM Examination WHERE "Birthday" BETWEEN '1936-01-01' AND '1956-12-31' AND "Symptoms" LIKE '%CPK%'
SELECT T1.ID, T1.SEX, T1.Birthday FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID JOIN Laboratory AS T3 ON T1.ID = T3.ID WHERE T3.GLU < 200 AND T3.T-CHO > 100
SELECT T1.ID, T1.Description FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.RBC < (SELECT Rbc FROM Patient WHERE id = T1.id) LIMIT 10
SELECT T1.ID, T1.SEX FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = 'SLE' AND T2.HGB = 10.0 ORDER BY T1.Birthday DESC LIMIT 1
SELECT p.ID, p.Birthday FROM Patient AS p JOIN Laboratory AS l ON p.ID = l.ID GROUP BY p.ID HAVING COUNT(l.HCT) >= 2
SELECT count(ID) FROM Examination WHERE PLT < 600 GROUP BY ID HAVING count(ID) > 0
SELECT P.* FROM Patient AS P JOIN Examination AS E ON P.ID = E.ID JOIN Laboratory AS L ON E.ID = L.ID WHERE STRFTIME('%Y', L.Date) = '1984' AND STRFTIME('%Y', P.Birthday) < '50' AND L.PLT != 0
SELECT CAST(ROUND((COUNT(CASE WHEN T1.SEX = 'Female' AND T2.PT > 12.5 / T2.WBC * T2.PLT * 0.01 * T2.PT / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T2.WBC * 100 / T
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Male' AND T1.WBC < 10 AND T2.FG > 150
SELECT count(*) FROM Patient p, Laboratory l WHERE p.ID = l.ID AND l.IGG > 100
SELECT COUNT(T1.ID) FROM "Patient" AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.IGG = 0 AND T2.Symptoms = 'Yes'
SELECT count(Patient.ID) FROM Patient JOIN Examination ON Patient.ID = Examination.ID WHERE Examination.IGM = 0 AND Patient.First_Date > '1990-01-01'
SELECT Diagnosis FROM Examination WHERE "aCL IgM" > 0 GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM Patient WHERE Description IS NULL
SELECT count(*) FROM Patient p JOIN Examination e ON p.ID = e.ID WHERE e.CRE != null AND e.CRE > 1.5 AND p.Birthday NOT LIKE '%70%'
SELECT count(Patient.ID) FROM Patient INNER JOIN Examination ON Patient.ID = Examination.ID WHERE Examination.RNP = 'Normal' AND Patient.Admission = 'Yes'
SELECT count(*) FROM Examination WHERE "ANA Pattern" != "SM" AND Thrombosis != 1
SELECT COUNT(T1.ID) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.ANA = 0 AND T2.Symptoms = '' AND T1.SEX = 'Female'
SELECT COUNT(T1.ID) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.ANA = 0 AND T2.SSB = 0 AND T1.SEX = 'Male'
SELECT T1.Birthday FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU > 100 ORDER BY T1.Birthday LIMIT 1
SELECT count(*) FROM Examination WHERE CPK <= 50 AND GOT > 0
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = "2016" GROUP BY T1.id ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT away_player_11 FROM Match WHERE league_id = ( SELECT id FROM League WHERE name = 'Scotland Premier League' ) AND season = '2010' GROUP BY away_player_11 ORDER BY COUNT(*) DESC LIMIT 1
SELECT T_Attributes.buildUpPlaySpeed FROM Team_Attributes INNER JOIN Team ON Team_Attributes.team_api_id = Team.team_api_id ORDER BY T_Attributes.buildUpPlaySpeed DESC LIMIT 4
SELECT League.name FROM League JOIN Match ON League.id = Match.league_id WHERE Match.season = '2016' AND Match.goal = 'draw' GROUP BY League.name ORDER BY COUNT(Match.id) DESC LIMIT 1
SELECT Player_Attributes.player_name FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id WHERE Player_Attributes.sprint_speed >= 97 AND Player.birthday BETWEEN '2013-01-01' AND '2015-12-31'
SELECT T1.name, COUNT(*) FROM Match AS T1 JOIN League AS T2 ON T1.country_id = T2.id GROUP BY T1.country_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT T2.team_fifa_api_id FROM Team_Attributes AS T2 JOIN Team AS T1 ON T2.team_api_id = T1.team_api_id WHERE T2.buildUpPlaySpeed BETWEEN 50 AND 60
SELECT T_Attributes.team_long_name FROM Team_Attributes JOIN Team ON Team.team_api_id = Team_Attributes.team_api_id WHERE Team_Attributes.buildUpPlayPassing > 10 AND Team_Attributes.date = '2012'
SELECT COUNT(player_api_id) * 100.0 / SUM(COUNT(player_api_id)) FROM Player WHERE birthday BETWEEN '1987-01-01' AND '1992-12-31' AND preferred_foot = 'left'
SELECT SUM(CAST(long_shots AS REAL) * 1) / COUNT(DISTINCT player_api_id) FROM Player_Attributes WHERE player_api_id = 168846
SELECT Player.player_name FROM Player JOIN Player_Attributes ON Player.player_api_id = Player_Attributes.player_api_id WHERE Player.height > 180 ORDER BY Player_Attributes.heading_accuracy DESC LIMIT 10
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = '2009/2010' AND T2.home_team_goal > T2.away_team_goal
SELECT "Player_Attributes".player_name FROM Player_Attributes JOIN Player ON Player."player_api_id" = Player.player_api_id WHERE strftime('%Y', Player.birthday) = '1970' AND strftime('%m', Player.birthday) = '10'
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Gabriel Tamas' AND T1.date = '2011-01-01'
SELECT AVG(home_team_goal) FROM Match WHERE season = '2010/2011' AND country_id = ( SELECT id FROM Country WHERE name = 'Poland' )
SELECT avg(Player_Attributes.finishing) FROM Player_Attributes INNER JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id ORDER BY finishing DESC LIMIT 1
SELECT avg(Player_Attributes.overall_rating) FROM Player_Attributes WHERE Player_Attributes.overall_rating > 170 AND Player_Attributes.date BETWEEN '2010-01-01' AND '2015-12-31'
SELECT (AVG(Player_Attributes.ball_control) - AVG(Player_Attributes.ball_control)) FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id WHERE Player.player_name = 'Abdou Diallo' AND Player.player_name = 'Aaron Appindangoye'
SELECT CASE WHEN STRFTIME('%Y', 'SELECT birthday FROM Player WHERE player_api_id = %s') < STRFTIME('%Y', 'SELECT birthday FROM Player WHERE player_api_id = %s') THEN 'Aaron Lennon' ELSE 'Abdelaziz Barrada' END FROM Player WHERE player_api_id = 'Aaron Lennon' LIMIT 1
SELECT Player.player_name FROM Player JOIN "Player_Attributes" ON Player.player_api_id = "Player_Attributes".player_api_id ORDER BY Player.height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes AS pa JOIN Player AS p ON pa.player_api_id = p.player_api_id WHERE pa.preferred_foot = 'left' AND pa.home_player_X1 = 1
SELECT COUNT(T1.id) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE STRFTIME('%Y', T2.birthday) < '1986' AND T1.home_player_Y1 = T1.home_player_X1 AND T1.home_player_Y2 = T1.home_player_X2 AND T1.home_player_Y3 = T1.home_player_X3 AND T1.home_player_Y4 = T1.home_player_X4 AND T1.home_player_Y5 = T1.home_player_X5 AND T1.home_player_Y6 = T1.home_player_X6 AND T1.home_player_Y7 = T1.home_player_X7 AND T1.home_player_Y8 = T1.home_player_X8 AND T1.home_player_Y9 = T1.home_player_X9 AND T1.home_player
SELECT Player.player_name FROM Player JOIN Player_Attributes ON Player.player_api_id = Player_Attributes.player_api_id WHERE Player_Attributes.volleys > 70 AND Player_Attributes.dribbling > 70
SELECT COUNT(*) FROM Match AS m JOIN League AS l ON m.country_id = l.id WHERE l.name = 'Belgium Jupiler League' AND strftime('%Y-%m', date) = '2009-04'
SELECT League.name FROM League JOIN Match ON League.id = Match.league_id WHERE Match.season = '2008/2009' GROUP BY League.name ORDER BY COUNT(Match.id) DESC LIMIT 1
SELECT (CAST(Player_Attributes.overall_rating AS REAL) - CAST(Player_Attributes.overall_rating AS REAL)) / CAST(Player_Attributes.overall_rating AS REAL) FROM Player_Attributes WHERE player_api_id = 'Ariel Borysiuk' AND overall_rating = (SELECT overall_rating FROM Player_Attributes WHERE player_api_id = 'Paulin Puel')
SELECT sum(Player_Attributes.overall_rating) / count(Player_Attributes.id) FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id WHERE Player.player_name = "Pietro Marino"
SELECT Team_Attributes.chanceCreationPassing, Team_Attributes.chanceCreationPassingClass FROM Team_Attributes JOIN Team ON Team_Attributes.team_api_id = Team.team_api_id WHERE Team.team_short_name = 'Ajax'
SELECT Player.player_name FROM Player JOIN Player_Attributes ON Player.player_api_id = Player_Attributes.player_api_id WHERE Player_Attributes.overall_rating = 77 AND Player_Attributes.date = '2016/6/23' ORDER BY Player.birthday DESC LIMIT 1
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Aaron Mooy' AND T1.date = '2016/02/04'
SELECT T1.attacking_work_rate FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.date = '2015/5/1' AND T2.player_name = 'Francesco Migliore'
SELECT T1.date FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Kevin Constant' ORDER BY T1.crossing DESC LIMIT 1
SELECT T1.buildUpPlayPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id JOIN League AS L ON T2.team_fifa_api_id = L.id WHERE T2.team_short_name = 'FC Lorient' AND T1.date = '2010/02/22'
SELECT T_Attributes.defence_aggression_class FROM Team_Attributes JOIN Team ON Team_Attributes.team_api_id = Team.team_api_id JOIN League ON Team.team_fifa_api_id = League.id WHERE Team.team_short_name = "Hannover 96" AND Team_Attributes.date = "2015/9/10"
SELECT avg(Player_Attributes.overall_rating) FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id WHERE Player.player_name = 'Marko Arnautovic' AND Player_Attributes.date BETWEEN '2007/02/22' AND '2016/04/21'
SELECT CAST(Player_Attributes.overall_rating AS REAL) * 100 / Player_Attributes.overall_rating, Player.player_name FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id JOIN Match ON Player_Attributes.date = Match.date WHERE Player_Attributes.player_api_id = 14864 AND Player.player_name = 'Landon Donovan' AND Player.player_name = 'Jordan Bowery' AND Match.date = '2013-07-12' LIMIT 1
SELECT Player.player_name FROM Player JOIN Player_Attributes ON Player.player_api_id = Player_Attributes.player_api_id WHERE Player.height = (SELECT MAX(height) FROM Player)
SELECT Player.player_name FROM Player JOIN Player_Attributes ON Player.player_api_id = Player_Attributes.player_api_id WHERE Player_Attributes.strength = (SELECT MAX(strength) FROM Player_Attributes)
SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_X1 WHERE T2.home_player_X1 IS NOT NULL AND T2.home_player_X1 != 0 AND T2.home_player_X1 != -1
SELECT T2.team_short_name FROM Team AS T1 JOIN Team_Attributes AS TA1 ON T1.team_api_id = TA1.team_api_id JOIN Team AS T2 ON T1.team_fifa_api_id = T2.team_fifa_api_id WHERE TA1.buildUpPlayPassingClass = 'safe'
SELECT COUNT(player_name) FROM Player WHERE player_name LIKE "%Aaron%" AND birthday > "1990-01-01"
SELECT (Player_Attributes.overall_rating - Player_Attributes.jumping) FROM Player_Attributes WHERE Player_Attributes.id = 6 AND Player_Attributes.id = 23
SELECT DISTINCT player_api_id FROM Player_Attributes WHERE potential <= 10 AND preferred_foot = 'right' LIMIT 4
SELECT COUNT(T1.id) FROM Player_Attributes AS T1 INNER JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.crossing IS NOT NULL AND T2.preferred_foot = 'left' AND T1.potential = ( SELECT MAX(potential) FROM Player_Attributes WHERE crossing IS NOT NULL AND preferred_foot = 'left' )
SELECT home_team_goal, away_team_goal FROM "Match" WHERE date = '2008-09-24' AND league_id = ( SELECT id FROM "League" WHERE name = 'Belgian Jupiler League' )
SELECT T_Attributes.buildUpPlaySpeedClass FROM Team_Attributes JOIN Team ON Team_Attributes.team_api_id = Team.team_api_id WHERE Team.team_short_name = 'KSV Cercle Brugge'
SELECT "finishing", "curve" FROM Player_Attributes ORDER BY weight DESC LIMIT 1
SELECT league_id FROM Match WHERE season = '2015-2016' GROUP BY league_id COUNT(*)
SELECT T2.player_name FROM Player AS P JOIN Match AS M ON P.player_api_id = M.away_player_11 WHERE M.away_team_api_id = T1.team_api_id ORDER BY M.away_team_goal DESC LIMIT 1
SELECT Player.player_name FROM Player JOIN Player_Attributes ON Player.player_api_id = Player_Attributes.player_api_id WHERE Player_Attributes.overall_rating = (SELECT MAX(overall_rating) FROM Player_Attributes)
SELECT COUNT(Player_Attributes.id) * 100.0 / SUM(COUNT(Player_Attributes.id)) FROM Player_Attributes INNER JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id WHERE Player.height < 180 AND Player_Attributes.strength > 70
SELECT T1.driverRef FROM drivers AS T1 INNER JOIN qualifying AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T2.q1 = 'eliminated' AND T3.round = 20
SELECT T1.surname FROM drivers AS T1 INNER JOIN qualifying AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.round = 19 AND T2.q2 = 'Q2'
SELECT T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = 'Germany'
SELECT lat, lng FROM circuits WHERE name = 'Australian Grand Prix'
SELECT lat, lng FROM circuits WHERE name = 'Abu Dhabi'
SELECT qualifying.q1 FROM qualifying JOIN drivers ON qualifying.driverId = drivers.driverId WHERE qualifying.raceId = 354 AND drivers.forename = 'Bruno' AND drivers.surname = 'Senna'
SELECT T1.number FROM drivers AS T1 INNER JOIN qualifying AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T2.q3 = '0:01:54'
SELECT COUNT(*) FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = 'Bahrain Grand Prix' AND year = 2007) AND position > 15
SELECT driverStandings.forename, driverStandings.surname FROM driverStandings JOIN results ON driverStandings.raceId = results.raceId WHERE results.raceId = 592 ORDER BY drivers.dob DESC LIMIT 1
SELECT T1.forename, T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T2.time = '0:01:27' AND T3.round = 161
SELECT lat, lng FROM circuits WHERE name = 'Malaysian Grand Prix'
SELECT constructors.url FROM constructors JOIN constructorResults ON constructors.constructorId = constructorResults.constructorId JOIN races ON constructorResults.raceId = races.raceId WHERE races.round = 9 ORDER BY constructorResults.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.q3 = '0:01:33' AND T2.raceId = 45
SELECT RACE.url FROM Races AS RACE WHERE RACE.raceId = 901
SELECT driverId FROM driverStandings JOIN races ON driverStandings.raceId = races.raceId WHERE races.round = 872 ORDER BY dob LIMIT 1
SELECT T1.nationality FROM drivers AS T1 INNER JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.fastestLapSpeed DESC LIMIT 1
SELECT CAST(( SELECT fastestLapSpeed FROM "lapTimes" WHERE driverId = ( SELECT driverId FROM "drivers" WHERE forename = 'Paul' AND surname = 'Desta' ) AND raceId = 853 ) AS REAL) / CAST(( SELECT fastestLapSpeed FROM "lapTimes" WHERE driverId = ( SELECT driverId FROM "drivers" WHERE forename = 'Paul' AND surname = 'Desta' ) AND raceId = 854 ) AS REAL) * 100
SELECT COUNT(driverId) WHERE driverId IN (SELECT driverId FROM results WHERE raceId IN (SELECT raceId FROM races WHERE date = '1983-07-16')) GROUP BY driverId
SELECT T1.name FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T2.year = (SELECT MIN(year) FROM seasons)
SELECT Drivers.forename, Drivers.surname FROM Drivers INNER JOIN results ON Drivers.driverId = results.driverId ORDER BY results.points DESC LIMIT 1
SELECT d.forename, r.name AS race_name FROM lapTimes AS lt JOIN drivers AS d ON lt.driverId = d.driverId JOIN races AS r ON lt.raceId = r.raceId ORDER BY lt.time DESC LIMIT 1
SELECT average(time) FROM lapTimes WHERE driverId = (SELECT driverId FROM drivers WHERE forename = 'Lewis' AND surname = 'Hamilton') AND raceId = (SELECT raceId FROM races WHERE name = '2009 Malaysian Grand Prix')
SELECT CAST(SUM(CASE WHEN STRFTIME('%Y', r.date) BETWEEN '2010' AND strftime('%Y', r.date) END) AS REAL) / SUM(r.laps) * 100 FROM results AS r JOIN drivers AS d ON r.driverId = d.driverId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton'
SELECT d.forename, d.nationality, MAX(cr.points) FROM driverStandings AS cr JOIN drivers AS d ON cr.driverId = d.driverId WHERE cr.wins = ( SELECT MAX(wins) FROM driverStandings ) GROUP BY d.driverId
SELECT drivers.forename, drivers.dob FROM drivers WHERE drivers.nationality = 'Japanese' ORDER BY drivers.dob LIMIT 1
SELECT r.name, c.name, c.location FROM races AS r JOIN circuits AS c ON r.circuitId = c.circuitId WHERE r.year = 2005 AND r.round BETWEEN 36 AND 39 AND strftime('%B', r.date) = 'September'
SELECT raceId FROM races JOIN qualifying ON races.raceId = qualifying.raceId WHERE driverId = (SELECT driverId FROM drivers WHERE forename = 'Alex' AND surname = 'Yoong') AND qualifying.number < 20
SELECT r.name, s.year FROM races AS r JOIN qualifying AS q ON r.raceId = q.raceId JOIN drivers AS d ON q.driverId = d.driverId WHERE d.forename = 'Michael' ORDER BY r.name, s.year LIMIT 1
SELECT R.name, CR.points FROM races AS R JOIN constructorResults AS CR ON R.raceId = CR.raceId WHERE CR.driverId = ( SELECT driverId FROM drivers WHERE forename = 'Lewis' AND surname = 'Hamilton' ) ORDER BY R.year LIMIT 1
SELECT CAST(STRFTIME('%Y', '1950') AS INTEGER) AS year FROM races WHERE location LIKE '%Europe%' AND name LIKE '%Germany%' LIMIT 1
SELECT lat, lng FROM circuits WHERE name = 'Silverstone Circuit'
SELECT name FROM circuits WHERE location = 'Marina Bay Street Circuit'
SELECT T1.nationality FROM drivers AS T1 ORDER BY T1.dob LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = ( SELECT raceId FROM seasons AS T3 WHERE year = 2007 ORDER BY round LIMIT 1 ) AND T2.position = 1
SELECT R.name FROM Races AS R JOIN Qualifying AS Q ON R.raceId = Q.raceId JOIN DriverStandings AS DS ON R.raceId = DS.raceId JOIN Drivers AS D ON DS.driverId = D.driverId WHERE D.forename = 'Lewis' ORDER BY DS.position DESC LIMIT 1
SELECT MAX(fastestLapSpeed) FROM results WHERE raceId = ( SELECT raceId FROM seasons WHERE year = 2009 LIMIT 1 ) AND raceId IN ( SELECT raceId FROM races WHERE name = 'Spanish Grand Prix' )
SELECT T1.rank FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.forename = 'Lewis' AND T2.surname = 'Hamilton' AND T1.raceId = ( SELECT raceId FROM races WHERE name = '2008 Chinese Grand Prix' ) LIMIT 1
SELECT T1.time FROM results AS T1 INNER JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = 'AustChinesian Grand Prix' AND T1.position = 2
SELECT count(DISTINCT driverId) FROM driverStandings WHERE raceId = (SELECT raceId FROM races WHERE name = '2008 Chinese Grand Prix') AND driverId IN (SELECT driverId FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = '2008 Chinese Grand Prix') AND position IS NOT NULL)
SELECT (CASE WHEN (SELECT results.time FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = '2008 Australian Grand Prix') AND driverId = (SELECT driverId FROM drivers ORDER BY driverId DESC LIMIT 1)) < (SELECT results.time FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = '2008 Australian Grand Prix') AND driverId = (SELECT driverId FROM drivers ORDER BY position DESC LIMIT 1)) THEN CAST((STRFTIME('%s', (SELECT results.time FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = '2008 Australian Grand Prix') AND driverId = (SELECT driverId FROM drivers ORDER BY driverId DESC LIMIT 1)) ) - STRFTIME('%s', (SELECT results.time FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = '2008 Australian Grand Prix') AND driverId = (SELECT driverId FROM drivers ORDER BY position DESC LIMIT 1))) AS REAL) / STRFTIME('%s', (SELECT results.time FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = '200
SELECT count(*) FROM circuits WHERE location = 'Adelaide' AND country = 'Australia'
SELECT MAX(points) FROM constructorStandings WHERE nationality = 'British'
SELECT T1.name FROM constructors AS T1 INNER JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId INNER JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T2.points = 0 AND T3.raceId = 291
SELECT COUNT(constructorId) FROM constructorResults WHERE constructorId IN ( SELECT constructorId FROM constructors WHERE nationality = 'Japan' ) AND raceId IN ( SELECT raceId FROM races WHERE round = 2 ) GROUP BY constructorId HAVING SUM(points) = 0
SELECT COUNT(r.raceId) * 100.0 / SUM(COUNT(r.raceId)) FROM races AS r JOIN seasons AS s ON r.year = s.year WHERE r.name LIKE '%Japan%' AND r.year BETWEEN 2007 AND 2009
SELECT T1.year, AVG(CAST(T1.time AS REAL)) FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year WHERE T2.statusId = (SELECT statusId FROM status WHERE status = 'Finished') GROUP BY T1.year HAVING T1.year < 1975
SELECT T1.lap FROM lapTimes AS T1 INNER JOIN results AS T2 ON T1.raceId = T2.raceId AND T1.driverId = T2.driverId WHERE T2.year = 2009 AND T2.rank = 1 ORDER BY T1.lap DESC LIMIT 1
SELECT AVG(CAST(REPLACE(fastestLapSpeed, ',', '.') AS REAL)) FROM results WHERE raceId = ( SELECT raceId FROM races WHERE name = 'Spanish Grand Prix' AND year = 2009 )
SELECT CAST(SUM(CASE WHEN dob < '1985-01-01' AND lap > 50 THEN 1 ELSE 0 END) AS REAL) / COUNT(DISTINCT driverId) * 100 FROM drivers WHERE year BETWEEN 2000 AND 2005
SELECT COUNT(driverId) FROM drivers WHERE nationality = 'French' AND CAST(strftime('%H:%M:%S', lapTimes.time) AS REAL) < 2.00
SELECT driverRef FROM drivers WHERE nationality = 'American'
SELECT driverId FROM drivers ORDER BY dob LIMIT 3
SELECT T1.name FROM drivers AS T1 INNER JOIN constructors AS T2 ON T1.nationality = T2.nationality WHERE T1.nationality = 'German' ORDER BY T1.dob LIMIT 1
SELECT driverId, code FROM drivers WHERE dob LIKE '%1971%' ORDER BY fastestLapTime DESC LIMIT 1
SELECT count(*) FROM results WHERE raceId BETWEEN 50 AND 100 AND statusId = (SELECT statusId FROM status WHERE status = 'Disqualified')
SELECT c.name, c.location, c.lat, c.lng FROM circuits AS c JOIN races AS r ON c.circuitId = r.circuitId WHERE c.location = 'Austria'
SELECT s.year, r.name, r.date, r.time FROM seasons AS s JOIN races AS r ON s.year = r.year JOIN qualifying AS q ON r.raceId = q.raceId JOIN drivers AS d ON q.driverId = d.driverId WHERE d.dob = ( SELECT dob FROM drivers ORDER BY dob LIMIT 1 )
SELECT d.forename, d.surname FROM drivers AS d JOIN qualifying AS q ON d.driverId = q.driverId WHERE d.nationality = 'German' AND d.dob BETWEEN '1980-01-01' AND '1985-12-31' ORDER BY AVG(CAST(p.duration AS REAL)) LIMIT 3
SELECT T1.time FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Canadian Grand Prix' AND T2.year = 2008
SELECT T1.constructorRef FROM constructors AS T1 INNER JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId INNER JOIN results AS T3 ON T2.constructorId = T3.constructorId WHERE T3.raceId = ( SELECT raceId FROM seasons WHERE year = 2009 ORDER BY round LIMIT 1 ) AND T3.position = 1 LIMIT 1
SELECT superpower.power_name FROM superpower JOIN hero_power ON superpower.id = hero_power.power_id JOIN superhero ON hero_power.hero_id = superhero.id WHERE superhero.superhero_name = '3-D Man'
SELECT constructors.name, constructors.nationality, constructorResults.points FROM constructorResults JOIN constructors ON constructorResults.constructorId = constructors.constructorId JOIN races ON constructorResults.raceId = races.raceId WHERE races.name = 'Monaco Grand Prix' AND races.year BETWEEN 1980 AND 2010 GROUP BY constructors.constructorId ORDER BY constructorResults.points DESC LIMIT 1
SELECT T1.forename, T1.surname FROM drivers AS T1 INNER JOIN qualifying AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.circuitId = ( SELECT circuitId FROM circuits WHERE name = 'Marina Bay Street Circuit' ) AND T3.year = 2008 AND T2.position = 1
SELECT T1.forename, T1.surname, T2.name FROM drivers AS T1 JOIN races AS T2 ON T1.driverId = T2.driverId ORDER BY T1.dob DESC LIMIT 1
SELECT COUNT(r.driverId) FROM results AS r JOIN races AS ra ON r.raceId = ra.raceId WHERE ra.name = 'Canadian Grand Prix' GROUP BY r.driverId ORDER BY accidents DESC LIMIT 1
SELECT T1.forename, T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.time LIMIT 20
SELECT * FROM lapTimes WHERE raceId IN (SELECT raceId FROM races WHERE circuitId IN (SELECT circuitId FROM circuits WHERE location = 'Italy'))
SELECT COUNT(*) FROM superhero WHERE superhero_name LIKE '%Super Strength%' AND height_cm > 200
SELECT COUNT(T1.hero_id) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = 'Agility' JOIN superhero AS T3 ON T1.hero_id = T3.id WHERE T3.eye_colour_id = 2
SELECT superhero_name FROM superhero WHERE eye_colour_id = 2 AND hair_colour_id = 2
SELECT s.superhero_name FROM superhero AS s JOIN publisher AS p ON s.publisher_id = p.id WHERE p.publisher_name = 'Marvel Comics' ORDER BY s.height_cm DESC
SELECT T1.superhero_name, T2.colour FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id GROUP BY T1.superhero_name ORDER BY COUNT(T2.colour) DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Super Strength' AND T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT T1.publisher_name FROM publisher AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.height_cm LIMIT 1
SELECT COUNT(T1.id) FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id INNER JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T2.colour = 'gold' AND T3.publisher_name = 'Marvel Comics'
SELECT superhero_name FROM superhero INNER JOIN hero_attribute ON superhero.id = hero_id INNER JOIN attribute ON hero_attribute.attribute_id = attribute_id WHERE attribute_name = 'Intelligence' ORDER BY attribute_value LIMIT 1
SELECT r.race FROM race AS r JOIN superhero AS sh ON r.id = sh.race_id WHERE sh.superhero_name = 'Copycat'
SELECT superhero_name FROM superhero JOIN hero_attribute ON superhero.id = hero_attribute.hero_id JOIN attribute ON hero_attribute.attribute_id = attribute.id WHERE attribute_value < 50
SELECT superhero_name FROM superhero JOIN hero_power ON superhero.id = hero_id JOIN superpower ON hero_power.power_id = superpower.id WHERE power_name = 'death touch'
SELECT COUNT(T1.id) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id JOIN hero_attribute AS T3 ON T1.id = T3.hero_id WHERE T2.gender = 'Female' AND T3.attribute_value = 100
SELECT CAST(STRFTIME('%d', (100 * COUNT(T1.alignment_id) / COUNT(T1.alignment_id))) AS REAL) || '%' FROM alignment AS T1 JOIN superhero AS T2 ON T1.id = T2.alignment_id WHERE T1.alignment = 'self-interest' OR T1.alignment = 'moral code' AND T2.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT (SELECT COUNT(id) FROM superhero WHERE publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'DC') ) - (SELECT COUNT(id) FROM superhero WHERE publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel'))
SELECT publisher_id FROM publisher WHERE publisher_name = "Star Trek"
SELECT count(*) from superhero where full_name IS NULL
SELECT AVG(weight_kg) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Female')
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.gender_id IN (SELECT id FROM gender WHERE gender = 'male') LIMIT 5
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id IS NULL
SELECT T1.colour FROM colour AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185
SELECT CAST(SUM(CASE WHEN T1.publisher_name = 'Marvel Comics' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.publisher_name) FROM publisher AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.height_cm BETWEEN 150 AND 180
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Male' AND T1.weight_kg > ( SELECT AVG(weight_kg) * 0.79 FROM superhero WHERE weight_kg IS NOT NULL )
SELECT superpower.power_name FROM superpower JOIN hero_power ON superpower.id = hero_power.power_id WHERE hero_power.hero_id = 1
SELECT COUNT(hero_id) FROM hero_power JOIN superpower ON hero_power.power_id = superpower.id WHERE superpower.power_name = 'stealth'
SELECT superhero.full_name FROM superhero JOIN hero_attribute ON superhero.id = hero_attribute.hero_id JOIN attribute ON hero_attribute.attribute_id = attribute.id WHERE attribute.attribute_name = 'strength' ORDER BY hero_attribute.attribute_value DESC LIMIT 1
SELECT superhero_name FROM superhero JOIN publisher ON superhero.publisher_id = publisher.id WHERE publisher_name = 'Dark Horse Comics' ORDER BY height_cm DESC LIMIT 1
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id JOIN publisher AS T3 ON T2.publisher_id = T3.id WHERE T2.gender_id IN (SELECT id FROM gender WHERE gender = 'Female') AND T3.publisher_name = 'Dark Horse Comics'
SELECT T1.publisher_name FROM publisher AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.publisher_id INNER JOIN colour AS T3 ON T2.eye_colour_id = T3.id INNER JOIN colour AS T4 ON T2.hair_colour_id = T4.id INNER JOIN colour AS T5 ON T2.skin_colour_id = T5.id
SELECT CAST(COUNT(superhero_id) * 100.0 / COUNT(superhero_id) AS REAL) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Female') AND hair_colour_id = (SELECT id FROM colour WHERE colour = 'Blue')
SELECT COUNT(power_id) FROM hero_power WHERE hero_id = (SELECT id FROM superhero WHERE superhero_name = 'Amazo')
SELECT T1.height_cm FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'amber'
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'Black' AND T1.hair_colour_id = (SELECT id FROM colour WHERE colour = 'Black')
SELECT superhero_name FROM superhero WHERE alignment_id = (SELECT id FROM alignment WHERE alignment = 'Neutral')
SELECT COUNT(hero_id) FROM hero_attribute WHERE attribute_value = ( SELECT MAX(attribute_value) FROM hero_attribute WHERE attribute_id = ( SELECT id FROM attribute WHERE attribute_name = 'strength' ) )
SELECT CAST(SUM(CASE WHEN T1."publisher_id" = (SELECT "id" FROM "publisher" WHERE "publisher_name" = 'Marvel Comics') THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1."superhero_name") FROM "superhero" AS T1
SELECT (SELECT weight_kg FROM superhero WHERE superhero_name = 'Emil Blonsky') - (SELECT weight_kg FROM superhero WHERE superhero_name = 'Charles Chandler')
SELECT avg(height_cm) FROM superhero
SELECT T1.power_name FROM superpower AS T1 INNER JOIN hero_power AS T2 ON T1.id = T2.power_id INNER JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = 'Abomination'
SELECT superhero_name FROM superhero ORDER BY height_cm DESC LIMIT 1
SELECT attribute_name, attribute_value FROM hero_attribute JOIN attribute ON hero_attribute.attribute_id = attribute.id WHERE superhero_name = '3-D Man'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id INNER JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'blue' AND T3.colour = 'brown'
SELECT p.publisher_name FROM publisher AS p JOIN superhero AS sh ON p.id = sh.publisher_id WHERE sh.superhero_name IN ('Hawkman', 'Karate Kid', 'Speedy')
SELECT CAST(COUNT(eye_colour_id) AS REAL) * 100 / COUNT(superhero_id) FROM superhero AS s JOIN colour AS c ON s.eye_colour_id = c.id WHERE c.colour = 'blue'
SELECT CAST(COUNT(CASE WHEN superhero.gender_id = 1 THEN 1 ELSE NULL END) AS REAL) / COUNT(CASE WHEN superhero.gender_id = 2 THEN 1 ELSE NULL END) FROM superhero AS superhero WHERE superhero.gender_id IS NOT NULL
SELECT T1.colour FROM colour AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = 'Karen Beecher-Duncan'
SELECT COUNT(DISTINCT T1.hero_id) WHERE T1.weight_kg IS NULL AND T1.eye_colour_id IS NULL
SELECT COUNT(*) FROM superhero WHERE skin_colour_id IN ( SELECT id FROM colour WHERE colour = 'green' ) AND alignment_id IN ( SELECT id FROM alignment WHERE alignment = 'villain' )
SELECT superhero_name FROM superhero JOIN hero_power ON superhero.id = hero_id WHERE superpower_id IN (SELECT id FROM superpower WHERE power_name = 'control wind') ORDER BY superhero_name
SELECT T1.gender FROM gender AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.gender_id INNER JOIN hero_power AS T3 ON T2.id = T3.hero_id INNER JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T4.power_name = 'Phoenix Force'
SELECT (SELECT COUNT(*) FROM superhero WHERE publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'DC') ) - (SELECT COUNT(*) FROM superhero WHERE publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics'))
SELECT CASE WHEN users.DisplayName = 'Harlan' THEN 1 WHEN users.DisplayName = 'Jarrod Dixon' THEN 2 ELSE 0 END AS user_index, users.Reputation FROM users ORDER BY users.Reputation DESC LIMIT 1
SELECT DISTINCT DisplayName FROM users WHERE strftime('%Y', CreationDate) = '2011'
SELECT COUNT(Id) FROM users WHERE LastAccessDate >= '2014-09-01'
SELECT T1.OwnerDisplayName FROM posts AS T1 WHERE T1.Title = "Eliciting priors from experts"
SELECT COUNT(*) FROM posts WHERE OwnerUserId = (SELECT Id FROM users WHERE DisplayName = 'csgillespie')
SELECT T1.LastEditorDisplayName FROM posts AS T1 WHERE T1.Id = ( SELECT Id FROM posts WHERE Title = 'Examples for teaching: Correlation does not mean causation' )
SELECT count(*) FROM posts WHERE OwnerUserId > (SELECT Id FROM users WHERE DisplayName = 'elder') AND Score > 19
SELECT p.Body FROM posts AS p JOIN tags AS t ON p.Id = t.ExcerptPostId WHERE t.TagName = 'bayesian'
SELECT AVG(Score) FROM posts WHERE OwnerUserId = 7
SELECT CAST(SUM(CASE WHEN p2.LastEditorUserId IS NOT NULL THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(p1.Id) FROM posts AS p1 JOIN posts AS p2 ON p1.Id = p2.Id WHERE p1.Score > 5
SELECT T1.FavoriteCount FROM posts AS T1 INNER JOIN comments AS T2 ON T1.Id = T2.PostId INNER JOIN users AS T3 ON T2.UserId = T3.Id WHERE T3.Id = 3025 AND T2.CreationDate = '2014-04-23 20:29:39'
SELECT CASE WHEN posts.Score >= 10 THEN 'Yes' ELSE 'No' END FROM comments JOIN posts ON comments.PostId = posts.Id JOIN users ON comments.UserId = users.Id WHERE users.Id = 23853 AND comments.CreationDate = '2013-07-12 09:08:18' LIMIT 1
SELECT COUNT(p.Id) FROM posts AS p JOIN users AS u ON p.OwnerUserId = u.Id WHERE u.DisplayName = "Tiago Pasqualini"
SELECT T1.UserDisplayName FROM users AS T1 INNER JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT CAST(COUNT(p.Id) AS REAL) / COUNT(v.Id) FROM posts AS p JOIN votes AS v ON p.Id = v.PostId WHERE v.UserId = 24
SELECT T1.ViewCount FROM posts AS T1 WHERE T1.Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT T1.UserDisplayName FROM comments AS T1 WHERE T1.Text = 'thank you user93!'
SELECT T1.DisplayName, T1.Reputation FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Understanding what Dassault iSight is doing?' LIMIT 1
SELECT T1.OwnerDisplayName FROM posts AS T1 WHERE T1.Title = 'Open source tools for visualizing multi-dimensional data'
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT U.DisplayName FROM users AS U JOIN votes AS V ON U.Id = V.UserId JOIN posts AS P ON V.PostId = P.Id WHERE P.Title LIKE '%variance%' AND V.BountyAmount = 50
SELECT p.Title, p.Comment FROM posts AS p JOIN tags AS t ON p.Id = t.ExcerptPostId WHERE t.TagName = 'humor'
SELECT COUNT(DISTINCT UserId) FROM badges WHERE Id > 5
SELECT "UserId" FROM "postHistory" GROUP BY "UserId", "PostId" HAVING COUNT(Id) = 1 AND "Views" >= 1000
SELECT CAST((SUM(CASE WHEN strftime('%Y', "badges"."Date") = '2011' THEN 1 ELSE 0 END) - SUM(CASE WHEN strftime('%Y', "badges"."Date") = '2010' THEN 1 ELSE 0 END)) * 100.0 / SUM(CASE WHEN strftime('%Y', "badges"."Date") = '2010' THEN 1 ELSE 0 END) AS REAL) FROM badges
SELECT avg(UpVotes), avg(Age) FROM users WHERE Views > 10 GROUP BY Id
SELECT CAST(SUM(CASE WHEN strftime('%Y', CreationDate) = '2010' THEN 1 ELSE 0 END) AS REAL) / CAST(SUM(CASE WHEN strftime('%Y', CreationDate) = '2011' THEN 1 ELSE 0 END) AS REAL) FROM votes
SELECT PostId FROM posts WHERE OwnerDisplayName = 'slashnick' ORDER BY AnswerCount DESC LIMIT 1
SELECT CASE WHEN COUNT(posts.OwnerDisplayName) > 0 THEN CASE WHEN posts.OwnerDisplayName = 'Harvey Motulsky' THEN 1 ELSE CASE WHEN posts.OwnerDisplayName = 'Noah Snyder' THEN 2 ELSE 0 END END ELSE 0 END AS popularity FROM posts WHERE OwnerDisplayName IN ('Harvey Motulsky', 'Noah Snyder') GROUP BY OwnerDisplayName ORDER BY popularity DESC LIMIT 1
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.Id = T2.Tags WHERE T2.OwnerDisplayName = 'Mark Meckes' AND T2.CommentCount = 0
SELECT CAST(SUM(CASE WHEN T1.TagName = 'R' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.Id) FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T2.OwnerDisplayName = 'Community'
SELECT (posts.ViewCount - subquery.ViewCount) FROM posts AS subquery JOIN posts AS mornington ON subquery.OwnerUserId = mornington.OwnerUserId WHERE mornington.OwnerDisplayName = 'Mornington' INNER JOIN posts ON subquery.OwnerUserId = posts.OwnerUserId AND subquery.OwnerDisplayName = 'Amos'
SELECT avg(link_count) FROM (SELECT COUNT(Id) AS link_count FROM postLinks WHERE strftime('%Y', CreationDate) = '2010' GROUP BY PostId HAVING AnswerCount <= 2) AS links
SELECT V.CreationDate FROM votes AS V JOIN posts AS P ON V.PostId = P.Id WHERE P.Title = 'chl' ORDER BY V.CreationDate LIMIT 1
SELECT T1.UserDisplayName FROM users AS T1 JOIN badges AS T2 ON T1.Id = T2.UserId ORDER BY T2.Date LIMIT 1
SELECT COUNT(DISTINCT T1.Id) FROM users AS T1 INNER JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.Location = 'United Kingdom' AND T2.FavoriteCount >= 4
SELECT Id, Title FROM posts WHERE OwnerDisplayName = 'Harvey Motulsky' ORDER BY ViewCount DESC LIMIT 1
SELECT posts.Id, users.DisplayName FROM posts JOIN users ON posts.OwnerUserId = users.Id WHERE strftime('%Y', posts.CreaionDate) = '2010' ORDER BY posts.Score DESC LIMIT 1
SELECT CAST(COUNT(Id) * 100.0 / COUNT(Id) AS REAL) FROM posts WHERE OwnerUserId IN (SELECT Id FROM users WHERE Reputation > 1000 AND strftime('%Y', CreationDate) = '2011')
SELECT T1.ViewCount, T1.OwnerDisplayName FROM posts AS T1 WHERE T1.Title = 'Computer Game Datasets'
SELECT COUNT(Id) FROM comments WHERE PostId = (SELECT Id FROM posts ORDER BY Score DESC LIMIT 1)
SELECT T1.Text, T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT CAST(SUM(CASE WHEN p.Score > 50 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(p.Id) FROM posts AS p JOIN users AS u ON p.OwnerUserId = u.Id WHERE u.Id = (SELECT Id FROM users ORDER BY Reputation DESC LIMIT 1)
SELECT "ExcerptPostId", "WikiPostId" FROM "tags" WHERE "TagName" = 'sample'
SELECT u.Reputation, u.UpVotes FROM users AS u JOIN comments AS c ON u.Id = c.UserId WHERE c.Text = 'fine, you win :)'
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT count(comments.Id) FROM comments INNER JOIN posts ON comments.PostId = posts.Id WHERE posts.CommentCount = 1 AND comments.Score = 0
SELECT CAST(COUNT(DISTINCT T1.UserId) AS REAL) * 100 / COUNT(T1.UserId) FROM comments AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Score BETWEEN 5 AND 10 GROUP BY T1.UserId HAVING T2.UpVotes = 0
SELECT T1.* FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.hasFoil = 1 AND T1.rarity = 'Mythic Rare'
SELECT name FROM cards WHERE borderColor != 'Black' AND hasFoil = 0
SELECT T1.name FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = 'gladiator' AND T1.rarity = 'mythic' AND T2.status = 'banned'
SELECT l.status FROM legalities AS l JOIN cards AS c ON l.uuid = c.uuid WHERE c.type = 'artifact' AND c.isAlternative = 0 AND c.hasAlternativeDeckLimit = 0
SELECT T1.id, T1.artist FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = 'commander' AND T1.power IS NULL
SELECT T1.name, T2.text AS ruling_text
SELECT c.name, c.artist, CASE WHEN r.text LIKE '%promotional%' THEN 'Yes' ELSE 'No' END FROM cards AS c JOIN rulings AS r ON c.uuid = r.uuid ORDER BY COUNT(r.id) DESC LIMIT 1
SELECT CASE WHEN T1.language = 'chinese_simplified' THEN CAST(COUNT(T1.id) AS REAL) * 100 / COUNT(T1.id) ELSE 0.0 END FROM foreign_data AS T1 GROUP BY T1.language
SELECT COUNT(id) FROM cards WHERE power = 'infinite'
SELECT T1.borderColor FROM cards AS T1 WHERE T1.name = "Ancestor's Chosen"
SELECT r.text FROM rulings AS r JOIN cards AS c ON r.uuid = c.uuid WHERE c.name = "Benalish Knight"
SELECT CAST(COUNT(borderless) AS REAL) * 100 / COUNT(*) FROM cards WHERE borderless = 'true'
SELECT CAST(SUM(CASE WHEN T1.language = 'French' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.id) FROM foreign_data AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'Story Spotlight'
SELECT COUNT(T1.id) FROM cards AS T1 INNER JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.type = "Summon - Angel" AND T1.subtype != "Angel"
SELECT c.id FROM cards AS c JOIN foreign_data AS fd ON c.uuid = fd.uuid WHERE c.duelDeck = 'a'
SELECT count(*) FROM cards WHERE borderColor = 'white' AND legality_status = 'banned'
SELECT T1.* FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = "Artifact" AND T1.colorIdentity = "black" AND T2.language IS NOT NULL
SELECT T1.manaCost FROM cards AS T1 INNER JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.layout = 'normal' AND T1.frameVersion = '2003' AND T1.borderColor = 'black' AND T2.availability LIKE '%paper%' AND T2.availability LIKE '%mtgo%'
SELECT c.id, CAST( COUNT(c.id) * 100.0 / SUM(COUNT(c.id)) OVER () ) AS percentage FROM cards AS c INNER JOIN set_translations AS st ON c.uuid = st.uuid WHERE c.isStorySpotlight = 1 AND c.text IS NULL GROUP BY c.id
SELECT COUNT(id) FROM sets WHERE name = 'Commander' AND set_translations.language = 'Portuguese' AND set_translations.translation != null
SELECT T2.translation FROM set_translations AS T1 JOIN sets AS T3 ON T1.setCode = T3.code WHERE T1.language = 'German'
SELECT COUNT(T1.id) FROM cards AS T1 INNER JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.power = 'unknown' AND T2.text LIKE '%triggered ability%'
SELECT COUNT(T1.id) FROM legalities AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.format = 'premodern' AND T2.text = 'This is a triggered mana ability.' AND T2.uuid IN ( SELECT uuid FROM cards WHERE isAlternative = 0 )
SELECT T1.translation FROM set_translations AS T1 INNER JOIN cards AS T2 ON T1.setCode = T2.setCode WHERE T2.type = 'Creature' AND T2.layout = 'normal' AND T2.borderColor = 'black' AND T2.artist = 'Matthew D. Wilson' AND T1.language = 'French'
SELECT T1.translation FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.mcmName = 'Ravnica' AND T2.totalSetSize = 180
SELECT CAST(FILTER(count, (format = 'commander' AND status = 'legal')) AS REAL) / COUNT(FILTER(count, (format = 'commander' AND status = 'legal'))) * 100
SELECT CAST(SUM(CASE WHEN power == '' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM cards WHERE power == ''
SELECT T1.translation FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = 'en' AND T2.multiverseid = 149934
SELECT CAST(WHERE type = 'text' AND layout != 'normal' AS REAL) / CAST(SELECT COUNT(uuid) FROM cards WHERE type = 'text' AS REAL)
SELECT DISTINCT t.language FROM set_translations AS t JOIN sets AS s ON t.setCode = s.code WHERE s.mcmName = 'Archenemy' AND s.code = 'ARC'
SELECT T1.translation FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "A Pedra Fellwar" AND T1.language = "Portuguese"
SELECT case when cards.name = "Serra Angel" then cards.convertedManaCost else "Shrine Keeper" end FROM cards WHERE cards.name = 'Serra Angel' INNER JOIN cards ON cards.name = 'Shrine Keeper' LIMIT 1
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'Italian' AND T2.translation = 'Ancestor\'s Chosen'
SELECT T1.translation FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = 'Korean' AND T2.name = 'Ancestor\'s Chosen'
SELECT COUNT(T1.id) FROM cards AS T1 JOIN sets AS T2 ON T1.id = T2.id JOIN set_translations AS T3 ON T2.id = T3.id WHERE T2.name = 'Hauptset Zehnte Edition' AND T1.artist = 'Adam Rex'
SELECT T1.translation FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = "Eighth Edition" AND T1.language = 'simplified'
SELECT sets.name FROM sets JOIN set_translations ON sets.code = set_translations.setCode WHERE set_translations.translation = "Angel of Mercy" AND sets.mtgoCode IS NOT NULL
SELECT COUNT(T1.id) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = 'Ice Age' AND T2.language = 'Italian'
SELECT sets.name FROM sets JOIN set_translations ON sets.code = set_translations.setCode WHERE set_translations.translation = "Adarkar Valkyrie" AND set_translations.language = "en" AND sets.isOnlineOnly = 1
SELECT COUNT(id) FROM sets WHERE id IN ( SELECT set_translations.setCode FROM set_translations WHERE set_translations.language = 'Italian' ) AND sets.baseSetSize < 100
SELECT T1.artist FROM cards AS T1 INNER JOIN sets AS T2 WHERE T1.artist IN ('Jeremy Jarvis', 'Aaron Miller', 'Chippy') AND T2.name = 'Coldsnap'
SELECT COUNT(T1.id) FROM cards AS T1 JOIN sets AS T2 ON T1.mcmId = T2.mcmId WHERE T1.convertedManaCost > 5 AND T1.power LIKE '%unknown%'
SELECT T1.translation FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = 'Italian' AND T2.name = 'Ancestor\'s Chosen'
SELECT T1.text FROM rulings AS T1 JOIN sets AS T2 ON T1.uuid = T2.uuid WHERE T2.name = 'Coldsnap' AND T1.language = 'Italian'
SELECT T1.translation FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = 'Italian' AND T2.name = 'Coldsnap' ORDER BY T1.translation, T2.convertedManaCost DESC LIMIT 1
SELECT CAST(CAST(COUNT(cards.id) AS REAL) / COUNT(sets.id) AS REAL) * 100 FROM cards JOIN sets ON cards.mcmId = sets.mcmId WHERE cards.convertedManaCost = 7 AND sets.name = 'Coldsnap'
SELECT CASE WHEN COUNT(c.name) * 100.0 / SUM(c.name) IS NULL THEN 0.0 ELSE ROUND(COUNT(c.name) * 100.0 / SUM(c.name), 2) END FROM cards AS c JOIN sets AS s ON c.id = s.mcmIdExtras WHERE s.name = 'Coldsnap' GROUP BY c.name
SELECT T1.format, T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = 'banned' LIMIT 10
SELECT T1.name, T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid INNER JOIN sets AS T3 ON T1.uuid = T3.uuid WHERE T3.name = 'Hour of Devastation' GROUP BY T1.name
SELECT s."name" FROM sets AS s JOIN set_translations AS st ON s."code" = st."setCode" WHERE st."language" = 'Korean' AND st."language" != 'Japanese'
SELECT T1.frameEffects FROM rulings AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.text LIKE '%banned%' ORDER BY T1.date
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY COUNT(*) DESC LIMIT 1
SELECT avg(count) FROM (SELECT molecule_id FROM bond JOIN atom ON connected.atom_id = atom.atom_id WHERE bond.bond_type = 'single') AS single_bonds
SELECT COUNT(T1.molecule_id) / SUM(SELECT COUNT(T2.molecule_id) FROM bond AS T2, atom AS T1 WHERE T2.molecule_id = T1.molecule_id AND T2.bond_type = 'single' GROUP BY T2.molecule_id) FROM molecule AS T1 INNER JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = "triple" AND T1.label IN (SELECT label FROM molecule WHERE label = 'carcinogenic')
SELECT CAST(SUM(CASE WHEN T1.bond_type = 'double' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.bond_type) FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label LIKE '%carbon%'
SELECT T1.element FROM atom AS T1 INNER JOIN connected AS T2 ON T1.atom_id = T2.atom_id INNER JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_id = 'TR004_8_9'
SELECT DISTINCT T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T1.atom_id WHERE T2.bond_type = "double"
SELECT T1.label FROM molecule AS T1 INNER JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN connected AS T3 ON T2.atom_id = T3.atom_id WHERE T2.element = 'H' GROUP BY T1.label ORDER BY COUNT(T2.atom_id) DESC LIMIT 1
SELECT element FROM atom JOIN molecule ON atom.molecule_id = molecule.molecule_id WHERE molecule.label != 'carcinogenic' GROUP BY element ORDER BY COUNT(*) LIMIT 1
SELECT T1.bond_type FROM bond AS T1 INNER JOIN connected AS T2 ON T1.bond_id = T2.bond_id INNER JOIN atom AS T3 ON T2.atom_id = T3.atom_id INNER JOIN atom AS T4 ON T2.atom_id2 = T4.atom_id WHERE T3.atom_id = 'TR004_8' AND T4.atom_id = 'TR004_20'
SELECT COUNT(DISTINCT T1.atom_id) FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T1.molecule_id = T3.molecule_id JOIN bond AS T4 ON T1.bond_id = T4.bond_id WHERE T2.element = 'I' AND T2.element = 'S' AND T4.bond_type = 'single'
SELECT CAST(CAST(COUNT(molecule_id) AS REAL) / COUNT(molecule_id) AS REAL) * 100 FROM molecule WHERE label = 'carcinogenic' AND molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic') EXCEPT (SELECT molecule_id FROM atom WHERE element LIKE '%F%')
SELECT CAST(COUNT(T1.molecule_id) * 100.0 / COUNT(T2.molecule_id) AS REAL) FROM molecule AS T1 INNER JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN connected AS T3 ON T2.bond_id = T3.bond_id WHERE T2.bond_type = 'triple'
SELECT DISTINCT element FROM atom WHERE molecule_id = 'TR000' ORDER BY element ASC LIMIT 3
SELECT CAST(SUM(CASE WHEN bond_type = "double" THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(bond_id) FROM bond WHERE molecule_id = "TR008"
SELECT CAST(CAST(COUNT(molecule_id) AS REAL) / COUNT(molecule_id) AS REAL) * 100 FROM molecule WHERE label = 'carcinogenic'
SELECT CAST((SUM(CASE WHEN atom.element = 'H' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS REAL) FROM atom AS atom INNER JOIN molecule AS molecule ON atom.molecule_id = molecule.molecule_id WHERE molecule.label = 'TR206'
SELECT T1.element, T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR060'
SELECT T1.bond_type, CASE WHEN T2.label = 'TR010' THEN 'Carcinogenic' ELSE 'Not Carcinogenic' END FROM bond AS T1 JOIN connected AS T3 ON T1.bond_id = T3.bond_id JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id LIMIT 1
SELECT T1.label FROM molecule AS T1 INNER JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN connected AS T3 ON T2.bond_id = T3.bond_id WHERE T2.bond_type = 'single' LIMIT 3 ORDER BY T1.label
SELECT COUNT(DISTINCT BOND_ID) FROM bond AS B JOIN connected AS C ON B.bond_id = C.bond_id JOIN atom AS A ON C.atom_id = A.atom_id JOIN molecule AS M ON B.molecule_id = M.molecule_id WHERE A.atom_id = '12' AND M.label = 'TR009'
SELECT "bond_type" FROM "bond" WHERE "bond_id" = 'TR001_6_9'
SELECT COUNT(T1.bond_id) FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id = '19'
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label IN (SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.atom_id BETWEEN 21 AND 25)
SELECT T1.bond_id FROM bond AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id WHERE T2.element IN ('P', 'N')
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id GROUP BY T1.molecule_id ORDER BY COUNT(CASE WHEN T2.bond_type = 'double' THEN 1 ELSE 0 END) DESC LIMIT 1
SELECT AVG(count) FROM (SELECT COUNT(*) AS count FROM bond AS b JOIN connected AS c ON b.bond_id = c.bond_id WHERE c.atom_id IN (SELECT atom_id FROM atom WHERE element = 'Iodine') GROUP BY c.bond_id)
SELECT T1.element FROM atom AS T1 WHERE NOT EXISTS (SELECT 1 FROM connected AS T2 WHERE T1.atom_id = T2.atom_id)
SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id IN (SELECT bond_id FROM bond WHERE molecule_id = 'TR041') AND T2.atom_id2 = T1.atom_id
SELECT T1.element FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR144_8_19'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = "triple"
SELECT CAST(SUM(CASE WHEN bond_type = 'single' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(bond_id) FROM bond WHERE bond_type = 'single'
SELECT COUNT(T1.atom_id) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label IN ('phosphorus', 'bromine') AND T1.element = 'P' OR T1.element = 'Br'
SELECT m.label, CAST(COUNT(DISTINCT a.atom_id) AS REAL) * 100 / COUNT(DISTINCT m.molecule_id) FROM molecule AS m JOIN bond AS b ON m.molecule_id = b.molecule_id JOIN connected AS c ON b.bond_id = c.bond_id JOIN atom AS a ON c.atom_id = a.atom_id WHERE a.element = 'chlorine' AND b.bond_type = 'single' GROUP BY m.label
SELECT T1.element FROM atom AS T1 INNER JOIN connected AS T2 ON T1.atom_id = T2.atom_id INNER JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_id = 'TR001_10_11'
SELECT CAST(SUM(CASE WHEN T1.element = 'Cl' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T2.molecule_id) FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label LIKE '%carcinogenic%'
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' LIMIT 4
SELECT CAST(COUNT(CASE WHEN atom.element = 'H' THEN 1 ELSE NULL END) AS REAL) / COUNT(*) AS ratio FROM atom AS atom JOIN molecule AS molecule ON atom.molecule_id = molecule.molecule_id WHERE molecule.label = 'TR006'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id GROUP BY T1.molecule_id HAVING count(T2.atom_id) > 5
SELECT COUNT(DISTINCT cds) FROM satscores WHERE AvgScrMath > 400 AND rtype = 'Virtual'
SELECT CDSCode FROM schools WHERE enroll12 > 500
SELECT max(Percent_Eligible_Free_Ages_5_17) FROM frpm WHERE AvgScrRead > 0.3
SELECT "CharterNum" FROM satscores WHERE AvgScrWrite > 499 ORDER BY AvgScrWrite DESC
SELECT T1.* FROM schools AS T1 INNER JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE (T1.enrollment_12 - T2.Enrollment_Ages_5_17) > 30
SELECT DISTINCT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T1.NumGE1500 >= 1500
SELECT FundingType FROM schools WHERE County = 'Riverside' AND AvgScrMath > 400
SELECT S.School, S.MailStreet, S.MailCity, S.MailState, S.MailZip FROM schools AS S JOIN satscores AS SS ON S.CDSCode = SS.cds WHERE S.District = 'Monterey' AND S.Magnet = 1 AND SS.enroll12 > 800 AND SS.rtype = 'High School'
SELECT s.School, ss.AvgScrWrite, s.CharterNum FROM schools AS s JOIN satscores AS ss ON s.CDSCode = ss.cds WHERE s.OpenDate > '1991-01-01' OR s.ClosedDate < '2000-01-01'
SELECT T1.School FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.FundingType = 'locally funded' GROUP BY T1.School HAVING AVG(CAST(T2.enroll12 AS REAL) - CAST(T2.NumGE1500 AS REAL)) > (SELECT AVG(CAST(enroll12 AS REAL) - CAST(NumGE1500 AS REAL)) FROM satscores WHERE satscores.FundingType = 'locally funded')
SELECT Percent_Eligible_Free_K_12 FROM satscores ORDER BY enroll12 DESC LIMIT 10
SELECT Percent_Eligible_Free_K_12 FROM frpm WHERE District_Type = 'High School' AND School_Type = 'Regular' AND IRC = 66 ORDER BY FRPM_Count_K_12 DESC LIMIT 5
SELECT T1.Street, T1.City, T1.Zip, T1.State FROM schools AS T1 INNER JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrWrite DESC LIMIT 1
SELECT T1.AdmFName1, T1.AdmLName1 FROM schools AS T1 INNER JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.NumGE1500 DESC LIMIT 1
SELECT avg(NumTstTakr) FROM satscores WHERE cds LIKE 'Fresno%' AND OpenDate BETWEEN '1980-01-01' AND '1980-12-31'
SELECT T1.Phone FROM schools AS T1 INNER JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.District = "Fresno Unified" ORDER BY T2.AvgScrRead ASC LIMIT 1
SELECT "School Name" FROM "schools" WHERE "Virtual" = 'Yes' ORDER BY "AvgScrRead" DESC LIMIT 5
SELECT s.School, avg(ss.AvgScrWrite) AS "Average Writing Score" FROM schools AS s JOIN satscores AS ss ON s.CDSCode = ss.cds WHERE s.School = 'Ricci Ulrich' GROUP BY s.School
SELECT State FROM schools WHERE Magnet = 1
SELECT COUNT(DISTINCT strftime('%Y', LastUpdate)) FROM schools WHERE County = "Alameda" AND District = "Elementary School District" AND strftime('%Y', LastUpdate) = '1980'
SELECT CAST(SUM(CASE WHEN T1."DOCType" = 'Unified School District' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN T1."DOCType" = 'Elementary School District' THEN 1 ELSE 0 END) FROM schools AS T1
SELECT T1.School FROM schools AS T1 INNER JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrMath DESC LIMIT 1 OFFSET 6
SELECT COUNT(DISTINCT CDSCode) FROM schools WHERE County = 'Los Angeles' AND Charter = 0 AND FRPM_Percent_Eligible_Free_K_12 < 0.18
SELECT COUNT(T1.Enrollment (Ages 5-17)) FROM frpm AS T1 INNER JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.School = 'State Special School' AND T2.County = 'Fremont' AND T2.Academic Year = '2014-2015'
SELECT T1."School Name", T1."Percent (%) Eligible FRPM (Ages 5-17)" FROM frpm AS T1 JOIN schools AS T2 ON T1."CDSCode" = T2."CDSCode" WHERE T2."County" = 'Los Angeles' AND T1."Low Grade" = 'Kindergarten' AND T1."High Grade" = '9th'
SELECT cname FROM schools WHERE cname IN ('San Diego', 'Santa Barbara') GROUP BY cname ORDER BY COUNT(CASE WHEN GSoffered = 'Y' THEN 1 END) DESC LIMIT 1
SELECT LowGrade, HighGrade FROM frpm ORDER BY Longitude DESC LIMIT 1
SELECT COUNT(DISTINCT City) FROM schools WHERE Magnet = 1 AND SOCType LIKE '%Multiple Provision%'
SELECT T1.DistrictCode FROM frpm AS T1 INNER JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode INNER JOIN Admins AS T3 ON T2.CDSCode = T3.CDSCode WHERE T3.AdmFName = 'Alusine'
SELECT AdmEmail1 FROM schools WHERE County = "San Bernardino" AND City = "San Bernardino City" AND District = "San Bernardino City Unified" AND OpenDate BETWEEN '2009-01-01' AND '2010-12-31' AND DOCType = "Public Intermediate/Middle Schools" OR DOCType = "Unified Schools"
SELECT COUNT(DISTINCT account_id) FROM account WHERE frequency = 'issuance' AND district_id = (SELECT district_id FROM district WHERE A6 = 'East Bohemia')
SELECT count(district_id) FROM district WHERE A16 > 6000 AND A16 < 10000
SELECT COUNT(T1.client_id) FROM client AS T1 JOIN district AS T2 WHERE T1.district_id = T2.district_id AND T1.gender = 'Male' AND T2.A8 > 8000
SELECT T1.account_id FROM account AS T1 INNER JOIN client AS T2 ON T1.account_id = T2.account_id WHERE T2.gender = 'Female' ORDER BY T2.birth_date DESC LIMIT 1
SELECT T1.account_id FROM account AS T1 INNER JOIN client AS T2 ON T1.account_id = T2.client_id ORDER BY T2.birth_date DESC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE STRFTIME('%Y', T2.date) = '1997' ORDER BY T2.amount ASC LIMIT 1
SELECT account_id FROM account WHERE account_id IN (SELECT account_id FROM loan WHERE duration > 12) AND strftime('%Y', date) = '1993' ORDER BY amount DESC LIMIT 1
SELECT COUNT(DISTINCT account.account_id) FROM account JOIN client ON account.account_id = client.account_id WHERE client.gender = 'Female' AND client.birth_date < '1950-01-01' AND client.district_id = (SELECT district_id FROM district WHERE A8 = 'Sokolov')
SELECT T1.A8 FROM district AS T1 INNER JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'Female' AND T2.birth_date = '1976-01-29'
SELECT CAST(ROUND((COUNT(CASE WHEN c.gender = 'Male' THEN 1 ELSE 0 END) * 100.0 / COUNT(c.client_id)) AS REAL) FROM client c JOIN district d ON c.district_id = d.district_id WHERE d.A6 = 'South Bohemia'
SELECT round(CAST(SUM(trans.amount) AS REAL) * 100 / CAST(SUM(trans.amount) AS REAL) FROM trans INNER JOIN account ON trans.account_id = account.account_id WHERE account.account_id IN ( SELECT account_id FROM loan WHERE date = '1993-07-05' ) AND trans.date BETWEEN '1993-03-22' AND '1998-12-27')
SELECT CAST(SUM(CASE WHEN payments = amount THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM loan WHERE status = 'Fully Paid'
SELECT CAST(SUM(CASE WHEN loan.status = 'Running' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(loan.loan_id) FROM loan WHERE loan.amount < 100000
SELECT DISTINCT district.A2 FROM district AS district JOIN loan AS loan ON district.district_id = loan.account_id WHERE loan.status = 'active' ORDER BY district.A2 LIMIT 1
SELECT district_id, COUNT(client_id) AS female_account_holders FROM account WHERE gender = 'Female' GROUP BY district_id ORDER BY female_account_holders DESC LIMIT 9
SELECT COUNT(loan_id) FROM loan WHERE date BETWEEN '1995-01-01' AND '1997-12-31' AND amount >= 250000 AND status = 'approved'
SELECT T1.A2 FROM district AS T1 INNER JOIN trans AS T2 ON T1.district_id = T2.account WHERE STRFTIME('%Y', T2.date) = '1996' AND STRFTIME('%m', T2.date) = '01' ORDER BY T2.amount DESC LIMIT 10
SELECT COUNT(DISTINCT account_id) FROM loan WHERE account_id IN (SELECT account_id FROM account WHERE district_id = 1)
SELECT COUNT(T1.client_id) FROM client AS T1 INNER JOIN trans AS T2 ON T1.client_id = T2.account INNER JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T2.date LIKE '1995%' GROUP BY T1.district_id ORDER BY T2.operation LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.date LIKE '1998%' GROUP BY T1.account_id HAVING AVG(T2.amount) > (SELECT AVG(amount) FROM loan WHERE account_id = T1.account_id)
SELECT DISTINCT T1.type FROM card AS T1 INNER JOIN account AS T2 ON T1.card_id = T2.account_id WHERE T2.account_id NOT IN (SELECT account_id FROM loan) AND T2.district_id IN (SELECT district_id FROM district WHERE A8 BETWEEN 8000 AND 9000)
SELECT avg("trans"."balance") FROM "trans" INNER JOIN "account" ON "trans"."account_id" = "account"."account_id" WHERE strftime("%Y", "trans"."date") = '1995' AND "trans"."balance" > 4000 AND strftime("%Y", "account"."date") >= '1997' GROUP BY "trans"."balance"
SELECT trans_id FROM trans WHERE account_id = 3356 AND type = 'withdrawal' AND operation = 'cash'
SELECT CAST(COUNT(DISTINCT client.client_id) * 100.0 / COUNT(DISTINCT client.client_id) AS REAL) FROM client JOIN district ON client.district_id = district.district_id WHERE district.A8 > 10000 AND client.gender = 'female'
SELECT round(avg(loan.amount), 2) FROM loan JOIN client ON loan.account_id = client.client_id WHERE client.gender = 'Male' AND loan.date BETWEEN '1996-01-01' AND '1997-12-31'
SELECT COUNT(trans.trans_id) FROM trans JOIN account ON trans.account_id = account.account_id WHERE account.account_id = 3 AND trans.type = 'statement'
SELECT CAST(SUM(CASE WHEN c.gender = 'Male' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(c.client_id) FROM client AS c WHERE c.gender = 'Male'
SELECT T1.account_id FROM account AS T1 INNER JOIN client AS T2 ON T1.account_id = T2.account_id WHERE T2.gender = 'Female' ORDER BY T2.birth_date DESC, T1.A10 ASC LIMIT 1
SELECT AVG(loan.amount) FROM loan WHERE loan.status = 'running' ORDER BY trans.date DESC
SELECT c.client_id, c.birth_date FROM client AS c JOIN card AS ca ON c.client_id = ca.client_id WHERE ca.type = 'high level credit card'
SELECT T1.account_id, T2.A2, T2.A3 FROM account AS T1 JOIN trans AS T3 ON T1.account_id = T3.account_id JOIN district AS T2 ON T1.district_id = T2.district_id WHERE STRFTIME('%Y', T3.date) = '1993' AND T3.date > T1.date
SELECT T1.account_id, T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A7 = 'east Bohemia' AND T1.date BETWEEN '1995-01-01' AND '2000-12-31'
