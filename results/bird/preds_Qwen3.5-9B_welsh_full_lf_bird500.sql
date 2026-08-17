SELECT count(*) , count(*) FROM customers WHERE Currency = 'EUR' INTERSECT SELECT count(*) , count(*) FROM customers WHERE Currency = 'CZK'
SELECT T1.Segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date LIKE "2012/%" AND T1.Currency = 'LAM' ORDER BY T2.Consumption LIMIT 1
SELECT avg(T2.Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Segment = 'SME' AND T2.Date LIKE '2013%'
SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'CZK' AND T1.Date LIKE '2012%' INTERSECT SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'EUR' AND T1.Date LIKE '2012%'
SELECT year FROM yearmonth WHERE Currency = 'CZK' GROUP BY year ORDER BY sum(Consumption) DESC LIMIT 1
SELECT max(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Segment = 'SME' AND T1.Date LIKE '2013%'
SELECT avg(T1.Consumption) - avg(T2.Consumption) , avg(T2.Consumption) - avg(T3.Consumption) , avg(T3.Consumption) - avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID JOIN yearmonth AS T3 JOIN customers AS T4 ON T3.CustomerID = T4.CustomerID WHERE T2.Currency = 'CZK' AND T2.Segment = 'SME' AND T4.Segment = 'LAM' AND T1.Date LIKE '2013%' UNION SELECT avg(T1.Consumption) - avg(T2.Consumption) , avg(T2.Consumption) - avg(T3.Consumption) , avg(T3.Consumption) - avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID JOIN yearmonth AS T3 JOIN customers AS T4 ON T3.CustomerID = T4.CustomerID WHERE T2.Currency = 'CZK' AND T2.Segment
SELECT Segment , max(T2.Consumption) - min(T2.Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T1.Segment = 'SME' GROUP BY T1.Segment
SELECT sum(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date LIKE "2013/%" AND Date LIKE "%/8/%" OR Date LIKE "%/9/%" OR Date LIKE "%/10/%" OR Date LIKE "%/11/%"
SELECT count(*) - (SELECT count(*) FROM gasstations WHERE Country = 'Slovakia' AND Segment = 'discount') FROM gasstations WHERE Country = 'Czech Republic' AND Segment = 'discount'
SELECT count(*) , count(*) - count(*) FROM customers WHERE Segment = 'SME' AND Currency = 'CZK' INTERSECT SELECT count(*) , count(*) - count(*) FROM customers WHERE Segment = 'SME' AND Currency = 'EUR'
SELECT count(*) * 100 / (SELECT count(*) FROM yearmonth WHERE Segment = 'LAM') FROM yearmonth WHERE Segment = 'LAM' AND Consumption > 46.73
SELECT count(*) * 100 / (SELECT count(*) FROM yearmonth) FROM yearmonth WHERE Date LIKE "2012-02" AND Consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE Date LIKE "2012/%"
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID WHERE T2.Date LIKE "2013-09/%"
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Date LIKE "2013-06"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'EUR' AND T2.Consumption > 1000
SELECT T2.Description FROM transactions_1k AS T1 JOIN products AS T2 JOIN gasstations AS T3 ON T1.ProductID = T2.ProductID AND T1.GasStationID = T3.GasStationID WHERE T3.Country = 'Czech Republic'
SELECT DISTINCT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.ChainID = 11
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Country = 'Czech Republic' AND T1.Date > '2012/1/1'
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012/8/24' AND T2.Time = '16:25:00'
SELECT Segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012/8/23 21:20:00'
SELECT count(*) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.Date = '2012/8/26' AND T1.Time BETWEEN '8:00' AND '9:00' AND T2.Country = 'CZE'
SELECT T1.Country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Amount = 548.4 AND T2.Date = '2012/8/24'
SELECT count(*) * 100 / (SELECT count(*) FROM yearmonth WHERE Date = '2012/8/25') FROM customers WHERE Currency = 'EUR'
SELECT (Consumption - (SELECT Consumption FROM yearmonth WHERE Date = "2013/8/25")) / Consumption FROM yearmonth WHERE Date = "2012/8/25" AND Consumption = 634.8
SELECT count(*) , count(*) + (SELECT count(*) FROM gasstations WHERE Country = 'SVK' AND Segment != 'Premium') , 100.0 * count(*) / (count(*) + (SELECT count(*) FROM gasstations WHERE Country = 'SVK' AND Segment != 'Premium')) FROM gasstations WHERE Country = 'SVK' AND Segment = 'Premium'
SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.CustomerID = 38508 AND T2.Country = 'USA' UNION SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.CustomerID = 38508 AND T2.Country = 'Canada' UNION SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.CustomerID = 38508 AND T2.Country = 'Mexico' UNION SELECT sum(T1.Amount) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T1.CustomerID = 38508 AND T2.Country = 'Brazil' UNION SELECT sum(T1.Amount) FROM transactions_1k AS
SELECT T1.Currency , T2.CustomerID , avg(T2.Price) FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T2.CustomerID ORDER BY avg(T2.Price) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.ProductID = 5 AND T2.Price > 29 AND T1.Date = '2012-08'
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Angela" AND T1.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T3.event_id = T2.link_to_event WHERE T1.t_shirt_size = 'M' AND T3.event_name = 'Women''s Soccer' AND T1.link_to_major = (SELECT major_id FROM major WHERE major_name = 'Student_Club')
SELECT count(*) FROM event WHERE type = 'Meeting' AND (SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = event.event_name) > 10
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T1.event_id HAVING count(*) > 20 AND T1.type != 'fundraiser'
SELECT sum(amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = 'Vice President'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = 'Illinois' AND T1.position = 'Student_Club'
SELECT approved FROM expense WHERE expense_date = '2019-10-08'
SELECT avg(T1.cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.event_date LIKE "9/%" OR T2.event_date LIKE "10/%" AND T1.link_to_member = (SELECT member_id FROM member WHERE first_name = 'Elijah' AND last_name = 'Allen')
SELECT sum(T1.spent) , T2.event_date FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = 'Student_Club' AND T2.event_date LIKE '2019%' EXCEPT SELECT sum(T1.spent) , T2.event_date FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = 'Student_Club' AND T2.event_date LIKE '2020%'
SELECT notes FROM event WHERE event_date = "2019/9/14" AND type = "fundraising"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT status FROM event WHERE event_date = "2019/8/20" AND event_name = "Post Cards , Posters"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Brent" AND T1.last_name = "Thomason"
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = 'Business' AND T1.t_shirt_size = 'M'
SELECT T1.department FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.position = 'President'
SELECT expense_date FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = 'Connor' AND T2.last_name = 'Hilton'
SELECT count(*) FROM budget WHERE link_to_event = (SELECT event_id FROM event WHERE event_name = 'Yearly Kickoff') AND category = 'Advertisement' AND spent > (SELECT max(spent) FROM budget WHERE link_to_event = (SELECT event_id FROM event WHERE event_name = 'October Meeting') AND category = 'Advertisement')
SELECT sum(cost) FROM expense WHERE expense_description = 'Pizza'
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.phone = "809-555-3360"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.event_name = 'Women''s Soccer'
SELECT T2.first_name , T2.last_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.department = 'School of Applied Sciences , Technology and Education'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(spent) FROM budget WHERE category = 'Food'
SELECT T2.first_name , T2.last_name FROM attendance AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id GROUP BY T1.link_to_member HAVING count(*) > 7
SELECT T2.first_name , T2.last_name FROM budget AS T1 JOIN member AS T2 ON T1.link_to_event = T2.link_to_budget WHERE T1.link_to_event = (SELECT event_id FROM event WHERE event_name = 'Yearly Kickoff')
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event ORDER BY T2.spent LIMIT 1
SELECT cost * 100 / (SELECT sum(cost) FROM expense) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Yearly Kickoff'
SELECT source FROM income WHERE date_received LIKE "9/%" AND amount = (SELECT max(amount) FROM income WHERE date_received LIKE "9/%")
SELECT count(*) FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Physics Teaching' AND T1.position = 'Student_Club'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = 'Advertisement' ORDER BY T2.spent DESC LIMIT 1
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T3.event_id = T2.link_to_event WHERE T1.first_name = 'Maya' AND T1.last_name = 'Mclean' AND T3.event_name = 'Women''s Soccer'
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'September Speaker' AND T1.expense_description = 'Posters'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' AND T2.spent - T2.remaining = (SELECT max(spent - remaining) FROM budget WHERE event_status = 'Closed')
SELECT T2.category , sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'October Meeting' AND T1.approved = 'Yes' GROUP BY T2.category
SELECT category FROM budget WHERE link_to_event = (SELECT event_id FROM event WHERE event_name = 'April Speaker') ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v" GROUP BY T1.member_id
SELECT expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Sacha" AND T2.last_name = "Harrison"
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215'
SELECT T2.last_name , T1.department , T1.college FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = 'Environmental Engineering'
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215' AND T2.type = 'Guest Speaker' AND T1.spent = 0
SELECT count(*) , (SELECT sum(amount) FROM income WHERE source = 'Student_Club' AND amount = 50) * 100 / (SELECT sum(amount) FROM income WHERE source = 'Student_Club') FROM member WHERE t_shirt_size = 'M'
SELECT event_name FROM event WHERE type = 'game' AND status = 'closed' AND event_date BETWEEN '3/15/2019' AND '3/20/2020'
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member GROUP BY T1.member_id HAVING avg(T2.cost) > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'water' INTERSECT SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'veggie tray' INTERSECT SELECT T1.first_name , T1.last_name , T2.cost FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'supplies'
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = '9/9/2019'
SELECT count(*) , (SELECT count(*) FROM Patient WHERE SEX = 'M' AND Admission = 'In-patient') - (SELECT count(*) FROM Patient WHERE SEX = 'M' AND Admission = 'Out-patient') FROM Patient WHERE SEX = 'M'
SELECT count(*) * 100 / (SELECT count(*) FROM Patient) FROM Patient WHERE SEX = 'F' AND Birthday > '1930'
SELECT count(*) , count(*) FROM Patient WHERE Diagnosis = 'SLE'
SELECT Diagnosis , Date FROM Laboratory WHERE ID = 30609
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.LDH > 245
SELECT T1.ID , T2.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Diagnosis = 'Positive degree of coagulation'
SELECT T1.ID , T1.SEX , T1.Diagnosis FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 3
SELECT count(*) FROM Patient WHERE SEX = 'F' AND First Date LIKE "1997/%" AND Admission LIKE "Outpatient/%"
SELECT count(*) FROM Examination WHERE Thrombosis = 1 AND Examination Date LIKE "1997/%" AND ID IN (SELECT ID FROM Patient WHERE SEX = 'F')
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.Date , T2.Birthday FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = 'SJS' ORDER BY T2.Birthday LIMIT 1
SELECT count(*) , avg(TP) FROM Laboratory WHERE UA > 420 UNION SELECT count(*) , avg(TP) FROM Laboratory WHERE UA < 160
SELECT count(*) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.Birthday > '1990-01-01' AND T2.Examination Date <= '1993-12-31'
SELECT T1.Diagnosis , T2.Birthday , T2.ID FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID ORDER BY T2.HGB DESC LIMIT 1
SELECT T1.aCL IgG , T1.aCL IgM , T1.aCL IgA FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = 'SLE' AND T2.First Date = '1994/2/19' AND T1.Examination Date = '1993/11/12'
SELECT (T-CHO) FROM Laboratory WHERE ID = (SELECT ID FROM Patient WHERE Birthday = '1959/2/18') AND Date = '1981/11/1' UNION SELECT (T-CHO) FROM Laboratory WHERE ID = (SELECT ID FROM Patient WHERE Birthday = '1959/2/18') AND Date = '1981/12/1'
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 30 AND T2.ALB < 4 INTERSECT SELECT T1.ID FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2["Examination Date"] BETWEEN "1987/7/6" AND "1996/1/31"
SELECT count(*) FROM Examination WHERE Thrombosis = 2 AND ANA Pattern = 'S' AND aCL IgM > (SELECT avg(aCL IgM) FROM Examination) * 1.2
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Admission = 'Outpatient' AND T2.Date LIKE '1991-10%' AND T2.T-BIL BETWEEN 0.1 AND 1.0
SELECT avg(TP) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.SEX = 'F' AND T2.Diagnosis = 'SLE' AND T1.PLT > 400
SELECT count(*) FROM Patient WHERE Diagnosis = 'APS' AND SEX = 'F'
SELECT count(*) * 100 / (SELECT count(*) FROM Patient WHERE Birthday LIKE "1980/%" AND Diagnosis = 'RA') FROM Patient WHERE Birthday LIKE "1980/%" AND Diagnosis = 'RA' AND SEX = 'F'
SELECT avg(UA) FROM Laboratory WHERE ID = 57266
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.GPT > 40
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 40 ORDER BY T1.Birthday ASC
SELECT T1.ID , T1.SEX , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.UN BETWEEN 4 AND 6
SELECT T1.SEX , avg(T2.T-BIL) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID GROUP BY T1.SEX
SELECT avg(T1.Description) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.T-CHO > 5.17
SELECT count(*) FROM Laboratory WHERE TG > 150 AND (julianday('now') - julianday(Birthday)) / 365 > 50
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Birthday BETWEEN "1936" AND "1956" AND T2.SEX = 'M' AND T1.CPK > 200
SELECT T1.ID , T1.SEX , T1.Description FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU > 100 AND T2.T-CHO <= 200
SELECT T1.ID , T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.RBC < (SELECT avg(RBC) FROM Laboratory)
SELECT ID , SEX FROM Patient WHERE Diagnosis = 'SLE' AND HGB BETWEEN 110 AND 150 ORDER BY Birthday ASC LIMIT 1
SELECT T1.ID , T1.Birthday FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.HCT > 55 GROUP BY T1.ID HAVING count(*) >= 2
SELECT count(*) , avg(CRE) FROM Laboratory WHERE PLT < 150 UNION SELECT count(*) , avg(CRE) FROM Laboratory WHERE PLT > 450
SELECT T1.ID FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Birthday LIKE "1984%" AND T1.Age < 50 AND T2.PLT BETWEEN 100 AND 400
SELECT count(*) * 100 / (SELECT count(*) FROM Patient WHERE Birthday < '1960-01-01') FROM Patient WHERE SEX = 'F' AND (SELECT avg(PT) FROM Laboratory WHERE ID = Patient.ID) > 11.5
SELECT count(*) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'M' AND T2.WBC BETWEEN 4 AND 10 AND T2.FG NOT BETWEEN 200 AND 400
SELECT count(*) FROM Laboratory WHERE IGG > 1000
SELECT count(*) FROM Examination WHERE aCL IgG = "Normal" AND Symptoms != "None"
SELECT count(*) FROM Laboratory WHERE IGA = "Normal" AND Date > "1990/1/1"
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGM > 1000 GROUP BY T1.Diagnosis ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM Laboratory WHERE CRP = 'abnormal' AND ID NOT IN (SELECT ID FROM Patient)
SELECT count(*) FROM Laboratory WHERE CRE != 70
SELECT count(*) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.RNP = 'Negative' AND T2.Admission = 'Inpatient'
SELECT count(*) FROM Examination WHERE Symptoms = 'Normal' AND Thrombosis = 0
SELECT count(*) FROM Patient AS T1 JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'F' AND T2.Symptoms = 'None' AND T2.SC170 = 'Negative'
SELECT count(*) FROM Laboratory WHERE CENTROMEA = 'Negative' AND SSB = 'Negative' AND SEX = 'M'
SELECT min(T1.Birthday) FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GOT > 40
SELECT count(*) FROM Laboratory WHERE CPK = "Normal" AND PT = "Positive"
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = 2016 GROUP BY T1.league_id ORDER BY sum(T1.home_team_goal + T1.away_team_goal) DESC LIMIT 1
SELECT T2.team_long_name FROM Match AS T1 JOIN Team AS T2 ON T1.away_team_api_id = T2.team_api_id JOIN League AS T3 ON T3.id = T1.league_id WHERE T3.name = 'Scotland Premier League' AND T1.season = 2010 AND T1.home_team_goal = T1.away_team_goal GROUP BY T2.team_long_name ORDER BY count(*) DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = 2016 AND T1.goal = '1:1' GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.height - T1.weight / 2.54) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T2.date BETWEEN '2013-01-01' AND '2015-12-31'
SELECT T2.name , count(*) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed BETWEEN 51 AND 59
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date = 2012)
SELECT count(*) * 100 / (SELECT count(*) FROM Player WHERE birthday BETWEEN "1987" AND "1992") FROM Player_Attributes WHERE preferred_foot = "Left"
SELECT avg(T1.long_shots) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 GROUP BY T1.player_api_id ORDER BY avg(T2.heading_accuracy) DESC LIMIT 10
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = '2009/2010' GROUP BY T1.league_id HAVING avg(T1.home_team_goal) > avg(T1.away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970-10%"
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date LIKE "2011%"
SELECT avg(T1.home_team_goal) FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id JOIN Country AS T3 ON T3.id = T2.country_id WHERE T3.name = 'Poland' AND T1.season = '2010/2011'
SELECT avg(T1.finishing) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.height DESC LIMIT 1 EXCEPT SELECT avg(T1.finishing) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.height ASC LIMIT 1
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date LIKE "201%"
SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T3 ON T1.player_api_id = T3.player_api_id JOIN Player_Attributes AS T2 JOIN Player AS T4 ON T2.player_api_id = T4.player_api_id WHERE T3.player_name = 'Abdou Diallo' AND T4.player_name = 'Aaron Appindangoye'
SELECT player_name FROM Player WHERE birthday = (SELECT max(birthday) FROM Player WHERE player_name = 'Aaron Lennon' OR player_name = 'Abdelaziz Barrada')
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE attacking_work_rate = 'High' AND preferred_foot = 'Left'
SELECT count(*) FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_11 WHERE T1.birthday LIKE "1985%" AND T2.home_team_goal = T2.away_team_goal
SELECT player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T1.name = 'Jupiler League' AND T2.date LIKE '2009-04%'
SELECT T2.name FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.season = '2008/2009' GROUP BY T1.league_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.overall_rating) - avg(T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T3 ON T1.player_api_id = T3.player_api_id JOIN Player_Attributes AS T2 JOIN Player AS T4 ON T2.player_api_id = T4.player_api_id WHERE T3.player_name = "Ariel Borysiuk" AND T4.player_name = "Paulin Puel"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , max(chanceCreationPassingClass) FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_short_name = 'Ajax'
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.date = '2016/6/23' AND T2.overall_rating = 77 ORDER BY T1.birthday ASC LIMIT 1
SELECT overall_rating FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Aaron Mooy') AND date = '2016/2/4'
SELECT attacking_work_rate FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Francesco Migliore') AND date = '2015/5/1'
SELECT date FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Kevin Constant') AND crossing = (SELECT max(crossing) FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Kevin Constant'))
SELECT buildUpPlayPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = 'FC Lorient' AND T1.date = '2010/2/22'
SELECT T2.defenceAggressionClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_long_name = 'Hannover 96' AND T2.date = '2015/9/10'
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Marko Arnautovic' AND T1.date BETWEEN '2007/2/22' AND '2016/4/21'
SELECT avg(T1.overall_rating) - avg(T2.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T3 ON T1.player_api_id = T3.player_api_id JOIN Player_Attributes AS T2 JOIN Player AS T4 ON T2.player_api_id = T4.player_api_id WHERE T3.player_name = 'Landon Donovan' AND T4.player_name = 'Jordan Bowery' AND T1.date = '2013/7/12' AND T2.date = '2013/7/12'
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_11 WHERE T2.home_player_X11 = T2.home_player_X1
SELECT T1.team_short_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.buildUpPlayPassingClass = 'Safe'
SELECT count(*) FROM Player WHERE player_name LIKE "Aaron%" AND birthday > "1990-12-31"
SELECT jumping FROM Player_Attributes WHERE id = 6 JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id INTERSECT SELECT jumping FROM Player_Attributes WHERE id = 23 JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = 'R' ORDER BY potential LIMIT 4
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = 'Left' AND attacking_work_rate = 'High' ORDER BY crossing DESC LIMIT 1
SELECT home_team_goal , away_team_goal FROM Match AS T1 JOIN League AS T2 ON T1.league_id = T2.id WHERE T1.date = '2008-09-24' AND T2.name = 'Belgian Jupiler League'
SELECT buildUpPlaySpeedClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_long_name = 'KSV Cercle Brugge'
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = '2015-2016' GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 4
SELECT T2.team_long_name FROM Match AS T1 JOIN Team AS T2 ON T1.away_team_api_id = T2.team_api_id GROUP BY T1.away_team_api_id ORDER BY count(*) DESC LIMIT 1
SELECT player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY strength DESC LIMIT 1
SELECT count(*) * 100 / (SELECT count(*) FROM Player_Attributes) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height < 180 AND T2.strength > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = (SELECT raceId FROM races WHERE round = 20) AND T2.position = '16'
SELECT T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = (SELECT raceId FROM races WHERE round = 19) ORDER BY T2.milliseconds LIMIT 1
SELECT T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = 'Germany'
SELECT lat , lng FROM circuits WHERE name = 'Australian Grand Prix'
SELECT lat , lng FROM circuits WHERE name = 'Abu Dhabi Grand Prix'
SELECT q1 FROM qualifying AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T1.qualifyId = 354 AND T2.forename = 'Bruno' AND T2.surname = 'Senna'
SELECT T1.number FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.q3 = '0:01:54' AND T2.raceId = 903
SELECT count(*) FROM races AS T1 JOIN status AS T2 ON T1.resultId = T2.statusId WHERE T1.name = 'Bahrain Grand Prix' AND T2.status = 'Finished' AND year = 2007
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 592 ORDER BY T1.dob LIMIT 1
SELECT T1.url FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.lapTime = '0:01:27' AND T2.raceId = 161
SELECT lat , lng FROM circuits WHERE circuitRef = "Sepang International Circuit"
SELECT T1.url FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = (SELECT raceId FROM races WHERE round = 9) AND T2.points = (SELECT max(points) FROM constructorResults WHERE raceId = (SELECT raceId FROM races WHERE round = 9))
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.q3 = '0:01:33' AND T2.raceId = 45
SELECT year FROM races WHERE round = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 872 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId ORDER BY T2.fastestLapSpeed DESC LIMIT 1
SELECT (SELECT max(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = '853') - (SELECT max(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = '854') FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T1.forename = 'Paul' AND T1.surname = 'di Resta'
SELECT count(*) , COUNT(*) FROM results WHERE raceId IN ( SELECT raceId FROM races WHERE date = "1983/7/16" )
SELECT name FROM races ORDER BY date ASC LIMIT 1
SELECT T1.forename , T1.surname , sum(T2.points) FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId GROUP BY T1.driverId ORDER BY sum(T2.points) DESC LIMIT 1
SELECT T1.forename , T1.surname , T2.name FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.milliseconds LIMIT 1
SELECT avg(T1.milliseconds) FROM lapTimes AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T1.driverId = T3.driverId WHERE T2.name = 'Malaysian Grand Prix' AND T3.forename = 'Lewis' AND T3.surname = 'Hamilton' AND T2.year = 2009
SELECT count(*) FROM qualifying AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year >= 2010 AND T1.driverId = (SELECT driverId FROM drivers WHERE forename = 'Lewis' AND surname = 'Hamilton') AND position != 1
SELECT T1.forename , T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId GROUP BY T1.driverId ORDER BY count(*) DESC LIMIT 1
SELECT forename , surname , dob FROM drivers WHERE nationality = 'Japanese' ORDER BY dob DESC LIMIT 1
SELECT T1.name , T2.name , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T1.date LIKE "2005-09-%"
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = 'Alex' AND T3.surname = 'Yoong' AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN lapTimes AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = 'Michael' AND T3.surname = 'Schumacher' ORDER BY T2.milliseconds LIMIT 1
SELECT T1.name , T2.points FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = 'Lewis' AND T3.surname = 'Hamilton' ORDER BY T1.year LIMIT 1
SELECT count(*) * 100.0 / (SELECT count(*) FROM circuits WHERE country = 'Germany') FROM circuits WHERE country = 'Europe'
SELECT lat , lng FROM circuits WHERE name = "Silverstone Circuit"
SELECT circuitRef FROM circuits WHERE name = 'Marina Bay Street Circuit'
SELECT nationality FROM drivers ORDER BY dob ASC LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Canadian Grand Prix' AND T3.year = 2007 AND T2.position = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = 'Lewis' AND T3.surname = 'Hamilton' ORDER BY T2.position ASC LIMIT 1
SELECT max(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Spanish Grand Prix' AND T2.year = 2009
SELECT T1.rank FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T1.driverId = T3.driverId WHERE T3.forename = 'Lewis' AND T3.surname = 'Hamilton' AND T2.name = 'Chinese Grand Prix' AND T2.year = 2008
SELECT T1.time FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Austrian Grand Prix' AND T1.position = 2 AND T2.year = 2008
SELECT count(*) FROM drivers WHERE driverId IN (SELECT driverId FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = '2008 Chinese Grand Prix')
SELECT (1 - (SELECT max(milliseconds) FROM lapTimes WHERE raceId = (SELECT raceId FROM races WHERE name = 'Australian Grand Prix' AND year = 2008) AND position = 20) / (SELECT min(milliseconds) FROM lapTimes WHERE raceId = (SELECT raceId FROM races WHERE name = 'Australian Grand Prix' AND year = 2008) AND position = 1) ) * 100
SELECT count(*) FROM circuits WHERE location = "Adelaide" AND country = "Australia"
SELECT max(T2.points) FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T1.nationality = 'British'
SELECT T1.name FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 291 AND T2.points = 0
SELECT count(*) FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T1.nationality = 'Japan' AND T2.points = 0 GROUP BY T2.raceId HAVING count(*) = 2
SELECT count(*) , nationality FROM results AS T1 JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.nationality = 'Japanese' AND T1.raceId IN (SELECT raceId FROM races WHERE year BETWEEN 2007 AND 2009) GROUP BY nationality
SELECT avg(T1.points) , T2.year FROM driverStandings AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year < 1975 GROUP BY T2.year
SELECT fastestLap FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2009 AND T1.position = 1
SELECT avg(T1.fastestLapSpeed) FROM results AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Spanish Grand Prix' AND T2.year = 2009
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.dob < '1985' AND T2.lap > 50 AND T2.raceId IN (SELECT raceId FROM races WHERE year BETWEEN 2000 AND 2005)
SELECT count(*) FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = 'French' AND T2.time < '02:00:00'
SELECT code FROM drivers WHERE nationality = 'American'
SELECT count(*) , code FROM drivers ORDER BY dob DESC LIMIT 3
SELECT driverRef FROM drivers WHERE nationality = 'German' AND dob = (SELECT max(dob) FROM drivers WHERE nationality = 'German' )
SELECT driverId , code FROM drivers WHERE dob LIKE "1971%" INTERSECT SELECT driverId FROM lapTimes ORDER BY milliseconds ASC LIMIT 1
SELECT count(*) FROM results WHERE raceId IN (SELECT raceId FROM races WHERE round BETWEEN 50 AND 100) AND statusId = (SELECT statusId FROM status WHERE status = 'Disqualified')
SELECT count(*) , location , lat , lng FROM circuits WHERE country = 'Austria'
SELECT T1.year , T1.name , T1.date , T1.time , T2.driverRef FROM races AS T1 JOIN qualifying AS T2 ON T1.raceId = T2.raceId JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.dob = (SELECT min(dob) FROM drivers)
SELECT T1.driverRef FROM drivers AS T1 JOIN pitStops AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = 'German' AND T1.dob BETWEEN '1980-01-01' AND '1985-12-31' GROUP BY T1.driverId ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.forename , T1.surname , T2.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Canadian Grand Prix' AND T3.year = 2008 ORDER BY T2.position LIMIT 1
SELECT T1.url FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Singapore Grand Prix' AND T3.year = 2009
SELECT T2.power_name FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id JOIN superhero AS T3 ON T1.hero_id = T3.id WHERE T3.superhero_name = '3-D Man'
SELECT T1.points , T3.name , T3.nationality FROM constructorResults AS T1 JOIN races AS T2 ON T1.raceId = T2.raceId JOIN constructors AS T3 ON T1.constructorId = T3.constructorId WHERE T2.name = 'Monaco Grand Prix' AND T2.year BETWEEN 1980 AND 2010 ORDER BY T1.points DESC LIMIT 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId JOIN circuits AS T4 ON T3.circuitId = T4.circuitId WHERE T4.name = 'Marina Bay Street Circuit' AND T3.year = 2008 AND T2.position = 1 AND T3.round = 3
SELECT T1.forename , T1.surname , T1.nationality , T3.name FROM drivers AS T1 JOIN driverStandings AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceId = T3.raceId ORDER BY T1.dob DESC LIMIT 1
SELECT count(*) FROM status AS T1 JOIN races AS T2 ON T1.statusId = T2.statusId WHERE T2.name = 'Canadian Grand Prix'
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.milliseconds LIMIT 20
SELECT max(T1.milliseconds) , T2.circuitRef FROM lapTimes AS T1 JOIN circuits AS T2 ON T1.raceId IN (SELECT raceId FROM races WHERE circuitId = T2.circuitId) AND T2.country = 'Italy' GROUP BY T2.circuitRef
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Super Strength' AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN colour AS T4 ON T1.eye_colour_id = T4.id WHERE T4.colour = 'Blue' AND T3.power_name = 'Agility'
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'Blue' AND T3.colour = 'Blond'
SELECT superhero_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE publisher_name = 'Marvel Comics' ORDER BY height_cm DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T3.publisher_name = 'Marvel Comics' GROUP BY T2.colour ORDER BY count(*) DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN publisher AS T4 ON T1.publisher_id = T4.id WHERE T4.publisher_name = 'Marvel Comics' AND T3.power_name = 'Super Strength'
SELECT T2.publisher_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id ORDER BY T1.height_cm ASC LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN colour AS T3 ON T1.eye_colour_id = T3.id WHERE T2.publisher_name = 'Marvel Comics' AND T3.colour = 'Gold'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'IQ' ORDER BY T2.attribute_value ASC LIMIT 1
SELECT T2.race FROM superhero AS T1 JOIN race AS T2 ON T1.race_id = T2.id WHERE T1.superhero_name = 'Copycat'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_value < 50 AND T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'Durability')
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Death Touch'
SELECT count(*) FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T1.gender_id = (SELECT id FROM gender WHERE gender = 'Female') AND T3.attribute_name = 'Strength' AND T2.attribute_value = 100
SELECT count(*) , publisher_id FROM superhero WHERE alignment_id = 1 AND publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics') GROUP BY publisher_id
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'DC Comics' INTERSECT SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'Marvel Comics'
SELECT id FROM publisher WHERE publisher_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = 'Unknown'
SELECT avg(T1.weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Female'
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.gender_id = 1 LIMIT 5
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id = "null"
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.race_id = (SELECT id FROM race WHERE race = 'Human')
SELECT count(*) * 100 / (SELECT count(*) FROM superhero WHERE height_cm BETWEEN 150 AND 180) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics'
SELECT superhero_name FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Male') AND weight_kg > (SELECT avg(weight_kg) FROM superhero) * 0.79
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T2.hero_id = 1
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = 'Stealth'
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_name = 'strength' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id JOIN publisher AS T4 ON T1.publisher_id = T4.id WHERE T4.publisher_name = 'Dark Horse Comics' AND T3.attribute_name = 'Durability' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.eye_colour_id , T1.hair_colour_id , T1.skin_colour_id FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T2.publisher_name = 'Dark Horse Comics' AND T3.gender = 'Female'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.eye_colour_id = T2.hair_colour_id AND T2.hair_colour_id = T2.skin_colour_id
SELECT count(*) * 100 / (SELECT count(*) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Female')) FROM superhero JOIN colour ON superhero.eye_colour_id = colour.id WHERE colour.colour = 'Blue' AND gender_id = (SELECT id FROM gender WHERE gender = 'Female')
SELECT count(*) FROM hero_power AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id WHERE T2.superhero_name = 'Amazo'
SELECT T1.height_cm FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'amber'
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'Black' INTERSECT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T2.colour = 'Black'
SELECT T1.superhero_name FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = 'neutral'
SELECT count(*) FROM hero_attribute WHERE attribute_value = (SELECT max(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength'))
SELECT count(*) * 100 / (SELECT count(*) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Female') ) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' AND T1.gender_id = (SELECT id FROM gender WHERE gender = 'Female')
SELECT weight_kg FROM superhero WHERE full_name = 'Emil Blonsky' INTERSECT SELECT weight_kg FROM superhero WHERE full_name = 'Charles Chandler'
SELECT avg(height_cm) FROM superhero
SELECT T2.power_name FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id JOIN superhero AS T3 ON T1.hero_id = T3.id WHERE T3.superhero_name = 'Abomination'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_name = 'speed' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T2.hero_id = (SELECT id FROM superhero WHERE superhero_name = '3-D Man')
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'Blue' AND T3.colour = 'Brown'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Hawkman' INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Karate Kid' INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Speedy'
SELECT count(*) * 100 / (SELECT count(*) FROM superhero) FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'Blue'
SELECT count(*) , gender_id FROM superhero WHERE gender_id = 1 UNION SELECT count(*) , gender_id FROM superhero WHERE gender_id = 2
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = 'Karen Beecher-Duncan'
SELECT count(*) , count(*) FROM superhero WHERE weight_kg = "null" AND eye_colour_id = (SELECT id FROM colour WHERE colour = "Blue") EXCEPT SELECT count(*) , count(*) FROM superhero WHERE weight_kg = "null" AND eye_colour_id = "null"
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.skin_colour_id = T2.id JOIN alignment AS T3 ON T3.id = T1.alignment_id WHERE T2.colour = 'Green' AND T3.alignment = 'Villain'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Wind' ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T4.power_name = 'Phoenix Force'
SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'DC Comics' INTERSECT SELECT count(*) , T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T1.publisher_name = 'Marvel Comics'
SELECT DisplayName FROM users WHERE Reputation = (SELECT max(Reputation) FROM users WHERE DisplayName = 'Harlan' OR DisplayName = 'Jarrod Dixon')
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011%"
SELECT count(*) FROM users WHERE LastAccessDate > "2014/9/1"
SELECT OwnerDisplayName FROM posts WHERE Title = "Eliciting priors from experts"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'csgillespie'
SELECT T2.DisplayName FROM posts AS T1 JOIN users AS T2 ON T1.LastEditorUserId = T2.Id WHERE T1.Title = 'Examples for teaching: Correlation does not mean causation'
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Age > 65 AND T1.Score > 19
SELECT T2.Body FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T1.TagName = 'bayesian'
SELECT avg(T2.Score) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.DisplayName = 'csgillespie'
SELECT count(*) * 100 / (SELECT count(*) FROM posts WHERE score > 5) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Age > 65
SELECT T2.FavoriteCount FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.UserId = 3025 AND T1.CreationDate = '2014/4/23 20:29:39'
SELECT T2.Score FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.UserId = 23853 AND T1.CreationDate = "2013/7/12 9:08:18"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Tiago Pasqualini"
SELECT T2.DisplayName FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Id = 6347
SELECT count(*) FROM posts WHERE OwnerUserId = 24 UNION SELECT count(*) FROM votes WHERE UserId = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT UserDisplayName FROM comments WHERE text = 'thank you user93!'
SELECT T2.Reputation , T1.OwnerUserId FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = 'Understanding what Dassault iSight is doing?'
SELECT OwnerDisplayName FROM posts WHERE Title = 'Open source tools for visualizing multi-dimensional data?'
SELECT T1.Text FROM comments AS T1 JOIN postHistory AS T2 ON T1.PostId = T2.PostId JOIN posts AS T3 ON T1.PostId = T3.Id WHERE T3.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T2.PostId = T3.Id WHERE T3.Title LIKE '%variance%' AND T2.BountyAmount = 50
SELECT avg(T1.ViewCount) , T1.Title , T2.Comment FROM posts AS T1 JOIN postHistory AS T2 ON T1.Id = T2.PostId JOIN tags AS T3 ON T1.Id = T3.ExcerptPostId WHERE T3.TagName = 'humor'
SELECT count(*) FROM badges GROUP BY UserId HAVING count(*) > 5
SELECT T1.Id , T1.Views FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.UserId HAVING count(*) = 1 AND T1.Views >= 1000
SELECT 100 * (count(*) - (SELECT count(*) FROM badges WHERE name = 'Student' AND date LIKE '2011%' ) ) / (SELECT count(*) FROM badges WHERE name = 'Student' AND date LIKE '2010%' ) FROM badges WHERE name = 'Student' AND date LIKE '2010%'
SELECT avg(T2.Reputation) , avg(T2.Age) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id GROUP BY T2.Id HAVING count(*) > 10
SELECT count(*) , count(*) FROM votes WHERE CreationDate LIKE "2010/%" INTERSECT SELECT count(*) , count(*) FROM votes WHERE CreationDate LIKE "2011/%"
SELECT Id FROM posts WHERE OwnerDisplayName = 'slashnick' ORDER BY AnswerCount DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Harvey Motulsky' INTERSECT SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Noah Snyder'
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T2.OwnerDisplayName = 'Mark Meckes' AND T2.CommentCount = 0
SELECT count(*) * 100 / (SELECT count(*) FROM posts WHERE CommunityOwnedDate != "null") FROM posts WHERE Tags LIKE "%R%"
SELECT avg(T1.ViewCount) - avg(T2.ViewCount) FROM posts AS T1 JOIN users AS T3 ON T1.OwnerUserId = T3.Id JOIN posts AS T2 JOIN users AS T4 ON T2.OwnerUserId = T4.Id WHERE T3.DisplayName = 'Mornington' AND T4.DisplayName = 'Amos'
SELECT avg(count(*) ) FROM postLinks AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.AnswerCount <= 2 AND T1.CreationDate LIKE "2010/%"
SELECT min(T1.CreationDate) FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = 'chl'
SELECT T2.DisplayName FROM badges AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T1.Name = 'Autobiographer' ORDER BY T1.Date LIMIT 1
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Location = 'United Kingdom' AND T1.FavoriteCount >= 4
SELECT Id , Title FROM posts WHERE OwnerDisplayName = 'Harvey Motulsky' ORDER BY ViewCount DESC LIMIT 1
SELECT Id , OwnerDisplayName FROM posts WHERE CreaionDate LIKE "2010%" ORDER BY Score DESC LIMIT 1
SELECT count(*) * 100 / (SELECT count(*) FROM posts) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.Reputation > 1000 AND T1.CreaionDate LIKE "2011%"
SELECT T1.Views , T2.OwnerDisplayName FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = 'Computer Game Datasets'
SELECT count(*) FROM comments WHERE PostId = (SELECT PostId FROM posts ORDER BY Score DESC LIMIT 1)
SELECT T1.Text , T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT count(*) * 100 / (SELECT count(*) FROM posts) FROM posts WHERE score > 50
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = 'sample'
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = 'fine , you win :)'
SELECT max(T1.Score) FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150
SELECT count(*) FROM comments WHERE score = 0 AND commentcount = 1
SELECT count(*) * 100 / (SELECT count(*) FROM comments WHERE score BETWEEN 5 AND 10) FROM comments AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.UpVotes = 0
SELECT cardKingdomFoilId FROM cards WHERE convertedManaCost = (SELECT max(convertedManaCost) FROM cards)
SELECT name FROM cards WHERE hasFoil = 0 AND hasNonFoil = 0
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.rarity = 'Mythic' AND T2.format = 'Gladiator' AND T2.status = 'Banned'
SELECT count(*) FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'Artifact' AND T2.layout != 'Double Faced' AND T1.format = 'Vintage'
SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = 'Commander' AND T1.power = 'Unknown'
SELECT T1.uuid , T2.text , T1.name FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.scryfallIllustrationId = "stephen-daniel"
SELECT T1.name , T1.artist , T1.isPromo , count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM foreign_data WHERE language = 'zh-hans'
SELECT count(*) FROM cards WHERE power = '∞'
SELECT borderColor FROM cards WHERE name = "Ancestor's Chosen"
SELECT text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) FROM cards WHERE borderColor = 'borderless'
SELECT count(*) * 100 / (SELECT count(*) FROM cards WHERE isStorySpotlight = 1) FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.language = 'french' AND T2.isStorySpotlight = 1
SELECT count(*) FROM cards WHERE originalType = 'Summon - Angel' AND subtypes != 'Angel'
SELECT id FROM cards WHERE duelDeck = "Duel Decks: Jace vs. Chandra"
SELECT count(*) FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = 'banned' AND T2.borderColor = 'white'
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = 'Artifact' AND T1.colors = 'Black' AND T2.language = 'foreign'
SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "Black" AND availability = "paper" INTERSECT SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "Black" AND availability = "mtgo"
SELECT count(*) , avg(isTextless) FROM cards WHERE isStorySpotlight = 1
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = "Brazilian Portuguese" AND T2.block = "Commander"
SELECT type FROM foreign_data WHERE language = 'ger'
SELECT count(*) FROM cards WHERE power = "unknown" AND text LIKE "%triggered ability%"
SELECT count(*) FROM legalities AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.format = 'premodern' AND T2.text = 'This is a triggered mana ability.' AND T2.uuid NOT IN (SELECT otherFaceIds FROM cards)
SELECT T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.artist = "Matthew D. Wilson" AND T1.type = "Creature" AND T1.layout = "Normal" AND T1.borderColor = "Black" AND T2.language = "fr"
SELECT T2.language FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = T3.name AND T3.block = 'Ravnica' AND T1.totalSetSize = 180 FROM sets AS T3
SELECT count(*) * 100 / (SELECT count(*) FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE format = 'Commander') FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE format = 'Commander' AND T2.hasContentWarning = 0
SELECT count(*) FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.power = '' AND T2.language = 'french'
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT count(*) FROM cards WHERE layout != 'normal'
SELECT T2.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.mcmName = 'Archenemy' AND T2.code = 'ARC'
SELECT language FROM foreign_data WHERE name = "A Pedra Fellwar"
SELECT name FROM cards WHERE convertedManaCost = (SELECT max(convertedManaCost) FROM cards WHERE name = 'Serra Angel' OR name = 'Shrine Keeper')
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.name = (SELECT T3.name FROM sets AS T2 JOIN set_translations AS T3 ON T2.code = T3.setCode WHERE T3.language = 'it' INTERSECT SELECT T4.name FROM sets AS T5 JOIN set_translations AS T4 ON T5.code = T4.setCode WHERE T4.language = 'it' AND T5.name = 'Ancestor''s Chosen')
SELECT count(*) FROM set_translations WHERE setCode = (SELECT setCode FROM cards WHERE name = 'Ancestor''s Chosen') AND language = 'ko'
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Hauptset Zehnte Edition' AND T1.artist = 'Adam Rex'
SELECT translation FROM set_translations WHERE setCode = (SELECT code FROM sets WHERE name = 'Eighth Edition') AND language = 'zh-CN'
SELECT count(*) FROM cards WHERE name = "Angel of Mercy" AND mtgoId != "null"
SELECT count(*) FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.block = 'Ice Age' AND T2.language = 'Italian'
SELECT count(*) FROM cards WHERE name = "Adarkar Valkyrie" AND availability != "US"
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = 'Italian' AND T2.baseSetSize < 100
SELECT T1.artist FROM cards AS T1 JOIN set_translations AS T2 ON T1.setCode = T2.setCode WHERE T2.language = 'english' AND T2.translation = 'Coldsnap' AND T1.artist = 'Jeremy Jarvis' OR T1.artist = 'Aaron Miller' OR T1.artist = 'Chippy'
SELECT count(*) FROM cards WHERE convertedManaCost > 5 AND setCode = 'Coldsnap' AND power = 'Unknown'
SELECT flavorText FROM foreign_data WHERE name = "Ancestor's Chosen" AND language = "it"
SELECT T2.text FROM set_translations AS T1 JOIN cards AS T2 ON T1.id = T2.id JOIN sets AS T3 ON T3.code = T2.setCode WHERE T1.language = 'Italian' AND T3.name = 'Coldsnap'
SELECT T2.name FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setCode WHERE T1.name = 'Coldsnap' ORDER BY T2.convertedManaCost DESC LIMIT 1
SELECT count(*) , count(*) * 100 / (SELECT count(*) FROM cards WHERE setCode = 'Coldsnap') FROM cards WHERE convertedManaCost = 7 AND setCode = 'Coldsnap'
SELECT count(*) * 100 / (SELECT count(*) FROM cards WHERE setCode = 'Coldsnap') FROM cards WHERE setCode = 'Coldsnap' AND power = '99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
SELECT format , T1.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE status = 'banned' GROUP BY format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name , T3.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.id = T1.setCode WHERE T3.name = 'Hour of Devastation'
SELECT setCode FROM set_translations WHERE language = 'Korean' EXCEPT SELECT setCode FROM set_translations WHERE language = 'Japanese'
SELECT T1.frameVersion , T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.artist = 'Allen Williams' AND T2.status = 'banned'
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.element) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T1.element = 'O' AND T2.bond_id IN (SELECT bond_id FROM bond WHERE bond_type = 'single')
SELECT avg(bond_count) FROM (SELECT count(*) , molecule_id FROM bond WHERE bond_type = 'single' GROUP BY molecule_id INTERSECT SELECT molecule_id FROM molecule WHERE label = 'carcinogenic')
SELECT T1.molecule_id FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = 'triple' INTERSECT SELECT T1.molecule_id FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic'
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'double' AND T1.element = 'C'
SELECT T2.element FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T1.bond_id = T3.bond_id WHERE T3.molecule_id = 'TR004_8_9'
SELECT T2.element FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = 'double'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' GROUP BY T1.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic') GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT bond_type FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id WHERE T2.atom_id = TR004_8 AND T2.atom_id2 = TR004_20
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN atom AS T3 ON T2.atom_id2 = T3.atom_id WHERE T1.element = 'I' AND T3.element = 'S' AND T2.bond_id NOT IN (SELECT bond_id FROM bond WHERE bond_type = 'double')
SELECT 100 * (SELECT count(*) FROM molecule WHERE label = 'carcinogenic' ) - (SELECT count(*) FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogenic' AND T2.element = 'F' ) / (SELECT count(*) FROM molecule WHERE label = 'carcinogenic' )
SELECT count(*) , T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' AND T1.label = 'carcinogenic' GROUP BY T2.bond_type
SELECT element FROM atom WHERE molecule_id = "TR000" ORDER BY element LIMIT 3
SELECT count(*) * 100.0 / (SELECT count(*) FROM bond WHERE molecule_id = 'TR008') FROM bond WHERE bond_type = 'double' AND molecule_id = 'TR008'
SELECT count(*) * 100 / (SELECT count(*) FROM molecule) FROM molecule WHERE label LIKE "%carcinogenic%"
SELECT count(*) * 100 / (SELECT count(*) FROM atom WHERE molecule_id = (SELECT molecule_id FROM molecule WHERE label = 'TR206')) FROM atom WHERE element = 'H' AND molecule_id = (SELECT molecule_id FROM molecule WHERE label = 'TR206')
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR060'
SELECT T1.bond_type , T2.label FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR010' GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' AND T1.label != 'carcinogenic' ORDER BY T1.label LIMIT 3
SELECT count(*) FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T3.molecule_id = T2.molecule_id WHERE T3.label = 'TR009' AND T2.atom_id2 = 12
SELECT T1.bond_type , T2.element , T3.element FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id2 = T3.atom_id WHERE T2.atom_id = (SELECT T4.atom_id FROM connected AS T4 JOIN atom AS T5 ON T4.atom_id2 = T5.atom_id JOIN molecule AS T6 ON T5.molecule_id = T6.molecule_id WHERE T6.label = 'TR001_6_9')
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT element FROM atom WHERE molecule_id = "TR004"
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.atom_id BETWEEN 21 AND 25
SELECT T1.bond_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.element = 'Phosphorus' INTERSECT SELECT T1.bond_id FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.element = 'Nitrogen'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' GROUP BY T2.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T2.bond_id) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T1.element = 'I'
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple' AND T1.molecule_id = 'TR041'
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T2.element FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = 'triple'
SELECT count(*) * 100 / (SELECT count(*) FROM bond WHERE bond_type = 'single') FROM bond WHERE bond_type = 'single' AND molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic')
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple' AND T1.element = 'P' UNION SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple' AND T1.element = 'Br'
SELECT count(*) FROM atom WHERE element = 'Cl' AND molecule_id IN (SELECT molecule_id FROM bond WHERE bond_type = 'single')
SELECT T2.element FROM connected AS T1 JOIN atom AS T2 ON T1.atom_id = T2.atom_id WHERE T1.bond_id = "TR001_10_11"
SELECT count(*) * 100 / (SELECT count(*) FROM atom WHERE molecule_id IN (SELECT T1.molecule_id FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic')) FROM atom WHERE element = 'Cl' AND molecule_id IN (SELECT T1.molecule_id FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic')
SELECT count(*) , T1.molecule_id FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' AND T1.atom_id = (SELECT max(atom_id) FROM atom WHERE molecule_id = T2.molecule_id) ORDER BY T2.molecule_id LIMIT 4
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' AND T1.molecule_id = 'TR006'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label != 'carcinogenic' GROUP BY T1.molecule_id HAVING count(*) > 5
SELECT count(*) FROM satscores WHERE rtype = 'SAT' AND AvgScrMath > 400 AND Virtual = 'Yes'
SELECT CDSCode FROM schools WHERE enroll12 > 500
SELECT max(T2.Percent (%) Eligible Free (Ages 5-17)) FROM satscores AS T1 JOIN frpm AS T2 ON T1.cds = T2.CDSCode WHERE T1.NumGE1500 / T1.enroll12 > 0.3
SELECT T1.CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite DESC
SELECT T1.School Name , T2.Street FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.Enrollment (K-12) - T1.Enrollment (Ages 5-17) > 30
SELECT T1.School Name FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.Percent (%) Eligible Free (K-12) > 0.1 AND T2.NumGE1500 >= 1500
SELECT T2.FundingType FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.County = 'Riverside' AND T1.AvgScrMath > 400
SELECT T1.School , T1.County , T1.FRPMPCount (Ages 5-17) FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.State = 'CA' AND T1.School = 'High' AND T2.Percent (%) Eligible FRPM (Ages 5-17) > 800
SELECT T1.sname , T1.AvgScrWrite , T1.cds FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.OpenDate > '1991' OR T2.ClosedDate < '2000'
SELECT T1.School , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Local' AND T2.Enrollment (K-12) - T2.Enrollment (Ages 5-17) > (SELECT avg(Enrollment (K-12) - Enrollment (Ages 5-17)) FROM frpm WHERE School Type = 'Locally Funded')
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 2 OFFSET 9
SELECT T1.Percent (%) Eligible Free (K-12) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.SOC = 66 ORDER BY T1.Free Meal Count (K-12) DESC LIMIT 5
SELECT T1.Street , T1.City , T1.Zip , T1.State FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds ORDER BY T2.AvgScrRead LIMIT 1
SELECT T2.AdmFName1 , T2.AdmLName1 FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode ORDER BY T1.NumGE1500 DESC LIMIT 1
SELECT avg(T2.NumTstTakr) FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.City = 'Fresno' AND T1.OpenDate BETWEEN '1980-01-01' AND '1980-12-31'
SELECT T1.Phone FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.District = 'Fresno Unified' ORDER BY T2.AvgScrRead LIMIT 1
SELECT T2.School FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.Virtual = 'Y' ORDER BY T1.AvgScrRead DESC LIMIT 5
SELECT T1.sname , T1.AvgScrWrite FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.AdmFName1 = "Ricci" AND T2.AdmLName1 = "Ulrich"
SELECT sname FROM satscores WHERE rtype = 'State Special' ORDER BY enroll12 DESC LIMIT 1
SELECT count(*) / 12 FROM schools WHERE County = 'Alameda' AND OpenDate LIKE "1980/%" AND EdOpsName = 'Elementary School District'
SELECT count(*) , count(*) FROM schools WHERE County = 'Orange' AND StatusType = 'Unified School District' UNION SELECT count(*) , count(*) FROM schools WHERE County = 'Orange' AND StatusType = 'Elementary School District'
SELECT T2.MailStreet , T2.School FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.CDSCode ORDER BY T1.AvgScrMath DESC LIMIT 7
SELECT count(*) FROM frpm WHERE County Name = 'Los Angeles' AND School Type = 'Noncharter' AND Percent (%) Eligible Free (K-12) < 0.18
SELECT count(*) FROM frpm WHERE school_name = 'State Special School' AND county_name = 'Fremont' AND academic_year = '2014-2015'
SELECT T1.Percent (%) Eligible FRPM (Ages 5-17) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.GSoffered = 'K-9' AND T2.County = 'Los Angeles'
SELECT count(*) , County FROM schools WHERE Virtual = 'Yes' AND County IN ( 'San Diego' , 'Santa Barbara' ) GROUP BY County ORDER BY count(*) DESC LIMIT 1
SELECT gs_offered FROM schools ORDER BY longitude DESC LIMIT 1
SELECT count(*) , City FROM schools WHERE Magnet = 1 AND GSoffered = 'K-8' GROUP BY City
SELECT T1.District Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = 'Alusine'
SELECT AdmEmail1 FROM schools WHERE County = "San Bernardino" AND District = "San Bernardino City Unified" AND OpenDate BETWEEN "2009-01-01" AND "2010-12-31" AND EdOpsName = "Intermediate/Middle School" AND SOCType = "Unified School"
SELECT count(*) FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A6 = 'East Bohemia' AND T1.frequency = 'after transaction'
SELECT count(*) FROM district WHERE A10 BETWEEN 6000 AND 10000
SELECT count(*) FROM client AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'male' AND T2.A5 = 'North Bohemia' AND T2.A10 > 8000
SELECT avg(T1.A10) , avg(T1.A10) - (SELECT max(avg(T1.A10)) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F') FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' AND T2.birth_date = (SELECT max(birth_date) FROM client WHERE gender = 'F')
SELECT T1.account_id FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id JOIN client AS T3 ON T3.district_id = T2.district_id ORDER BY T3.birth_date DESC LIMIT 1
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.status = 'Approved' AND T2.date LIKE "1997%" ORDER BY T2.amount LIMIT 1
SELECT account_id FROM loan WHERE duration > 12 AND status = 'APPROVED' INTERSECT SELECT account_id FROM account WHERE date LIKE "1993%"
SELECT count(*) FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A2 = 'Sokolov') AND gender = 'F' AND birth_date < '1950'
SELECT T1.A2 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id JOIN disp AS T3 ON T2.client_id = T3.client_id JOIN account AS T4 ON T3.account_id = T4.account_id WHERE T2.gender = 'F' AND T2.birth_date = '1976/1/29' AND T4.frequency = 'daily'
SELECT count(*) * 100 / (SELECT count(*) FROM client WHERE district_id = (SELECT district_id FROM district WHERE A6 = 'South Bohemia' ORDER BY A9 DESC LIMIT 1)) FROM client WHERE district_id = (SELECT district_id FROM district WHERE A6 = 'South Bohemia' ORDER BY A9 DESC LIMIT 1) AND gender = 'male'
SELECT (SELECT balance FROM trans WHERE account_id = (SELECT T1.account_id FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.date = '1993/7/5' ORDER BY T1.date LIMIT 1) AND T1.date = '1998/12/27') - (SELECT balance FROM trans WHERE account_id = (SELECT T1.account_id FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.date = '1993/7/5' ORDER BY T1.date LIMIT 1) AND T1.date = '1993/3/22')
SELECT count(*) * 100 / (SELECT sum(amount) FROM loan) FROM loan WHERE status = 'FULLY_PAID'
SELECT count(*) * 100 / (SELECT count(*) FROM loan WHERE amount < 100000) FROM loan WHERE status = 'RUNNING'
SELECT T1.A6 , T1.A13 - T1.A12 FROM district AS T1 JOIN loan AS T2 ON T1.district_id = T2.account_id WHERE T2.status = 'running'
SELECT T1.A2 , count(*) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.status = 'APPROVED' AND T2.frequency = 'MONTHLY' AND T1.date BETWEEN '1995-01-01' AND '1997-12-31' AND T1.amount >= 250000
SELECT T1.A2 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN trans AS T3 ON T2.account_id = T3.account_id WHERE T3.type = 'withdrawal' AND T3.date LIKE '1996-01%' ORDER BY sum(T3.amount) DESC LIMIT 10
SELECT count(*) FROM loan WHERE status = 'running' AND account_id IN (SELECT account_id FROM disp WHERE type = 'Branch' AND disp_id IN (SELECT disp_id FROM card WHERE issued = '2013-01-01'))
SELECT count(*) FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A8 = (SELECT max(A8) FROM district WHERE A16 = 1995 ORDER BY A8 LIMIT 1)) AND gender = 'M'
SELECT account_id FROM trans WHERE type = 'credit' AND amount < (SELECT avg(amount) FROM trans WHERE date LIKE "1998/%")
SELECT T1.type FROM card AS T1 JOIN disp AS T2 ON T1.disp_id = T2.disp_id JOIN account AS T3 ON T2.account_id = T3.account_id JOIN district AS T4 ON T3.district_id = T4.district_id WHERE T4.A10 > 8000 AND T4.A10 <= 9000 EXCEPT SELECT T5.type FROM card AS T5 JOIN disp AS T6 ON T5.disp_id = T6.disp_id JOIN account AS T7 ON T6.account_id = T7.account_id JOIN loan AS T8 ON T7.account_id = T8.account_id
SELECT avg(A8) FROM district WHERE A8 > 4000 INTERSECT SELECT avg(A8) FROM district WHERE district_id IN (SELECT district_id FROM account WHERE date LIKE "1997/%")
SELECT sum(T1.amount) FROM trans AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.type = 'withdraw' AND T2.account_id IN (SELECT account_id FROM disp WHERE client_id = 3356)
SELECT avg(gender = 'F') FROM client WHERE district_id IN (SELECT district_id FROM district WHERE A10 > 10000)
SELECT (SELECT sum(T1.amount) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN disp AS T3 ON T2.account_id = T3.account_id JOIN client AS T4 ON T3.client_id = T4.client_id WHERE T4.gender = 'M' AND T1.date = '1997' ) - (SELECT sum(T1.amount) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id JOIN disp AS T3 ON T2.account_id = T3.account_id JOIN client AS T4 ON T3.client_id = T4.client_id WHERE T4.gender = 'M' AND T1.date = '1996' )
SELECT frequency FROM account WHERE account_id = 3 UNION SELECT sum(amount) FROM trans WHERE type = 'debit' AND amount = 3539
SELECT count(*) * 100 / (SELECT count(*) FROM client WHERE gender = 'M') FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN account AS T3 ON T2.account_id = T3.account_id WHERE T3.frequency = 'weekly'
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' AND T2.birth_date = (SELECT max(birth_date) FROM client) AND T1.frequency = (SELECT avg(frequency) FROM account)
SELECT avg(T1.amount) FROM loan AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.status = 'running' AND T2.operation = 'statement issuance'
SELECT T1.client_id , T1.gender , T1.birth_date FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN card AS T3 ON T2.account_id = T3.card_id WHERE T3.type = 'high' AND T2.type = 'loan'
SELECT T1.account_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.date LIKE "1993%" INTERSECT SELECT T1.account_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id JOIN trans AS T3 ON T1.account_id = T3.account_id WHERE T3.date > T1.date
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A5 = 'east Bohemia' AND T1.date BETWEEN '1995-01-01' AND '2000-12-31'
