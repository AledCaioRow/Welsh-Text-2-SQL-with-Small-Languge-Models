SELECT CAST(SUM(CASE WHEN Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN Currency = 'CZK' THEN 1 ELSE 0 END) AS ratio FROM customers WHERE Currency IN ('EUR', 'CZK')
SELECT c.Name FROM customers c JOIN yearmonth y ON c.CustomerID = y.CustomerID WHERE y.Date LIKE '2012-%' AND c.Segment = 'LAM' ORDER BY y.Consumption ASC LIMIT 1
SELECT AVG(y.Consumption) FROM yearmonth y JOIN customers c ON y.CustomerID = c.CustomerID WHERE c.Segment = 'SME' AND substr(y.Date, 1, 4) = '2013'
SELECT (SELECT SUM(CASE WHEN c.Currency = 'CZK' THEN ym.Consumption ELSE 0 END) FROM "yearmonth" ym JOIN "customers" c ON ym.CustomerID = c.CustomerID WHERE strftime('%Y', ym.Date) = '2012') - (SELECT SUM(CASE WHEN c.Currency = 'EUR' THEN ym.Consumption ELSE 0 END) FROM "yearmonth" ym JOIN "customers" c ON ym.CustomerID = c.CustomerID WHERE strftime('%Y', ym.Date) = '2012') AS difference
SELECT strftime('%Y', t.Date) AS Year FROM transactions_1k t JOIN customers c ON t.CustomerID = c.CustomerID WHERE c.Currency = 'CZK' GROUP BY Year ORDER BY SUM(t.Amount) DESC LIMIT 1
SELECT DATE FROM yearmonth WHERE CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = 'SME') AND strftime('%Y', Date) = '2013' ORDER BY Consumption DESC LIMIT 1
SELECT (SELECT AVG(y1.Consumption) FROM yearmonth y1 JOIN customers c1 ON y1.CustomerID = c1.CustomerID WHERE c1.Currency = 'CZK' AND c1.Segment = 'SME' AND strftime('%Y', y1.Date) = '2013') - (SELECT AVG(y2.Consumption) FROM yearmonth y2 JOIN customers c2 ON y2.CustomerID = c2.CustomerID WHERE c2.Currency = 'CZK' AND c2.Segment = 'LAM' AND strftime('%Y', y2.Date) = '2013') AS SME_LAM, (SELECT AVG(y3.Consumption) FROM yearmonth y3 JOIN customers c3 ON y3.CustomerID = c3.CustomerID WHERE c3.Currency = 'CZK' AND c3.Segment = 'LAM' AND strftime('%Y', y3.Date) = '2013') - (SELECT AVG(y4.Consumption) FROM yearmonth y4 JOIN customers c4 ON y4.CustomerID = c4.CustomerID WHERE c4.Currency = 'CZK' AND c4.Segment = 'KAM' AND strftime
SELECT Segment, MAX(Consumption_2013 / Consumption_2012 - 1.0) AS Max_Percent_Increase, MIN(Consumption_2013 / Consumption_2012 - 1.0) AS Min_Percent_Increase FROM ( SELECT c.Segment, SUM(CASE WHEN ym.Date LIKE '2012%' THEN ym.Consumption ELSE 0 END) AS Consumption_2012, SUM(CASE WHEN ym.Date LIKE '2013%' THEN ym.Consumption ELSE 0 END) AS Consumption_2013 FROM customers c JOIN yearmonth ym ON c.CustomerID = ym.CustomerID WHERE c.Currency = 'EUR' GROUP BY c.Segment ) GROUP BY Segment
SELECT SUM(y.Consumption) FROM yearmonth y JOIN customers c ON y.CustomerID = c.CustomerID WHERE c.CustomerID = 6 AND y.Date >= '2013-08-01' AND y.Date <= '2013-11-30'
SELECT CAST(SUM(CASE WHEN Segment = 'discount' THEN 1 ELSE 0 END) AS INTEGER) - CAST(SUM(CASE WHEN Segment = 'discount' AND Country = 'Slovakia' THEN 1 ELSE 0 END) AS INTEGER) AS difference FROM gasstations WHERE Country IN ('Czech Republic', 'Slovakia') AND Segment = 'discount'
SELECT CASE WHEN SUM(CASE WHEN Segment = 'SME' AND Currency = 'CZK' THEN 1 ELSE 0 END) > SUM(CASE WHEN Segment = 'SME' AND Currency = 'EUR' THEN 1 ELSE 0 END) THEN SUM(CASE WHEN Segment = 'SME' AND Currency = 'CZK' THEN 1 ELSE 0 END) - SUM(CASE WHEN Segment = 'SME' AND Currency = 'EUR' THEN 1 ELSE 0 END) ELSE 0 END AS difference FROM customers WHERE Segment = 'SME'
SELECT COUNT(*) * 100.0 / (SELECT COUNT(*) FROM yearmonth WHERE CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = 'LAM')) AS percentage FROM yearmonth WHERE CustomerID IN (SELECT CustomerID FROM customers WHERE Segment = 'LAM') AND Consumption > 46.73
SELECT CAST(SUM(CASE WHEN ym.Consumption > 528.3 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID WHERE ym.Date LIKE '2012-02-%'
SELECT MAX(CASE WHEN strftime('%Y', "yearmonth"."Date") = '2012' THEN "yearmonth"."Consumption" END) AS highest_monthly_consumption FROM "yearmonth"
SELECT p.Description FROM transactions_1k t JOIN products p ON t.ProductID = p.ProductID WHERE strftime('%Y-%m', t.Date) = '2013-09'
SELECT DISTINCT g.Country FROM gasstations g JOIN transactions_1k t ON g.GasStationID = t.GasStationID WHERE strftime('%Y-%m', t.Date) = '2013-06'
SELECT COUNT(*) FROM yearmonth JOIN customers ON yearmonth."CustomerID" = customers."CustomerID" WHERE customers."Currency" = 'EUR' AND yearmonth."Consumption" > 1000
SELECT p.Description FROM transactions_1k t JOIN products p ON t.ProductID = p.ProductID JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE g.Country = 'Czech Republic'
SELECT MAX("Time") - MIN("Time") AS disparate_time FROM "transactions_1k" WHERE "GasStationID" IN ( SELECT "GasStationID" FROM "gasstations" WHERE "ChainID" = 11 )
SELECT COUNT(*) FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE g.Country = 'Czech Republic' AND t.Date > '2012-01-01'
SELECT c.Currency FROM customers c JOIN transactions_1k t ON c.CustomerID = t.CustomerID WHERE t.Time = '16:25:00' AND t.Date = '2012-08-24'
SELECT c.Segment FROM transactions_1k t JOIN customers c ON t.CustomerID = c.CustomerID WHERE t.Date = '2012-08-23' AND t.Time = '21:20:00'
SELECT COUNT(*) FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE t.Date = '2012/8/26' AND t.Time BETWEEN '08:00:00' AND '09:00:00' AND g.Country = 'CZE'
SELECT c.Country FROM customers c JOIN transactions_1k t ON c.CustomerID = t.CustomerID WHERE t.Amount = 548.4 AND t.Date = '2012-08-24'
SELECT CAST(SUM(CASE WHEN c.Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM transactions_1k t JOIN customers c ON t.CustomerID = c.CustomerID WHERE DATE(t.Date) = '2012-08-25'
SELECT (SUM(CASE WHEN "Date" LIKE '2012%' THEN "Consumption" ELSE 0 END) - SUM(CASE WHEN "Date" LIKE '2013%' THEN "Consumption" ELSE 0 END)) * 100.0 / SUM(CASE WHEN "Date" LIKE '2012%' THEN "Consumption" ELSE 0 END) AS consumption_decrease_rate FROM "yearmonth" WHERE "CustomerID" = ( SELECT "CustomerID" FROM "transactions_1k" WHERE "Amount" = 634.8 AND "Date" = '2012-08-25' LIMIT 1 )
SELECT 100.0 * SUM(CASE WHEN t.Segment = 'premium' THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE g.Country = 'SVK'
SELECT SUM(Amount) AS TotalAmount FROM transactions_1k WHERE CustomerID = 38508
SELECT c.CustomerID, c.Currency, AVG(t.Price) AS avg_price_per_item FROM transactions_1k t JOIN customers c ON t.CustomerID = c.CustomerID GROUP BY c.CustomerID, c.Currency ORDER BY SUM(t.Amount) DESC LIMIT 1
SELECT ym.Consumption FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID JOIN transactions_1k t ON ym.CustomerID = t.CustomerID WHERE t.ProductID = 5 AND t.Price > 29.00 AND strftime('%Y-%m', t.Date) = '2012-08'
SELECT m.major_name FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE m.first_name = 'Angela' AND m.last_name = 'Sanders'
SELECT COUNT(*) FROM attendance JOIN member ON attendance.link_to_member = member.member_id JOIN major ON member.link_to_major = major.major_id WHERE major.college = 'Student_Club' AND event.event_name = 'Women''s Soccer' AND member.t_shirt_size = 'medium'
SELECT COUNT(*) FROM event WHERE type = 'meeting' AND event_id IN (SELECT link_to_event FROM attendance WHERE link_to_member IN (SELECT member_id FROM member WHERE link_to_major = (SELECT major_id FROM major WHERE major_name = 'Student_Club')) GROUP BY link_to_event HAVING COUNT(*) > 10)
SELECT e.event_name FROM event e JOIN attendance a ON e.event_id = a.link_to_event WHERE e.type != 'fundraiser' GROUP BY e.event_id HAVING COUNT(*) > 20
SELECT SUM(i.amount) AS total_amount FROM income i JOIN member m ON i.link_to_member = m.member_id WHERE m.position = 'Vice President'
SELECT m.first_name || ' ' || m.last_name AS full_name FROM member m JOIN zip_code z ON m.zip = z.zip_code WHERE z.state = 'Illinois' AND m.link_to_major = (SELECT major_id FROM major WHERE major_name = 'Student_Club')
SELECT e.expense_id, e.expense_description, e.approved FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE ev.event_name = 'October Meeting' AND ev.event_date = '2019-10-08'
SELECT AVG(e.cost) AS total_average_cost FROM expense e JOIN member m ON e.link_to_member = m.member_id JOIN event ev ON e.link_to_budget = (SELECT budget_id FROM budget WHERE link_to_event = ev.event_id) WHERE m.first_name = 'Elijah' AND m.last_name = 'Allen' AND ( (strftime('%m', ev.event_date) = '09' AND strftime('%Y', ev.event_date) IN (SELECT DISTINCT strftime('%Y', event_date) FROM event)) OR (strftime('%m', ev.event_date) = '10' AND strftime('%Y', ev.event_date) IN (SELECT DISTINCT strftime('%Y', event_date) FROM event)) )
SELECT (SELECT SUM(b.spent) FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.type = 'Student_Club' AND e.event_date LIKE '2019%') - (SELECT SUM(b.spent) FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.type = 'Student_Club' AND e.event_date LIKE '2020%') AS difference
SELECT notes FROM event WHERE event_date = '2019/9/14' AND type = 'fundraising'
SELECT phone FROM member WHERE first_name = 'Carlo' AND last_name = 'Jacobs'
SELECT e.status FROM event e JOIN expense ex ON e.event_id = ex.link_to_event WHERE ex.expense_description = 'Post Cards, Posters' AND e.event_date = '2019/8/20'
SELECT m.major_name FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE m.first_name = 'Brent' AND m.last_name = 'Thomason'
SELECT COUNT(*) FROM member WHERE link_to_major = (SELECT major_id FROM major WHERE major_name = 'Business') AND t_shirt_size = 'medium'
SELECT m.department FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE m.position = 'President'
SELECT e.event_date FROM event e JOIN attendance a ON e.event_id = a.link_to_event JOIN member m ON a.link_to_member = m.member_id WHERE m.first_name = 'Connor' AND m.last_name = 'Hilton' AND e.type = 'dues'
SELECT COUNT(*) FROM budget b1 JOIN budget b2 ON b1.link_to_event = b2.link_to_event JOIN event e1 ON b1.link_to_event = e1.event_id JOIN event e2 ON b2.link_to_event = e2.event_id WHERE e1.event_name = 'Yearly Kickoff' AND e2.event_name = 'October Meeting' AND b1.spent > b2.spent
SELECT SUM(e.cost) AS total_cost FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE e.expense_description LIKE '%pizza%'
SELECT COUNT(DISTINCT city) FROM zip_code WHERE county = 'Orange' AND state = 'Virginia'
SELECT m.major_name FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE m.phone = '809-555-3360'
SELECT COUNT(*) FROM attendance WHERE link_to_event = (SELECT event_id FROM event WHERE event_name = 'Women''s Soccer')
SELECT m.* FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.department = 'School of Applied Sciences, Technology and Education'
SELECT e.event_name, (e.spent / e.remaining) AS ratio FROM ( SELECT e.event_id, SUM(e.amount) AS spent, SUM(e.remaining) AS remaining FROM event e JOIN budget b ON e.event_id = b.link_to_event WHERE e.status = 'closed' GROUP BY e.event_id ) e ORDER BY e.ratio DESC LIMIT 1
SELECT MAX(spent) AS highest_budget_spend FROM budget
SELECT SUM(e.cost) AS total_food_spent FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id WHERE b.category = 'food'
SELECT DISTINCT m.first_name || ' ' || m.last_name AS student_name FROM member m JOIN attendance a ON m.member_id = a.link_to_member GROUP BY m.member_id HAVING COUNT(a.link_to_event) > 7
SELECT m.first_name, m.last_name FROM member m JOIN budget b ON m.member_id = b.link_to_member JOIN event e ON b.link_to_event = e.event_id WHERE e.event_name = 'Yearly Kickoff'
SELECT e.event_name FROM event e JOIN expense ex ON e.event_id = ex.link_to_budget JOIN budget b ON ex.link_to_budget = b.budget_id ORDER BY b.spent + ex.cost LIMIT 1
SELECT (SUM(e.cost) * 100.0 / (SELECT SUM(cost) FROM expense)) AS percentage FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE ev.event_name = 'Yearly Kickoff'
SELECT source, SUM(amount) AS total_amount FROM income WHERE date_received LIKE '2019-09%' GROUP BY source ORDER BY total_amount DESC LIMIT 1
SELECT COUNT(*) FROM member WHERE link_to_major = (SELECT major_id FROM major WHERE major_name = 'Physics Teaching') AND link_to_major IN (SELECT link_to_major FROM member WHERE link_to_major IN (SELECT major_id FROM major WHERE major_name = 'Student_Club'))
SELECT e.event_name FROM event e JOIN budget b ON e.event_id = b.link_to_event WHERE b.category = 'advertisement' ORDER BY b.spent DESC LIMIT 1
SELECT * FROM attendance WHERE link_to_member = (SELECT member_id FROM member WHERE first_name = 'Maya' AND last_name = 'Mclean') AND link_to_event = (SELECT event_id FROM event WHERE event_name = 'Women''s Soccer')
SELECT e.event_name, SUM(exp.cost) AS total_cost FROM event e JOIN budget b ON e.event_id = b.link_to_event JOIN expense exp ON b.budget_id = exp.link_to_budget WHERE e.event_name = 'September Speaker' AND exp.expense_description LIKE '%poster%' GROUP BY e.event_name
SELECT e.event_name FROM event e JOIN budget b ON e.event_id = b.link_to_event WHERE e.status = 'closed' AND b.spent > b.amount ORDER BY (b.spent - b.amount) DESC LIMIT 1
SELECT e.type, SUM(exp.cost) AS total_value FROM expense exp JOIN budget b ON exp.link_to_budget = b.budget_id JOIN event e ON b.link_to_event = e.event_id WHERE e.event_name = 'October Meeting' AND exp.approved = 'yes' GROUP BY e.type
SELECT category, amount FROM budget WHERE event_name = 'April Speaker' ORDER BY amount ASC
SELECT SUM(cost) AS total_expense FROM expense WHERE expense_date = '8/20/2019'
SELECT m.first_name || ' ' || m.last_name AS full_name, SUM(e.cost) AS total_cost FROM member m JOIN expense e ON m.member_id = e.link_to_member WHERE m.member_id = 'rec4BLdZHS2Blfp4v' GROUP BY m.member_id, m.first_name, m.last_name
SELECT expense_description, expense_date, cost, approved FROM expense WHERE link_to_member = ( SELECT member_id FROM member WHERE first_name = 'Sacha' AND last_name = 'Harrison' )
SELECT DISTINCT b.category FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.location = 'MU 215'
SELECT m.last_name, m.link_to_major, maj.department, maj.college FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.major_name = 'environmental engineering'
SELECT DISTINCT b.category FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.location = 'MU 215' AND b.spent = 0
SELECT CAST(SUM(CASE WHEN i.source = 'Student_Club' THEN i.amount ELSE 0 END) AS REAL) * 100.0 / SUM(CASE WHEN m.t_shirt_size = 'medium' THEN i.amount ELSE 0 END) AS percentage FROM member m JOIN income i ON m.member_id = i.link_to_member WHERE m.t_shirt_size = 'medium' AND i.source = 'Student_Club'
SELECT event_name FROM event WHERE type = 'game' AND status = 'closed' AND event_date >= '2019-03-15' AND event_date <= '2020-03-20'
SELECT m.first_name || ' ' || m.last_name AS full_name, m.phone AS contact_number FROM member m JOIN expense e ON m.member_id = e.link_to_member WHERE e.cost > ( SELECT AVG(cost) FROM expense GROUP BY link_to_member HAVING AVG(cost) > ( SELECT AVG(cost) FROM expense ) )
SELECT m.first_name || ' ' || m.last_name AS full_name, e.cost FROM expense e JOIN member m ON e.link_to_member = m.member_id WHERE e.expense_description IN ('water', 'veggie tray', 'supplies')
SELECT m.first_name || ' ' || m.last_name AS full_name, i.amount FROM member m JOIN income i ON m.member_id = i.link_to_member WHERE i.date_received = '9/9/2019'
SELECT CASE WHEN p."Admission" = 'In-patient' THEN 'In-patient' ELSE 'Outpatient' END AS Type, COUNT(*) AS Count, 100.0 * COUNT(*) / (SELECT COUNT(*) FROM Patient WHERE "SEX" = 'Male') AS Percentage FROM Patient WHERE "SEX" = 'Male' GROUP BY p."Admission"
SELECT CAST(SUM(CASE WHEN SEX = 'F' AND Birthday > '1930-01-01' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) FROM Patient
SELECT CAST(SUM(CASE WHEN "Admission" = 'Outpatient' THEN 1 ELSE 0 END) AS FLOAT) / SUM(CASE WHEN "Admission" IN ('Inpatient', 'Outpatient') THEN 1 ELSE 0 END) AS ratio FROM "Patient" WHERE "Diagnosis" = 'SLE'
SELECT p.Diagnosis, l.Date FROM "Patient" p JOIN "Laboratory" l ON p.ID = l.ID JOIN "Examination" e ON p.ID = e.ID WHERE p.ID = '30609'
SELECT P.ID, P.SEX, P.Birthday FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L.LDH > 145
SELECT P.ID, JULIANDAY(P.Birthday) AS age FROM Patient P JOIN Examination E ON P.ID = E.ID WHERE E.RVVT = 'Positive' OR E.LAC = 'Positive' OR E.KCT = 'Positive'
SELECT P.ID, P.SEX, E.Diagnosis FROM Examination E JOIN Patient P ON E.ID = P.ID WHERE E.Thrombosis = 1
SELECT COUNT(*) FROM Patient WHERE SEX = 'F' AND "First Date" LIKE '1997%' AND "Admission" = 'Outpatient'
SELECT COUNT(*) FROM Examination e JOIN Patient p ON e."ID" = p."ID" WHERE e."Thrombosis" = 1 AND e."Examination Date" BETWEEN '1997-01-01' AND '1997-12-31' AND p."SEX" = 'F'
SELECT e."Symptoms", e."Diagnosis" FROM "Examination" e JOIN "Patient" p ON e."ID" = p."ID" ORDER BY p."Birthday" DESC LIMIT 1
SELECT L."Date", (JULIANDAY(L."Date") - JULIANDAY(P."Birthday")) / 365.25 AS Age FROM "Laboratory" L JOIN "Patient" P ON L."ID" = P."ID" JOIN "Examination" E ON L."ID" = E."ID" WHERE P."Diagnosis" = 'SJS' ORDER BY L."Date" ASC LIMIT 1
SELECT CAST(SUM(CASE WHEN P."SEX" = 'M' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN P."SEX" = 'F' THEN 1 ELSE 0 END) AS ratio FROM "Patient" P JOIN "Laboratory" L ON P."ID" = L."ID" WHERE L."UA" IS NOT NULL AND L."UA" != 'Normal'
SELECT COUNT(*) FROM Examination e JOIN Patient p ON e."ID" = p."ID" WHERE p."Birthday" > date('1990-01-01') AND p."Birthday" < date('1993-12-31') AND e."Examination Date" >= date('1990-01-01') AND e."Examination Date" <= date('1993-12-31')
SELECT P.AGE, E."Diagnosis" FROM "Patient" P JOIN "Examination" E ON P."ID" = E."ID" ORDER BY E."HGB" DESC LIMIT 1
SELECT e."aCL IgG", e."aCL IgM", e."aCL IgA" FROM Examination e JOIN Patient p ON e."ID" = p."ID" WHERE p."Diagnosis" = 'SLE' AND p."First Date" = '1994/2/19' AND e."Examination Date" = '1993/11/12'
SELECT (EXAM_NOV.TCHO - EXAM_DEC.TCHO) * 100.0 / EXAM_NOV.TCHO AS decrease_rate FROM ( SELECT "T-CHO" AS TCHO, "Examination Date" AS ExamDate FROM Examination WHERE "Patient"."ID" = (SELECT "ID" FROM Patient WHERE "Birthday" = '1959-02-18') AND strftime('%Y-%m', "Examination Date") = '1981-11' ) EXAM_NOV JOIN ( SELECT "T-CHO" AS TCHO, "Examination Date" AS ExamDate FROM Examination WHERE "Patient"."ID" = (SELECT "ID" FROM Patient WHERE "Birthday" = '1959-02-18') AND strftime('%Y-%m', "Examination Date") = '1981-12' ) EXAM_DEC ON 1=1
SELECT p.ID FROM Patient p JOIN Examination e ON p.ID = e.ID JOIN Laboratory l ON p.ID = l.ID WHERE e."Examination Date" BETWEEN '1987-07-06' AND '1996-01-31' AND l.GPT > 30 AND l.ALB < 4
SELECT COUNT(*) FROM Examination e JOIN ( SELECT AVG("aCL IgM") AS avg_igM FROM Examination WHERE "Thrombosis" = 2 AND "ANA Pattern" = 'S' ) sub ON e."aCL IgM" > sub.avg_igM * 1.2 WHERE e."Thrombosis" = 2 AND e."ANA Pattern" = 'S'
SELECT DISTINCT P.ID FROM Patient P JOIN Examination E ON P.ID = E."ID" JOIN Laboratory L ON P.ID = L."ID" WHERE P."Admission" = 'Outpatient' AND (L."Date" >= '1991-10-01' AND L."Date" < '1991-11-01') AND (E."Examination Date" >= '1991-10-01' AND E."Examination Date" < '1991-11-01') AND (L."T-BIL" >= 0.1 AND L."T-BIL" <= 1.2)
SELECT AVG(L.ALB) FROM Laboratory L JOIN Patient P ON L.ID = P.ID JOIN Examination E ON L.ID = E.ID WHERE P.SEX = 'F' AND L.PLT > 400 AND P.Diagnosis = 'SLE'
SELECT COUNT(*) FROM Patient p JOIN Examination e ON p."ID" = e."ID" WHERE p."SEX" = 'F' AND e."Diagnosis" = 'APS'
SELECT CAST(SUM(CASE WHEN "SEX" = 'F' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "Patient" JOIN "Examination" ON "Patient"."ID" = "Examination"."ID" WHERE "Patient"."Birthday" >= '1980-01-01' AND "Patient"."Birthday" < '1981-01-01' AND "Examination"."Diagnosis" = 'RA'
SELECT CASE WHEN L.UA BETWEEN 2.0 AND 7.0 THEN 'Normal' ELSE 'Abnormal' END AS Uric_Acid_Status FROM "Laboratory" L JOIN "Patient" P ON L."ID" = P."ID" WHERE P."ID" = 57266
SELECT DISTINCT p.ID FROM Patient p JOIN Laboratory l ON p.ID = l.ID WHERE p.SEX = 'M' AND l.GPT > 40
SELECT P.Diagnosis FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L.GPT > 40 ORDER BY P.Birthday ASC
SELECT P.ID, P.SEX, P.Birthday FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L.UN = 40
SELECT p.SEX, COUNT(*) AS patient_count FROM Patient p JOIN Laboratory l ON p.ID = l.ID WHERE l.T-BIL > 1.2 OR l.T-BIL < 0.1 GROUP BY p.SEX
SELECT AVG(julianday(P.Birthday) - julianday('now')) AS average_age FROM Patient P JOIN Examination E ON P.ID = E.ID WHERE P.SEX = 'M' AND E.T-CHO > 0
SELECT COUNT(*) FROM "Patient" p JOIN "Laboratory" l ON p."ID" = l."ID" WHERE l."TG" > 150 AND l."TG" < 200 AND (julianday(p."Birthday") - julianday('1900-01-01')) / 365.25 > 50
SELECT COUNT(*) FROM Patient p JOIN Laboratory l ON p."ID" = l."ID" WHERE p."Birthday" BETWEEN '1936-01-01' AND '1956-12-31' AND p."SEX" = 'M' AND l."CPK" > 200
SELECT P.ID, P.SEX, JULIANDAY(P.Birthday) AS age FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L.GLU NOT BETWEEN 70 AND 100 AND L.T-CHO BETWEEN 120 AND 200
SELECT P.ID, JULIANDAY(P.Birthday) AS age FROM Patient P JOIN Examination E ON P.ID = E.ID WHERE E.RBC < 4.0
SELECT P.ID, P.SEX FROM Patient P JOIN Examination E ON P.ID = E.ID JOIN Laboratory L ON P.ID = L.ID WHERE P.Diagnosis = 'SLE' AND L.HGB IS NOT NULL AND L.HGB BETWEEN 11.0 AND 16.0 ORDER BY P.Birthday ASC LIMIT 1
SELECT p.ID, p.Birthday FROM Patient p JOIN Examination e ON p.ID = e.ID JOIN Laboratory l ON p.ID = l.ID WHERE e."HCT" > 45 GROUP BY p.ID HAVING COUNT(*) >= 2
SELECT SUM(CASE WHEN PLT < 150 THEN 1 ELSE 0 END) AS lower_than_normal, SUM(CASE WHEN PLT > 150 THEN 1 ELSE 0 END) AS higher_than_normal FROM Laboratory WHERE PLT != 150
SELECT DISTINCT p.ID FROM Patient p JOIN Laboratory l ON p.ID = l.ID WHERE l.Date BETWEEN '1984-01-01' AND '1984-12-31' AND p.Birthday <= date('1984-01-01', '-50 years') AND l.PLT >= 150 AND l.PLT <= 450
SELECT CAST(SUM(CASE WHEN "SEX" = 'F' AND "PT" > 0 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage_female_abnormal_pt FROM "Patient" p JOIN "Laboratory" l ON p."ID" = l."ID" WHERE p."Birthday" < DATE('now', '-55 years')
SELECT COUNT(*) FROM Examination e JOIN Patient p ON e."ID" = p."ID" JOIN Laboratory l ON e."ID" = l."ID" WHERE p."SEX" = 'M' AND l."WBC" BETWEEN 4.0 AND 10.0 AND l."FG" < 200 OR l."FG" > 400
SELECT COUNT(*) FROM Laboratory WHERE IGG > 1000
SELECT COUNT(*) FROM Examination WHERE "aCL IgG" IS NULL OR "aCL IgG" = 0 AND "Symptoms" IS NOT NULL
SELECT COUNT(*) FROM "Laboratory" WHERE "IGA" IS NULL OR "IGA" = 0 AND "Date" > '1990-01-01'
SELECT Diagnosis FROM Examination WHERE "aCL IgM" > 0 GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM "Laboratory" WHERE "CRP" IS NULL
SELECT COUNT(*) FROM Laboratory WHERE CRE > 1.2 AND CRE < 1.5 AND (SELECT Birthday FROM Patient WHERE Patient.ID = Laboratory.ID) >= '1950-01-01' AND (SELECT Birthday FROM Patient WHERE Patient.ID = Laboratory.ID) < '1951-01-01'
SELECT COUNT(*) FROM Examination e JOIN Patient p ON e."ID" = p."ID" WHERE e."RNP" IS NULL AND p."Admission" IS NOT NULL
SELECT COUNT(*) FROM Examination WHERE "ANA Pattern" = 'Normal' AND "Thrombosis" = 0
SELECT COUNT(*) FROM Examination e JOIN Patient p ON e."ID" = p."ID" WHERE p."SC170" = 'Normal' AND p."SEX" = 'Female' AND e."Symptoms" = ''
SELECT COUNT(*) FROM Examination e JOIN Patient p ON e."ID" = p."ID" WHERE e."CENTROMEA" = 'Normal' AND e."SSB" = 'Normal' AND p."SEX" = 'Male'
SELECT MIN(P.Birthday) FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L.GOT IS NOT NULL AND L.GOT < 40
SELECT COUNT(*) FROM Examination WHERE CPK = 0 AND RVVT = 'Positive'
SELECT l.name FROM League l JOIN Match m ON l.id = m.league_id WHERE m.season = '2016' GROUP BY l.id ORDER BY SUM(CAST(m.home_team_goal AS INTEGER) + CAST(m.away_team_goal AS INTEGER)) DESC LIMIT 1
SELECT m.away_team_api_id, COUNT(*) AS wins FROM Match m JOIN League l ON m.league_id = l.id WHERE l.name = 'Scotland Premier League' AND m.season = '2010' AND m.away_team_goal > m.home_team_goal GROUP BY m.away_team_api_id ORDER BY wins DESC LIMIT 1
SELECT team_short_name, buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT l.name FROM League l JOIN Match m ON l.id = m.league_id WHERE m.season = '2016' AND m.goal = 'Draw' GROUP BY l.id, l.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.player_name, (julianday(p.birthday) - julianday('now')) / 365.25 AS age FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE pa.sprint_speed >= 97 AND pa.date BETWEEN '2013-01-01' AND '2015-12-31'
SELECT l.name, COUNT(*) AS total_matches FROM League l JOIN Match m ON l.id = m.league_id GROUP BY l.id, l.name ORDER BY total_matches DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed > 50 AND buildUpPlaySpeed < 60
SELECT t.team_long_name FROM Team_Attributes ta JOIN Team t ON ta.team_api_id = t.team_api_id WHERE ta.buildUpPlayPassing > ( SELECT AVG(buildUpPlayPassing) FROM Team_Attributes WHERE date LIKE '2012%' ) AND ta.date LIKE '2012%'
SELECT CAST(SUM(CASE WHEN preferred_foot = 'Left' THEN 1 ELSE 0 END) AS FLOAT) * 100.0 / COUNT(*) AS percentage FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id WHERE CAST(SUBSTR(birthday, 1, 4) AS INTEGER) BETWEEN 1987 AND 1992
SELECT AVG(m.long_shots) FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id JOIN Match m ON pa.player_api_id = m.away_player_11 WHERE p.player_name = 'Ahmed Samir Farag' OR p.player_name = 'Ahmed Samir Farag'
SELECT p.player_name, AVG(pa.heading_accuracy) AS avg_heading_accuracy FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE p.height > 180 GROUP BY p.player_name ORDER BY avg_heading_accuracy DESC LIMIT 10
SELECT l.name FROM League l JOIN Match m ON l.id = m.league_id WHERE m.season = '2009/2010' GROUP BY l.id, l.name HAVING AVG(m.home_team_goal) > AVG(m.away_team_goal)
SELECT player_name FROM Player WHERE strftime('%Y', birthday) = '1970' AND strftime('%m', birthday) = '10'
SELECT pa.overall_rating FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.player_name = 'Gabriel Tamas' AND pa.date LIKE '2011%'
SELECT AVG(m.home_team_goal) FROM Match m JOIN League l ON m.league_id = l.id JOIN Country c ON l.country_id = c.id WHERE c.name = 'Poland' AND m.season = '2010/2011'
SELECT p1.player_name AS highest_finisher, p2.player_name AS shortest_finisher, AVG(p1.finishing) AS highest_avg_finishing, AVG(p2.finishing) AS shortest_avg_finishing FROM Player_Attributes pa1 JOIN Player p1 ON pa1.player_api_id = p1.player_api_id JOIN Player_Attributes pa2 ON pa1.player_api_id = pa2.player_api_id JOIN Player p2 ON pa2.player_api_id = p2.player_api_id WHERE p1.height = (SELECT MAX(height) FROM Player) AND p2.height = (SELECT MIN(height) FROM Player) GROUP BY p1.player_name, p2.player_name
SELECT AVG(pa.overall_rating) FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.birthday BETWEEN '1985-01-01' AND '1990-12-31' AND p.height > 170
SELECT AVG(p1."ball_control") - AVG(p2."ball_control") AS difference FROM "Player_Attributes" p1 JOIN "Player_Attributes" p2 ON p1."date" = p2."date" JOIN "Player" pl1 ON p1."player_api_id" = pl1."player_api_id" JOIN "Player" pl2 ON p2."player_api_id" = pl2."player_api_id" WHERE pl1."player_name" = 'Abdou Diallo' AND pl2."player_name" = 'Aaron Appindangoye'
SELECT player_name, birthday FROM Player WHERE player_name IN ('Aaron Lennon', 'Abdelaziz Barrada') ORDER BY birthday ASC LIMIT 1 OFFSET 1
SELECT player_name, height FROM Player ORDER BY height DESC LIMIT 1
SELECT COUNT(*) FROM Player_Attributes WHERE preferred_foot = 'Left' AND attacking_work_rate = 'Attacking'
SELECT COUNT(*) FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.birthday < '1986-01-01' AND pa.defensive_work_rate = 'Defensive' AND pa.attacking_work_rate = 'Defensive'
SELECT p.player_name FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE pa.volley > 70 AND pa.dribbling > 70
SELECT COUNT(*) FROM Match WHERE league_id = (SELECT id FROM League WHERE name = 'Belgium Jupiler League') AND date LIKE '2009-04%'
SELECT l.name FROM League l JOIN Match m ON l.id = m.league_id WHERE m.season = '2008/2009' GROUP BY l.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT ((SELECT overall_rating FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Ariel Borysiuk')) - (SELECT overall_rating FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Paulin Puel'))) * 100.0 / (SELECT overall_rating FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Paulin Puel'))) AS percentage_difference FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Ariel Borysiuk')
SELECT AVG(pa.overall_rating) FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.player_name = 'Pietro Marino'
SELECT team_long_name, chance_creation_passing, chance_creation_passing_class FROM Team_Attributes JOIN Team ON Team_Attributes.team_api_id = Team.team_api_id WHERE team_long_name = 'Ajax' ORDER BY chance_creation_passing DESC LIMIT 1
SELECT p.player_name FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE pa.overall_rating = 77 AND pa.date = '2016/6/23' ORDER BY p.birthday ASC LIMIT 1
SELECT overall_rating FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id WHERE Player.player_name = 'Aaron Mooy' AND date = '2016/2/4'
SELECT pa.attacking_work_rate FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.player_name = 'Francesco Migliore' AND pa.date = '2015/5/1'
SELECT date FROM Player_Attributes WHERE player_name = 'Kevin Constant' ORDER BY crossing DESC, date ASC LIMIT 1
SELECT buildUpPlayPassingClass FROM Team_Attributes WHERE team_long_name = 'FC Lorient' AND date = '2010/2/22'
SELECT t.buildUpPlaySpeedClass, t.buildUpPlayDribblingClass, t.buildUpPlayPassingClass, t.buildUpPlayPositioningClass, t.chanceCreationPassingClass, t.chanceCreationCrossingClass, t.chanceCreationShootingClass, t.chanceCreationPositioningClass, t.defencePressureClass, t.defenceAggressionClass, t.defenceTeamWidthClass, t.defenceDefenderLineClass FROM Team_Attributes t JOIN Team tm ON t.team_api_id = tm.team_api_id WHERE tm.team_long_name = 'Hannover 96' AND t.date = '2015/9/10'
SELECT AVG(pa.overall_rating) FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.player_name = 'Marko Arnautovic' AND pa.date >= '2007/2/22' AND pa.date <= '2016/4/21'
SELECT CAST((pa1.overall_rating - pa2.overall_rating) AS REAL) * 100.0 / pa2.overall_rating AS percentage_difference FROM "Player_Attributes" pa1 JOIN "Player_Attributes" pa2 ON pa1.date = pa2.date JOIN "Player" p1 ON pa1.player_api_id = p1.player_api_id JOIN "Player" p2 ON pa2.player_api_id = p2.player_api_id WHERE pa1.date = '2013/7/12' AND p1.player_name = 'Landon Donovan' AND p2.player_name = 'Jordan Bowery'
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT p.player_name FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id ORDER BY pa.strength DESC, pa.overall_rating DESC LIMIT 1
SELECT p.player_name FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE pa.attacking_work_rate = 'High'
SELECT t.team_short_name FROM Team t JOIN Team_Attributes ta ON t.team_api_id = ta.team_api_id WHERE ta.buildUpPlayPassingClass = 'Safe'
SELECT COUNT(*) FROM Player WHERE strftime('%Y', birthday) > '1990' AND player_name LIKE 'Aaron%'
SELECT (SELECT overall_rating FROM Player_Attributes WHERE player_api_id = 6) - (SELECT overall_rating FROM Player_Attributes WHERE player_api_id = 23) AS difference
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = 'Right' ORDER BY potential ASC LIMIT 4
SELECT COUNT(*) FROM Player_Attributes WHERE preferred_foot = 'Left' AND attacking_work_rate = 'Attacking' AND crossing = (SELECT MAX(crossing) FROM Player_Attributes WHERE preferred_foot = 'Left' AND attacking_work_rate = 'Attacking')
SELECT home_team_goal, away_team_goal FROM Match WHERE date = '2008-09-24' AND league_id = (SELECT id FROM League WHERE name = 'Belgian Jupiler League')
SELECT buildUpPlaySpeedClass FROM Team_Attributes JOIN Team ON Team_Attributes.team_api_id = Team.team_api_id WHERE Team.team_short_name = 'Cercle Brugge'
SELECT finishing, curve FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id ORDER BY weight DESC LIMIT 1
SELECT l.name, COUNT(*) AS game_count FROM Match m JOIN League l ON m.league_id = l.id WHERE m.season = '2015-2016' GROUP BY l.name ORDER BY game_count DESC LIMIT 4
SELECT t.team_long_name FROM Match m JOIN Team t ON m.away_team_api_id = t.team_api_id ORDER BY m.away_team_goal DESC LIMIT 1
SELECT p.player_name FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id ORDER BY pa.strength DESC LIMIT 1
SELECT COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Player_Attributes) AS percentage FROM Player_Attributes JOIN Player ON Player_Attributes.player_api_id = Player.player_api_id WHERE Player.height < 180 AND Player_Attributes.strength > 70
SELECT d.driverRef FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE r.raceId = (SELECT raceId FROM races WHERE round = 20) AND r.statusId = (SELECT statusId FROM status WHERE status LIKE '%first period%')
SELECT d.surname FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE r.raceId = ( SELECT raceId FROM races WHERE round = 19 ) AND r.fastestLapTime IS NOT NULL ORDER BY r.fastestLapTime ASC LIMIT 1
SELECT r.name FROM races r JOIN circuits c ON r.circuitId = c.circuitId WHERE c.country = 'Germany'
SELECT lat, lng FROM circuits WHERE name = 'Australian Grand Prix'
SELECT lat, lng FROM circuits WHERE name = 'Abu Dhabi Grand Prix'
SELECT q.q1 FROM qualifying q JOIN drivers d ON q.driverId = d.driverId WHERE d.forename = 'Bruno' AND d.surname = 'Senna' AND q.raceId = 354
SELECT d.number FROM drivers d JOIN qualifying q ON d.driverId = q.driverId WHERE q.raceId = 903 AND q.q3 = '0:01:54'
SELECT COUNT(*) FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = 'Bahrain Grand Prix' AND year = 2007) AND position IS NULL
SELECT d.dob FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE r.raceId = 592 AND r.positionText IS NOT NULL ORDER BY d.dob ASC LIMIT 1
SELECT d.forename, d.surname, d.url FROM drivers d JOIN lapTimes lt ON d.driverId = lt.driverId WHERE lt.milliseconds = 87000 AND lt.raceId = 161
SELECT lat, lng FROM circuits WHERE name = 'Malaysian Grand Prix'
SELECT c.url FROM constructors c JOIN constructorResults cr ON c.constructorId = cr.constructorId JOIN races r ON cr.raceId = r.raceId WHERE r.round = 9 ORDER BY cr.points DESC LIMIT 1
SELECT d.code FROM drivers d JOIN qualifying q ON d.driverId = q.driverId WHERE q.raceId = 45 AND q.q3 = '0:01:33'
SELECT * FROM seasons WHERE year IN (SELECT year FROM races WHERE round = 901)
SELECT d.dob FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE r.raceId = 872 AND r.positionText IS NOT NULL ORDER BY d.dob DESC LIMIT 1
SELECT d.nationality FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE r.fastestLapSpeed IS NOT NULL ORDER BY r.fastestLapSpeed DESC LIMIT 1
SELECT 100.0 * (r2.fastestLapSpeed - r1.fastestLapSpeed) / r1.fastestLapSpeed FROM results r1 JOIN results r2 ON r1.raceId = r2.raceId - 1 JOIN drivers d ON d.driverId = r1.driverId WHERE d.forename = 'Paul' AND d.surname = 'di Resta' AND r1.number = 853
SELECT d.forename, d.surname, COUNT(CASE WHEN r.position IS NOT NULL THEN 1 END) * 100.0 / COUNT(*) AS completion_rate FROM drivers d JOIN races r ON d.driverId = r.driverId WHERE r.year = 1983 AND r.date = '1983-07-16' GROUP BY d.driverId, d.forename, d.surname
SELECT DISTINCT r.name FROM races r JOIN seasons s ON r.year = s.year WHERE s.year = (SELECT MIN(year) FROM seasons) ORDER BY r.date ASC, r.name ASC
SELECT d.forename, d.surname, ds.points FROM drivers d JOIN driverStandings ds ON d.driverId = ds.driverId ORDER BY ds.points DESC LIMIT 1
SELECT d.forename, d.surname, r.name AS race_name, lt.milliseconds FROM lapTimes lt JOIN drivers d ON lt.driverId = d.driverId JOIN races r ON lt.raceId = r.raceId ORDER BY lt.milliseconds ASC LIMIT 1
SELECT AVG(lapTimes.milliseconds) / 1000.0 AS average_lap_time FROM lapTimes JOIN drivers ON lapTimes.driverId = drivers.driverId JOIN races ON lapTimes.raceId = races.raceId WHERE drivers.forename = 'Lewis' AND drivers.surname = 'Hamilton' AND races.name = 'Malaysian Grand Prix' AND races.year = 2009
SELECT CAST(SUM(CASE WHEN r.round = 1 THEN 0 ELSE 1 END) AS REAL) * 100.0 / COUNT(*) AS percentage_not_first FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races rac ON r.raceId = rac.raceId JOIN circuits c ON rac.circuitId = c.circuitId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' AND rac.year >= 2010 AND c.name != 'Albert Park'
SELECT d.forename, d.surname, d.nationality, MAX(ds.points) AS max_points FROM drivers d JOIN driverStandings ds ON d.driverId = ds.driverId GROUP BY d.driverId ORDER BY MAX(ds.points) DESC LIMIT 1
SELECT MIN(japaneseDrivers.dob) AS youngest_dob, japaneseDrivers.forename, japaneseDrivers.surname FROM drivers AS japaneseDrivers WHERE japaneseDrivers.nationality = 'Japan'
SELECT r.name AS race_name, c.name AS circuit_name, c.location AS circuit_location FROM races r JOIN circuits c ON r.circuitId = c.circuitId WHERE r.year = 2005 AND r.date LIKE '%-09-%'
SELECT r.name FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE d.forename = 'Alex' AND d.surname = 'Yoong' AND r.number < 20
SELECT r.name, r.year FROM results res JOIN drivers d ON res.driverId = d.driverId JOIN races r ON res.raceId = r.raceId WHERE d.forename = 'Michael' AND d.surname = 'Schumacher' ORDER BY res.fastestLapTime ASC LIMIT 1
SELECT r.name, r.points FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' ORDER BY r.raceId LIMIT 1
SELECT CAST(SUM(CASE WHEN c.country = 'Germany' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM races r JOIN circuits c ON r.circuitId = c.circuitId WHERE c.name LIKE '%European%'
SELECT lat, lng FROM circuits WHERE name = 'Silverstone'
SELECT circuitRef FROM circuits WHERE name = 'Marina Bay Street Circuit'
SELECT d.nationality FROM drivers d ORDER BY d.dob ASC LIMIT 1
SELECT d.driverRef FROM drivers d JOIN results r ON d.driverId = r.driverId JOIN races rac ON r.raceId = rac.raceId WHERE rac.name = 'Canadian Grand Prix' AND rac.year = 2007 AND r.positionText = '1'
SELECT r.name FROM results res JOIN drivers d ON res.driverId = d.driverId JOIN races r ON res.raceId = r.raceId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' ORDER BY res.position ASC LIMIT 1
SELECT r.fastestLapSpeed FROM results r JOIN races rac ON r.raceId = rac.raceId WHERE rac.year = 2009 AND rac.name = 'Spanish Grand Prix' ORDER BY r.fastestLapSpeed DESC LIMIT 1
SELECT r.rank FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races rac ON r.raceId = rac.raceId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' AND rac.name = 'Chinese Grand Prix' AND rac.year = 2008
SELECT r.time FROM results r JOIN races rac ON r.raceId = rac.raceId WHERE rac.year = 2008 AND rac.name = 'AustChineseralian Grand Prix' AND r.position = 2
SELECT COUNT(*) FROM results WHERE year = 2008 AND circuitRef = 'Shanghai' AND statusId IS NULL
SELECT ((MAX(r1.milliseconds) - MIN(r2.milliseconds)) * 100.0 / MIN(r2.milliseconds)) AS percentage_faster FROM results r1 JOIN results r2 ON r1.raceId = r2.raceId WHERE r1.raceId = (SELECT raceId FROM races WHERE name = 'Australian Grand Prix' AND year = 2008) AND r1.position = 1 AND r2.position = (SELECT MAX(position) FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = 'Australian Grand Prix' AND year = 2008))
SELECT COUNT(*) FROM circuits WHERE country = 'Australia' AND name = 'Adelaide'
SELECT MAX(cr.points) FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId WHERE c.nationality = 'British'
SELECT c.name FROM constructors c JOIN constructorResults cr ON c.constructorId = cr.constructorId WHERE cr.raceId = 291 AND cr.points = 0
SELECT COUNT(*) FROM constructors WHERE nationality = 'Japan' AND constructorId IN ( SELECT constructorId FROM constructorResults GROUP BY constructorId HAVING COUNT(*) = 2 AND SUM(points) = 0 )
SELECT ROUND(AVG(CAST(r.laps AS REAL) / CAST(CASE WHEN s.status = 'Finished' THEN r.laps ELSE 1 END AS REAL)) * 100, 2) AS completion_percentage FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN seasons s ON r.raceId = s.raceId WHERE d.nationality = 'Japanese' AND s.year BETWEEN 2007 AND 2009 GROUP BY r.driverId
SELECT year, AVG(milliseconds) AS avg_time FROM results JOIN races ON results.raceId = races.raceId WHERE year < 1975 AND positionText = '1' GROUP BY year
SELECT r.fastestLap FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races rac ON r.raceId = rac.raceId JOIN seasons s ON rac.year = s.year WHERE s.year = 2009 AND d.nationality = 'champion' LIMIT 1
SELECT AVG(r.fastestLapSpeed) FROM results r JOIN races rac ON r.raceId = rac.raceId WHERE rac.year = 2009 AND rac.name = 'Spanish Grand Prix'
SELECT CAST(SUM(CASE WHEN d.dob < '1985-01-01' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM lapTimes lt JOIN drivers d ON lt.driverId = d.driverId WHERE lt.lap > 50 AND lt.raceId IN ( SELECT raceId FROM races WHERE year BETWEEN 2000 AND 2005 )
SELECT COUNT(*) FROM lapTimes JOIN drivers ON lapTimes.driverId = drivers.driverId WHERE drivers.nationality = 'French' AND lapTimes.time < '02:00.00'
SELECT code FROM drivers WHERE nationality = 'American'
SELECT d.code, COUNT(*) AS netherlandic_count FROM drivers d JOIN ( SELECT driverId FROM drivers ORDER BY dob DESC LIMIT 3 ) top3 ON d.driverId = top3.driverId WHERE d.nationality = 'Netherlands' GROUP BY d.code
SELECT d.driverRef FROM drivers d WHERE d.nationality = 'German' ORDER BY d.dob ASC LIMIT 1
SELECT d.driverId, d.code FROM drivers d JOIN results r ON d.driverId = r.driverId WHERE d.dob LIKE '1971%' AND r.fastestLap IS NOT NULL AND r.fastestLap = ( SELECT MIN(r2.fastestLap) FROM results r2 WHERE r2.driverId = d.driverId AND r2.fastestLap IS NOT NULL )
SELECT COUNT(*) FROM results WHERE raceId IN (SELECT raceId FROM races WHERE round BETWEEN 50 AND 100) AND statusId IS NOT NULL
SELECT COUNT(*) AS count, location, lat, lng FROM circuits WHERE country = 'Austria' GROUP BY location, lat, lng
SELECT r.year, d.forename, d.surname, r.name, r.date, r.time FROM drivers d JOIN races r ON d.driverId = ( SELECT driverId FROM qualifying WHERE raceId = r.raceId GROUP BY driverId HAVING COUNT(*) = 1 ORDER BY d.dob DESC LIMIT 1 ) WHERE d.dob = ( SELECT MIN(dob) FROM drivers )
SELECT d.forename, d.surname, AVG(ps.duration) AS avg_pit_stop_duration FROM drivers d JOIN pitStops ps ON d.driverId = ps.driverId WHERE d.nationality = 'German' AND d.dob BETWEEN '1980-01-01' AND '1985-12-31' GROUP BY d.driverId, d.forename, d.surname ORDER BY avg_pit_stop_duration ASC LIMIT 3
SELECT d.forename, d.surname, r.time FROM drivers d JOIN results r ON d.driverId = r.driverId JOIN races rac ON r.raceId = rac.raceId WHERE rac.name = 'Canadian Grand Prix' AND rac.year = 2008 AND r.positionText = '1'
SELECT c.constructorRef, c.url FROM constructors c JOIN constructorStandings cs ON c.constructorId = cs.constructorId JOIN races r ON cs.raceId = r.raceId WHERE r.year = 2009 AND r.name = 'Singapore Grand Prix' AND cs.positionText = '1'
SELECT sp.power_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE s.superhero_name = '3-D Man'
SELECT r.points, c.name, c.nationality FROM constructorResults r JOIN constructors c ON r.constructorId = c.constructorId JOIN races rac ON r.raceId = rac.raceId JOIN circuits circ ON rac.circuitId = circ.circuitId WHERE circ.name = 'Monaco' AND rac.year BETWEEN 1980 AND 2010 ORDER BY r.points DESC LIMIT 1
SELECT d.forename || ' ' || d.surname AS full_name FROM drivers d JOIN races r ON d.driverId = r.driverId JOIN circuits c ON r.circuitId = c.circuitId WHERE c.name = 'Marina Bay Street Circuit' AND r.year = 2008 AND r.round = 3 AND d.driverId IN ( SELECT q.driverId FROM qualifying q WHERE q.raceId = r.raceId ORDER BY q.position LIMIT 1 )
SELECT d.forename || ' ' || d.surname AS full_name, d.nationality, r.name AS first_race_name FROM drivers d JOIN races r ON d.driverId = ( SELECT MIN(r2.driverId) FROM results r2 WHERE r2.driverId = d.driverId ) JOIN races r2 ON r2.driverId = d.driverId WHERE d.dob = ( SELECT MIN(d2.dob) FROM drivers d2 ) GROUP BY d.driverId
SELECT COUNT(*) AS accident_count FROM results WHERE raceId = ( SELECT raceId FROM races WHERE name = 'Canadian Grand Prix' ) AND statusId = ( SELECT statusId FROM status WHERE status = 'Accident' ) GROUP BY driverId ORDER BY accident_count DESC LIMIT 1
SELECT d.forename, d.surname FROM drivers d JOIN results r ON d.driverId = r.driverId JOIN circuits c ON r.circuitId = c.circuitId WHERE r.fastestLap IS NOT NULL ORDER BY r.fastestLap ASC LIMIT 20
SELECT c.name, c.alt, MAX(l.milliseconds) AS fastest_lap_time FROM circuits c JOIN races r ON c.circuitId = r.circuitId JOIN lapTimes l ON r.raceId = l.raceId WHERE c.country = 'Italy' GROUP BY c.circuitId ORDER BY fastest_lap_time ASC
SELECT COUNT(*) FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'Super Strength' AND s.height_cm > 200
SELECT COUNT(*) FROM superhero hp JOIN colour c ON hp.eye_colour_id = c.id JOIN hero_power hpo ON hp.id = hpo.hero_id JOIN superpower sp ON hpo.power_id = sp.id WHERE c.colour = 'blue' AND sp.power_name = 'Agility'
SELECT s.superhero_name FROM superhero s JOIN colour c1 ON s.eye_colour_id = c1.id JOIN colour c2 ON s.hair_colour_id = c2.id WHERE c1.colour = 'blue' AND c2.colour = 'blond'
SELECT s.superhero_name, s.height_cm FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE p.publisher_name = 'Marvel Comics' ORDER BY s.height_cm DESC
SELECT c.colour, COUNT(*) AS count FROM superhero s JOIN colour c ON s.eye_colour_id = c.id JOIN publisher p ON s.publisher_id = p.id WHERE p.publisher_name = 'Marvel Comics' GROUP BY c.colour ORDER BY count DESC
SELECT s.superhero_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE p.publisher_name = 'Marvel Comics' AND sp.power_name = 'Super Strength'
SELECT p.publisher_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id ORDER BY s.weight_kg ASC LIMIT 1
SELECT COUNT(*) FROM superhero s JOIN colour c ON s.eye_colour_id = c.id JOIN publisher p ON s.publisher_id = p.id WHERE c.colour = 'gold' AND p.publisher_name = 'Marvel Comics'
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'intelligence' ORDER BY ha.attribute_value ASC LIMIT 1
SELECT r.race FROM superhero s JOIN race r ON s.race_id = r.id WHERE s.superhero_name = 'Copycat'
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'durability' AND ha.attribute_value < 50
SELECT s.superhero_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'death touch'
SELECT COUNT(*) FROM superhero s JOIN gender g ON s.gender_id = g.id JOIN hero_attribute ha ON s.id = ha.hero_id WHERE g.gender = 'female' AND ha.attribute_value = 100
SELECT 100.0 * COUNT(*) / (SELECT COUNT(*) FROM superhero) AS percentage, COUNT(*) AS count, (SELECT COUNT(*) FROM superhero WHERE alignment_id = (SELECT id FROM alignment WHERE alignment = 'self-interest') AND publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')) AS marvel_count FROM superhero WHERE alignment_id = (SELECT id FROM alignment WHERE alignment = 'self-interest')
SELECT (SELECT COUNT(*) FROM superhero s1 JOIN publisher p1 ON s1.publisher_id = p1.id WHERE p1.publisher_name = 'DC Comics') - (SELECT COUNT(*) FROM superhero s2 JOIN publisher p2 ON s2.publisher_id = p2.id WHERE p2.publisher_name = 'Marvel Comics') AS difference
SELECT publisher_id FROM superhero WHERE superhero_name = 'Star Trek'
SELECT COUNT(*) FROM superhero WHERE full_name IS NULL
SELECT AVG(h.weight_kg) FROM superhero h JOIN gender g ON h.gender_id = g.id WHERE g.gender = 'female'
SELECT sp.power_name FROM superpower sp JOIN hero_power hp ON sp.id = hp.power_id JOIN superhero s ON hp.hero_id = s.id JOIN gender g ON s.gender_id = g.id WHERE g.gender = 'Male' LIMIT 5
SELECT s.superhero_name FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE s.height_cm BETWEEN 170 AND 190 AND c.colour IS NULL
SELECT c.colour FROM superhero s JOIN colour c ON s.hair_colour_id = c.id JOIN race r ON s.race_id = r.id WHERE r.race = 'human' AND s.height_cm = 185
SELECT CAST(SUM(CASE WHEN p.publisher_name = 'Marvel Comics' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE s.height_cm BETWEEN 150 AND 180
SELECT s.superhero_name FROM superhero s JOIN gender g ON s.gender_id = g.id WHERE g.gender = 'male' AND s.weight_kg > ( SELECT AVG(weight_kg) * 0.79 FROM superhero )
SELECT sp.power_name FROM superpower sp JOIN hero_power hp ON sp.id = hp.power_id WHERE hp.hero_id = 1
SELECT COUNT(*) FROM hero_power JOIN superpower ON hero_power.power_id = superpower.id WHERE superpower.power_name = 'stealth'
SELECT s.full_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'strength' ORDER BY ha.attribute_value DESC LIMIT 1
SELECT s.superhero_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE p.publisher_name = 'Dark Horse Comics' AND a.attribute_name = 'durability' ORDER BY ha.attribute_value DESC LIMIT 1
SELECT c1.colour AS eye_colour, c2.colour AS hair_colour, c3.colour AS skin_colour FROM superhero s JOIN colour c1 ON s.eye_colour_id = c1.id JOIN colour c2 ON s.hair_colour_id = c2.id JOIN colour c3 ON s.skin_colour_id = c3.id JOIN gender g ON s.gender_id = g.id JOIN publisher p ON s.publisher_id = p.id WHERE g.gender = 'female' AND p.publisher_name = 'Dark Horse Comics'
SELECT s.superhero_name, p.publisher_name FROM superhero s JOIN colour c1 ON s.eye_colour_id = c1.id JOIN colour c2 ON s.hair_colour_id = c2.id JOIN colour c3 ON s.skin_colour_id = c3.id JOIN publisher p ON s.publisher_id = p.id WHERE c1.colour = c2.colour AND c2.colour = c3.colour
SELECT CAST(SUM(CASE WHEN s.eye_colour_id = (SELECT id FROM colour WHERE colour = 'blue') THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM superhero s JOIN gender g ON s.gender_id = g.id WHERE g.gender = 'female'
SELECT COUNT(*) FROM hero_power WHERE hero_id = (SELECT id FROM superhero WHERE superhero_name = 'Amazo')
SELECT s.height_cm FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE c.colour = 'amber'
SELECT s.superhero_name FROM superhero s JOIN colour c1 ON s.eye_colour_id = c1.id JOIN colour c2 ON s.hair_colour_id = c2.id WHERE c1.colour = 'black' AND c2.colour = 'black'
SELECT s.superhero_name FROM superhero s JOIN alignment a ON s.alignment_id = a.id WHERE a.alignment = 'neutral'
SELECT COUNT(*) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength') AND attribute_value = (SELECT MAX(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength'))
SELECT CAST(SUM(CASE WHEN s.gender_id = (SELECT id FROM gender WHERE gender = 'Female') THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE p.publisher_name = 'Marvel Comics'
SELECT (SELECT weight_kg FROM superhero WHERE full_name = 'Emil Blonsky') - (SELECT weight_kg FROM superhero WHERE full_name = 'Charles Chandler') AS weight_difference
SELECT AVG(height_cm) FROM superhero
SELECT sp.power_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE s.superhero_name = 'Abomination'
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'speed' ORDER BY ha.attribute_value DESC LIMIT 1
SELECT a.attribute_name, ha.attribute_value FROM hero_attribute ha JOIN attribute a ON ha.attribute_id = a.id WHERE ha.hero_id = (SELECT id FROM superhero WHERE superhero_name = '3-D Man')
SELECT superhero_name FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = 'Blue') AND hair_colour_id = (SELECT id FROM colour WHERE colour = 'Brown')
SELECT DISTINCT p.publisher_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE s.superhero_name IN ('Hawkman', 'Karate Kid', 'Speedy')
SELECT CAST(SUM(CASE WHEN s.eye_colour_id = (SELECT id FROM colour WHERE colour = 'blue') THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM superhero s
SELECT CAST(SUM(CASE WHEN g.gender = 'male' THEN 1 ELSE 0 END) AS REAL) * 1.0 / SUM(CASE WHEN g.gender = 'female' THEN 1 ELSE 0 END) AS ratio FROM superhero s JOIN gender g ON s.gender_id = g.id
SELECT c.colour FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE s.full_name = 'Karen Beecher-Duncan'
SELECT (SELECT COUNT(*) FROM superhero s1 JOIN colour c1 ON s1.eye_colour_id = c1.id WHERE c1.colour = 'blue') - (SELECT COUNT(*) FROM superhero s2 WHERE s2.eye_colour_id IS NULL) AS difference
SELECT COUNT(*) FROM superhero s JOIN colour c ON s.skin_colour_id = c.id JOIN alignment a ON s.alignment_id = a.id WHERE c.colour = 'green' AND a.alignment = 'villain'
SELECT superhero_name FROM superhero JOIN hero_power ON superhero.id = hero_power.hero_id JOIN superpower ON hero_power.power_id = superpower.id WHERE superpower.power_name = 'wind' ORDER BY superhero_name
SELECT g.gender FROM superhero s JOIN gender g ON s.gender_id = g.id JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'Phoenix Force'
SELECT (SELECT COUNT(*) FROM superhero s1 JOIN publisher p1 ON s1.publisher_id = p1.id WHERE p1.publisher_name = 'DC') - (SELECT COUNT(*) FROM superhero s2 JOIN publisher p2 ON s2.publisher_id = p2.id WHERE p2.publisher_name = 'Marvel Comics') AS difference
SELECT DisplayName, Reputation FROM users WHERE DisplayName IN ('Harlan', 'Jarrod Dixon') ORDER BY Reputation DESC LIMIT 1
SELECT DisplayName FROM users WHERE strftime('%Y', CreationDate) = '2011'
SELECT COUNT(*) FROM users WHERE LastAccessDate > '2014-09-01'
SELECT u.DisplayName FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Title = 'Eliciting priors from experts'
SELECT COUNT(*) FROM posts WHERE OwnerDisplayName = 'csgillespie'
SELECT p.LastEditorDisplayName FROM posts p WHERE p.Title = 'Examples for teaching: Correlation does not mean causation'
SELECT COUNT(*) FROM posts WHERE OwnerUserId IN (SELECT Id FROM users WHERE Age > 19) AND Score > 19
SELECT Body FROM posts WHERE Id = (SELECT ExcerptPostId FROM tags WHERE TagName = 'bayesian')
SELECT AVG(p.Score) FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'csgillespie'
SELECT CAST(SUM(CASE WHEN u.Age > 65 THEN 1 ELSE 0 END) AS FLOAT) * 100.0 / COUNT(*) AS percentage FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Score > 5
SELECT p.FavoriteCount FROM posts p JOIN comments c ON p.Id = c.PostId WHERE c.UserId = 3025 AND c.CreationDate = '2014-04-23 20:29:39'
SELECT p.Score, p.ViewCount, p.AnswerCount, p.CommentCount, p.FavoriteCount FROM posts p JOIN comments c ON p.Id = c.PostId WHERE c.UserId = 23853 AND c.CreationDate >= '2013-07-12 09:08:18' AND c.CreationDate < '2013-07-12 09:09:18'
SELECT COUNT(*) FROM posts WHERE OwnerDisplayName = 'Tiago Pasqualini'
SELECT u.DisplayName FROM votes v JOIN users u ON v.UserId = u.Id WHERE v.Id = 6347
SELECT CAST((SELECT COUNT(*) FROM posts WHERE OwnerUserId = 24) AS FLOAT) / (SELECT COUNT(*) FROM votes WHERE UserId = 24) AS ratio FROM dual
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT u.DisplayName FROM comments c JOIN users u ON c.UserId = u.Id WHERE c.Text = 'thank you user93!'
SELECT u.DisplayName, u.Reputation FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Title = 'Understanding what Dassault iSight is doing?'
SELECT u.DisplayName FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Title = 'Open source tools for visualizing multi-dimensional data?'
SELECT c.* FROM comments c JOIN posts p ON c.PostId = p.Id JOIN postHistory ph ON p.Id = ph.PostId WHERE p.Title = 'Why square the difference instead of taking the absolute value in standard deviation?' AND ph.PostHistoryTypeId = 2 AND c.UserId = ph.UserId
SELECT u.DisplayName FROM users u JOIN posts p ON u.Id = p.OwnerUserId JOIN votes v ON p.Id = v.PostId WHERE v.BountyAmount = 50 AND p.Title LIKE '%variance%'
SELECT p.Title, p.Comment, AVG(p.ViewCount) AS AverageViewCount FROM posts p WHERE p.Tags LIKE '%humor%' GROUP BY p.Id, p.Title, p.Comment
SELECT COUNT(*) FROM badges GROUP BY UserId HAVING COUNT(*) > 5
SELECT u.DisplayName FROM users u JOIN postHistory ph ON u.Id = ph.UserId JOIN posts p ON ph.PostId = p.Id GROUP BY u.Id, p.Id HAVING COUNT(ph.Id) = 1 AND p.ViewCount >= 1000
SELECT 100.0 * ( (SELECT COUNT(*) FROM badges WHERE UserId IN (SELECT Id FROM users WHERE Age >= 18 AND Age <= 25) AND Date >= '2010-01-01' AND Date < '2011-01-01') - (SELECT COUNT(*) FROM badges WHERE UserId IN (SELECT Id FROM users WHERE Age >= 18 AND Age <= 25) AND Date >= '2011-01-01' AND Date < '2012-01-01') ) / NULLIF( (SELECT COUNT(*) FROM badges WHERE UserId IN (SELECT Id FROM users WHERE Age >= 18 AND Age <= 25) AND Date >= '2011-01-01' AND Date < '2012-01-01') , 0 ) AS percentage_difference FROM badges WHERE 1=0
SELECT AVG(v.BountyAmount) AS avg_up_votes, AVG(u.Age) AS avg_user_age FROM users u JOIN ( SELECT UserId, COUNT(*) AS post_count FROM posts GROUP BY UserId HAVING COUNT(*) > 10 ) p ON u.Id = p.UserId JOIN votes v ON u.Id = v.UserId AND v.VoteTypeId = 5
SELECT CAST(SUM(CASE WHEN v.CreationDate >= '2010-01-01' AND v.CreationDate < '2011-01-01' THEN 1 ELSE 0 END) AS FLOAT) / SUM(CASE WHEN v.CreationDate >= '2011-01-01' AND v.CreationDate < '2012-01-01' THEN 1 ELSE 0 END) AS ratio FROM votes v
SELECT p.Id FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'slashnick' ORDER BY p.AnswerCount DESC LIMIT 1
SELECT p1.Title AS Harvey_Motulsky_Post, p2.Title AS Noah_Snyder_Post, p1.Score AS Harvey_Score, p2.Score AS Noah_Score FROM posts p1 JOIN posts p2 ON p1.OwnerDisplayName = 'Harvey Motulsky' AND p2.OwnerDisplayName = 'Noah Snyder' WHERE p1.Id = p2.Id
SELECT DISTINCT t.TagName FROM posts p JOIN tags t ON p.Tags LIKE '%' || t.TagName || '%' JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'Mark Meckes' AND p.CommentCount = 0
SELECT CAST(SUM(CASE WHEN p.Tags LIKE '%R%' THEN 1 ELSE 0 END) AS FLOAT) * 100.0 / COUNT(*) AS percentage FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'Community'
SELECT SUM(p1.ViewCount) - SUM(p2.ViewCount) AS view_difference FROM posts p1 JOIN posts p2 ON p1.OwnerDisplayName = 'Mornington' AND p2.OwnerDisplayName = 'Amos'
SELECT AVG(CAST(COUNT(*) AS REAL) / 12.0) AS avg_monthly_links FROM ( SELECT p.Year , COUNT(*) AS monthly_count FROM posts p JOIN postLinks pl ON p.Id = pl.PostId WHERE p.AnswerCount <= 2 AND strftime('%Y', pl.CreationDate) = '2010' GROUP BY strftime('%Y-%m', pl.CreationDate) ) AS monthly_counts
SELECT MIN(v.CreationDate) AS FirstVoteDate FROM votes v JOIN users u ON v.UserId = u.Id WHERE u.DisplayName = 'chl'
SELECT u.DisplayName FROM badges b JOIN users u ON b.UserId = u.Id WHERE b.Name = 'Autobiographer' ORDER BY b.Date ASC LIMIT 1
SELECT COUNT(*) FROM users u INNER JOIN posts p ON u.Id = p.OwnerUserId WHERE u.Location = 'United Kingdom' AND p.FavoriteCount >= 4
SELECT Id, Title FROM posts WHERE OwnerDisplayName = 'Harvey Motulsky' ORDER BY ViewCount DESC LIMIT 1
SELECT p.Id, p.OwnerDisplayName FROM posts p WHERE p.CreationDate >= '2010-01-01' AND p.CreationDate < '2011-01-01' ORDER BY p.Score DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN u.Reputation > 1000 THEN 1 ELSE 0 END) AS FLOAT) * 100.0 / COUNT(*) AS percentage FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.CreationDate >= '2011-01-01' AND p.CreationDate < '2012-01-01'
SELECT SUM(p.ViewCount) AS total_views, u.DisplayName AS last_poster FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Title = 'Computer Game Datasets' GROUP BY p.Id, u.DisplayName
SELECT COUNT(*) FROM comments WHERE PostId = (SELECT Id FROM posts ORDER BY Score DESC LIMIT 1)
SELECT c.Text, c.UserDisplayName FROM comments c JOIN posts p ON c.PostId = p.Id WHERE p.Title = 'Analysing wind data with R' ORDER BY c.CreationDate DESC LIMIT 10
WITH MostInfluentialUser AS ( SELECT Id FROM users ORDER BY Reputation DESC LIMIT 1 ), UserPosts AS ( SELECT p.Id, p.Score FROM posts p INNER JOIN MostInfluentialUser m ON p.OwnerUserId = m.Id ), ScoreStats AS ( SELECT COUNT(*) AS TotalPosts, SUM(CASE WHEN Score > 50 THEN 1 ELSE 0 END) AS HighScorePosts FROM UserPosts ) SELECT CAST(HighScorePosts AS REAL) * 100.0 / TotalPosts AS Percentage FROM ScoreStats
SELECT ExcerptPostId, WikiPostId FROM tags WHERE TagName = 'sample'
SELECT u.Reputation, u.UpVotes FROM users u JOIN comments c ON u.Id = c.UserId WHERE c.Text = 'fine, you win :)'
SELECT c.Text, c.Score FROM comments c JOIN posts p ON c.PostId = p.Id WHERE p.ViewCount BETWEEN 100 AND 150 ORDER BY c.Score DESC LIMIT 1
SELECT COUNT(*) FROM comments WHERE PostId IN (SELECT Id FROM posts WHERE CommentCount = 1) AND Score = 0
SELECT CAST(SUM(CASE WHEN u.UpVotes = 0 THEN 1 ELSE 0 END) AS FLOAT) * 100.0 / COUNT(*) AS percentage FROM comments c JOIN users u ON c.UserId = u.Id WHERE c.Score BETWEEN 5 AND 10
SELECT c.* FROM cards c WHERE c.hasFoil = 1
SELECT c.* FROM cards c WHERE c.borderColor IS NULL AND c.hasFoil = 0
SELECT c.name FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE c.rarity = 'mythic' AND l.format = 'gladiator' AND l.status = 'banned'
SELECT l.status FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE c.type = 'Artifact' AND c.layout != 'Double-Faced' AND c.layout != 'Double-Faced Meld' AND l.format = 'Vintage'
SELECT c.id, c.artist FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE c.power IS NULL AND l.format = 'Commander' AND l.status = 'Legal'
SELECT c.name, r.text, c.watermark, c.scryfallIllustrationId FROM cards c JOIN rulings r ON c.uuid = r.uuid WHERE c.artist = 'Stephen Daniel'
SELECT c.name, c.artist, c.isPromo FROM cards c JOIN rulings r ON c.uuid = r.uuid GROUP BY c.uuid ORDER BY COUNT(*) DESC LIMIT 1
SELECT CAST(COUNT(*) AS FLOAT) * 100.0 / (SELECT COUNT(*) FROM cards) AS percentage FROM foreign_data WHERE language = 'Chinese Simplified'
SELECT COUNT(*) FROM cards WHERE power = '∞'
SELECT "borderColor" FROM "cards" WHERE "name" = 'Ancestor''s Chosen'
SELECT r.text FROM rulings r JOIN cards c ON r.uuid = c.uuid WHERE c.name = 'Benalish Knight'
SELECT CAST(SUM(CASE WHEN isTextless = 1 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM cards
SELECT CAST(SUM(CASE WHEN fd.language = 'French' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid WHERE c.isStorySpotlight = 1
SELECT COUNT(*) FROM cards WHERE originalType = 'Summon - Angel' AND subtypes != 'Angel'
SELECT id FROM cards WHERE duelDeck = 'Duel Deck A'
SELECT COUNT(*) FROM cards WHERE availability = 'Banned' AND borderColor = 'W'
SELECT c.name FROM cards c JOIN set_translations st ON c.setCode = st.setCode WHERE c.layout = 'artifact' AND c.colors = 'B' AND st.language != 'en'
SELECT mana_cost FROM cards WHERE layout = 'normal' AND frame_version = '2003' AND border_color = 'black' AND availability LIKE '%paper%' AND availability LIKE '%mtgo%'
SELECT COUNT(*) * 100.0 / COUNT(CASE WHEN isTextless = 1 THEN 1 END) AS percentage, id FROM cards WHERE isStorySpotlight = 1 GROUP BY id
SELECT COUNT(*) FROM set_translations st JOIN sets s ON st.setCode = s.code WHERE st.language = 'Brazilian Portuguese' AND s.block IS NOT NULL
SELECT DISTINCT c.type FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid WHERE fd.language = 'German'
SELECT COUNT(*) FROM cards WHERE power = 'unknown' AND text LIKE '%triggered%'
SELECT COUNT(*) FROM cards c JOIN rulings r ON c.uuid = r.uuid WHERE r.text = 'This is a triggered mana ability.' AND c.layout != 'double' AND c.layout != 'split' AND c.layout != 'meld' AND c.layout != 'reversal'
SELECT f.name FROM cards c JOIN foreign_data f ON c.uuid = f.uuid WHERE c.artist = 'Matthew D. Wilson' AND c.layout = 'Normal' AND c.borderColor = 'Black' AND f.language = 'French' AND c.type = 'Creature'
SELECT st.language FROM set_translations st JOIN sets s ON st.setCode = s.code WHERE s.block = 'Ravnica' AND s.totalSetSize = 180
SELECT CAST(SUM(CASE WHEN hasContentWarning = 0 THEN 1 ELSE 0 END) AS FLOAT) * 100.0 / COUNT(*) AS percentage FROM cards WHERE availability = 'commander' AND hasContentWarning IS NOT NULL
SELECT CAST(SUM(CASE WHEN c.power IS NULL THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid WHERE c.power IS NULL AND fd.language = 'French'
SELECT fd.language FROM foreign_data fd JOIN cards c ON fd.uuid = c.uuid WHERE c.multiverseId = '149934'
SELECT CAST(COUNT(*) AS REAL) * 100.0 / (SELECT COUNT(*) FROM cards) AS proportion FROM cards WHERE layout != 'normal'
SELECT DISTINCT st.language FROM set_translations st JOIN sets s ON st.setCode = s.code WHERE s.name = 'Archenemy' AND s.code = 'ARC'
SELECT fd.language FROM foreign_data fd JOIN cards c ON fd.uuid = c.uuid WHERE c.name = 'A Pedra Fellwar'
SELECT name, convertedManaCost FROM cards WHERE name IN ('Serra Angel', 'Shrine Keeper') ORDER BY convertedManaCost DESC LIMIT 1
SELECT st.translation FROM set_translations st JOIN sets s ON st.setCode = s.code JOIN cards c ON c.setCode = s.code WHERE c.name = 'Ancestor''s Chosen' AND st.language = 'Italian'
SELECT COUNT(*) FROM set_translations WHERE setCode IN (SELECT setCode FROM cards WHERE name = 'Ancestor''s Chosen') AND language = 'ko'
SELECT COUNT(*) FROM cards WHERE setCode IN (SELECT code FROM sets WHERE name = 'Hauptset Zehnte Edition') AND artist = 'Adam Rex'
SELECT st.translation FROM set_translations st JOIN sets s ON st.setCode = s.code WHERE s.name = 'Eighth Edition' AND st.language = 'Simplified Chinese'
SELECT COUNT(*) FROM cards WHERE name = 'Angel of Mercy' AND isOnlineOnly = 1
SELECT COUNT(*) FROM sets WHERE block = 'Ice Age' AND EXISTS (SELECT 1 FROM set_translations WHERE set_translations.setCode = sets.code AND set_translations.language = 'Italian')
SELECT * FROM cards WHERE name = 'Adarkar Valkyrie'
SELECT COUNT(*) FROM sets WHERE type = 'set' AND baseSetSize < 100 AND EXISTS (SELECT 1 FROM set_translations WHERE set_translations.setCode = sets.code AND set_translations.language = 'Italian')
SELECT DISTINCT artist FROM cards WHERE setCode IN ('Coldsnap', 'Jeremy Jarvis', 'Chippy')
SELECT COUNT(*) FROM cards WHERE convertedManaCost > 5 AND setCode = 'Coldsnap' AND power = 'Unknown'
SELECT f.flavorText FROM foreign_data f JOIN cards c ON f.uuid = c.uuid WHERE c.name = 'Ancestor''s Chosen' AND f.language = 'Italian'
SELECT r.text FROM rulings r JOIN cards c ON r.uuid = c.uuid JOIN sets s ON c.setCode = s.code JOIN set_translations st ON s.code = st.setCode AND st.language = 'Italian' WHERE s.code = 'Coldsnap'
SELECT f.name FROM foreign_data f JOIN cards c ON f.uuid = c.uuid JOIN sets s ON c.setCode = s.code WHERE s.name = 'Coldsnap' AND f.language = 'Italian' ORDER BY c.convertedManaCost DESC LIMIT 1
SELECT CAST(COUNT(*) AS FLOAT) * 100.0 / (SELECT COUNT(*) FROM cards WHERE setCode = 'Coldsnap') AS percentage FROM cards WHERE setCode = 'Coldsnap' AND convertedManaCost = 7
SELECT CAST(COUNT(*) AS FLOAT) * 100.0 / (SELECT COUNT(*) FROM cards WHERE setCode = 'Coldsnap') AS percentage FROM cards WHERE setCode = 'Coldsnap' AND power IS NOT NULL AND power != '' AND power != '0' AND power > '10'
SELECT l.format, c.name FROM legalities l JOIN cards c ON l.uuid = c.uuid WHERE l.status = 'banned' GROUP BY l.format, c.name ORDER BY l.format, c.name
SELECT c.name, l.format FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE c.edhrecRank = 1
SELECT c.name, l.format FROM cards c JOIN legalities l ON c.uuid = l.uuid JOIN sets s ON c.setCode = s.code WHERE s.name = 'Hour of Devastation'
SELECT s.name FROM sets s JOIN set_translations st1 ON s.code = st1.setCode AND st1.language = 'ko' LEFT JOIN set_translations st2 ON s.code = st2.setCode AND st2.language = 'ja' WHERE st2.id IS NULL
SELECT DISTINCT c.frameVersion AS frame_style, c.name AS card_name, l.format, l.status FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid JOIN legalities l ON c.uuid = l.uuid WHERE c.artist = 'Allen Williams' AND l.status = 'Banned'
SELECT bond_type, COUNT(*) as count FROM bond GROUP BY bond_type ORDER BY count DESC LIMIT 1
SELECT AVG(oxygen_count) FROM ( SELECT a.molecule_id, COUNT(*) AS oxygen_count FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE a.element = 'O' AND b.bond_type = 'single' GROUP BY a.molecule_id )
SELECT AVG(COUNT(b.bond_type)) FROM connected c JOIN bond b ON c.bond_id = b.bond_id JOIN atom a1 ON c.atom_id = a1.atom_id JOIN atom a2 ON c.atom_id2 = a2.atom_id JOIN molecule m1 ON a1.molecule_id = m1.molecule_id JOIN molecule m2 ON a2.molecule_id = m2.molecule_id WHERE m1.label LIKE '%carcinogenic%' AND b.bond_type = 'single' AND m1.molecule_id = m2.molecule_id GROUP BY m1.molecule_id
SELECT m.molecule_id FROM molecule m JOIN bond b ON m.molecule_id = b.molecule_id WHERE b.bond_type = 'triple' AND m.label LIKE '%carcinogenic%'
SELECT 100.0 * COUNT(CASE WHEN a.element = 'C' THEN 1 END) / COUNT(*) AS carbon_percentage FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE b.bond_type = 'double'
SELECT DISTINCT a.element FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE b.molecule_id = 'TR004_8_9'
SELECT DISTINCT a.element FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE b.bond_type = 'double'
SELECT label FROM molecule WHERE molecule_id IN ( SELECT molecule_id FROM atom WHERE element = 'H' ) GROUP BY label ORDER BY COUNT(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id IN (SELECT molecule_id FROM molecule WHERE label != 'carcinogenic') GROUP BY element ORDER BY COUNT(*) ASC LIMIT 1
SELECT bond_type FROM bond JOIN connected ON bond.bond_id = connected.bond_id WHERE connected.atom_id = 'TR004_8' AND connected.atom_id2 = 'TR004_20'
SELECT COUNT(*) FROM atom JOIN connected ON atom.atom_id = connected.atom_id JOIN atom a2 ON connected.atom_id2 = a2.atom_id JOIN bond ON connected.bond_id = bond.bond_id WHERE atom.element = 'I' AND a2.element = 'S' AND bond.bond_type = 'single'
SELECT 100.0 * (SELECT COUNT(*) FROM molecule m1 WHERE m1.label LIKE '%carcinogenic%' AND NOT EXISTS (SELECT 1 FROM atom a WHERE a.molecule_id = m1.molecule_id AND a.element = 'F')) / (SELECT COUNT(*) FROM molecule m2 WHERE m2.label LIKE '%carcinogenic%') AS percentage FROM molecule WHERE label LIKE '%carcinogenic%'
SELECT 100.0 * COUNT(CASE WHEN b.bond_type = 'triple' THEN 1 END) / COUNT(*) AS percentage FROM bond b JOIN molecule m ON b.molecule_id = m.molecule_id WHERE m.label LIKE '%carcinogenic%'
SELECT element FROM atom WHERE molecule_id = 'TR000' ORDER BY element LIMIT 3
SELECT ROUND(100.0 * (SELECT COUNT(*) FROM connected c2 JOIN bond b2 ON c2.bond_id = b2.bond_id WHERE c2.atom_id2 IN (SELECT atom_id FROM connected c WHERE c.atom_id2 = 'TR008') AND b2.bond_type = 'double') / (SELECT COUNT(*) FROM connected c WHERE c.atom_id2 = 'TR008'), 5) AS percentage FROM molecule WHERE label = 'TR008'
SELECT ROUND(CAST(SUM(CASE WHEN m.label LIKE '%carcinogenic%' THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*) * 100, 3) FROM molecule m
SELECT ROUND(CAST(SUM(CASE WHEN a.element = 'H' THEN 1 ELSE 0 END) AS FLOAT) * 100.0 / COUNT(*), 4) FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.label = 'TR206'
SELECT a.element, m.label FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.molecule_id = 'TR060'
SELECT bond_type, COUNT(*) as count, CASE WHEN COUNT(*) = (SELECT MAX(cnt) FROM (SELECT COUNT(*) as cnt FROM connected c2 JOIN bond b2 ON c2.bond_id = b2.bond_id WHERE b2.molecule_id = 'TR010' GROUP BY b2.bond_type)) THEN 'majority' ELSE 'not majority' END as status FROM connected c JOIN bond b ON c.bond_id = b.bond_id WHERE c.molecule_id = 'TR010' GROUP BY bond_type
SELECT m.label FROM molecule m JOIN atom a1 ON m.molecule_id = a1.molecule_id JOIN atom a2 ON m.molecule_id = a2.molecule_id JOIN connected c ON a1.atom_id = c.atom_id AND a2.atom_id = c.atom_id2 JOIN bond b ON c.bond_id = b.bond_id WHERE b.bond_type = 'single' AND m.label NOT LIKE '%carcinogenic%' ORDER BY m.label LIMIT 3
SELECT COUNT(*) FROM connected WHERE atom_id = '12' AND atom_id2 IN (SELECT atom_id FROM atom WHERE molecule_id = 'TR009') OR atom_id IN (SELECT atom_id FROM atom WHERE molecule_id = 'TR009') AND atom_id2 = '12'
SELECT b.bond_type, c.atom_id, c.atom_id2 FROM bond b JOIN connected c ON b.bond_id = c.bond_id JOIN molecule m ON b.molecule_id = m.molecule_id WHERE m.label = 'TR001_6_9'
SELECT COUNT(*) FROM connected WHERE atom_id = '19'
SELECT DISTINCT a.element FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.label = 'TR004'
SELECT DISTINCT m.label FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE a.atom_id BETWEEN '21' AND '25' AND m.label LIKE '%carcinogenic%'
SELECT DISTINCT b.bond_id, b.bond_type FROM bond b JOIN connected c1 ON b.bond_id = c1.bond_id JOIN atom a1 ON c1.atom_id = a1.atom_id JOIN connected c2 ON b.bond_id = c2.bond_id JOIN atom a2 ON c2.atom_id2 = a2.atom_id WHERE (a1.element = 'P' AND a2.element = 'N') OR (a1.element = 'N' AND a2.element = 'P')
SELECT m.label FROM molecule m JOIN bond b ON m.molecule_id = b.molecule_id WHERE b.bond_type = 'double' GROUP BY m.molecule_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(COUNT(b.bond_id)) FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE a.element = 'iodine' GROUP BY a.atom_id
SELECT a.element FROM atom a WHERE a.atom_id NOT IN (SELECT atom_id FROM connected)
SELECT a.element FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE b.bond_type = 'triple' AND b.molecule_id = 'TR041'
SELECT a.element FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.label = 'TR144_8_19'
SELECT DISTINCT a.element FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE b.bond_type = 'triple'
SELECT ROUND(100.0 * (SELECT COUNT(*) FROM connected c1 JOIN bond b1 ON c1.bond_id = b1.bond_id WHERE b1.bond_type = 'single' AND c1.atom_id2 IN (SELECT atom_id FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.label LIKE '%carcinogenic%')) / (SELECT COUNT(*) FROM connected c2 JOIN bond b2 ON c2.bond_id = b2.bond_id WHERE b2.bond_type = 'single'), 5) AS percentage
SELECT SUM(a1.element_count) FROM ( SELECT atom.element, COUNT(*) as element_count FROM atom JOIN connected ON atom.atom_id = connected.atom_id JOIN bond ON connected.bond_id = bond.bond_id WHERE bond.bond_type = 'triple' AND atom.element IN ('phosphorus', 'bromine') GROUP BY atom.element )
SELECT 100.0 * SUM(CASE WHEN a.element = 'chlorine' THEN 1 ELSE 0 END) / COUNT(*) AS chlorine_percentage FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE b.bond_type = 'single'
SELECT a.element FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN atom a2 ON c.atom_id2 = a2.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE b.bond_id = 'TR001_10_11'
SELECT 100.0 * COUNT(CASE WHEN a.element = 'chlorine' THEN 1 END) / COUNT(*) AS percentage FROM molecule m JOIN atom a ON m.molecule_id = a.molecule_id WHERE m.label LIKE '%carcinogenic%'
SELECT molecule_id, COUNT(*) AS tally FROM atom WHERE element = 'toxicology' AND atom_id IN ( SELECT atom_id FROM connected WHERE atom_id2 IN ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM connected WHERE atom_id2 = ( SELECT atom_id FROM
SELECT CAST(SUM(CASE WHEN a.element = 'Hydrogen' THEN 1 ELSE 0 END) AS REAL) / COUNT(*) AS ratio, m.label FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE a.molecule_id = 'TR006' GROUP BY m.label
SELECT m.label FROM molecule m JOIN atom a ON m.molecule_id = a.molecule_id WHERE m.label NOT LIKE '%carcinogenic%' GROUP BY m.molecule_id HAVING COUNT(*) > 5
SELECT COUNT(*) FROM satscores JOIN schools ON satscores.cds = schools.CDSCode WHERE satscores.AvgScrMath > 400 AND schools.Virtual = 'Y'
SELECT "CDSCode" FROM frpm WHERE "Enrollment (K-12)" > 500
SELECT MAX(f."Percent (%) Eligible Free (Ages 5-17)") FROM frpm f JOIN satscores s ON f."CDSCode" = s.cds WHERE s."NumGE1500" / NULLIF(s."NumTstTakr", 0) > 0.3
SELECT s."CharterNum", s."School" AS school_name, AVG(sc."AvgScrWrite") AS avg_write_score FROM schools s JOIN satscores sc ON s."CDSCode" = sc."cds" WHERE sc."AvgScrWrite" > 499 GROUP BY s."CDSCode", s."CharterNum", s."School" ORDER BY avg_write_score DESC
SELECT s."School Name" AS school_name, s."Street" AS full_street_address FROM frpm f JOIN schools s ON f."CDSCode" = s."CDSCode" WHERE ABS(f."Enrollment (K-12)" - f."Enrollment (Ages 5-17)") > 30
SELECT s.sname FROM frpm f JOIN satscores sa ON f.CDSCode = sa.cds WHERE f."Percent (%) Eligible Free (K-12)" > 0.1 AND sa.NumGE1500 >= 1500
SELECT s.FundingType FROM schools s JOIN satscores sa ON s.CDSCode = sa.cds WHERE s.City = 'Riverside' AND sa.AvgScrMath > 400
SELECT s."School Name", s."Street", s."City", s."Zip", s."State" FROM frpm f JOIN schools s ON f."CDSCode" = s."CDSCode" WHERE s."School" LIKE '%High School%' AND s."County" = 'Monterey' AND f."Percent (%) Eligible FRPM (Ages 5-17)" > 800
SELECT s.sname, AVG(sa.AvgScrWrite) AS avg_write_score, s.Phone AS communication_number FROM schools s JOIN satscores sa ON s.CDSCode = sa.cds WHERE (s.OpenDate > '1991-12-31' OR s.ClosedDate < '2000-01-01') GROUP BY s.sname, s.Phone
SELECT s."School Name", s."DOCType" FROM "frpm" f JOIN "schools" s ON f."CDSCode" = s."CDSCode" WHERE s."FundingType" = 'Locally Funded' AND (f."Enrollment (K-12)" - f."Enrollment (Ages 5-17)") > ( SELECT AVG("Enrollment (K-12)" - "Enrollment (Ages 5-17)") FROM "frpm" WHERE "FundingType" = 'Locally Funded' )
SELECT SUM(free_rate) / COUNT(*) AS avg_free_rate FROM ( SELECT (free_count / enrollment) * 100 AS free_rate FROM frpm WHERE enrollment > 0 ORDER BY enrollment DESC LIMIT 10 ) AS top_10
SELECT FRPM."Percent (%) Eligible Free (K-12)" FROM frpm JOIN schools ON frpm."CDSCode" = schools."CDSCode" WHERE schools."SOCType" = '66' ORDER BY frpm."FRPM Count (K-12)" DESC LIMIT 5
SELECT s."Street", s."City", s."Zip", s."State" FROM schools s JOIN frpm f ON s."CDSCode" = f."CDSCode" ORDER BY f."Percent (%) Eligible FRPM (K-12)" ASC LIMIT 1
SELECT s.AdmFName1, s.AdmLName1 FROM schools s JOIN satscores sc ON s.CDSCode = sc.cds ORDER BY sc.NumGE1500 DESC LIMIT 1
SELECT AVG(s.NumTstTakr) FROM satscores s JOIN schools sc ON s.cds = sc.CDSCode WHERE sc.City = 'Fresno' AND sc.OpenDate >= '1980-01-01' AND sc.OpenDate <= '1980-12-31'
SELECT s.Phone FROM schools s JOIN satscores sc ON s.CDSCode = sc.cds WHERE sc.cname = 'Fresno Unified' ORDER BY sc.AvgScrRead ASC LIMIT 1
SELECT sname FROM satscores WHERE rtype = 'Virtual' AND cname IN ( SELECT cname FROM satscores WHERE rtype = 'Virtual' GROUP BY cname ORDER BY AVG(AvgScrRead) DESC LIMIT 5 )
SELECT sname, AVG(AvgScrWrite) AS avg_write_score FROM satscores WHERE cds IN ( SELECT CDSCode FROM schools WHERE AdmFName1 = 'Ricci' AND AdmLName1 = 'Ulrich' ) GROUP BY cds
SELECT s.State, f.Enrollment (K-12) FROM frpm f JOIN schools s ON f.CDSCode = s.CDSCode WHERE s.Magnet = 1 ORDER BY f.Enrollment (K-12) DESC LIMIT 1
SELECT COUNT(*) * 12.0 / COUNT(CASE WHEN "OpenDate" >= date('1980-01-01') AND "OpenDate" < date('1981-01-01') THEN 1 END) AS monthly_avg FROM frpm JOIN schools ON frpm."CDSCode" = schools."CDSCode" WHERE schools."County" = 'Alameda' AND schools."District" LIKE '%Elementary%' AND schools."OpenDate" >= date('1980-01-01') AND schools."OpenDate" < date('1981-01-01')
SELECT CAST(SUM(CASE WHEN "District Type" = 'Unified School District' THEN "Enrollment (K-12)" ELSE 0 END) AS REAL) / CAST(SUM(CASE WHEN "District Type" = 'Elementary School District' THEN "Enrollment (K-12)" ELSE 0 END) AS REAL) AS ratio FROM frpm WHERE "County Name" = 'Orange County' AND "District Type" IN ('Unified School District', 'Elementary School District')
SELECT s."Street" AS PostalStreetAddress, s."School" AS SchoolName FROM schools s JOIN satscores sc ON s."CDSCode" = sc."cds" ORDER BY sc."AvgScrMath" DESC LIMIT 1 OFFSET 6
SELECT COUNT(*) FROM frpm WHERE "County Name" = 'Los Angeles' AND "Charter School (Y/N)" = 0 AND "Percent (%) Eligible Free (K-12)" < 0.18
SELECT SUM(f."Enrollment (Ages 5-17)") AS total_enrollment FROM frpm f JOIN schools s ON f."CDSCode" = s."CDSCode" WHERE s."School" = 'State Special School' AND s."City" = 'Fremont' AND f."Academic Year" = '2014-15'
SELECT f.SchoolName, f."Percent (%) Eligible FRPM (Ages 5-17)" FROM frpm f JOIN schools s ON f.CDSCode = s.CDSCode WHERE s.County = 'Los Angeles' AND f."Low Grade" = 'K' AND f."High Grade" = '9'
SELECT County, COUNT(*) AS school_count FROM schools WHERE County IN ('San Diego', 'Santa Barbara') AND Virtual = 'Y' GROUP BY County ORDER BY school_count DESC LIMIT 1
SELECT "GSoffered" FROM "schools" ORDER BY "Longitude" DESC LIMIT 1
SELECT s.City, COUNT(f.CDSCode) AS school_count FROM schools s JOIN frpm f ON s.CDSCode = f.CDSCode WHERE s.Magnet = 1 AND s.GSoffered LIKE '%K%' AND s.GSoffered LIKE '%8%' GROUP BY s.City
SELECT f."District Code" FROM frpm f JOIN schools s ON f."CDSCode" = s."CDSCode" WHERE s."AdmFName1" = 'Alusine'
SELECT AdmEmail1, AdmEmail2, AdmEmail3 FROM schools WHERE County = 'San Bernardino' AND District = 'San Bernardino City Unified' AND OpenDate >= '2009-01-01' AND OpenDate <= '2010-12-31' AND SchoolType IN ('Intermediate/Middle School', 'Unified School')
SELECT COUNT(*) FROM account WHERE frequency = 'after transaction' AND district_id IN (SELECT district_id FROM district WHERE A2 = 'East Bohemia')
SELECT COUNT(*) FROM district WHERE A8 > 6000 AND A8 < 10000
SELECT COUNT(*) FROM client WHERE gender = 'male' AND district_id IN (SELECT district_id FROM district WHERE A2 = 'North Bohemia') AND A10 > 8000
SELECT MIN(a.amount) AS lowest_avg_salary, MAX(a.amount) AS highest_avg_salary, MAX(a.amount) - MIN(a.amount) AS gap FROM ( SELECT c.client_id, AVG(l.amount) AS amount FROM client c JOIN loan l ON c.client_id = ( SELECT disp.client_id FROM disp WHERE disp.account_id = l.account_id GROUP BY disp.client_id ) WHERE c.gender = 'female' GROUP BY c.client_id ) a
SELECT DISTINCT a.account_id FROM account a JOIN client c ON a.district_id = c.district_id JOIN district d ON c.district_id = d.district_id WHERE c.birth_date = ( SELECT MIN(birth_date) FROM client WHERE district_id = a.district_id ) AND d.A10 = ( SELECT MAX(A10) FROM district WHERE district_id = a.district_id )
SELECT account_id, frequency FROM account JOIN loan ON account.account_id = loan.account_id WHERE loan.status = 'approved' AND loan.date LIKE '1997%' ORDER BY loan.amount ASC LIMIT 1
SELECT account_id FROM loan WHERE duration > 12 AND status = 'approved' AND account_id IN ( SELECT account_id FROM account WHERE date LIKE '1993%' ) ORDER BY amount DESC LIMIT 1
SELECT COUNT(*) FROM client WHERE gender = 'female' AND birth_date < '1950-01-01' AND district_id = (SELECT district_id FROM district WHERE A2 = 'Sokolov')
SELECT d.A2 FROM client c JOIN district d ON c.district_id = d.district_id WHERE c.gender = 'female' AND c.birth_date = '1976-01-29'
SELECT CAST(SUM(CASE WHEN c.gender = 'male' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM client c JOIN district d ON c.district_id = d.district_id WHERE d.A2 = 'south Bohemia' AND d.A8 = (SELECT MAX(A8) FROM district WHERE A2 = 'south Bohemia')
SELECT (t2.balance - t1.balance) * 100.0 / t1.balance AS increase_rate FROM trans t1 JOIN trans t2 ON t1.account_id = t2.account_id WHERE t1.date = '1993-03-22' AND t2.date = '1998-12-27' AND t1.account_id IN ( SELECT account_id FROM loan WHERE date = '1993-07-05' ORDER BY loan_id LIMIT 1 )
SELECT 100.0 * SUM(CASE WHEN status = 'fully paid' THEN amount ELSE 0 END) / SUM(amount) AS percentage FROM loan
SELECT CAST(SUM(CASE WHEN status = 'running' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM loan WHERE amount < 100000
SELECT d.A12 FROM loan l JOIN account a ON l.account_id = a.account_id JOIN client c ON a.district_id = c.district_id JOIN district d ON c.district_id = d.district_id WHERE l.status = 'running' AND d.A12 > 0 AND d.A12 - d.A12 > 0
SELECT d.district_id, COUNT(a.account_id) AS female_account_holders FROM client c JOIN account a ON c.client_id = a.district_id JOIN district d ON c.district_id = d.district_id WHERE c.gender = 'female' GROUP BY d.district_id ORDER BY female_account_holders DESC LIMIT 9
SELECT COUNT(*) FROM loan JOIN account ON loan.account_id = account.account_id WHERE loan.date BETWEEN '1995-01-01' AND '1997-12-31' AND loan.amount >= 250000 AND account.frequency = 'monthly'
SELECT d.A2 FROM trans t JOIN district d ON t.account_id = (SELECT account_id FROM disp WHERE disp_id = t.account_id AND type != 'credit_card') WHERE t.type = 'withdrawal' AND t.date >= '1996-01-01' AND t.date < '1996-02-01' GROUP BY d.A2 ORDER BY SUM(t.amount) DESC LIMIT 10
SELECT COUNT(*) FROM loan WHERE status = 'running' AND account_id IN (SELECT account_id FROM disp WHERE disp_id IN (SELECT disp_id FROM disp WHERE type = 'Branch' AND disp_id = 1))
SELECT COUNT(*) FROM client WHERE gender = 'male' AND district_id = (SELECT district_id FROM district WHERE A8 = (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX(A8) FROM district WHERE A8 < (SELECT MAX
SELECT DISTINCT t.account_id FROM trans t JOIN card c ON t.account_id = c.disp_id WHERE t.type = 'credit' AND t.amount < ( SELECT AVG(t2.amount) FROM trans t2 JOIN card c2 ON t2.account_id = c2.disp_id WHERE t2.type = 'credit' AND strftime('%Y', t2.date) = '1998' ) AND strftime('%Y', t.date) = '1998'
SELECT DISTINCT c.type FROM card c JOIN account a ON c.disp_id = a.account_id JOIN district d ON a.district_id = d.district_id WHERE c.type NOT IN ('mortgage', 'car') AND d.A10 > 8000 AND d.A10 <= 9000
SELECT AVG(d.A8) FROM district d JOIN account a ON d.district_id = a.district_id WHERE d.A8 > 4000 AND a.date >= '1997-01-01' AND a.date < '1998-01-01'
SELECT t.* FROM trans t JOIN client c ON t.account_id = c.client_id WHERE c.client_id = 3356 AND t.type = 'withdrawal' AND t.operation = 'cash'
SELECT 100.0 * SUM(CASE WHEN c.gender = 'female' THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM client c JOIN district d ON c.district_id = d.district_id WHERE d.A8 > 10000
SELECT ((SUM(CASE WHEN l.date >= '1997-01-01' AND l.date < '1998-01-01' THEN l.amount ELSE 0 END)) - SUM(CASE WHEN l.date >= '1996-01-01' AND l.date < '1997-01-01' THEN l.amount ELSE 0 END)) * 100.0 / SUM(CASE WHEN l.date >= '1996-01-01' AND l.date < '1997-01-01' THEN l.amount ELSE 0 END) AS growth_rate FROM loan l JOIN account a ON l.account_id = a.account_id JOIN client c ON a.district_id = c.district_id WHERE c.gender = 'male'
SELECT frequency FROM account WHERE account_id = 3
SELECT CAST(SUM(CASE WHEN client.gender = 'male' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM client JOIN account ON client.client_id = account.district_id WHERE client.gender = 'male' AND account.frequency = 'weekly'
SELECT a.account_id FROM client c JOIN account a ON c.district_id = a.district_id WHERE c.gender = 'female' AND c.birth_date = ( SELECT MIN(birth_date) FROM client WHERE gender = 'female' ) AND c.district_id IN ( SELECT district_id FROM client WHERE gender = 'female' AND birth_date = ( SELECT MIN(birth_date) FROM client WHERE gender = 'female' ) GROUP BY district_id HAVING AVG(A10) = ( SELECT MIN(AVG(A10)) FROM client WHERE gender = 'female' AND birth_date = ( SELECT MIN(birth_date) FROM client WHERE gender = 'female' ) GROUP BY district_id ) )
SELECT AVG(l.amount) AS average_loan_amount FROM loan l JOIN trans t ON l.account_id = t.account_id WHERE l.status = 'running' AND t.operation = 'issuance'
SELECT c.client_id, c.birth_date FROM client c JOIN disp d ON c.client_id = d.client_id JOIN card ca ON d.disp_id = ca.disp_id WHERE ca.type = 'high level' AND c.district_id IN (SELECT district_id FROM account WHERE frequency = 'eligible for loans')
SELECT a.account_id, d.A2 AS district_name, d.A3 AS district_region FROM account a JOIN district d ON a.district_id = d.district_id WHERE a.date LIKE '1993%' AND a.date > ( SELECT t.date FROM trans t WHERE t.account_id = a.account_id ORDER BY t.date DESC LIMIT 1 )
SELECT a.account_id, a.frequency FROM account a JOIN client c ON a.district_id = c.district_id JOIN district d ON c.district_id = d.district_id WHERE d.A2 = 'east Bohemia' AND a.date >= '1995-01-01' AND a.date <= '2000-12-31'
