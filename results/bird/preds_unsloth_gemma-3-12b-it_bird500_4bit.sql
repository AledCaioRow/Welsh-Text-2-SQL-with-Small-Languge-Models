SELECT CAST(SUM(CASE WHEN C.Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN C.Currency = 'CZK' THEN 1 ELSE 0 END) FROM customers C
SELECT T1.CustomerID FROM yearmonth AS T1 WHERE strftime('%Y', T1.Date) = '2012' AND T1.Date LIKE 'LAM%' ORDER BY T1.Consumption ASC LIMIT 1
SELECT AVG(Consumption) FROM yearmonth WHERE strftime('%Y', Date) = '2013' AND CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = 'SME')
SELECT SUM(Consumption) FROM yearmonth WHERE strftime('%Y', Date) = '2012' AND CustomerID IN (SELECT CustomerID FROM customers WHERE Currency = 'CZK') UNION ALL SELECT SUM(Consumption) FROM yearmonth WHERE strftime('%Y', Date) = '2012' AND CustomerID IN (SELECT CustomerID FROM customers WHERE Currency = 'EUR')
SELECT substr(Date, 1, 4) FROM yearmonth WHERE CustomerID IN ( SELECT CustomerID FROM customers WHERE Currency = 'CZK' ) GROUP BY substr(Date, 1, 4) ORDER BY SUM(Consumption) DESC LIMIT 1
SELECT Date FROM yearmonth WHERE CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = 'SME') AND STRFTIME('%Y', Date) = '2013' ORDER BY Consumption DESC LIMIT 1
SELECT SUM(CASE WHEN T1.Segment = 'SME' THEN T2.Consumption ELSE 0 END) - SUM(CASE WHEN T1.Segment = 'LAM' THEN T2.Consumption ELSE 0 END) FROM customers AS T1 INNER JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'CZK' AND STRFTIME('%Y', T2.Date) = '2013' UNION ALL SELECT SUM(CASE WHEN T1.Segment = 'LAM' THEN T2.Consumption ELSE 0 END) - SUM(CASE WHEN T1.Segment = 'KAM' THEN T2.Consumption ELSE 0 END) FROM customers AS T1 INNER JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Currency = 'CZK' AND STRFTIME('%Y', T2.Date) = '2013' UNION ALL SELECT SUM(CASE WHEN T1.Segment = 'KAM' THEN T2.Consumption ELSE 0 END) - SUM(CASE WHEN T1.Segment = 'SME' THEN T2.Consumption ELSE 0 END) FROM customers AS
SELECT T1.Segment FROM (SELECT T1.Segment, T1.Consumption_2012, T1.Consumption_2013, T1.Percentage_Increase FROM (SELECT T1.Segment, SUM(T2.Consumption) AS Consumption_2012, SUM(T2.Consumption) AS Consumption_2013, (SUM(T2.Consumption) - SUM(T3.Consumption)) * 100.0 / SUM(T3.Consumption) AS Percentage_Increase FROM yearmonth AS T1 INNER JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID AND STRFTIME('%Y', T2.Date) = '2012' INNER JOIN yearmonth AS T3 ON T1.CustomerID = T3.CustomerID AND STRFTIME('%Y', T3.Date) = '2013' GROUP BY T1.Segment) AS T1 ORDER BY T1.Percentage_Increase DESC LIMIT 1) AS T1
SELECT SUM(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date BETWEEN '2013-08-01' AND '2013-11-30'
SELECT SUM(CASE WHEN Country = 'Czech Republic' THEN 1 ELSE 0 END) - SUM(CASE WHEN Country = 'Slovakia' THEN 1 ELSE 0 END) FROM gasstations WHERE Segment = 'discount'
SELECT SUM(CASE WHEN T1.Currency = 'Czech koruna' THEN 1 ELSE 0 END) - SUM(CASE WHEN T1.Currency = 'euros' THEN 1 ELSE 0 END) FROM customers AS T1 WHERE T1.Segment = 'SME'
SELECT CAST(SUM(CASE WHEN Consumption > 46.73 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(CustomerID) FROM yearmonth WHERE Segment = 'LAM'
SELECT CAST(SUM(CASE WHEN Consumption > 528.3 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(CustomerID) FROM yearmonth WHERE strftime('%Y-%m', Date) = '2012-02'
SELECT MAX(Consumption) FROM yearmonth WHERE STRFTIME('%Y', Date) = '2012'
SELECT T1.Description FROM products AS T1 INNER JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID WHERE STRFTIME('%Y-%m', T2.Date) = '2013-09'
SELECT DISTINCT T1.Country FROM gasstations AS T1 INNER JOIN transactions_1k AS T2 ON T1.GasStationID = T2.GasStationID WHERE STRFTIME('%Y', T2.Date) = '2013' AND STRFTIME('%m', T2.Date) = '06'
SELECT COUNT(T1.CustomerID) FROM yearmonth AS T1 INNER JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = 'EUR' AND T1.Consumption > 1000
SELECT T1.Description FROM products AS T1 INNER JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID INNER JOIN gasstations AS T3 ON T2.GasStationID = T3.GasStationID WHERE T3.Country = 'Czech Republic'
SELECT DISTINCT Time FROM transactions_1k WHERE GasStationID IN (SELECT GasStationID FROM gasstations WHERE ChainID = 11)
SELECT COUNT(T1.TransactionID) FROM transactions_1k AS T1 INNER JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE T2.Country = 'Czech Republic' AND T1.Date > '2012-01-01'
SELECT T1.Currency FROM customers AS T1 INNER JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Time = '16:25:00' AND STRFTIME('%Y/%m/%d', T2.Date) = '2012/08/24'
SELECT T1.Segment FROM customers AS T1 INNER JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012-08-23 21:20:00'
SELECT COUNT(T1.TransactionID) FROM transactions_1k AS T1 INNER JOIN gasstations AS T2 ON T1.GasStationID = T2.GasStationID WHERE STRFTIME('%H', T1.Time) BETWEEN '08' AND '09' AND STRFTIME('%Y/%m/%d', T1.Date) = '2012/08/26' AND T2.Country = 'CZE'
SELECT T1.Country FROM customers AS T1 INNER JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012-08-24' AND T2.Consumption = 548.4
SELECT CAST(SUM(CASE WHEN T1.Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.CustomerID) FROM customers AS T1 INNER JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = '2012-08-25'
SELECT (Consumption - (SELECT Consumption FROM yearmonth WHERE CustomerID = (SELECT CustomerID FROM transactions_1k WHERE Amount = 634.8 AND Date = '2012-08-25') AND Date = '2013-01-01')) / (SELECT Consumption FROM yearmonth WHERE CustomerID = (SELECT CustomerID FROM transactions_1k WHERE Amount = 634.8 AND Date = '2012-08-25') AND Date = '2012-01-01') FROM yearmonth WHERE CustomerID = (SELECT CustomerID FROM transactions_1k WHERE Amount = 634.8 AND Date = '2012-08-25') AND Date = '2013-08-25'
SELECT CAST(SUM(CASE WHEN T1.Segment = 'premium' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.Segment) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID JOIN gasstations AS T3 ON T2.CustomerID = T3.GasStationID WHERE T3.Country = 'SVK'
SELECT SUM(T1.Amount) FROM transactions_1k AS T1 WHERE T1.CustomerID = 38508 AND STRFTIME('%Y-%m', T1.Date) = '2012-01'
SELECT T1.CustomerID, AVG(T1.Price), T2.Currency FROM transactions_1k AS T1 INNER JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID GROUP BY T1.CustomerID ORDER BY SUM(T1.Amount) DESC LIMIT 1
SELECT T1.Consumption FROM yearmonth AS T1 INNER JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.ProductID = 5 AND T2.Price > 29.00 AND T1.Date = '2012-08'
SELECT T1.major_name FROM major AS T1 INNER JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = 'Angela' AND T2.last_name = 'Sanders'
SELECT COUNT(T1.member_id) FROM member AS T1 INNER JOIN attendance AS T2 ON T1.member_id = T2.link_to_member INNER JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Women\'s Soccer' AND T1.position = 'Student_Club' AND T1.t_shirt_size = 'medium'
SELECT COUNT(T1.event_id) FROM event AS T1 INNER JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = 'Meeting' GROUP BY T1.event_id HAVING COUNT(T2.link_to_member) > 10
SELECT T1.event_name FROM event AS T1 INNER JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type != 'fundraiser' GROUP BY T1.event_name HAVING COUNT(T2.link_to_member) > 20
SELECT SUM(amount) FROM income WHERE position = "Vice President"
SELECT T1.first_name, T1.last_name FROM member AS T1 INNER JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = 'IL'
SELECT T1.approved FROM expense AS T1 INNER JOIN event AS T2 ON T1.link_to_budget = T2.event_id WHERE T2.event_name = 'October Meeting' AND T2.event_date = 'October 8, 2019'
SELECT SUM(T1.cost) FROM expense AS T1 INNER JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = 'Elijah' AND T2.last_name = 'Allen' AND T1.expense_date LIKE '2023-09%' OR T1.expense_date LIKE '2023-10%'
SELECT SUM(T1.spent) FROM budget AS T1 INNER JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = 'Student_Club' AND STRFTIME('%Y', T1.event_status) = '2019' UNION ALL SELECT SUM(T1.spent) FROM budget AS T1 INNER JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.type = 'Student_Club' AND STRFTIME('%Y', T1.event_status) = '2020'
SELECT notes FROM event WHERE event_date = '2019/9/14' AND event_name = 'fundraising'
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 INNER JOIN budget AS T2 ON T1.event_id = T2.link_to_event INNER JOIN expense AS T3 ON T2.budget_id = T3.link_to_budget WHERE T3.expense_description = "Post Cards, Posters" AND T3.expense_date = "2019/8/20"
SELECT T1.major_name FROM member AS T1 INNER JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = 'Brent' AND T1.last_name = 'Thomason'
SELECT COUNT(T1.member_id) FROM member AS T1 INNER JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Business' AND T1.t_shirt_size = 'Medium'
SELECT T1.department FROM member AS T1 INNER JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.position = 'President'
SELECT T1.date_received FROM income AS T1 INNER JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = 'Connor' AND T2.last_name = 'Hilton'
SELECT COUNT(CASE WHEN T1.category = 'Advertisement' THEN 1 ELSE NULL END) FROM budget AS T1 WHERE T1.category = 'Advertisement' AND T1.amount > ( SELECT amount FROM budget WHERE category = 'October Meeting' )
SELECT SUM(cost) FROM expense WHERE expense_description = 'pizza'
SELECT COUNT(DISTINCT city) FROM zip_code WHERE county = 'Orange' AND state = 'Virginia'
SELECT T1.major_name FROM major AS T1 INNER JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.phone = '809-555-3360'
SELECT COUNT(T1.link_to_member) FROM attendance AS T1 INNER JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Women's Soccer"
SELECT T1.first_name, T1.last_name FROM member AS T1 INNER JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = 'School of Applied Sciences, Technology and Education'
SELECT T1.event_name FROM event AS T1 INNER JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT MAX(spent) FROM budget
SELECT SUM(spent) FROM budget WHERE category = 'food'
SELECT T1.first_name, T1.last_name FROM member AS T1 INNER JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T1.member_id HAVING COUNT(T2.link_to_event) > 7
SELECT T1.first_name FROM member AS T1 INNER JOIN budget AS T2 ON T1.member_id = T2.link_to_member INNER JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Yearly Kickoff'
SELECT T1.event_name FROM event AS T1 INNER JOIN budget AS T2 ON T1.event_id = T2.link_to_event ORDER BY T2.spent ASC LIMIT 1
SELECT (SUM(cost) * 100.0 / (SELECT SUM(cost) FROM expense WHERE expense_description = 'Yearly Kickoff')) FROM expense WHERE event_status = 'Yearly Kickoff'
SELECT source FROM income WHERE strftime('%Y-%m', date_received) = '2019-09' ORDER BY amount DESC LIMIT 1
SELECT COUNT(T1.member_id) FROM member AS T1 INNER JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'Physics Teaching'
SELECT T1.event_name FROM event AS T1 INNER JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = 'advertisement' ORDER BY T2.spent DESC LIMIT 1
SELECT T1.link_to_member FROM attendance AS T1 INNER JOIN member AS T2 ON T1.link_to_member = T2.member_id INNER JOIN event AS T3 ON T1.link_to_event = T3.event_id WHERE T2.first_name = 'Maya' AND T2.last_name = 'Mclean' AND T3.event_name = 'Women''s Soccer'
SELECT T1.cost FROM expense AS T1 INNER JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id INNER JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'September Speaker' AND T1.expense_description = 'posters'
SELECT T1.event_name FROM event AS T1 INNER JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'Closed' ORDER BY T2.spent - T2.remaining DESC LIMIT 1
SELECT T1.expense_description, SUM(T1.cost) FROM expense AS T1 INNER JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id INNER JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'October Meeting' GROUP BY T1.expense_description
SELECT category, amount FROM budget WHERE link_to_event = ( SELECT event_id FROM event WHERE event_name = 'April Speaker' ) ORDER BY amount ASC
SELECT SUM(cost) FROM expense WHERE expense_date = '8/20/2019'
SELECT T1.first_name, T1.last_name, SUM(T2.cost) FROM member AS T1 INNER JOIN expense AS T3 ON T1.member_id = T3.link_to_member INNER JOIN budget AS T4 ON T3.link_to_budget = T4.budget_id WHERE T1.member_id = 'rec4BLdZHS2Blfp4v' GROUP BY T1.member_id
SELECT T1.expense_description FROM expense AS T1 INNER JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = 'Sacha' AND T2.last_name = 'Harrison'
SELECT T1.category FROM budget AS T1 INNER JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215'
SELECT T1.last_name, T2.department, T2.college FROM member AS T1 INNER JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = 'environmental engineering'
SELECT DISTINCT T1.category FROM budget AS T1 INNER JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215' AND T2.type = 'guest speaker' AND T1.spent = 0
SELECT CAST(SUM(amount) AS REAL) * 100 / (SELECT COUNT(*) FROM member WHERE t_shirt_size = 'medium') FROM income WHERE source = 'Student_Club' AND amount = 50
SELECT event_name FROM event WHERE type = 'game' AND status = 'closed' AND event_date BETWEEN '2019-03-15' AND '2020-03-20'
SELECT T1.first_name, T1.last_name, T1.phone FROM member AS T1 INNER JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > (SELECT AVG(cost) FROM expense)
SELECT T1.first_name, T1.last_name, T2.cost FROM member AS T1 INNER JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description LIKE 'water%' OR T2.expense_description LIKE 'veggie%' OR T2.expense_description LIKE 'supplies%'
SELECT T1.first_name, T1.last_name, T2.amount FROM member AS T1 INNER JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = '9/9/2019'
SELECT ABS((SELECT COUNT(*) FROM Patient WHERE SEX = 'Male' AND Admission = 'In-patient') - (SELECT COUNT(*) FROM Patient WHERE SEX = 'Male' AND Admission = 'Out-patient')) / (SELECT COUNT(*) FROM Patient WHERE SEX = 'Male') * 100
SELECT CAST(SUM(CASE WHEN T1.Birthday > '1930-12-31' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.ID) FROM Patient AS T1 WHERE T1.SEX = 'F'
SELECT CAST(SUM(CASE WHEN T1.Diagnosis = 'SLE' AND T2.Admission = 'Outpatient' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN T1.Diagnosis = 'SLE' AND T2.Admission = 'Inpatient' THEN 1 ELSE 0 END) FROM Patient AS T1 INNER JOIN Patient AS T2 ON T1.ID = T2.ID
SELECT T1.Diagnosis FROM Examination AS T1 INNER JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = '30609' UNION SELECT T1.Date FROM Laboratory AS T1 INNER JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = '30609'
SELECT T1.ID, T1.SEX, T1.Birthday FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.LDH > 400
SELECT T1.ID, JULIANDAY(T1.Birthday) - JULIANDAY('now') FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.RVVT = 'positive'
SELECT T1.ID, T1.SEX, T1.Diagnosis FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 1
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Female' AND STRFTIME('%Y', T1.First Date) = '1997'
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2."Thrombosis" = (SELECT MAX("Thrombosis") FROM Examination) AND T1.SEX = 'Female' AND STRFTIME('%Y', T2."Examination Date") = '1997'
SELECT T1.Symptoms, T1.Diagnosis FROM Examination AS T1 INNER JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday ASC LIMIT 1
SELECT T1.Date, T2.Birthday FROM Laboratory AS T1 INNER JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = 'SJS' ORDER BY T2.Birthday ASC LIMIT 1
SELECT CAST(SUM(CASE WHEN T1.SEX = 'M' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN T1.SEX = 'F' THEN 1 ELSE 0 END) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.UA > 7.0
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2."ID" WHERE T1.Birthday > DATE('1990-01-01') AND T1.Birthday < DATE('1993-12-31')
SELECT T1.Birthday, T2.Diagnosis FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID INNER JOIN Laboratory AS T3 ON T1.ID = T3.ID ORDER BY T3.HGB DESC LIMIT 1
SELECT "aCL IgG" FROM Examination WHERE "Diagnosis" = 'SLE' AND "Examination Date" = '1994-02-19' AND "ID" IN (SELECT "ID" FROM Patient WHERE "Diagnosis" = 'SLE') AND EXISTS (SELECT 1 FROM Examination WHERE "ID" = Patient."ID" AND "Examination Date" = '1993-11-12')
SELECT (CAST((Laboratory.T-CHO - (SELECT T-CHO FROM Laboratory WHERE Date = '1981-11-01') ) AS REAL) / (SELECT T-CHO FROM Laboratory WHERE Date = '1981-11-01')) FROM Laboratory WHERE Patient.Birthday = '1959-02-18' AND Laboratory.Date = '1981-12-01' AND Patient.ID = Laboratory.ID
SELECT T1.ID FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID INNER JOIN Laboratory AS T3 ON T1.ID = T3.ID WHERE T2."Examination Date" BETWEEN '1987-07-06' AND '1996-01-31' AND T3.GPT > 30 AND T3.ALB < 4
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Thrombosis = 2 AND T2.ANA Pattern = 'S' AND T2.aCL IgM > (SELECT AVG(aCL IgM) FROM Examination)
SELECT DISTINCT T1.ID FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.Admission = 'outpatient clinic' AND STRFTIME('%Y-%m', T2.Date) = '1991-10' AND T2."T-BIL" BETWEEN 0.8 AND 1.2
SELECT AVG(ALB) FROM Laboratory WHERE PatientID IN (SELECT ID FROM Patient WHERE Diagnosis = 'SLE' AND SEX = 'Female') AND PLT > 400
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Female' AND T2.Diagnosis = 'APS'
SELECT CAST(SUM(CASE WHEN T1.SEX = 'Female' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE STRFTIME('%Y', T1.Birthday) = '1980' AND T2.RA = 'Positive'
SELECT UA FROM Laboratory WHERE ID = 57266
SELECT T1.ID FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Male' AND T2.GPT > 40
SELECT T1.Diagnosis FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 40 ORDER BY T1.Birthday
SELECT Patient.ID, Patient.SEX, Patient.Birthday FROM Patient JOIN Laboratory ON Patient.ID = Laboratory.ID WHERE Laboratory.UN = 30
SELECT T1.SEX, AVG(T2.T_BIL) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID GROUP BY T1.SEX
SELECT AVG(CAST(STRFTIME('%Y', 'now') - STRFTIME('%Y', Birthday) AS REAL)) FROM Patient WHERE SEX = 'Male' AND T-CHO > 200
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.TG > 150 AND strftime('%Y', T1.Birthday) < strftime('%Y', 'now') - 50
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Male' AND STRFTIME('%Y', T1.Birthday) BETWEEN '1936' AND '1956' AND T2.CPK > 200
SELECT T1.ID, T1.SEX, T1.Birthday FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GLU > 1000 AND T2.T_CHO < 200
SELECT T1.ID, T1.Birthday FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.RBC < 4.0
SELECT T1.ID, T1.SEX FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = 'SLE' AND T1.Birthday IS NOT NULL ORDER BY T1.Birthday ASC LIMIT 1
SELECT T1.ID, T1.Birthday FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.HCT > 45 AND T1.ID IN (SELECT ID FROM Laboratory GROUP BY ID HAVING COUNT(*) >= 2)
SELECT SUM(CASE WHEN PLT < 150000 THEN 1 ELSE 0 END) - SUM(CASE WHEN PLT > 400000 THEN 1 ELSE 0 END) FROM Laboratory
SELECT DISTINCT T1.ID FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE STRFTIME('%Y', T2.Date) = '1984' AND T1.Birthday < DATE('now', '-50 years') AND T2.PLT IS NOT NULL AND T2.PLT BETWEEN 150 AND 400
SELECT CAST(SUM(CASE WHEN T1.SEX = 'Female' AND T2.PT < 11.0 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T1.Birthday < DATE('now', '-55 years')
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T1.SEX = 'Male' AND T2.WBC <= 4.0 AND T2.WBC >= 10000 AND T2.FG IS NOT NULL
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGG > 1000
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGG = 100 AND T1.Diagnosis = 'Symptoms'
SELECT COUNT(DISTINCT T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGA = 0 AND T1.First Date > '1990-01-01'
SELECT T1.Diagnosis FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.IGM > 0 GROUP BY T1.Diagnosis ORDER BY COUNT(T1.Diagnosis) DESC LIMIT 1
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.CRP <> 'normal' AND T2.Date IS NULL
SELECT COUNT(DISTINCT T1.ID) FROM Patient AS T1 INNER JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.CRE > 1.2 AND T1.Birthday > DATE('now', '-70 years')
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.RNP = 'normal' AND T1.Admission IS NOT NULL
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.SM = 'normal' AND T2.Thrombosis = 0
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.SC170 = 'normal' AND T1.SEX = 'Female' AND T2.Symptoms = 'None'
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID WHERE T2.CENTROMEA = 'normal' AND T2.SSB = 'normal' AND T1.SEX = 'Male'
SELECT MIN(Birthday) FROM Patient WHERE Patient.ID IN (SELECT ID FROM Laboratory WHERE GOT > 40)
SELECT COUNT(T1.ID) FROM Patient AS T1 INNER JOIN Examination AS T2 ON T1.ID = T2.ID INNER JOIN Laboratory AS T3 ON T1.ID = T3.ID WHERE T3.CPK IS NULL AND T2.LAC = 'positive'
SELECT T1.name FROM League AS T1 INNER JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = '2016' GROUP BY T1.name ORDER BY SUM(T2.home_team_goal) + SUM(T2.away_team_goal) DESC LIMIT 1
SELECT T.team_short_name FROM Team AS T JOIN Match AS M ON T.team_api_id = M.away_team_api_id JOIN League AS L ON M.league_id = L.id JOIN Country AS C ON L.country_id = C.id WHERE C.name = 'Scotland' AND M.season = '2010' GROUP BY T.team_short_name ORDER BY COUNT(M.id) DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM League AS T1 INNER JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = '2016' GROUP BY T1.name ORDER BY COUNT( CASE WHEN T2.home_team_goal = T2.away_team_goal THEN 1 ELSE NULL END ) DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 INNER JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND STRFTIME('%Y', T2.date) BETWEEN '2013' AND '2015'
SELECT T1.name, COUNT(T2.id) FROM League AS T1 INNER JOIN Match AS T2 ON T1.id = T2.league_id GROUP BY T1.name ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed > 50 AND buildUpPlaySpeed < 60
SELECT T1.team_long_name FROM Team AS T1 INNER JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE strftime('%Y', T2.date) = '2012' AND T2.chanceCreationPassing > AVG(T2.chanceCreationPassing) OVER()
SELECT CAST(SUM(CASE WHEN preferred_foot = 'Left' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM Player WHERE strftime('%Y', birthday) BETWEEN '1987' AND '1992'
SELECT AVG(Long_shots) FROM Player_Attributes WHERE player_name = 'Ahmed Samir Farag'
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 ORDER BY T2.heading_accuracy DESC LIMIT 10
SELECT T1.name FROM League AS T1 INNER JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = '2009/2010' AND T2.home_team_goal > T2.away_team_goal
SELECT player_name FROM Player WHERE strftime('%Y', birthday) = '1970' AND strftime('%m', birthday) = '10'
SELECT T1.overall_rating FROM Player_Attributes AS T1 INNER JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Gabriel Tamas' AND STRFTIME('%Y', T1.date) = '2011'
SELECT AVG(home_team_goal) FROM Match WHERE season = '2010/2011' AND country_id = (SELECT id FROM Country WHERE name = 'Poland')
SELECT T1.player_name FROM Player AS T1 INNER JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T1.height DESC LIMIT 1 UNION ALL SELECT T1.player_name FROM Player AS T1 INNER JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T1.height ASC LIMIT 1
SELECT AVG(T1.overall_rating) FROM Player_Attributes AS T1 WHERE T1.date BETWEEN '2010-01-01' AND '2015-12-31' AND T1.potential > 170
SELECT ABS(SUM(CASE WHEN T1.player_name = 'Abdou Diallo' THEN T2.ball_control ELSE NULL END) / COUNT(T1.player_api_id) - SUM(CASE WHEN T1.player_name = 'Aaron Appindangoye' THEN T2.ball_control ELSE NULL END) / COUNT(T1.player_api_id)) FROM Player AS T1 INNER JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id
SELECT T1.player_name FROM Player AS T1 INNER JOIN Player AS T2 ON T1.player_name = 'Aaron Lennon' AND T2.player_name = 'Abdelaziz Barrada' ORDER BY T1.birthday, T2.birthday LIMIT 1
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT COUNT(T1.player_api_id) FROM Player_Attributes AS T1 INNER JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.preferred_foot = 'Left' AND T1.positioning > 50
SELECT COUNT(T1.player_name) FROM Player AS T1 INNER JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE strftime('%Y', T1.birthday) < '1986' AND T2.positioning > 50 AND T2.marking > 50
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT COUNT(T1.id) FROM Match AS T1 INNER JOIN League AS T2 ON T1.league_id = T2.id INNER JOIN Country AS T3 ON T2.country_id = T3.id WHERE T3.name = 'Belgium' AND T2.name = 'Jupiler League' AND T1.date LIKE '2009-04%'
SELECT T1.name FROM League AS T1 JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = '2008/2009' GROUP BY T1.name ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT (Ariel.overall_rating - Paulin.overall_rating) * 100.0 / Paulin.overall_rating FROM Player_Attributes AS Ariel JOIN Player AS PlayerAriel ON Ariel.player_api_id = PlayerAriel.player_api_id JOIN Player_Attributes AS Paulin JOIN Player AS PlayerPaulin ON Paulin.player_api_id = PlayerPaulin.player_api_id WHERE PlayerAriel.player_name = 'Ariel Borysiuk' AND PlayerPaulin.player_name = 'Paulin Puel'
SELECT AVG(Overall_rating) FROM Player_Attributes WHERE player_name = 'Pietro Marino'
SELECT chanceCreationPassing, chanceCreationPassingClass FROM Team_Attributes WHERE team_long_name = 'Ajax' ORDER BY chanceCreationPassing DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.overall_rating = 77 AND T2.date = '2016-06-23' ORDER BY T1.birthday ASC LIMIT 1
SELECT overall_rating FROM Player_Attributes WHERE player_name = 'Aaron Mooy' AND date = '2016-02-04'
SELECT T1.attacking_work_rate FROM Player_Attributes AS T1 INNER JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = 'Francesco Migliore' AND T1.date = '2015-05-01'
SELECT date FROM Player_Attributes WHERE player_name = 'Kevin Constant' ORDER BY crossing DESC LIMIT 1
SELECT T1.buildUpPlayPassingClass FROM Team_Attributes AS T1 INNER JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "FC Lorient" AND T1.date = "2010-02-22"
SELECT T1.defenceAggressionClass FROM Team_Attributes AS T1 INNER JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "Hannover 96" AND T1.date = "2015-09-10"
SELECT AVG(T1.overall_rating) FROM Player_Attributes AS T1 INNER JOIN Player AS T2 ON T1.player_fifa_api_id = T2.player_fifa_api_id WHERE T2.player_name = 'Marko Arnautovic' AND T1.date BETWEEN '2007-02-22' AND '2016-04-21'
SELECT (T1.overall_rating - T2.overall_rating) * 100.0 / T2.overall_rating FROM Player_Attributes AS T1 INNER JOIN Player_Attributes AS T2 ON T1.player_fifa_api_id = 13928 AND T2.player_fifa_api_id = 11783 AND T1.date = '2013-07-12'
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT player_name FROM Player WHERE strength = (SELECT MAX(strength) FROM Player_Attributes)
SELECT T1.player_name FROM Player AS T1 INNER JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.attacking_work_rate = 'Attack'
SELECT T.team_short_name FROM Team AS T JOIN Team_Attributes AS TA ON T.team_api_id = TA.team_api_id WHERE TA.chanceCreationPassingClass = 'Safe'
SELECT COUNT(T1.player_api_id) FROM Player AS T1 WHERE STRFTIME('%Y', T1.birthday) > '1990' AND T1.player_name = 'Aaron'
SELECT ABS(T1.jumping - T2.jumping) FROM Player_Attributes AS T1 INNER JOIN Player_Attributes AS T2 ON T1.player_fifa_api_id = 6 AND T2.player_fifa_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = 'Right' ORDER BY potential ASC LIMIT 4
SELECT COUNT(T1.player_api_id) FROM Player_Attributes AS T1 INNER JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.preferred_foot = 'Left' AND T1.crossing = ( SELECT MAX(crossing) FROM Player_Attributes )
SELECT home_team_goal, away_team_goal FROM Match WHERE date = '2008-09-24' AND league_id = (SELECT id FROM League WHERE name = 'Jupiler League' AND country_id = (SELECT id FROM Country WHERE name = 'Belgium'))
SELECT buildUpPlaySpeedClass FROM Team_Attributes WHERE team_long_name = 'KSV Cercle Brugge'
SELECT T1.finishing, T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM League AS T1 INNER JOIN Match AS T2 ON T1.id = T2.league_id WHERE T2.season = '2015-2016' GROUP BY T1.name ORDER BY COUNT(T2.id) DESC LIMIT 4
SELECT T.team_long_name FROM Team AS T JOIN Match AS M ON T.team_api_id = M.away_team_api_id ORDER BY M.away_team_goal DESC LIMIT 1
SELECT player_name FROM Player_Attributes ORDER BY overall_rating DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN height < 180 AND strength > 70 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(player_api_id) FROM Player
SELECT DISTINCT T1.driverRef FROM drivers AS T1 INNER JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 20 AND T2.positionText = 'Eliminated'
SELECT T1.surname FROM drivers AS T1 INNER JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 19 AND T2.position = 2
SELECT T1.name FROM races AS T1 INNER JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE T2.country = 'Germany'
SELECT T1.location FROM circuits AS T1 INNER JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T2.name = 'Australian Grand Prix'
SELECT lat, lng FROM circuits WHERE name = 'Abu Dhabi Grand Prix'
SELECT Q1 FROM Qualifying WHERE driverId = ( SELECT driverId FROM Drivers WHERE forename = 'Bruno' AND surname = 'Senna' ) AND raceId = 354
SELECT T1.number FROM drivers AS T1 INNER JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 903 AND T2.q3 = '0:01:54'
SELECT COUNT(T1.driverId) FROM results AS T1 INNER JOIN races AS T2 ON T1.raceId = T2.raceId INNER JOIN seasons AS T3 ON T2.year = T3.year INNER JOIN status AS T4 ON T1.statusId = T4.statusId WHERE T2.name = 'Bahrain Grand Prix' AND T3.year = 2007 AND T4.status = 'DNF'
SELECT T1.forename, T1.surname, T1.dob FROM drivers AS T1 INNER JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 592 ORDER BY T1.dob ASC LIMIT 1
SELECT T1.url FROM drivers AS T1 INNER JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 161 AND T2.time = '0:01:27'
SELECT lat, lng FROM circuits WHERE name = 'Malaysia'
SELECT T1.url FROM constructors AS T1 INNER JOIN constructorStandings AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 INNER JOIN qualifying AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 45 AND T2.q3 = '0:01:33'
SELECT T1.url FROM seasons AS T1 INNER JOIN races AS T2 ON T1.year = T2.year WHERE T2.raceId = 901
SELECT T1.forename, T1.surname, T1.dob FROM drivers AS T1 INNER JOIN results AS T2 ON T1.driverId = T2.driverId WHERE T2.raceId = 872 ORDER BY T1.dob ASC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 INNER JOIN results AS T2 ON T1.driverId = T2.driverId ORDER BY T2.fastestLapSpeed DESC LIMIT 1
SELECT (CAST((JULIANDAY(SUBSTR(T1.fastestLapTime, 1, 10)) - JULIANDAY(SUBSTR(T2.fastestLapTime, 1, 10))) AS REAL) / JULIANDAY(SUBSTR(T2.fastestLapTime, 1, 10)) * 100 FROM results AS T1 INNER JOIN results AS T2 ON T1.raceId = 853 AND T2.raceId != 853 WHERE T1.driverId = (SELECT driverId FROM drivers WHERE forename = 'Paul' AND surname = 'di Resta') AND T2.driverId = (SELECT driverId FROM drivers WHERE forename = 'Paul' AND surname = 'di Resta')
SELECT CAST((SELECT COUNT(DISTINCT T1.driverId) FROM results AS T1 WHERE T1.raceId = (SELECT raceId FROM races WHERE date = '1983-07-16') ) AS REAL) / (SELECT COUNT(DISTINCT T2.driverId) FROM drivers AS T2)
SELECT name FROM races WHERE year = ( SELECT MIN(year) FROM seasons ) ORDER BY date ASC LIMIT 1
SELECT T1.forename, T1.surname, T2.points FROM drivers AS T1 INNER JOIN driverStandings AS T2 ON T1.driverId = T2.driverId ORDER BY T2.points DESC LIMIT 1
SELECT T1.forename, T1.surname, T3.name FROM drivers AS T1 INNER JOIN lapTimes AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T2.raceId = T3.raceId ORDER BY T2.milliseconds LIMIT 1
SELECT AVG(T1.time) FROM lapTimes AS T1 INNER JOIN drivers AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T2.forename = 'Lewis' AND T2.surname = 'Hamilton' AND T3.year = 2009 AND T3.name = 'Malaysian Grand Prix'
SELECT CAST(SUM(CASE WHEN T1.name <> 'Bahrain Grand Prix' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.circuitId) FROM circuits AS T1 INNER JOIN races AS T2 ON T1.circuitId = T2.circuitId INNER JOIN seasons AS T3 ON T2.year = T3.year WHERE T3.year >= 2010 AND T1.country = 'Bahrain'
SELECT T1.forename, T1.surname, T1.nationality, T2.points FROM drivers AS T1 INNER JOIN driverStandings AS T2 ON T1.driverId = T2.driverId ORDER BY T2.wins DESC LIMIT 1
SELECT forename, surname, dob FROM drivers WHERE nationality = 'Japanese' ORDER BY dob ASC LIMIT 1
SELECT T1.name, T2.name, T2.location FROM races AS T1 INNER JOIN circuits AS T2 ON T1.circuitId = T2.circuitId WHERE STRFTIME('%Y', T1.date) = '2005' AND STRFTIME('%m', T1.date) = '09'
SELECT T1.name FROM races AS T1 INNER JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T2.driverId = ( SELECT driverId FROM drivers WHERE forename = 'Alex' AND surname = 'Yoong' ) AND T2.number < 20
SELECT T1.name, T1.year FROM races AS T1 INNER JOIN results AS T2 ON T1.raceId = T2.raceId INNER JOIN drivers AS T3 ON T2.driverId = T3.driverId WHERE T3.forename = 'Michael' AND T3.surname = 'Schumacher' AND T2.fastestLap = 1
SELECT T1.name, T2.points FROM races AS T1 INNER JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T2.driverId = (SELECT driverId FROM drivers WHERE forename = 'Lewis' AND surname = 'Hamilton') ORDER BY T1.date ASC LIMIT 1
SELECT CAST(SUM(CASE WHEN T1.country = 'Germany' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.circuitId) FROM circuits AS T1 INNER JOIN races AS T2 ON T1.circuitId = T2.circuitId WHERE T1.location LIKE '%Europe%'
SELECT lat, lng FROM circuits WHERE name = 'Silverstone'
SELECT "circuitRef" FROM circuits WHERE "name" = "Marina Bay Street Circuit"
SELECT T1.nationality FROM drivers AS T1 ORDER BY T1.dob ASC LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 INNER JOIN results AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.name = 'Canadian Grand Prix' AND T3.year = 2007 AND T2.position = 1
SELECT T1.name FROM races AS T1 INNER JOIN results AS T2 ON T1.raceId = T2.raceId WHERE T2.positionText = '1st' AND T2.driverId = ( SELECT driverId FROM drivers WHERE forename = 'Lewis' AND surname = 'Hamilton' )
SELECT MAX(fastestLapSpeed) FROM results WHERE raceId = (SELECT raceId FROM races WHERE year = 2009 AND name = 'Spanish Grand Prix')
SELECT `rank` FROM `results` WHERE `driverId` = (SELECT `driverId` FROM `drivers` WHERE `forename` = 'Lewis' AND `surname` = 'Hamilton') AND `raceId` = (SELECT `raceId` FROM `races` WHERE `year` = 2008 AND `name` = 'Chinese Grand Prix')
SELECT T1.time FROM results AS T1 INNER JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = 'AustChineseralian Grand Prix' AND T1.rank = 2
SELECT COUNT(DISTINCT T1.driverId) FROM results AS T1 INNER JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.year = 2008 AND T2.name = 'Chinese Grand Prix'
SELECT ( ( SELECT fastestLapSpeed FROM results WHERE raceId = ( SELECT raceId FROM races WHERE year = 2008 AND name = 'Australian Grand Prix' ) ORDER BY position ASC LIMIT 1 ) / ( SELECT fastestLapSpeed FROM results WHERE raceId = ( SELECT raceId FROM races WHERE year = 2008 AND name = 'Australian Grand Prix' ) ORDER BY position DESC LIMIT 1 ) ) * 100
SELECT COUNT(circuitId) FROM circuits WHERE location = 'Adelaide' AND country = 'Australia'
SELECT MAX(points) FROM constructorResults WHERE constructorId IN (SELECT constructorId FROM constructors WHERE nationality = 'British')
SELECT T1.name FROM constructors AS T1 INNER JOIN constructorResults AS T2 ON T1.constructorId = T2.constructorId WHERE T2.raceId = 291 AND T2.points = 0
SELECT COUNT(T1.constructorId) FROM constructorResults AS T1 INNER JOIN constructors AS T2 ON T1.constructorId = T2.constructorId WHERE T2.nationality = 'Japanese' AND T1.points = 0 AND T1.raceId IN (SELECT raceId FROM races WHERE year = 2005) LIMIT 2
SELECT SUM(CASE WHEN T1.statusId = ( SELECT statusId FROM status WHERE status = 'Finished' ) THEN 1 ELSE 0 END) * 100.0 / COUNT(T1.driverId) FROM results AS T1 INNER JOIN drivers AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T1.raceId = T3.raceId INNER JOIN seasons AS T4 ON T3.year = T4.year WHERE T2.nationality = 'Japanese' AND T4.year BETWEEN 2007 AND 2009
SELECT T1.year, AVG(T2.time) FROM seasons AS T1 INNER JOIN races AS T3 ON T1.year = T3.year INNER JOIN results AS T2 ON T3.raceId = T2.raceId WHERE T1.year < 1975 AND T2.position = 1
SELECT T1.lap FROM LapTimes AS T1 INNER JOIN Results AS T2 ON T1.driverId = T2.driverId AND T1.raceId = T2.raceId WHERE T2.year = 2009 AND T2.position = 1 ORDER BY T1.milliseconds ASC LIMIT 1
SELECT avg(fastestLapSpeed) FROM results WHERE raceId = (SELECT raceId FROM races WHERE year = 2009 AND name = 'Spanish Grand Prix')
SELECT CAST(SUM(CASE WHEN T1.year BETWEEN 2000 AND 2005 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.driverId) FROM lapTimes AS T1 INNER JOIN drivers AS T2 ON T1.driverId = T2.driverId WHERE T2.dob < '1985-01-01' AND T1.lap > 50
SELECT COUNT(T1.driverId) FROM drivers AS T1 INNER JOIN lapTimes AS T2 ON T1.driverId = T2.driverId WHERE T1.nationality = 'France' AND T2.time < '02:00.00'
SELECT code FROM drivers WHERE nationality = 'American'
SELECT T1.code, COUNT(T1.code) FROM drivers AS T1 ORDER BY T1.dob LIMIT 3 WHERE T1.nationality = 'Netherlands'
SELECT driverRef FROM drivers WHERE nationality = 'German' ORDER BY dob ASC LIMIT 1
SELECT T1.driverId, T1.code FROM drivers AS T1 INNER JOIN results AS T2 ON T1.driverId = T2.driverId WHERE strftime('%Y', T1.dob) = '1971' AND T2.fastestLap = 1
SELECT COUNT(DISTINCT T1.driverId) FROM results AS T1 INNER JOIN status AS T2 ON T1.statusId = T2.statusId WHERE T1.raceId BETWEEN 50 AND 100 AND T2.status = 'Disqualified'
SELECT T1.name, T1.location, T1.lat, T1.lng FROM circuits AS T1 WHERE T1.country = 'Austria'
SELECT T1.year, T2.name, T2.date, T2.time FROM seasons AS T1 INNER JOIN races AS T2 ON T1.year = T2.year INNER JOIN qualifying AS T3 ON T2.raceId = T3.raceId INNER JOIN drivers AS T4 ON T3.driverId = T4.driverId ORDER BY T4.dob LIMIT 1
SELECT forename, surname FROM drivers WHERE nationality = 'German' AND STRFTIME('%Y', dob) BETWEEN '1980' AND '1985' ORDER BY AVG( CAST(SUBSTR( ( SELECT duration FROM pitStops WHERE driverId = drivers.driverId ), 1, LENGTH( ( SELECT duration FROM pitStops WHERE driverId = drivers.driverId ) ) ) AS REAL ) LIMIT 3
SELECT T1.time FROM results AS T1 INNER JOIN races AS T2 ON T1.raceId = T2.raceId WHERE T2.name = 'Canadian Grand Prix' AND T2.year = 2008 AND T1.position = 1
SELECT T1.constructorRef, T1.url FROM constructors AS T1 INNER JOIN constructorStandings AS T2 ON T1.constructorId = T2.constructorId INNER JOIN races AS T3 ON T2.raceId = T3.raceId WHERE T3.year = 2009 AND T3.name = 'Singapore Grand Prix' AND T2.position = 1
SELECT T1.power_name FROM superpower AS T1 INNER JOIN hero_power AS T2 ON T1.id = T2.power_id INNER JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = '3-D Man'
SELECT T1.points, T2.name, T2.nationality FROM constructorResults AS T1 INNER JOIN constructors AS T2 ON T1.constructorId = T2.constructorId INNER JOIN races AS T3 ON T1.raceId = T3.raceId WHERE T3.name = 'Monaco Grand Prix' AND STRFTIME('%Y', T3.date) BETWEEN '1980' AND '2010' ORDER BY T1.points DESC LIMIT 1
SELECT T1.forename, T1.surname FROM drivers AS T1 INNER JOIN qualifying AS T2 ON T1.driverId = T2.driverId INNER JOIN races AS T3 ON T2.raceId = T3.raceId INNER JOIN circuits AS T4 ON T3.circuitId = T4.circuitId WHERE T4.name = 'Marina Bay Street Circuit' AND T3.round = 3 AND T3.year = 2008 AND T2.position = 1
SELECT T1.forename, T1.surname, T1.nationality, T2.name FROM drivers AS T1 INNER JOIN races AS T2 ON T1.driverId = T2.driverId ORDER BY T1.dob ASC LIMIT 1
SELECT COUNT(*) FROM results WHERE raceId IN (SELECT raceId FROM races WHERE name = 'Canadian Grand Prix') ORDER BY position DESC LIMIT 1
SELECT T1.forename, T1.surname FROM drivers AS T1 INNER JOIN lapTimes AS T2 ON T1.driverId = T2.driverId ORDER BY T2.milliseconds ASC LIMIT 20
SELECT T1.time FROM lapTimes AS T1 INNER JOIN races AS T2 ON T1.raceId = T2.raceId INNER JOIN circuits AS T3 ON T2.circuitId = T3.circuitId WHERE T3.country = 'Italy'
SELECT COUNT(T1.id) FROM superhero AS T1 INNER JOIN hero_power AS T2 ON T1.id = T2.hero_id INNER JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Super Strength' AND T1.height_cm > 200
SELECT COUNT(T1.id) FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id INNER JOIN hero_power AS T3 ON T1.id = T3.hero_id INNER JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T2.colour = 'Blue' AND T4.power_name = 'Agility'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id INNER JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'blue' AND T3.colour = 'blond'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' ORDER BY T1.height_cm DESC
SELECT C.colour, COUNT(S.id) AS count FROM superhero AS S JOIN colour AS C ON S.eye_colour_id = C.id JOIN publisher AS P ON S.publisher_id = P.id WHERE P.publisher_name = 'Marvel Comics' GROUP BY C.colour ORDER BY count DESC
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN publisher AS T2 ON T1.publisher_id = T2.id INNER JOIN hero_power AS T3 ON T1.id = T3.hero_id INNER JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T2.publisher_name = 'Marvel Comics' AND T4.power_name = 'Super Strength'
SELECT T1.publisher_name FROM publisher AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.weight_kg ASC LIMIT 1
SELECT COUNT(T1.id) FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id INNER JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T2.colour = 'gold' AND T3.publisher_name = 'Marvel Comics'
SELECT superhero_name FROM superhero ORDER BY weight_kg LIMIT 1
SELECT T1.race FROM race AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = 'Copycat'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_value < 50 AND T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'Durability')
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN hero_power AS T2 ON T1.id = T2.hero_id INNER JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Death Touch'
SELECT COUNT(T1.id) FROM superhero AS T1 INNER JOIN hero_attribute AS T2 ON T1.id = T2.hero_id INNER JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T3.gender = 'Female' AND T2.attribute_value = 100 AND T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'Strength')
SELECT CAST(SUM(CASE WHEN T1.alignment = 'Chaotic' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.id) AS percentage, COUNT(T2.id) AS marvel_count FROM alignment AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.alignment_id INNER JOIN publisher AS T3 ON T2.publisher_id = T3.id WHERE T3.publisher_name = 'Marvel Comics'
SELECT ABS(COUNT(CASE WHEN T1.publisher_name = 'DC Comics' THEN 1 ELSE NULL END) - COUNT(CASE WHEN T1.publisher_name = 'Marvel Comics' THEN 1 ELSE NULL END)) FROM publisher AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.publisher_id
SELECT publisher_id FROM publisher WHERE publisher_name = 'Star Trek'
SELECT COUNT(*) FROM superhero WHERE full_name IS NULL
SELECT AVG(weight_kg) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Female')
SELECT T1.power_name FROM superpower AS T1 INNER JOIN hero_power AS T2 ON T1.id = T2.power_id INNER JOIN superhero AS T3 ON T2.hero_id = T3.id INNER JOIN gender AS T4 ON T3.gender_id = T4.id WHERE T4.gender = 'Male' LIMIT 5
SELECT T1.superhero_name FROM superhero AS T1 WHERE T1.height_cm BETWEEN 170 AND 190 AND T1.eye_colour_id IS NULL
SELECT T1.colour FROM colour AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.race_id = (SELECT id FROM race WHERE race = 'Human')
SELECT CAST(SUM(CASE WHEN T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics') THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.id) FROM superhero AS T1 WHERE T1.height_cm BETWEEN 150 AND 180
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Male' AND T1.weight_kg > (SELECT AVG(weight_kg) * 0.79 FROM superhero)
SELECT T1.power_name FROM superpower AS T1 INNER JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T2.hero_id = 1
SELECT COUNT(T1.hero_id) FROM hero_power AS T1 INNER JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = 'Stealth'
SELECT T1.full_name FROM superhero AS T1 INNER JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength') ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN publisher AS T2 ON T1.publisher_id = T2.id INNER JOIN hero_attribute AS T3 ON T1.id = T3.hero_id INNER JOIN attribute AS T4 ON T3.attribute_id = T4.id WHERE T2.publisher_name = 'Dark Horse Comics' AND T4.attribute_name = 'Durability' ORDER BY T3.attribute_value DESC LIMIT 1
SELECT T1.colour, T2.colour, T3.colour FROM colour AS T1 INNER JOIN superhero AS S ON T1.id = S.eye_colour_id INNER JOIN superhero AS S2 ON T2.id = S2.hair_colour_id INNER JOIN superhero AS S3 ON T3.id = S3.skin_colour_id INNER JOIN publisher AS P ON S.publisher_id = P.id INNER JOIN gender AS G ON S.gender_id = G.id WHERE P.publisher_name = 'Dark Horse Comics' AND G.gender = 'Female'
SELECT T1.superhero_name, T3.publisher_name FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id INNER JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T1.hair_colour_id = T2.id AND T1.skin_colour_id = T2.id
SELECT CAST(SUM(CASE WHEN T1.colour = 'blue' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.id) FROM colour AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.eye_colour_id INNER JOIN gender AS T3 ON T2.gender_id = T3.id WHERE T3.gender = 'female'
SELECT COUNT(T1.power_id) FROM hero_power AS T1 INNER JOIN superhero AS T2 ON T1.hero_id = T2.id WHERE T2.superhero_name = 'Amazo'
SELECT T1.height_cm FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'amber'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id INNER JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'black' AND T3.colour = 'black'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = 'Neutral'
SELECT COUNT(DISTINCT T1.hero_id) FROM hero_attribute AS T1 INNER JOIN hero_attribute AS T2 ON T1.attribute_id = T2.attribute_id WHERE T1.attribute_value = (SELECT MAX(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength')) AND T1.attribute_name = 'strength'
SELECT CAST((SELECT COUNT(*) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Female') AND publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')) AS REAL) * 100 / (SELECT COUNT(*) FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'Female'))
SELECT T1.weight_kg - T2.weight_kg FROM superhero AS T1 INNER JOIN superhero AS T2 ON T1.superhero_name = 'Emil Blonsky' AND T2.superhero_name = 'Charles Chandler'
SELECT avg(height_cm) FROM superhero
SELECT T1.power_name FROM superpower AS T1 INNER JOIN hero_power AS T2 ON T1.id = T2.power_id INNER JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = 'Abomination'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN hero_attribute AS T2 ON T1.id = T2.hero_id INNER JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'speed' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.attribute_name, T2.attribute_value FROM attribute AS T1 INNER JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id INNER JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = '3-D Man'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.eye_colour_id = T2.id INNER JOIN colour AS T3 ON T1.hair_colour_id = T3.id WHERE T2.colour = 'Blue' AND T3.colour = 'Brown'
SELECT T1.publisher_name FROM publisher AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name IN ('Hawkman', 'Karate Kid', 'Speedy')
SELECT CAST(COUNT(T1.id) AS REAL) * 100 / (SELECT COUNT(id) FROM superhero AS T2) FROM superhero AS T1 INNER JOIN colour AS T3 ON T1.eye_colour_id = T3.id WHERE T3.colour = 'blue'
SELECT CAST(SUM(CASE WHEN T1.gender = 'Male' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN T1.gender = 'Female' THEN 1 ELSE 0 END) FROM gender AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.gender_id
SELECT T1.colour FROM colour AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = 'Karen Beecher-Duncan'
SELECT SUM(CASE WHEN T1.eye_colour_id IS NULL THEN 1 ELSE 0 END) - SUM(CASE WHEN T1.eye_colour_id = (SELECT id FROM colour WHERE colour = 'blue') THEN 1 ELSE 0 END) FROM superhero AS T1 WHERE T1.weight_kg IS NULL
SELECT COUNT(T1.id) FROM superhero AS T1 INNER JOIN colour AS T2 ON T1.skin_colour_id = T2.id INNER JOIN alignment AS T3 ON T1.alignment_id = T3.id WHERE T2.colour = 'green' AND T3.alignment = 'villain'
SELECT T1.superhero_name FROM superhero AS T1 INNER JOIN hero_power AS T2 ON T1.id = T2.hero_id INNER JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Wind' ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.gender_id INNER JOIN hero_power AS T3 ON T2.id = T3.hero_id INNER JOIN superpower AS T4 ON T3.power_id = T4.id WHERE T4.power_name = 'Phoenix Force'
SELECT ABS(COUNT(CASE WHEN T1.publisher_name = 'DC Comics' THEN 1 ELSE NULL END) - COUNT(CASE WHEN T1.publisher_name = 'Marvel Comics' THEN 1 ELSE NULL END)) FROM publisher AS T1 INNER JOIN superhero AS T2 ON T1.id = T2.publisher_id
SELECT MAX(Reputation) FROM users WHERE DisplayName = 'Harlan' UNION SELECT MAX(Reputation) FROM users WHERE DisplayName = 'Jarrod Dixon'
SELECT DisplayName FROM users WHERE STRFTIME('%Y', CreationDate) = '2011'
SELECT COUNT(Id) FROM users WHERE LastAccessDate > '2014-09-01'
SELECT T1.OwnerUserId FROM posts AS T1 WHERE T1.Title = "Eliciting priors from experts"
SELECT COUNT(*) FROM posts WHERE OwnerUserId = (SELECT Id FROM users WHERE DisplayName = 'csgillespie')
SELECT T1.LastEditorDisplayName FROM posts AS T1 WHERE T1.Title = "Examples for teaching: Correlation does not mean causation"
SELECT COUNT(*) FROM posts WHERE OwnerUserId IN (SELECT Id FROM users WHERE Age > 40) AND Score > 19
SELECT T1.Body FROM posts AS T1 INNER JOIN tags AS T2 ON T1.Id = T2.ExcerptPostId WHERE T2.TagName = 'bayesian'
SELECT AVG(Score) FROM posts WHERE OwnerDisplayName = 'csgillespie'
SELECT CAST(SUM(CASE WHEN T1.OwnerUserId > (SELECT AVG(Age) FROM users) THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.Id) FROM posts AS T1 WHERE T1.Score > 5
SELECT T1.FavoriteCount FROM posts AS T1 INNER JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserId = 3025 AND T2.CreationDate = '2014-04-23 20:29:39'
SELECT T1.Body FROM posts AS T1 INNER JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserId = 23853 AND STRFTIME('%Y/%m/%d', T2.CreationDate) = '2013/07/12' AND STRFTIME('%H:%M:%S', T2.CreationDate) = '09:08:18'
SELECT COUNT(p.Id) FROM posts AS p JOIN users AS u ON p.OwnerUserId = u.Id WHERE u.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 INNER JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT SUM(T1.AnswerCount) / SUM(T2.VoteTypeId) FROM posts AS T1 INNER JOIN votes AS T2 ON T1.OwnerUserId = 24 AND T2.UserId = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT T1.DisplayName FROM users AS T1 INNER JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = 'thank you user93!'
SELECT T1.OwnerDisplayName, T1.OwnerUserId FROM posts AS T1 WHERE T1.Title = 'Understanding what Dassault iSight is doing?'
SELECT T1.OwnerUserId FROM posts AS T1 WHERE T1.Title = 'Open source tools for visualizing multi-dimensional data?'
SELECT T1.Text FROM comments AS T1 INNER JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?' AND T1.UserId IN ( SELECT UserId FROM postHistory WHERE PostId = T2.Id AND PostHistoryTypeId = 2 )
SELECT T1.UserId FROM votes AS T1 INNER JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T1.BountyAmount = 50 AND T2.Title LIKE '%variance%'
SELECT T1.Title, T1.CommentCount FROM posts AS T1 INNER JOIN tags AS T2 ON T1.Id = T2.ExcerptPostId WHERE T2.TagName = 'humor'
SELECT COUNT(DISTINCT UserId) FROM badges WHERE Id IN (SELECT Id FROM badges GROUP BY UserId HAVING COUNT(*) > 5)
SELECT T1.UserId FROM postHistory AS T1 INNER JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount >= 1000 GROUP BY T1.UserId HAVING COUNT(T1.PostId) = 1
SELECT CAST(SUM(CASE WHEN strftime('%Y', Date) = '2010' THEN 1 ELSE 0 END) AS REAL) * 100 / SUM(CASE WHEN strftime('%Y', Date) = '2011' THEN 1 ELSE 0 END) FROM badges WHERE Name = 'Student'
SELECT AVG(T1.UpVotes) FROM users AS T1 INNER JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.OwnerUserId IN (SELECT OwnerUserId FROM posts GROUP BY OwnerUserId HAVING COUNT(*) > 10)
SELECT CAST(SUM(CASE WHEN STRFTIME('%Y', CreationDate) = '2010' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN STRFTIME('%Y', CreationDate) = '2011' THEN 1 ELSE 0 END) FROM votes
SELECT PostId FROM posts WHERE OwnerDisplayName = 'slashnick' ORDER BY AnswerCount DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 INNER JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName IN ('Harvey Motulsky', 'Noah Snyder') ORDER BY T1.Score DESC LIMIT 1
SELECT T1.TagName FROM tags AS T1 INNER JOIN posts AS T2 ON T1.ExcerptPostId = T2.Id WHERE T2.OwnerDisplayName = 'Mark Meckes' AND T2.CommentCount = 0
SELECT CAST(SUM(CASE WHEN T2.TagName = 'R' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.Id) FROM posts AS T1 INNER JOIN tags AS T2 ON T1.Tags LIKE '%' || T2.TagName || '%' WHERE T1.OwnerDisplayName = 'Community'
SELECT SUM(T1.ViewCount) FROM posts AS T1 INNER JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Mornington' UNION ALL SELECT SUM(T1.ViewCount) FROM posts AS T1 INNER JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = 'Amos'
SELECT AVG(COUNT(T1.Id)) FROM (SELECT strftime('%Y-%m', T1.CreationDate) AS CreationMonth, T1.PostId FROM postLinks AS T1 INNER JOIN posts AS T2 ON T1.PostId = T2.Id WHERE strftime('%Y', T1.CreationDate) = '2010' AND T2.AnswerCount <= 2 GROUP BY CreationMonth) AS T1
SELECT T1.CreationDate FROM votes AS T1 INNER JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = 'chl' LIMIT 1
SELECT T1.DisplayName FROM users AS T1 INNER JOIN badges AS T2 ON T1.Id = T2.UserId ORDER BY T2.Date ASC LIMIT 1
SELECT COUNT(T1.Id) FROM users AS T1 INNER JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T1.Location = 'United Kingdom' AND T2.FavoriteCount >= 4
SELECT P.Id, P.Title FROM posts AS P JOIN users AS U ON P.OwnerUserId = U.Id WHERE U.DisplayName = 'Harvey Motulsky' ORDER BY P.ViewCount DESC LIMIT 1
SELECT P.Id, P.OwnerDisplayName FROM posts AS P WHERE STRFTIME('%Y', P.CreaionDate) = '2010' ORDER BY P.Score DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN T1.Reputation > 1000 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.Id) FROM users AS T1 INNER JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE STRFTIME('%Y', T1.CreationDate) = '2011'
SELECT T1.ViewCount, T2.OwnerDisplayName FROM posts AS T1 INNER JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = 'Computer Game Datasets'
SELECT COUNT(*) FROM comments WHERE PostId = (SELECT Id FROM posts ORDER BY Score DESC LIMIT 1)
SELECT T1.Text, T1.UserDisplayName FROM Comments AS T1 INNER JOIN Posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT CAST(SUM(CASE WHEN Score > 50 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM posts WHERE OwnerUserId = (SELECT Id FROM users ORDER BY Reputation DESC LIMIT 1)
SELECT "ExcerptPostId", "WikiPostId" FROM tags WHERE "TagName" = 'sample'
SELECT T1.Reputation, T1.UpVotes FROM Users AS T1 INNER JOIN Comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine, you win :)"
SELECT T1.Text FROM comments AS T1 INNER JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT COUNT(T1.Id) FROM comments AS T1 INNER JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.CommentCount = 1 AND T1.Score = 0
SELECT CAST(SUM(CASE WHEN T1.UpVotes = 0 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.Id) FROM users AS T1 INNER JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Score BETWEEN 5 AND 10
SELECT name FROM cards WHERE hasFoil = 1
SELECT name FROM cards WHERE frameEffects = 'borderless' AND hasFoil = 0
SELECT T1.name FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = 'Gladiator' AND T2.status = 'Banned' AND T1.rarity = 'Mythic'
SELECT T1.status FROM legalities AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = 'Artifact' AND T2.isAlternative = 0 AND T1.format = 'Vintage'
SELECT T1.id, T1.artist FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.power IS NULL AND T2.format = 'Commander'
SELECT T1.text FROM rulings AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.scryfallIllustrationId = 'https://scryfall.com/file/110060/stephen-daniel.jpg'
SELECT T1.name, T1.artist FROM cards AS T1 INNER JOIN rulings AS T2 ON T1.uuid = T2.uuid ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN T1.language = 'Chinese Simplified' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.uuid) FROM foreign_data AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid
SELECT COUNT(id) FROM cards WHERE power = '∞'
SELECT borderColor FROM cards WHERE asciiName = "Ancestor''s Chosen"
SELECT T1.text FROM rulings AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT CAST(SUM(CASE WHEN frameVersion = 'borderless' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM cards
SELECT CAST(SUM(CASE WHEN T2.language = 'fr' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.id) FROM cards AS T1 INNER JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.isStorySpotlight = 1
SELECT COUNT(DISTINCT T1.id) FROM cards AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.originalType = 'Summon - Angel' AND T2.subtypes NOT LIKE '%Angel%'
SELECT id FROM cards WHERE duelDeck = 'Duel Deck: Anthology'
SELECT COUNT(T1.id) FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.status = 'Banned' AND T1.borderColor = 'white'
SELECT T1.name FROM cards AS T1 INNER JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = 'Artifact' AND T1.colors = 'B' AND T2.language IS NOT NULL
SELECT manaCost FROM cards WHERE layout = 'normal' AND frameVersion = '2003' AND borderColor = 'black' AND availability = 'paper' AND availability = 'mtgo'
SELECT id FROM cards WHERE isStorySpotlight = 1 AND text = '""'
SELECT COUNT(T1.translation) FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = 'Portuguese (Brazil)' AND T2.block = 'Commander'
SELECT DISTINCT T1.type FROM cards AS T1 INNER JOIN set_translations AS T2 ON T1.uuid = T2.uuid AND T2.language = 'German'
SELECT COUNT(T1.id) FROM cards AS T1 INNER JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T1.power = 'Unknown' AND T1.text LIKE '%triggered ability%'
SELECT COUNT(T1.id) FROM cards AS T1 INNER JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = 'This is a triggered mana ability.' AND T1.isAlternative = 0
SELECT T1.name FROM foreign_data AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.artist = 'Matthew D. Wilson' AND T2.type = 'Creature' AND T2.layout = 'normal' AND T2.borderColor = 'black' AND T1.language = 'French'
SELECT T1.translation FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Ravnica' AND T2.totalSetSize = 180
SELECT CAST(SUM(CASE WHEN hasContentWarning = 0 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM cards WHERE uuid IN (SELECT uuid FROM legalities WHERE format = 'Commander' AND status = 'Legal')
SELECT CAST(SUM(CASE WHEN T2.language = 'fr' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.id) FROM cards AS T1 INNER JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.power IS NULL
SELECT T1.language FROM foreign_data AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.multiverseId = '149934'
SELECT CAST( SUM(CASE WHEN layout <> 'normal' THEN 1 ELSE 0 END) AS REAL ) / COUNT(*) FROM cards
SELECT T1.language FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Archenemy' AND T2.code = 'ARC'
SELECT DISTINCT language FROM foreign_data WHERE name = 'A Pedra Fellwar'
SELECT convertedManaCost FROM cards WHERE asciiName = 'Serra Angel' UNION SELECT convertedManaCost FROM cards WHERE asciiName = 'Shrine Keeper'
SELECT T1.translation FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code INNER JOIN cards AS T3 ON T2.code = T3.setCode WHERE T3.name = 'Ancestor\'s Chosen' AND T1.language = 'it'
SELECT T1.name FROM foreign_data AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = 'Ancestor\'s Chosen' AND T1.language = 'ko'
SELECT COUNT(T1.id) FROM cards AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Hauptset Zehnte Edition' AND T1.artist = 'Adam Rex'
SELECT T1.translation FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Eighth Edition' AND T1.language = 'Chinese Simplified'
SELECT T1.isOnlineOnly FROM sets AS T1 INNER JOIN cards AS T2 ON T1.code = T2.setCode WHERE T2.name = "Angel of Mercy"
SELECT COUNT(DISTINCT T1.setCode) FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = 'Ice Age' AND T1.language = 'it'
SELECT COUNT(T1.id) FROM cards AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.name = 'Adarkar Valkyrie' AND T2.isForeignOnly = 1
SELECT COUNT(DISTINCT T1.code) FROM sets AS T1 INNER JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'it' AND T1.baseSetSize < 100
SELECT DISTINCT artist FROM cards WHERE artist IN ('Jeremy Jarvis', 'Aaron Miller', 'Chippy') AND setCode = 'C13'
SELECT COUNT(T1.id) FROM cards AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.convertedManaCost > 5 AND T2.name = 'Coldsnap' AND T1.power IS NULL
SELECT T1.flavorText FROM foreign_data AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = 'Ancestor\'s Chosen' AND T1.language = 'it'
SELECT T1.text FROM rulings AS T1 INNER JOIN sets AS T2 ON T1.uuid IN (SELECT uuid FROM cards WHERE setCode = T2.code) INNER JOIN set_translations AS T3 ON T2.code = T3.setCode WHERE T3.language = 'Italian' AND T2.code = 'CULD'
SELECT T1.translation FROM set_translations AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code INNER JOIN cards AS T3 ON T2.code = T3.setCode WHERE T2.name = 'Coldsnap' ORDER BY T3.convertedManaCost DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN T1.convertedManaCost = 7 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.id) FROM cards AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Coldsnap'
SELECT CAST(SUM(CASE WHEN T1.edhrecRank > 1000 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.id) FROM cards AS T1 INNER JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Coldsnap'
SELECT T1.format, T1.name FROM legalities AS T1 INNER JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = 'Banned' GROUP BY T1.format ORDER BY COUNT(T1.uuid) DESC LIMIT 1
SELECT T1.name, T2.status FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name, T2.format FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.setCode = 'HOU'
SELECT T1.name FROM sets AS T1 INNER JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'ko' AND NOT EXISTS (SELECT 1 FROM set_translations AS T3 WHERE T3.setCode = T1.code AND T3.language = 'ja')
SELECT T1.frameVersion, T1.name FROM cards AS T1 INNER JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.artist = 'Allen Williams' AND T2.status = 'Banned'
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(COUNT(T1.atom_id)) FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.bond_type = 'single' AND T1.element = 'O'
SELECT AVG(T1.count) FROM (SELECT T2.molecule_id, COUNT(T1.bond_id) AS count FROM connected AS T1 INNER JOIN bond AS T2 ON T1.bond_id = T2.bond_id INNER JOIN molecule AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.label = 'carcinogenic' AND T2.bond_type = 'single' GROUP BY T2.molecule_id) AS T1
SELECT T1.label FROM molecule AS T1 INNER JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' AND T1.label = 'carcinogenic'
SELECT CAST(SUM(CASE WHEN T1.element = 'C' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.atom_id) FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.bond_type = 'double'
SELECT T1.element FROM atom AS T1 INNER JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR004_8_9'
SELECT T1.element FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id INNER JOIN connected AS T4 ON T1.atom_id = T4.atom_id WHERE T3.bond_type = 'double'
SELECT T1.label FROM molecule AS T1 INNER JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' GROUP BY T1.label ORDER BY COUNT(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'non-carcinogenic') GROUP BY element ORDER BY COUNT(element) ASC LIMIT 1
SELECT T1.bond_type FROM bond AS T1 INNER JOIN connected AS T2 ON T1.bond_id = T2.bond_id WHERE T2.atom_id = 'TR004_8' AND T2.atom_id2 = 'TR004_20'
SELECT COUNT(T1.atom_id) FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id WHERE T1.element = 'I' AND T1.element = 'S' AND T3.bond_type = 'single'
SELECT CAST(COUNT(DISTINCT T1.molecule_id) AS REAL) * 100 / (SELECT COUNT(DISTINCT molecule_id) FROM molecule) FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' AND T1.element != 'F'
SELECT CAST(COUNT(T1.molecule_id) AS REAL) * 100 / (SELECT COUNT(DISTINCT molecule_id) FROM bond WHERE bond_type = 'triple') FROM molecule AS T1 INNER JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogenic' AND T2.bond_type = 'triple'
SELECT DISTINCT element FROM atom WHERE molecule_id = 'TR000' LIMIT 3 ORDER BY element
SELECT CAST((SELECT COUNT(*) FROM bond WHERE molecule_id = 'TR008' AND bond_type = 'double') AS REAL) * 100 / (SELECT COUNT(*) FROM bond WHERE molecule_id = 'TR008')
SELECT CAST((SELECT COUNT(*) FROM molecule WHERE label = 'carcinogenic') AS REAL) * 100 / (SELECT COUNT(*) FROM molecule)
SELECT CAST((SUM(CASE WHEN T1.element = 'H' THEN 1 ELSE 0 END) * 100.0 / (SELECT COUNT(*) FROM atom WHERE molecule_id = 'TR206')) AS REAL) FROM atom AS T1 WHERE T1.molecule_id = 'TR206'
SELECT T1.element FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR060'
SELECT T1.bond_type, T2.label FROM bond AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.molecule_id = 'TR010' GROUP BY T1.bond_type ORDER BY COUNT(T1.bond_type) DESC LIMIT 1,1
SELECT T1.label FROM molecule AS T1 INNER JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' LIMIT 3 ORDER BY T1.label
SELECT COUNT(T1.bond_id) FROM connected AS T1 INNER JOIN bond AS T2 ON T1.bond_id = T2.bond_id INNER JOIN molecule AS T3 ON T2.molecule_id = T3.molecule_id WHERE T1.atom_id = '12' AND T3.molecule_id = 'TR009'
SELECT T1.bond_type, T2.atom_id, T2.atom_id2 FROM bond AS T1 INNER JOIN connected AS T2 ON T1.bond_id = T2.bond_id WHERE T1.bond_id = 'TR001_6_9'
SELECT COUNT(T1.atom_id2) FROM connected AS T1 WHERE T1.atom_id = '19'
SELECT T1.element FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT DISTINCT T1.label FROM molecule AS T1 INNER JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.atom_id BETWEEN '21' AND '25'
SELECT T1.bond_id FROM bond AS T1 INNER JOIN connected AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN atom AS T3 ON T2.atom_id = T3.atom_id INNER JOIN atom AS T4 ON T2.atom_id2 = T4.atom_id WHERE T3.element = 'P' AND T4.element = 'N'
SELECT T1.label FROM molecule AS T1 INNER JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' LIMIT 1
SELECT AVG(bond_count) FROM (SELECT COUNT(T1.bond_id) AS bond_count FROM atom AS T1 INNER JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T1.element = 'I' GROUP BY T1.atom_id)
SELECT DISTINCT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.atom_id FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id INNER JOIN connected AS T4 ON T1.atom_id = T4.atom_id WHERE T2.molecule_id = 'TR041' AND T3.bond_type = 'triple'
SELECT T1.element FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR144_8_19'
SELECT T1.element FROM atom AS T1 INNER JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple'
SELECT CAST((SELECT COUNT(T1.bond_id) FROM bond AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.bond_type = 'single' AND T2.label = 'carcinogenic') AS REAL) * 100.0 / (SELECT COUNT(T1.bond_id) FROM bond AS T1 WHERE T1.bond_type = 'single')
SELECT COUNT(T1.atom_id) FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN bond AS T3 ON T1.molecule_id = T3.molecule_id WHERE T3.bond_type = 'triple' AND T1.element IN ('phosphorus', 'bromine')
SELECT CAST(SUM(CASE WHEN T1.element = 'Cl' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.atom_id) FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.bond_type = 'single'
SELECT T1.element FROM atom AS T1 INNER JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR001_10_11'
SELECT CAST(SUM(CASE WHEN T1.element = 'Cl' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.atom_id) FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic'
SELECT T1.element FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' LIMIT 4
SELECT CAST((SELECT COUNT(*) FROM atom WHERE element = 'H' AND molecule_id = 'TR006') AS REAL) / (SELECT COUNT(*) FROM atom WHERE molecule_id = 'TR006') FROM molecule WHERE molecule_id = 'TR006'
SELECT T1.label FROM molecule AS T1 INNER JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label != 'carcinogenic' GROUP BY T1.molecule_id HAVING COUNT(T2.atom_id) > 5
SELECT COUNT(T1.cds) FROM satscores AS T1 INNER JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.Virtual = 'Virtual' AND T1.AvgScrMath > 400
SELECT CDSCode FROM schools WHERE Enrollment (K-12) > 500
SELECT MAX("Percent (%) Eligible Free (Ages 5-17)") FROM frpm WHERE "CDSCode" IN (SELECT "CDSCode" FROM satscores WHERE "NumGE1500" > (SELECT COUNT(*) FROM satscores))
SELECT T1.CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrWrite > 499 ORDER BY T2.AvgScrWrite DESC
SELECT T1.SchoolName, T1.Street || ', ' || T1.City || ', ' || T1.Zip FROM frpm AS T1 INNER JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1."Enrollment (K-12)" - T1."Enrollment (Ages 5-17)" > 30
SELECT DISTINCT T1.SchoolName FROM frpm INNER JOIN satscores ON frpm.CDSCode = satscores.cds WHERE frpm."Percent (%) Eligible Free (K-12)" > 0.1 AND satscores.NumGE1500 > 0
SELECT DISTINCT T1.FundingType FROM satscores AS T1 INNER JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.County = 'Riverside' AND T1.AvgScrMath > 400
SELECT T1.School, T1.Street, T1.StreetAbr, T1.City, T1.Zip, T1.MailStreet, T1.MailStrAbr, T1.MailCity, T1.MailZip FROM schools AS T1 INNER JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.County = 'Monterey' AND T2.FRPM Count (Ages 5-17) > 800 AND T1.School LIKE '%High School%'
SELECT T1.School, T1.AvgScrWrite, T1.cname FROM satscores AS T1 INNER JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.OpenDate > '1991-12-31' OR T2.ClosedDate < '2000-01-01'
SELECT T1.School, T1.DOCType FROM schools AS T1 INNER JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE (T2."Enrollment (K-12)" - T2."Enrollment (Ages 5-17)") > (SELECT AVG(Enrollment_Diff) FROM (SELECT T1.CDSCode, (T2."Enrollment (K-12)" - T2."Enrollment (Ages 5-17)") AS Enrollment_Diff FROM schools AS T1 INNER JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Local') AS T3)
SELECT "Percent (%) Eligible Free (K-12)" FROM frpm ORDER BY "Enrollment (K-12)" DESC LIMIT 10
SELECT "Percent (%) Eligible FRPM (K-12)" FROM frpm WHERE "Low Grade" = '1' AND "High Grade" = '12' AND "IRC" = 66 ORDER BY "FRPM Count (K-12)" DESC LIMIT 5
SELECT Street, City, Zip, State FROM schools ORDER BY Latitude LIMIT 1
SELECT AdmFName1, AdmLName1 FROM schools WHERE CDSCode IN (SELECT cds FROM satscores ORDER BY NumGE1500 DESC LIMIT 1)
SELECT AVG(NumTstTakr) FROM satscores WHERE cds IN (SELECT CDSCode FROM schools WHERE strftime('%Y', OpenDate) = '1980' AND District = 'Fresno')
SELECT Phone FROM schools ORDER BY AvgScrRead ASC LIMIT 1
SELECT T1.School FROM satscores AS T1 INNER JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.Virtual = 'Y' ORDER BY T2.County ASC, T1.AvgScrRead DESC LIMIT 5
SELECT T1.School, AVG(T1.AvgScrWrite) FROM satscores AS T1 INNER JOIN schools AS T2 ON T1.cds = T2.CDSCode WHERE T2.AdmFName1 = 'Ricci' AND T2.AdmLastName1 = 'Ulrich' GROUP BY T1.School
SELECT T1.State FROM schools AS T1 INNER JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T1.StatusType = 'Special School' ORDER BY T2.enroll12 DESC LIMIT 1
SELECT AVG(T1.Enrollment (K-12)) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.County = 'Alameda' AND T2.District = 'Elementary School District' AND strftime('%Y', T2.OpenDate) = '1980'
SELECT CAST(SUM(CASE WHEN T1.District = 'Orange Unified School District' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN T1.School = 'Orange Elementary School District' THEN 1 ELSE 0 END) FROM schools AS T1
SELECT T1.MailStreet FROM satscores AS T1 INNER JOIN schools AS T2 ON T1.cds = T2.CDSCode ORDER BY T1.AvgScrMath DESC LIMIT 1 OFFSET 6
SELECT COUNT(T1.CDSCode) FROM frpm AS T1 INNER JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.County = 'Los Angeles' AND T2.Charter = 0 AND T1."Percent (%) Eligible Free (K-12)" < 0.18
SELECT SUM("Enrollment (Ages 5-17)") FROM frpm WHERE "School Name" = 'State Special School' AND "District Name" = 'Fremont' AND "Academic Year" = '2014-2015'
SELECT T1.School, T1."Percent (%) Eligible FRPM (Ages 5-17)" FROM frpm AS T1 INNER JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.County = 'Los Angeles' AND T1.Low Grade = 'K' AND T1.High Grade = '9'
SELECT County, COUNT(CDSCode) FROM schools WHERE County IN ('San Diego', 'Santa Barbara') AND Virtual = 'N' GROUP BY County ORDER BY COUNT(CDSCode) DESC LIMIT 1
SELECT Low Grade || " - " || High Grade FROM frpm ORDER BY Longitude DESC LIMIT 1
SELECT T1.City, COUNT(T1.City), COUNT(T2.CDSCode) FROM schools AS T1 INNER JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.GSserved = 'K-8' AND T1.Magnet = 1 AND T2.Educational Option Type = 'Multiple Provision Types' GROUP BY T1.City
SELECT DISTINCT T1.District_Code FROM frpm AS T1 INNER JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = 'Alusine'
SELECT AdmEmail1, AdmEmail2, AdmEmail3 FROM schools WHERE County = 'San Bernardino' AND District = 'San Bernardino City Unified' AND strftime('%Y', OpenDate) BETWEEN '2009' AND '2010' AND School Type IN ('Public Intermediate/Middle School', 'Unified School')
SELECT COUNT(T1.account_id) FROM account AS T1 INNER JOIN trans AS T2 ON T1.account_id = T2.account_id INNER JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T3.A2 = 'East Bohemia' AND T2.type = 'issuance'
SELECT COUNT(DISTINCT T1.district_id) FROM client AS T1 INNER JOIN (SELECT district_id, AVG(amount) AS avg_salary FROM loan GROUP BY district_id) AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'Female' AND T2.avg_salary > 6000 AND T2.avg_salary < 10000
SELECT COUNT(T1.client_id) FROM client AS T1 INNER JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'Male' AND T2.A2 = 'North Bohemia'
SELECT T1.account_id FROM client AS T1 INNER JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'F' ORDER BY T1.birth_date LIMIT 1
SELECT T1.account_id FROM client AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id ORDER BY T1.birth_date DESC LIMIT 1
SELECT T1.account_id FROM loan AS T1 INNER JOIN account AS T2 ON T1.account_id = T2.account_id WHERE STRFTIME('%Y', T1.date) = '1997' ORDER BY T1.amount ASC LIMIT 1
SELECT T1.account_id FROM loan AS T1 INNER JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.duration > 12 AND STRFTIME('%Y', T2.date) = '1993' ORDER BY T1.amount DESC LIMIT 1
SELECT COUNT(T1.client_id) FROM client AS T1 INNER JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'F' AND T1.birth_date < '1950-01-01' AND T2.A2 = 'Sokolov'
SELECT T1.district_id FROM client AS T1 INNER JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'F' AND T1.birth_date = '1976-01-29'
SELECT CAST((SELECT COUNT(*) FROM client WHERE client.district_id = (SELECT district_id FROM district WHERE district.A3 = 'South Bohemia' ORDER BY district.A15 DESC LIMIT 1) AND client.gender = 'Male') AS REAL) * 100 / (SELECT COUNT(*) FROM client WHERE client.district_id = (SELECT district_id FROM district WHERE district.A3 = 'South Bohemia' ORDER BY district.A15 DESC LIMIT 1))
SELECT (SUM(T2.balance) - SUM(T1.balance)) / SUM(T1.balance) FROM trans AS T1 INNER JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.date = '1993-03-22' AND T2.date = '1998-12-27' AND T1.account_id IN (SELECT T3.account_id FROM loan AS T3 WHERE T3.date = '1993-07-05' AND T3.status = 'approved')
SELECT CAST((SUM(loan.amount) WHERE loan.status = 'paid') AS REAL) * 100 / (SELECT SUM(amount) FROM loan)
SELECT CAST(SUM(CASE WHEN T1.status = 'running' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.account_id) FROM loan AS T1
SELECT T1.A2 FROM district AS T1 INNER JOIN loan AS T2 ON T1.district_id = T2.account_id WHERE T2.status = 'running'
SELECT T1.A2 FROM district AS T1 INNER JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F' GROUP BY T1.district_id ORDER BY COUNT(T2.client_id) DESC LIMIT 9
SELECT COUNT(T1.loan_id) FROM loan AS T1 INNER JOIN account AS T2 ON T1.account_id = T2.account_id WHERE STRFTIME('%Y-%m-%d', T1.date) BETWEEN '1995-01-01' AND '1997-12-31' AND T1.amount >= 250000 AND T2.frequency = 'M'
SELECT T1.A2 FROM district AS T1 INNER JOIN trans AS T2 ON T1.district_id = T2.account_id WHERE T2.type = 'W' AND STRFTIME('%Y-%m', T2.date) = '1996-01' LIMIT 10
SELECT COUNT(T1.account_id) FROM account AS T1 INNER JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A8 = 1
SELECT COUNT(*) FROM client WHERE district_id IN (SELECT district_id FROM trans WHERE STRFTIME('%Y', date) = '1995' GROUP BY district_id ORDER BY COUNT(*) DESC LIMIT 1 OFFSET 1)
SELECT DISTINCT T1.account_id FROM trans AS T1 INNER JOIN card AS T2 ON T1.account_id = T2.disp_id WHERE T1.type = 'credit' AND T1.amount < (SELECT AVG(amount) FROM trans WHERE type = 'credit' AND STRFTIME('%Y', date) = '1998')
SELECT DISTINCT T1.frequency FROM account AS T1 INNER JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A10 > 8000 AND T2.A10 < 9000 AND T1.account_id NOT IN (SELECT account_id FROM loan)
SELECT AVG(T1.amount) FROM trans AS T1 INNER JOIN account AS T2 ON T1.account_id = T2.account_id WHERE STRFTIME('%Y', T1.date) = '1995' AND T2.district_id IN (SELECT district_id FROM district WHERE A11 > 4000) AND T2.date >= '1997-01-01'
SELECT T1.amount FROM trans AS T1 INNER JOIN disp AS T2 ON T1.account_id = T2.account_id WHERE T2.client_id = 3356 AND T1.type = 'W' AND T1.operation = 'C'
SELECT CAST(SUM(CASE WHEN T1.gender = 'Female' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.client_id) FROM client AS T1 INNER JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A10 > 10000
SELECT (SUM(T1.amount) - (SELECT SUM(amount) FROM loan AS T2 WHERE T2.date BETWEEN '1996-01-01' AND '1996-12-31' AND T2.account_id IN (SELECT account_id FROM account WHERE district_id IN (SELECT district_id FROM client WHERE gender = 'Male'))) / SUM(T1.amount) * 100 FROM loan AS T1 WHERE T1.date BETWEEN '1997-01-01' AND '1997-12-31' AND T1.account_id IN (SELECT account_id FROM account WHERE district_id IN (SELECT district_id FROM client WHERE gender = 'Male'))
SELECT T1.frequency, SUM(T2.amount) FROM account AS T1 INNER JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.account_id = 3 AND T2.k_symbol = '3539' GROUP BY T1.frequency
SELECT CAST((SELECT COUNT(T1.client_id) FROM client AS T1 INNER JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'Male' AND T2.frequency = 'Weekly' AS Percentage) * 100.0 / (SELECT COUNT(T1.client_id) FROM client AS T1 WHERE T1.gender = 'Male')) AS REAL
SELECT T1.account_id FROM client AS T1 INNER JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T1.gender = 'F' ORDER BY T1.birth_date ASC, T2.account_id ASC LIMIT 1
SELECT AVG(T1.amount) FROM loan AS T1 INNER JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T1.status = 'running'
SELECT T1.client_id, T1.birth_date FROM client AS T1 INNER JOIN disp AS T2 ON T1.client_id = T2.client_id INNER JOIN card AS T3 ON T2.disp_id = T3.disp_id WHERE T3.type = 'high level' AND T1.district_id IN (SELECT district_id FROM account)
SELECT T1.account_id, T3.A2, T3.A3 FROM trans AS T1 INNER JOIN account AS T2 ON T1.account_id = T2.account_id INNER JOIN district AS T3 ON T2.district_id = T3.district_id WHERE STRFTIME('%Y', T1.date) = '1993' AND T1.date > (SELECT date FROM trans WHERE account_id = T1.account_id ORDER BY date DESC LIMIT 1)
SELECT T1.account_id, T1.frequency FROM account AS T1 INNER JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'east Bohemia' AND STRFTIME('%Y', T1.date) BETWEEN '1995' AND '2000'
