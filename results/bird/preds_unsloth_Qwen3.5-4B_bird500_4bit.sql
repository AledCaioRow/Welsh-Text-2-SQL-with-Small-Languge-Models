SELECT CAST(SUM(CASE WHEN "Currency" = 'EUR' THEN 1 ELSE 0 END) AS REAL) / NULLIF(SUM(CASE WHEN "Currency" = 'EUR' THEN 1 ELSE 0 END) + SUM(CASE WHEN "Currency" = 'CZK' THEN 1 ELSE 0 END), 0) AS ratio FROM "customers"
SELECT c."CustomerID", c."Segment" FROM "customers" c JOIN "yearmonth" ym ON c."CustomerID" = ym."CustomerID" WHERE ym."Date" LIKE '2012%' ORDER BY ym."Consumption" ASC LIMIT 1
SELECT AVG(y.Consumption) FROM yearmonth y JOIN "customers" c ON y.CustomerID = c.CustomerID WHERE c.Segment = 'SME' AND y.Date LIKE '2013%' GROUP BY y.Date
SELECT SUM(CASE WHEN c.Currency = 'CZK' THEN ym.Consumption ELSE 0 END) - SUM(CASE WHEN c.Currency = 'EUR' THEN ym.Consumption ELSE 0 END) AS difference FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID WHERE ym.Date LIKE '2012%' AND c.Currency IN ('CZK', 'EUR')
SELECT strftime('%Y', t.Date) AS Year FROM transactions_1k t JOIN yearmonth y ON t.CustomerID = y.CustomerID WHERE y.Currency = 'CZK' GROUP BY Year ORDER BY SUM(y.Consumption) DESC LIMIT 1
SELECT MAX(y.Date) AS peak_month FROM yearmonth y JOIN customers c ON y.CustomerID = c.CustomerID WHERE c.Segment = 'SME' AND y.Date LIKE '2013%' GROUP BY y.Date ORDER BY y.Date DESC LIMIT 1
SELECT CASE WHEN t1.Segment = 'SME' AND t2.Segment = 'LAM' THEN t2.avg_consumption - t1.avg_consumption WHEN t1.Segment = 'LAM' AND t2.Segment = 'KAM' THEN t2.avg_consumption - t1.avg_consumption WHEN t1.Segment = 'KAM' AND t2.Segment = 'SME' THEN t2.avg_consumption - t1.avg_consumption END AS difference FROM ( SELECT Segment, AVG(Consumption) AS avg_consumption FROM yearmonth WHERE Date LIKE '2013%' GROUP BY Segment ) t1 CROSS JOIN ( SELECT Segment, AVG(Consumption) AS avg_consumption FROM yearmonth WHERE Date LIKE '2013%' GROUP BY Segment ) t2 WHERE t1.Segment != t2.Segment ORDER BY t1.Segment, t2.Segment
SELECT c.Segment, SUM(CASE WHEN c.Currency = 'EUR' THEN ym.Consumption ELSE 0 END) AS total_consumption, SUM(CASE WHEN c.Currency = 'EUR' THEN ym.Consumption ELSE 0 END) - SUM(CASE WHEN c.Currency = 'EUR' THEN ym.Consumption ELSE 0 END) OVER (PARTITION BY c.Segment ORDER BY ym.Date) AS diff FROM "customers" c JOIN "yearmonth" ym ON c.CustomerID = ym.CustomerID WHERE ym.Date >= '2012-01-01' AND ym.Date <= '2013-12-31' GROUP BY c.Segment HAVING c.Segment IN ('SME', 'LAM', 'KAM') ORDER BY (SUM(CASE WHEN c.Currency = 'EUR' THEN ym.Consumption ELSE 0 END) - SUM(CASE WHEN c.Currency = 'EUR' THEN ym.Consumption ELSE 0 END) OVER (PARTITION BY c.Segment ORDER BY ym.Date)) DESC
SELECT SUM(C) FROM yearmonth WHERE CustomerID = 6 AND Date >= '2013-08-01' AND Date < '2013-12-01'
SELECT COUNT(*) - (SELECT COUNT(*) FROM "gasstations" WHERE "Country" = 'Slovakia') AS difference FROM "gasstations" WHERE "Country" = 'Czech Republic' AND "Segment" = 'discount'
SELECT COUNT(*) AS more_sme_count FROM "customers" WHERE "Segment" = 'SME' AND "Currency" = 'CZK' AND "CustomerID" IN ( SELECT DISTINCT "CustomerID" FROM "transactions_1k" WHERE "GasStationID" IN ( SELECT "GasStationID" FROM "gasstations" WHERE "Country" = 'CZ' ) ) AND "CustomerID" NOT IN ( SELECT "CustomerID" FROM "customers" WHERE "Segment" = 'SME' AND "Currency" = 'EUR' )
SELECT CAST(SUM(CASE WHEN ym.Consumption > 46.73 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM yearmonth ym JOIN "customers" c ON ym.CustomerID = c.CustomerID WHERE c.Segment = 'LAM'
SELECT CAST(SUM(CASE WHEN Consumption > 528.3 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM yearmonth WHERE Date LIKE '2012-02%' AND CustomerID IN (SELECT CustomerID FROM customers)
SELECT MAX(y.Consumption) FROM yearmonth y WHERE y.Date LIKE '2012%'
SELECT p.Description FROM products p JOIN transactions_1k t ON p.ProductID = t.ProductID WHERE t.Date LIKE '2013-09%' AND t.Date >= '2013-09-01' AND t.Date < '2013-10-01'
SELECT DISTINCT g.Country FROM gasstations g JOIN transactions_1k t ON g.GasStationID = t.GasStationID WHERE t.Date >= '2013-06-01' AND t.Date < '2013-07-01'
SELECT COUNT(*) FROM "customers" c JOIN "yearmonth" ym ON c."CustomerID" = ym."CustomerID" WHERE c."Currency" = 'euro' AND ym."Consumption" > 1000
SELECT DISTINCT p.Description FROM transactions_1k t JOIN products p ON t.ProductID = p.ProductID JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE g.Country = 'Czech Republic'
SELECT DISTINCT Time FROM transactions_1k WHERE GasStationID IN (SELECT GasStationID FROM gasstations WHERE ChainID = 11)
SELECT COUNT(*) FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE g.Country = 'Czech Republic' AND t.Date > '2012-01-01'
SELECT "customers"."Currency" FROM "customers" JOIN "transactions_1k" ON "customers"."CustomerID" = "transactions_1k"."CustomerID" WHERE "transactions_1k"."Time" = '16:25:00' AND "transactions_1k"."Date" = '2012/8/24'
SELECT "Segment" FROM "customers" WHERE "CustomerID" IN (SELECT "CustomerID" FROM "transactions_1k" WHERE "Date" = '2012-08-23' AND "Time" = '21:20:00')
SELECT COUNT(*) FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE t.Date = '2012-08-26' AND t.Time >= '08:00' AND t.Time < '09:00' AND g.Country = 'CZE'
SELECT c.Country FROM transactions_1k t JOIN customers c ON t.CustomerID = c.CustomerID WHERE t.Amount = 548.4 AND t.Date = '2012/8/24'
SELECT CAST(SUM(CASE WHEN Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "customers"
SELECT (SUM(CASE WHEN DATE(Date, '-1 year') >= '2012-01-01' AND DATE(Date, '-1 year') < '2013-01-01' THEN Consumption ELSE 0 END) - SUM(CASE WHEN DATE(Date, '-1 year') >= '2013-01-01' AND DATE(Date, '-1 year') < '2014-01-01' THEN Consumption ELSE 0 END)) / NULLIF(SUM(CASE WHEN DATE(Date, '-1 year') >= '2013-01-01' AND DATE(Date, '-1 year') < '2014-01-01' THEN Consumption ELSE 0 END), 0) * 100 AS consumption_decrease_rate FROM transactions_1k WHERE CustomerID = (SELECT CustomerID FROM transactions_1k WHERE Amount = 634.8 AND Date = '2012-08-25') AND GasStationID = (SELECT GasStationID FROM transactions_1k WHERE Amount = 634.8 AND Date = '2012-08
SELECT SUM(CASE WHEN "Segment" = 'premium' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS percentage FROM "gasstations" WHERE "Country" = 'SVK'
SELECT SUM(t.Amount) AS total_amount, COUNT(DISTINCT t.TransactionID) AS transaction_count FROM transactions_1k t WHERE t.CustomerID = 38508 AND t.Date >= '2012-01-01' AND t.Date < '2012-02-01'
SELECT c."CustomerID", c."Segment", c."Currency", AVG(t."Price") AS avg_price FROM "transactions_1k" t JOIN "customers" c ON t."CustomerID" = c."CustomerID" GROUP BY t."CustomerID", c."Segment", c."Currency" ORDER BY avg_price DESC LIMIT 1
SELECT c."CustomerID", ym."Consumption" FROM "customers" c JOIN "transactions_1k" t ON c."CustomerID" = t."CustomerID" JOIN "yearmonth" ym ON c."CustomerID" = ym."CustomerID" WHERE t."ProductID" = 5 AND t."Amount" / t."Price" > 29.00 AND ym."Date" LIKE '2012-08%' GROUP BY c."CustomerID", ym."Date"
SELECT m.major_name FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE m.first_name = 'Angela' AND m.last_name = 'Sanders'
SELECT COUNT(*) FROM attendance a JOIN member m ON a.link_to_member = m.member_id JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.major_name = 'Student_Club' AND a.link_to_event = (SELECT event_id FROM "event" WHERE event_name = 'Women's Soccer') AND m.t_shirt_size = 'medium'
SELECT COUNT(*) FROM event e JOIN attendance a ON e.event_id = a.link_to_event JOIN member m ON a.link_to_member = m.member_id JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.major_name = 'Student_Club' GROUP BY e.event_id HAVING COUNT(a.link_to_member) > 10 AND e.type = 'meeting'
SELECT e.event_name FROM "event" e JOIN "attendance" a ON e.event_id = a.link_to_event WHERE e.type != 'fundraiser' GROUP BY e.event_id HAVING COUNT(a.link_to_member) > 20
SELECT SUM(i.amount) AS total_amount FROM income i JOIN member m ON i.link_to_member = m.member_id WHERE m.position = 'Vice President'
SELECT m.first_name || ' ' || m.last_name AS full_name FROM member m JOIN zip_code z ON m.zip = z.zip_code WHERE z.state = 'Illinois' AND m.link_to_major IS NOT NULL AND EXISTS ( SELECT 1 FROM major WHERE major_id = m.link_to_major AND major_name = 'Student_Club' )
SELECT e.expense_id, e.expense_description, e.cost, e.approved FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE ev.event_name = 'October Meeting' AND ev.event_date = '2019-10-08'
SELECT AVG(e.cost) AS total_average_cost FROM expense e JOIN attendance a ON e.link_to_member = a.link_to_member JOIN event ev ON a.link_to_event = ev.event_id JOIN member m ON a.link_to_member = m.member_id WHERE m.first_name = 'Elijah' AND m.last_name = 'Allen' AND ev.event_date LIKE '2023-09%' OR ev.event_date LIKE '2023-10%'
SELECT SUM(CASE WHEN YEAR("event_date") = 2019 THEN "budget"."spent" ELSE 0 END) - SUM(CASE WHEN YEAR("event_date") = 2020 THEN "budget"."spent" ELSE 0 END) AS difference FROM "budget" JOIN "event" ON "budget"."link_to_event" = "event"."event_id" JOIN "member" ON "event"."event_id" IN (SELECT "link_to_event" FROM "attendance" WHERE "link_to_member" = (SELECT "member_id" FROM "member" WHERE "first_name" = 'Student' AND "last_name" = 'Club')) WHERE "event"."type" = 'Student_Club'
SELECT notes FROM "event" WHERE "event_date" = '2019/9/14' AND "type" = 'fundraising'
SELECT phone FROM member WHERE first_name = 'Carlo' AND last_name = 'Jacobs'
SELECT status FROM "event" WHERE "event_name" = 'Post Cards, Posters' AND "event_date" = '2019/8/20'
SELECT m.major_name FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE m.first_name = 'Brent' AND m.last_name = 'Thomason'
SELECT COUNT(*) FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.department = 'Business' AND m.t_shirt_size = 'medium'
SELECT m.department FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE m.position = 'President'
SELECT expense_date FROM expense WHERE link_to_member = (SELECT member_id FROM member WHERE first_name = 'Connor' AND last_name = 'Hilton') AND expense_description = 'dues'
SELECT COUNT(*) FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.event_name = 'Advertisement for "Yearly Kickoff"' AND e.type = 'Meeting' AND e.event_date > ( SELECT MIN(event_date) FROM event WHERE event_name = 'October Meeting' AND type = 'Meeting' )
SELECT COALESCE(SUM(e.cost), 0) AS total_cost FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE e.expense_description LIKE '%pizza%' OR e.expense_description LIKE '%Pizza%'
SELECT COUNT(DISTINCT city) FROM zip_code WHERE county = 'Orange County' AND state = 'Virginia'
SELECT m.major_name FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE m.phone = '809-555-3360'
SELECT COUNT(DISTINCT a.link_to_member) FROM attendance a JOIN event e ON a.link_to_event = e.event_id WHERE e.event_name = 'Women's Soccer'
SELECT m.first_name, m.last_name, m.email, m.position, m.t_shirt_size, m.phone, m.zip, m.zip_code.city, m.zip_code.state, m.major_name, m.department FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.department = 'School of Applied Sciences, Technology and Education'
SELECT e.event_name, e.event_id, SUM(b.spent) / NULLIF(SUM(b.amount), 0) AS ratio FROM "event" e JOIN "budget" b ON e.event_id = b.link_to_event WHERE e.status = 'closed' GROUP BY e.event_id ORDER BY ratio DESC LIMIT 1
SELECT MAX(b.spent) AS highest_budget_spent FROM budget b JOIN event e ON b.link_to_event = e.event_id
SELECT COALESCE(SUM(spent), 0) AS total_spent FROM budget WHERE category = 'food'
SELECT m.first_name, m.last_name FROM member m JOIN attendance a ON m.member_id = a.link_to_member GROUP BY m.member_id HAVING COUNT(a.link_to_event) > 7
SELECT m.first_name, m.last_name FROM member m JOIN attendance a ON m.member_id = a.link_to_member JOIN event e ON a.link_to_event = e.event_id WHERE e.event_name = 'Yearly Kickoff' AND e.type = 'Budget Management' AND m.position = 'Student'
SELECT e.event_name, e.event_id, SUM(e.cost) AS total_cost FROM expense e GROUP BY e.event_id ORDER BY total_cost ASC LIMIT 1
SELECT CAST(SUM(CASE WHEN e.type = 'Yearly Kickoff' THEN e.cost ELSE 0 END) AS REAL) * 100.0 / SUM(e.cost) * 100.0 FROM event e
SELECT source, SUM(amount) AS total_amount FROM income WHERE date_received LIKE '2019-09%' GROUP BY source ORDER BY total_amount DESC LIMIT 1
SELECT COUNT(*) FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.major_name = 'Physics Teaching'
SELECT e.event_name FROM event e JOIN budget b ON e.event_id = b.link_to_event WHERE b.category = 'advertisement' ORDER BY b.spent DESC LIMIT 1
SELECT COUNT(*) FROM attendance WHERE link_to_member = (SELECT member_id FROM member WHERE first_name = 'Maya' AND last_name = 'Mclean') AND link_to_event = (SELECT event_id FROM "event" WHERE event_name = 'Women's Soccer')
SELECT SUM(cost) FROM expense WHERE link_to_budget IN (SELECT budget_id FROM budget WHERE link_to_event = (SELECT event_id FROM "event" WHERE event_name = 'September Speaker'))
SELECT e.event_name FROM event e JOIN attendance a ON e.event_id = a.link_to_event JOIN budget b ON e.event_id = b.link_to_event WHERE e.status = 'closed' ORDER BY (SELECT COALESCE(SUM(b.spent), 0) FROM budget b WHERE b.link_to_event = e.event_id) DESC LIMIT 1
SELECT e.expense_description AS expense_type, SUM(e.cost) AS total_value FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE ev.event_name = 'October Meeting' AND e.approved = 'approved' GROUP BY e.expense_description
SELECT category, amount FROM budget WHERE link_to_event = 'April Speaker' ORDER BY amount ASC
SELECT SUM(cost) FROM expense WHERE expense_date = '8/20/2019'
SELECT m.first_name || ' ' || m.last_name AS full_name, SUM(e.cost) AS total_cost FROM member m JOIN attendance a ON m.member_id = a.link_to_member JOIN expense e ON a.link_to_event = e.link_to_event WHERE m.member_id = 'rec4BLdZHS2Blfp4v' GROUP BY m.member_id
SELECT expense_description, expense_date, cost FROM expense WHERE link_to_member = ( SELECT member_id FROM member WHERE first_name = 'Sacha' AND last_name = 'Harrison' )
SELECT b.category FROM "budget" b JOIN "event" e ON b."link_to_event" = e."event_id" WHERE e."location" = 'MU 215'
SELECT m.last_name, m.major_name, m.department, m.college FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.major_name = 'environmental engineering'
SELECT b.category FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.location = 'MU 215' AND e.type = 'guest speaker' AND b.spent = 0
SELECT CAST(SUM(CASE WHEN i.source = 'Student_Club' THEN i.amount ELSE 0 END) AS REAL) * 100.0 / SUM(i.amount) FROM income i JOIN member m ON i.link_to_member = m.member_id WHERE m.t_shirt_size = 'medium' AND i.amount = 50
SELECT event_name FROM "event" WHERE type = 'game' AND status = 'closed' AND event_date >= '2019-03-15' AND event_date <= '2020-03-20'
SELECT m.first_name, m.last_name, m.phone FROM member m JOIN attendance a ON m.member_id = a.link_to_member JOIN expense e ON a.link_to_event = e.expense_id WHERE e.cost > (SELECT AVG(e2.cost) FROM expense e2) ORDER BY m.last_name, m.first_name
SELECT m.first_name || ' ' || m.last_name AS full_name, SUM(e.cost) AS total_cost FROM expense e JOIN member m ON e.link_to_member = m.member_id JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE e.expense_description IN ('water', 'veggie tray', 'supplies') GROUP BY m.member_id
SELECT m.first_name, m.last_name, i.amount FROM income i JOIN member m ON i.link_to_member = m.member_id WHERE i.date_received = '9/9/2019'
SELECT (SUM(CASE WHEN "SEX" = 'M' AND "Admission" = 'In-patient' THEN 1 ELSE 0 END) * 100.0 / SUM(CASE WHEN "SEX" = 'M' THEN 1 ELSE 0 END)) AS in_patient_pct, (SUM(CASE WHEN "SEX" = 'M' AND "Admission" = 'Out-patient' THEN 1 ELSE 0 END) * 100.0 / SUM(CASE WHEN "SEX" = 'M' THEN 1 ELSE 0 END)) AS out_patient_pct, (SUM(CASE WHEN "SEX" = 'M' AND "Admission" = 'In-patient' THEN 1 ELSE 0 END) * 100.0 / SUM(CASE WHEN "SEX" = 'M' THEN 1 ELSE 0 END) - SUM(CASE WHEN "SEX" = 'M' AND "Admission" = 'Out-patient' THEN 1 ELSE 0 END) * 100.0 / SUM(CASE WHEN "SEX" = 'M' THEN 1 ELSE 0 END)) AS deviation_pct FROM "Patient
SELECT CAST(SUM(CASE WHEN SEX = 'F' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "Patient" WHERE Birthday > '1930-01-01'
SELECT SUM(CASE WHEN "Admission" = 'Outpatient' THEN 1 ELSE 0 END) * 1.0 / SUM(CASE WHEN "Admission" = 'Inpatient' THEN 1 ELSE 0 END) AS ratio FROM "Patient" WHERE "Diagnosis" = 'SLE'
SELECT "Diagnosis" FROM "Examination" WHERE "ID" = 30609 UNION SELECT "Date" FROM "Laboratory" WHERE "ID" = 30609
SELECT P."ID", P."SEX", P."Birthday" FROM "Patient" P JOIN "Laboratory" L ON P."ID" = L."ID" WHERE L."LDH" > 120
SELECT P."ID", (JULIANDAY(JULIANDAY('now') - JULIANDAY(P."Birthday"))/365.25) AS "Age" FROM "Patient" P JOIN "Laboratory" L ON P."ID" = L."ID" WHERE L."APTT" IS NOT NULL AND L."APTT" > 0
SELECT "Patient"."ID", "Patient"."SEX", "Patient"."Diagnosis" FROM "Patient" JOIN "Examination" ON "Patient"."ID" = "Examination"."ID" WHERE "Examination"."Thrombosis" = 1
SELECT COUNT(*) FROM "Patient" WHERE "SEX" = 'F' AND "First Date" LIKE '1997%' AND "First Date" < "Admission"
SELECT COUNT(*) FROM "Examination" e JOIN "Patient" p ON e."ID" = p."ID" WHERE e."Thrombosis" = 1 AND strftime('%Y', e."Examination Date") = '1997' AND p."SEX" = 'F'
SELECT "Examination"."Symptoms", "Patient"."Diagnosis" FROM "Examination" JOIN "Patient" ON "Examination"."ID" = "Patient"."ID" ORDER BY "Patient"."Birthday" DESC LIMIT 1
SELECT L.Date AS "Laboratory Work Date", (Julianday(L.Date) - Julianday(P.Birthday)) AS "Age at Admission" FROM "Laboratory" L JOIN "Patient" P ON L.ID = P.ID JOIN "Examination" E ON P.ID = E.ID WHERE P.Diagnosis = 'SJS' ORDER BY L.Date DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN P.SEX = 'M' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN P.SEX IN ('M', 'F') THEN 1 ELSE 0 END) * 100 AS male_female_ratio FROM "Patient" P JOIN "Laboratory" L ON P.ID = L.ID WHERE L.UA IS NOT NULL AND L.UA != 0
SELECT COUNT(*) FROM "Patient" WHERE "Birthday" < date('1990-01-01', '+3 years') AND "Birthday" >= date('1990-01-01') AND "Birthday" <= date('1993-12-31')
SELECT P.Birthday, P.Description, P.Diagnosis FROM "Patient" P JOIN "Examination" E ON P.ID = E.ID ORDER BY E."HGB" DESC LIMIT 1
SELECT "aCL IgG", "aCL IgM", "aCL IgA" FROM "Examination" WHERE "Patient"."ID" IN (SELECT "ID" FROM "Patient" WHERE "Diagnosis" = 'SLE' AND "First Date" = '1994/2/19') AND "Examination Date" = '1993/11/12'
SELECT (100.0 * (SUM(CASE WHEN "Date" = '1981-11-01' THEN "T-CHO" ELSE 0 END) - SUM(CASE WHEN "Date" = '1981-12-01' THEN "T-CHO" ELSE 0 END)) / SUM(CASE WHEN "Date" = '1981-11-01' THEN "T-CHO" ELSE 0 END)) * 100.0 AS decrease_rate FROM "Laboratory" WHERE "Patient"."ID" IN (SELECT "ID" FROM "Patient" WHERE "Birthday" = '1959/2/18') AND "Date" IN ('1981-11-01', '1981-12-01')
SELECT P.ID FROM "Patient" P JOIN "Laboratory" L ON P.ID = L.ID WHERE L."Date" >= '1987/7/6' AND L."Date" <= '1996/1/31' AND L.GPT > 30 AND L.ALB < 4 ORDER BY P.ID
SELECT COUNT(*) FROM "Examination" WHERE "Thrombosis" = 2 AND "ANA Pattern" = 'S' AND "aCL IgM" > (SELECT AVG("aCL IgM") FROM "Examination" WHERE "Thrombosis" = 2 AND "ANA Pattern" = 'S')
SELECT P.ID, P.SEX, P.Birthday, P.Description, P.First Date, P.Admission, P.Diagnosis FROM "Patient" P JOIN "Laboratory" L ON P.ID = L.ID WHERE L.Date LIKE '1991-10-%' AND L.T-BIL BETWEEN 1.0 AND 1.2
SELECT AVG("Laboratory"."ALB") AS avg_albumin FROM "Laboratory" JOIN "Patient" ON "Laboratory"."ID" = "Patient"."ID" WHERE "Patient"."SEX" = 'F' AND "Laboratory"."PLT" > 400 AND "Patient"."Diagnosis" = 'SLE'
SELECT COUNT(*) FROM "Patient" p JOIN "Examination" e ON p."ID" = e."ID" WHERE p."SEX" = 'F' AND e."Diagnosis" = 'APS'
SELECT CAST(SUM(CASE WHEN P.SEX = 'F' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "Patient" P WHERE P.Birthday LIKE '1980%' AND P.Diagnosis = 'RA'
SELECT "UA" FROM "Laboratory" WHERE "ID" = 57266
SELECT P.ID FROM "Patient" P JOIN "Laboratory" L ON P.ID = L.ID WHERE P.SEX = 'M' AND L.GPT > 40
SELECT P."Diagnosis", P."Birthday" FROM "Patient" P JOIN "Laboratory" L ON P."ID" = L."ID" WHERE L."GPT" > 40 ORDER BY P."Birthday" ASC
SELECT "Patient"."ID", "Patient"."SEX", "Patient"."Birthday" FROM "Patient" JOIN "Laboratory" ON "Patient"."ID" = "Laboratory"."ID" WHERE "Laboratory"."UN" >= 15 AND "Laboratory"."UN" <= 20
SELECT "SEX", SUM(CASE WHEN "T-BIL" < 1.2 THEN 1 ELSE 0 END) AS abnormal_count, SUM(CASE WHEN "T-BIL" >= 1.2 THEN 1 ELSE 0 END) AS normal_count FROM "Laboratory" GROUP BY "SEX"
SELECT AVG(YEAR('2023-01-01' - p.Birthday)) FROM "Patient" p JOIN "Laboratory" l ON p.ID = l.ID WHERE p.SEX = 'M' AND l.T-CHO > 0
SELECT COUNT(*) FROM "Laboratory" L JOIN "Patient" P ON L."ID" = P."ID" WHERE L."TG" > 150 AND (P."Birthday" + 365 * (JULIANDAY(JULIANDAY('2024-01-01') - JULIANDAY(P."Birthday"))) > 50)
SELECT COUNT(*) FROM "Patient" p JOIN "Laboratory" l ON p."ID" = l."ID" WHERE p."SEX" = 'M' AND p."Birthday" >= DATE('1936-01-01') AND p."Birthday" <= DATE('1956-12-31') AND l."CPK" > 200
SELECT P.ID, P.SEX, (Julianday('2024-01-01') - Julianday(P.Birthday)) / 365.25 AS Age FROM "Patient" P JOIN "Laboratory" L ON P.ID = L.ID WHERE L.GLU < 70 OR L.GLU > 110 AND L.T-CHO >= 150 AND L.T-CHO <= 200
SELECT P.ID, P.Birthday, L.RBC FROM "Laboratory" L JOIN "Patient" P ON L.ID = P.ID WHERE L.RBC < (SELECT AVG(RBC) FROM "Laboratory") ORDER BY L.RBC ASC
SELECT P.ID, P.SEX FROM "Patient" P JOIN "Laboratory" L ON P.ID = L.ID WHERE P.Diagnosis = 'SLE' AND L.HGB > 0 ORDER BY P.Birthday ASC LIMIT 1
SELECT P.ID, (JULIANDAY('2023-01-01') - JULIANDAY(P.Birthday)) AS Age FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L.HCT > 40 GROUP BY P.ID HAVING COUNT(*) >= 2
SELECT (SELECT COUNT(*) FROM "Laboratory" WHERE PLT < 150000) AS lower_count, (SELECT COUNT(*) FROM "Laboratory" WHERE PLT > 450000) AS higher_count
SELECT P.ID, P.SEX, P.Birthday, P.Description, P.First Date, P.Admission, P.Diagnosis FROM "Patient" P JOIN "Laboratory" L ON P.ID = L.ID WHERE L."Date" LIKE '1984%' AND P.Birthday < DATE('1984-01-01', '-50 years') AND L.PLT >= 150 AND L.PLT <= 400
SELECT CAST(SUM(CASE WHEN p.SEX = 'F' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "Patient" p JOIN "Laboratory" l ON p.ID = l.ID WHERE (julianday('2023-01-01') - julianday(p.Birthday)) > 55 AND l.PT IS NOT NULL AND l.PT != 0
SELECT COUNT(*) FROM "Laboratory" L JOIN "Patient" P ON L."ID" = P."ID" WHERE P."SEX" = 'M' AND L."WBC" >= 4.0 AND L."WBC" <= 11.0 AND L."FG" < 3.0 OR L."FG" > 3.0
SELECT COUNT(*) FROM "Laboratory" WHERE "IGG" > 0
SELECT COUNT(*) FROM "Laboratory" WHERE "IGG" = 0 AND "Symptoms" IS NOT NULL
SELECT COUNT(*) FROM "Laboratory" WHERE "IGA" = 0 AND "Date" > '1990-01-01'
SELECT Diagnosis, COUNT(*) AS count FROM "Laboratory" WHERE "IGM" IS NOT NULL AND "IGM" != 0 GROUP BY Diagnosis ORDER BY count DESC LIMIT 1
SELECT COUNT(*) FROM "Laboratory" WHERE "CRP" IS NULL
SELECT COUNT(*) FROM "Laboratory" WHERE "CRE" > 1.2 OR "CRE" < 0.9 AND "Birthday" < DATE('now', '-70 years')
SELECT COUNT(*) FROM "Laboratory" WHERE "RNP" IS NULL AND "Admission" IS NOT NULL
SELECT COUNT(*) FROM "Examination" WHERE "SM" = 'normal' AND "Thrombosis" = 0
SELECT COUNT(*) FROM "Examination" e JOIN "Patient" p ON e."ID" = p."ID" WHERE e."SC170" = 'normal' AND p."SEX" = 'F' AND e."Symptoms" IS NULL
SELECT COUNT(*) FROM "Laboratory" WHERE "SSA" = 'Normal' AND "SSB" = 'Normal' AND "SEX" = 'M'
SELECT MIN(P.Birthday) FROM "Patient" P JOIN "Laboratory" L ON P.ID = L.ID WHERE L.GOT > 0 OR L.GOT IS NULL
SELECT COUNT(*) FROM "Laboratory" WHERE "CPK" = 0 AND "TAT" IS NOT NULL AND "TAT" != 0
SELECT name FROM League WHERE id = (SELECT league_id FROM Match WHERE season = '2016' GROUP BY league_id ORDER BY SUM(home_team_goal + away_team_goal) DESC LIMIT 1)
SELECT t.team_short_name, COUNT(*) AS match_count FROM Match m JOIN Team t ON m.away_team_api_id = t.team_api_id JOIN League l ON m.league_id = l.id WHERE l.name = 'Scotland Premier League' AND m.season = '2010' AND m.away_team_goal > m.home_team_goal GROUP BY t.team_short_name ORDER BY match_count DESC LIMIT 1
SELECT team_api_id, buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT l.name FROM League l JOIN Match m ON l.id = m.league_id WHERE m.season = '2016' GROUP BY l.id HAVING COUNT(CASE WHEN m.goal = 'Draw' THEN 1 END) = ( SELECT COUNT(CASE WHEN m2.goal = 'Draw' THEN 1 END) FROM Match m2 WHERE m2.season = '2016' GROUP BY m2.league_id ORDER BY COUNT(CASE WHEN m2.goal = 'Draw' THEN 1 END) DESC LIMIT 1 )
SELECT P.player_name, P.birthday, (strftime('%Y', '2023-01-01') - strftime('%Y', P.birthday)) AS age FROM "Player" P JOIN "Player_Attributes" PA ON P.player_api_id = PA.player_api_id WHERE PA.sprint_speed >= 97 AND PA.date >= '2013-01-01' AND PA.date <= '2015-12-31'
SELECT l.name, COUNT(m.id) FROM "Match" m JOIN "League" l ON m.league_id = l.id GROUP BY l.id ORDER BY COUNT(m.id) DESC LIMIT 1
SELECT team_fifa_api_id FROM "Team_Attributes" WHERE "buildUpPlaySpeed" > 50 AND "buildUpPlaySpeed" < 60
SELECT t.team_long_name FROM Team_Attributes ta JOIN Team t ON ta.team_api_id = t.id WHERE ta.buildUpPlayPassing > ( SELECT AVG(buildUpPlayPassing) FROM Team_Attributes WHERE date LIKE '2012%' ) AND ta.date LIKE '2012%'
SELECT CAST(SUM(CASE WHEN preferred_foot = 'L' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "Player_Attributes" WHERE date >= '1987-01-01' AND date <= '1992-12-31'
SELECT AVG(m.goal) FROM "Match" m JOIN "Player_Attributes" pa ON m.home_player_1 = pa.player_api_id OR m.home_player_2 = pa.player_api_id OR m.home_player_3 = pa.player_api_id OR m.home_player_4 = pa.player_api_id OR m.home_player_5 = pa.player_api_id OR m.home_player_6 = pa.player_api_id OR m.home_player_7 = pa.player_api_id OR m.home_player_8 = pa.player_api_id OR m.home_player_9 = pa.player_api_id OR m.home_player_10 = pa.player_api_id OR m.home_player_11 = pa.player_api_id OR m.away_player_1 = pa.player_api_id OR m.away_player_2 = pa.player_api_id OR m.away_player_3 = pa.player_api_id OR m.away_player_4 = pa.player_api_id OR m.away_player_5 = pa.player_api_id OR m.away_player_6 = pa.player_api_id OR m.away_player_7 = pa.player_api_id OR m.away_player_8 = pa.player_api_id OR m.away_player_9 = pa.player_api_id OR m.away_player_10
SELECT p.player_name FROM "Player_Attributes" pa JOIN "Player" p ON pa.player_api_id = p.player_api_id WHERE pa.height > 180 GROUP BY p.player_name, p.player_api_id ORDER BY AVG(pa.heading_accuracy) DESC LIMIT 10
SELECT l.name FROM "Match" m JOIN "League" l ON m.league_id = l.id WHERE m.season = '2009/2010' AND m.home_team_goal > m.away_team_goal GROUP BY l.name HAVING AVG(m.home_team_goal) > AVG(m.away_team_goal)
SELECT * FROM "Player" WHERE "birthday" LIKE '1970-10%'
SELECT overall_rating FROM "Player_Attributes" WHERE "player_api_id" = (SELECT player_api_id FROM "Player" WHERE "player_name" = 'Gabriel Tamas' AND "birthday" LIKE '2011') AND "date" = '2011'
SELECT AVG(home_team_goal) FROM Match WHERE season = '2010/2011' AND country_id = (SELECT id FROM Country WHERE name = 'Poland')
SELECT p.player_name, AVG(pa.finishing) AS avg_finishing FROM "Player_Attributes" pa JOIN "Player" p ON pa.player_api_id = p.player_api_id WHERE p.height = (SELECT MAX(height) FROM "Player") AND p.height = (SELECT MIN(height) FROM "Player") GROUP BY p.player_name ORDER BY avg_finishing DESC LIMIT 1
SELECT AVG(pa.overall_rating) FROM "Player_Attributes" pa WHERE pa.date >= '2010-01-01' AND pa.date <= '2015-12-31' AND pa.overall_rating > 170
SELECT ABS(AVG(p1."ball_control") - AVG(p2."ball_control")) FROM "Player_Attributes" p1 JOIN "Player_Attributes" p2 ON p1."player_api_id" = p2."player_api_id" JOIN "Player" p ON p1."player_api_id" = p."player_api_id" JOIN "Player" p2 ON p2."player_api_id" = p2."player_api_id" WHERE (p."player_name" = 'Abdou Diallo' OR p1."player_api_id" = p."player_api_id") AND (p."player_name" = 'Aaron Appindangoye' OR p2."player_api_id" = p2."player_api_id") GROUP BY p1."player_api_id", p2."player_api_id"
SELECT player_name, birthday FROM Player WHERE player_name IN ('Aaron Lennon', 'Abdelaziz Barrada') ORDER BY birthday DESC LIMIT 1
SELECT player_name, height FROM Player ORDER BY height DESC LIMIT 1
SELECT COUNT(*) FROM "Player_Attributes" WHERE "preferred_foot" = 'left' AND "attacking_work_rate" = 'left'
SELECT COUNT(*) FROM "Player_Attributes" pa JOIN "Player" p ON pa."player_api_id" = p."player_api_id" WHERE p."birthday" < '1986-12-31' AND pa."attacking_work_rate" = 'Attack' AND pa."defensive_work_rate" = 'Stay Back' AND pa."positioning" = 'Defender'
SELECT player_name FROM "Player" p JOIN "Player_Attributes" pa ON p.player_api_id = pa.player_api_id WHERE pa.volley > 70 AND pa.dribbling > 70
SELECT COUNT(*) FROM Match WHERE league_id = (SELECT id FROM League WHERE name = 'Belgium Jupiler League') AND date LIKE '%-04-2009%'
SELECT l.name FROM "Match" m JOIN "League" l ON m.league_id = l.id WHERE m.season = '2008/2009' GROUP BY l.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT ROUND((p1.overall_rating - p2.overall_rating) * 100.0 / p2.overall_rating, 2) AS percentage_difference FROM "Player_Attributes" p1 JOIN "Player_Attributes" p2 ON p1.player_api_id = p2.player_api_id JOIN "Player" p ON p.player_api_id = p1.player_api_id JOIN "Player" p2_player ON p2_player.player_api_id = p2.player_api_id WHERE p.player_name = 'Ariel Borysiuk' AND p2_player.player_name = 'Paulin Puel'
SELECT AVG(overall_rating) FROM "Player_Attributes" WHERE "player_api_id" = (SELECT "player_api_id" FROM "Player" WHERE "player_name" = 'Pietro Marino')
SELECT MAX("chanceCreationPassing") AS highest_score, "chanceCreationPassingClass" AS classification FROM "Team_Attributes" WHERE "team_fifa_api_id" = (SELECT "team_fifa_api_id" FROM "Team" WHERE "team_short_name" = 'Ajax')
SELECT p.player_name FROM "Player_Attributes" pa JOIN "Player" p ON pa.player_api_id = p.player_api_id WHERE pa.date = '2016/6/23' AND pa.overall_rating = 77 ORDER BY CAST(strftime('%Y', p.birthday) AS INTEGER) DESC LIMIT 1
SELECT overall_rating FROM "Player_Attributes" WHERE "player_api_id" = (SELECT "player_api_id" FROM "Player" WHERE "player_name" = 'Aaron Mooy') AND "date" = '2016/2/4'
SELECT attacking_work_rate FROM "Player_Attributes" WHERE "player_api_id" = (SELECT player_api_id FROM "Player" WHERE player_name = 'Francesco Migliore') AND date = '2015/5/1'
SELECT MAX(p.date) FROM "Player_Attributes" p JOIN "Player" pl ON p.player_api_id = pl.player_api_id WHERE pl.player_name = 'Kevin Constant' ORDER BY p.crossing DESC LIMIT 1
SELECT buildUpPlayPassingClass FROM Team_Attributes WHERE team_fifa_api_id = (SELECT team_fifa_api_id FROM Team WHERE team_long_name = 'FC Lorient') AND date = '2010/02/22'
SELECT defenceAggressionClass FROM Team_Attributes WHERE team_fifa_api_id = (SELECT team_fifa_api_id FROM Team WHERE team_long_name = 'Hannover 96') AND date = '2015/9/10'
SELECT AVG(pa.overall_rating) FROM "Player_Attributes" pa JOIN "Player" p ON pa.player_api_id = p.player_api_id WHERE p.player_name = 'Marko Arnautovic' AND pa.date >= '2007/2/22' AND pa.date <= '2016/4/21'
SELECT CAST(SUM(CASE WHEN p1.player_name = 'Landon Donovan' THEN p1.overall_rating ELSE 0 END) AS REAL) / CAST(SUM(CASE WHEN p1.player_name = 'Landon Donovan' THEN 1 ELSE 0 END) AS REAL) * 100 - CAST(SUM(CASE WHEN p2.player_name = 'Jordan Bowery' THEN p2.overall_rating ELSE 0 END) AS REAL) / CAST(SUM(CASE WHEN p2.player_name = 'Jordan Bowery' THEN 1 ELSE 0 END) AS REAL) * 100 AS percentage_difference FROM "Player_Attributes" p1 JOIN "Player_Attributes" p2 ON p1.date = p2.date WHERE p1.date = '2013/7/12' AND p1.player_api_id IN (SELECT player_api_id FROM "Player" WHERE player_name = 'Landon Donovan') AND p2.player_api_id IN (SELECT player_api_id FROM "Player" WHERE player_name = 'Jordan Bowery')
SELECT player_name, height FROM Player ORDER BY height DESC LIMIT 1
SELECT player_name FROM Player WHERE player_fifa_api_id IN (SELECT player_fifa_api_id FROM Player_Attributes ORDER BY strength DESC LIMIT 1)
SELECT p.player_name FROM "Player_Attributes" pa JOIN "Player" p ON pa.player_api_id = p.player_api_id WHERE pa.attacking_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking' AND pa.defensive_work_rate = 'Attacking'
SELECT t.team_short_name FROM "Team_Attributes" ta JOIN "Team" t ON ta.team_api_id = t.id WHERE ta.chanceCreationPassingClass = 'safe'
SELECT COUNT(*) FROM "Player" WHERE "birthday" > '1990-01-01' AND "player_name" LIKE 'Aaron%'
SELECT p1.jumping - p2.jumping AS difference FROM "Player_Attributes" p1 JOIN "Player_Attributes" p2 ON p1.player_api_id = 6 AND p2.player_api_id = 23 WHERE p1.date = p2.date
SELECT player_api_id FROM "Player_Attributes" WHERE potential = (SELECT MIN(potential) FROM "Player_Attributes") AND preferred_foot = 'Right' ORDER BY potential ASC LIMIT 4
SELECT COUNT(*) FROM "Player_Attributes" WHERE "preferred_foot" = 'left' AND "attacking_work_rate" = 'crossing' AND "potential" = (SELECT MAX("potential") FROM "Player_Attributes" WHERE "preferred_foot" = 'left' AND "attacking_work_rate" = 'crossing')
SELECT home_team_goal, away_team_goal FROM Match WHERE date = '2008-09-24' AND league_id = (SELECT id FROM League WHERE name = 'Belgian Jupiler League')
SELECT team_short_name, buildUpPlaySpeedClass FROM Team_Attributes WHERE team_fifa_api_id = (SELECT team_fifa_api_id FROM Team WHERE team_short_name = 'KSV Cercle Brugge') ORDER BY buildUpPlaySpeedClass
SELECT pa.finishing, pa.curve FROM "Player_Attributes" pa JOIN "Player" p ON pa.player_api_id = p.player_api_id WHERE p.weight = (SELECT MAX(weight) FROM "Player")
SELECT name, COUNT(*) AS game_count FROM Match WHERE season = '2015-2016' GROUP BY league_id ORDER BY game_count DESC LIMIT 4
SELECT t.team_long_name FROM "Match" m JOIN "Team" t ON m.away_team_api_id = t.team_api_id GROUP BY m.away_team_api_id ORDER BY m.away_team_goal DESC LIMIT 1
SELECT player_name FROM Player p JOIN "Player_Attributes" pa ON p.player_api_id = pa.player_api_id ORDER BY pa.strength DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN p.height < 180 AND pa.strength > 70 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "Player_Attributes" pa JOIN "Player" p ON pa.player_api_id = p.player_api_id
SELECT d.driverRef FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE r.raceId = 20 AND r.statusId = (SELECT statusId FROM status WHERE status = 'Eliminated') AND r.positionOrder = 1
SELECT d.surname FROM drivers d JOIN qualifying q ON d.driverId = q.driverId WHERE q.raceId = 19 AND q.q2 IS NOT NULL AND q.q2 = ( SELECT MAX(q2) FROM qualifying WHERE raceId = 19 )
SELECT name FROM races WHERE circuitId IN (SELECT circuitId FROM circuits WHERE country = 'Germany')
SELECT "lat", "lng" FROM "circuits" WHERE "name" = 'Australian Grand Prix'
SELECT lat, lng FROM circuits WHERE name = 'Abu Dhabi Grand Prix'
SELECT q.q1 FROM qualifying q JOIN drivers d ON q.driverId = d.driverId WHERE d.surname = 'Senna' AND d.forename = 'Bruno' AND q.raceId = 354
SELECT number FROM drivers WHERE driverId = (SELECT driverId FROM qualifying WHERE raceId = 903 AND q3 = '0:01:54')
SELECT COUNT(*) FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = 'Bahrain Grand Prix' AND year = 2007) AND statusId = (SELECT statusId FROM status WHERE status = 'Withdrawn')
SELECT d.forename, d.surname, d.dob FROM drivers d JOIN results r ON d.driverId = r.driverId WHERE r.raceId = 592 ORDER BY d.dob ASC LIMIT 1
SELECT d.url FROM drivers d JOIN lapTimes lt ON d.driverId = lt.driverId WHERE lt.raceId = 161 AND lt.time = '0:01:27'
SELECT "lat", "lng" FROM "circuits" WHERE "name" = 'Malaysian Grand Prix'
SELECT c.url FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId WHERE cr.raceId = 9 ORDER BY cr.points DESC LIMIT 1
SELECT d.code FROM drivers d JOIN qualifying q ON d.driverId = q.driverId WHERE q.raceId = 45 AND q.q3 = '0:01:33'
SELECT year FROM races WHERE raceId = 901
SELECT d.forename, d.surname, d.dob FROM drivers d JOIN results r ON d.driverId = r.driverId WHERE r.raceId = 872 ORDER BY d.dob DESC LIMIT 1
SELECT d.nationality FROM drivers d JOIN results r ON d.driverId = r.driverId WHERE r.fastestLapSpeed IS NOT NULL ORDER BY r.fastestLapSpeed DESC LIMIT 1
SELECT 100.0 * (1.0 - (fastest_lap_speed_853 / fastest_lap_speed_next)) AS percent_faster FROM ( SELECT r1.raceId, r1.fastestLapTime AS fastest_lap_speed_853 FROM results r1 WHERE r1.driverId = (SELECT driverId FROM drivers WHERE code = 'PER') AND r1.fastestLapTime IS NOT NULL AND r1.raceId = 853 ) JOIN ( SELECT r2.raceId, r2.fastestLapTime AS fastest_lap_speed_next FROM results r2 WHERE r2.driverId = (SELECT driverId FROM drivers WHERE code = 'PER') AND r2.fastestLapTime IS NOT NULL AND r2.raceId = (SELECT raceId FROM races WHERE round = 853) ) ON 1=1 WHERE r1.raceId = 853 AND r2.raceId = (SELECT raceId FROM races WHERE round = 853) AND
SELECT d.surname, d.forename, COUNT(CASE WHEN r.status IS NOT NULL THEN 1 END) * 1.0 / COUNT(*) AS race_completion_rate FROM drivers d JOIN results r ON d.driverId = r.driverId JOIN races rac ON r.raceId = rac.raceId WHERE rac.date = '1983-07-16' GROUP BY d.driverId, d.surname, d.forename
SELECT name FROM races WHERE year = (SELECT MIN(year) FROM races) ORDER BY year ASC
SELECT d.forename, d.surname, dr.points FROM driverStandings dr JOIN drivers d ON dr.driverId = d.driverId ORDER BY dr.points DESC LIMIT 1
SELECT d.surname, d.forename, r.name FROM lapTimes l JOIN drivers d ON l.driverId = d.driverId JOIN races r ON l.raceId = r.raceId ORDER BY l.milliseconds ASC LIMIT 1
SELECT AVG(lt.time) AS average_lap_time FROM lapTimes lt JOIN races r ON lt.raceId = r.raceId JOIN drivers d ON lt.driverId = d.driverId WHERE d.surname = 'Hamilton' AND d.forename = 'Lewis' AND r.name = 'Malaysian Grand Prix' AND r.year = 2009
SELECT 100.0 - (CAST(SUM(CASE WHEN r.position = 1 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*)) FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races rac ON r.raceId = rac.raceId JOIN circuits c ON rac.circuitId = c.circuitId WHERE d.code = 'HAM' AND c.country = 'UK' AND rac.year >= 2010
SELECT d.surname, d.nationality, MAX(r.points) AS max_points FROM drivers d JOIN results r ON d.driverId = r.driverId WHERE r.wins = (SELECT MAX(wins) FROM results) GROUP BY d.driverId ORDER BY max_points DESC LIMIT 1
SELECT d.forename, d.surname, (julianday('now') - julianday(d.dob)) AS age FROM drivers d WHERE d.nationality = 'Japanese' ORDER BY age ASC LIMIT 1
SELECT r.name, c.name AS circuit_name, c.location FROM races r JOIN circuits c ON r.circuitId = c.circuitId WHERE r.year = 2005 AND r.date LIKE '2005-09-%'
SELECT r.name, r.year, r.round FROM races r JOIN results res ON r.raceId = res.raceId JOIN drivers d ON res.driverId = d.driverId WHERE d.forename = 'Alex' AND d.surname = 'Yoong' AND res.number < 20 ORDER BY r.year, r.round
SELECT r.name AS race, s.year FROM races r JOIN seasons s ON r.year = s.year JOIN results res ON r.raceId = res.raceId JOIN drivers d ON res.driverId = d.driverId WHERE d.surname = 'Schumacher' AND res.fastestLap IS NOT NULL ORDER BY r.name
SELECT r.raceId, r.points FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' ORDER BY r.raceId LIMIT 1
SELECT CAST(SUM(CASE WHEN c.country = 'Germany' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM races r JOIN circuits c ON r.circuitId = c.circuitId WHERE c.country IN ('Germany', 'France', 'Italy', 'Spain', 'Monaco', 'Netherlands', 'Belgium', 'Austria', 'Switzerland', 'United Kingdom', 'Portugal', 'Hungary', 'Czech Republic', 'Poland', 'Bahrain', 'Saudi Arabia', 'Australia', 'Japan', 'China', 'Singapore', "Mexico", "Brazil", "Argentina", "United States", "Mexico")
SELECT "lat", "lng" FROM "circuits" WHERE "name" = 'Silverstone'
SELECT "name" FROM "circuits" WHERE "name" = 'Marina Bay Street Circuit'
SELECT c.country FROM drivers d JOIN circuits c ON d.nationality = c.nationality ORDER BY d.dob ASC LIMIT 1
SELECT d.driverRef FROM drivers d JOIN results r ON d.driverId = r.driverId JOIN races rac ON r.raceId = rac.raceId WHERE rac.name = 'Canadian Grand Prix' AND rac.year = 2007 AND r.position = 1
SELECT r.raceId FROM results r JOIN drivers d ON r.driverId = d.driverId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' ORDER BY r.position ASC LIMIT 1
SELECT MAX(fastestLapSpeed) as fastest_lap_speed FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = 'Spanish Grand Prix' AND year = 2009)
SELECT r.rank FROM results r JOIN races rac ON r.raceId = rac.raceId JOIN drivers d ON r.driverId = d.driverId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' AND rac.year = 2008 AND rac.name = 'Chinese Grand Prix'
SELECT r.time FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN circuits c ON ra.circuitId = c.circuitId WHERE c.name = 'AustChineseralian Grand Prix' AND r.position = 2 AND r.year = 2008
SELECT COUNT(DISTINCT d.driverId) FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races ra ON r.raceId = ra.raceId WHERE ra.year = 2008 AND ra.circuitId = (SELECT circuitId FROM circuits WHERE name = 'Shanghai International Circuit') AND r.statusId = 1
SELECT ROUND((1 - (s2.points / s1.points) * 100), 2) AS percentage_difference FROM driverStandings s1 JOIN driverStandings s2 ON s1.raceId = s2.raceId WHERE s1.raceId = (SELECT raceId FROM races WHERE name = 'Australian Grand Prix' AND year = 2008) AND s1.position = 1 AND s2.position = (SELECT MAX(position) FROM driverStandings WHERE raceId = (SELECT raceId FROM races WHERE name = 'Australian Grand Prix' AND year = 2008))
SELECT COUNT(*) FROM "circuits" WHERE "location" = 'Adelaide' AND "country" = 'Australia'
SELECT MAX(cr.points) FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId WHERE c.nationality = 'British'
SELECT c.name FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId WHERE cr.raceId = 291 AND cr.points = 0
SELECT COUNT(DISTINCT cr.constructorId) FROM constructorResults cr WHERE cr.points = 0 AND cr.constructorId IN ( SELECT constructorId FROM constructorStandings cs WHERE cs.position = 1 AND cs.raceId IN ( SELECT raceId FROM races r WHERE r.year = 2023 ) )
SELECT ROUND(SUM(CASE WHEN r.status = 'Finished' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS completion_percentage FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races rac ON r.raceId = rac.raceId WHERE d.nationality = 'Japanese' AND rac.year BETWEEN 2007 AND 2009
SELECT AVG(CAST(r.time AS REAL) / 60.0) AS avg_time_seconds FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN seasons s ON ra.year = s.year WHERE s.year < 1975 AND r.position = 1
SELECT r.fastestLap FROM results r JOIN driverStandings ds ON r.driverId = ds.driverId JOIN races rac ON r.raceId = rac.raceId WHERE ds.position = 1 AND rac.year = 2009 AND r.fastestLap IS NOT NULL ORDER BY r.fastestLap DESC LIMIT 1
SELECT AVG(fastestLapSpeed) FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = 'Spanish Grand Prix' AND year = 2009)
SELECT CAST(SUM(CASE WHEN dob < '1985-01-01' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM lapTimes WHERE raceId IN (SELECT raceId FROM races WHERE year BETWEEN 2000 AND 2005) AND lap > 50
SELECT COUNT(*) FROM lapTimes WHERE time < '02:00:00' AND nationality = 'French'
SELECT code FROM drivers WHERE nationality = 'American'
SELECT d.code, COUNT(*) FILTER (WHERE d.nationality = 'Netherlandic') AS netherlandic_count FROM drivers d ORDER BY d.dob DESC LIMIT 3
SELECT d.driverRef FROM drivers d WHERE d.nationality = 'German' ORDER BY d.dob ASC LIMIT 1
SELECT d.driverId, d.code FROM drivers d JOIN results r ON d.driverId = r.driverId WHERE d.dob = '1971-01-01' AND r.fastestLap IS NOT NULL AND r.fastestLap > 0 ORDER BY r.fastestLap ASC LIMIT 1
SELECT COUNT(*) FROM results WHERE raceId >= 50 AND raceId <= 100 AND statusId = (SELECT statusId FROM status WHERE status = 'Disqualified')
SELECT COUNT(*) AS times, location, lat, lng FROM circuits WHERE country = 'Austria'
SELECT s.year, r.name, r.date, r.time FROM races r JOIN seasons s ON r.year = s.year JOIN drivers d ON r.driverId = d.driverId JOIN results res ON r.raceId = res.raceId JOIN qualifying q ON r.raceId = q.raceId WHERE d.dob = (SELECT MIN(dob) FROM drivers) ORDER BY r.raceId ASC LIMIT 1
SELECT d.surname, d.forename, d.nationality, AVG(CAST(p.milliseconds AS REAL) / 1000.0) AS avg_pit_stop_seconds FROM drivers d JOIN pitStops p ON d.driverId = p.driverId WHERE d.nationality = 'German' AND d.dob >= DATE('1980-01-01') AND d.dob <= DATE('1985-12-31') GROUP BY d.driverId ORDER BY avg_pit_stop_seconds ASC LIMIT 3
SELECT d.surname, d.forename, r.time FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races rac ON r.raceId = rac.raceId WHERE rac.name = 'Canadian Grand Prix' AND rac.year = 2008 AND r.position = 1
SELECT c.constructorRef, c.url FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId JOIN races r ON cr.raceId = r.raceId WHERE r.year = 2009 AND r.name = 'Singapore Grand Prix' AND cr.status = 'Finished' ORDER BY cr.points DESC LIMIT 1
SELECT sp.power_name FROM "superpower" sp JOIN "hero_power" hp ON sp.id = hp.power_id JOIN "superhero" s ON hp.hero_id = s.id WHERE s.superhero_name = '3-D Man'
SELECT cr.points, c.name, c.nationality FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId JOIN races r ON cr.raceId = r.raceId JOIN circuits ci ON r.circuitId = ci.circuitId WHERE ci.name = 'Monaco' AND r.year BETWEEN 1980 AND 2010 ORDER BY cr.points DESC LIMIT 1
SELECT d.forename || ' ' || d.surname AS full_name FROM drivers d JOIN results r ON d.driverId = r.driverId JOIN races rac ON r.raceId = rac.raceId JOIN circuits c ON rac.circuitId = c.circuitId WHERE c.name = 'Marina Bay Street Circuit' AND c.country = 'Singapore' AND r.position = 1 AND r.raceId IN ( SELECT raceId FROM races WHERE year = 2008 ORDER BY round LIMIT 3 ) LIMIT 1
SELECT d.forename, d.surname, d.nationality, r.name FROM drivers d JOIN races r ON d.driverId = r.driverId JOIN results res ON d.driverId = res.driverId WHERE d.dob = (SELECT MIN(dob) FROM drivers) ORDER BY d.dob DESC LIMIT 1
SELECT COUNT(*) FROM results WHERE raceId = (SELECT raceId FROM races WHERE name = 'Canadian Grand Prix') AND statusId = (SELECT statusId FROM status WHERE status = 'Accident') GROUP BY driverId ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.forename, d.surname FROM drivers d JOIN lapTimes lt ON d.driverId = lt.driverId ORDER BY lt.milliseconds ASC LIMIT 20
SELECT l.* FROM lapTimes l JOIN races r ON l.raceId = r.raceId JOIN circuits c ON r.circuitId = c.circuitId WHERE c.country = 'Italy'
SELECT COUNT(*) FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'Super Strength' AND s.height_cm > 200
SELECT COUNT(*) FROM superhero s JOIN colour c ON s.eye_colour_id = c.id JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE c.colour = 'blue' AND sp.power_name = 'Agility'
SELECT s.superhero_name FROM superhero s JOIN colour c1 ON s.eye_colour_id = c1.id JOIN colour c2 ON s.hair_colour_id = c2.id WHERE c1.colour = 'blue' AND c2.colour = 'blond'
SELECT s.superhero_name, s.height_cm FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE p.publisher_name = 'Marvel Comics' ORDER BY s.height_cm DESC
SELECT c.colour, COUNT(s.id) AS popularity FROM superhero s JOIN colour c ON s.eye_colour_id = c.id JOIN publisher p ON s.publisher_id = p.id WHERE p.publisher_name = 'Marvel Comics' GROUP BY c.colour ORDER BY popularity DESC
SELECT s.superhero_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE p.publisher_name = 'Marvel Comics' AND sp.power_name = 'Super Strength'
SELECT p.publisher_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id ORDER BY s.weight_kg DESC LIMIT 1
SELECT COUNT(*) FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = 'gold') AND publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'intelligence' ORDER BY ha.attribute_value ASC LIMIT 1
SELECT r.race FROM superhero s JOIN race r ON s.race_id = r.id WHERE s.superhero_name = 'Copycat'
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id WHERE ha.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'durability') AND ha.attribute_value < 50
SELECT s.superhero_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'death touch'
SELECT COUNT(*) FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id WHERE s.gender_id = (SELECT id FROM gender WHERE gender = 'female') AND ha.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength') AND ha.attribute_value = 100
SELECT ROUND(COUNT(CASE WHEN s.alignment_id = (SELECT id FROM alignment WHERE alignment = 'selfish' OR alignment = 'neutral') THEN 1 END) * 100.0 / COUNT(*), 2) AS percentage, COUNT(CASE WHEN s.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics') THEN 1 END) AS marvel_count FROM superhero s
SELECT ABS((SELECT COUNT(*) FROM superhero WHERE publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'DC')) - (SELECT COUNT(*) FROM superhero WHERE publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel'))) AS difference
SELECT publisher_id FROM superhero WHERE superhero_name = 'Star Trek'
SELECT COUNT(*) FROM superhero WHERE full_name IS NULL
SELECT AVG(s.weight_kg) FROM superhero s JOIN gender g ON s.gender_id = g.id WHERE g.gender = 'female'
SELECT DISTINCT sp.power_name FROM "superpower" sp JOIN "hero_power" hp ON sp.id = hp.power_id JOIN "superhero" s ON hp.hero_id = s.id JOIN "gender" g ON s.gender_id = g.id WHERE g.gender = 'male' ORDER BY sp.power_name LIMIT 5
SELECT s.superhero_name FROM superhero s WHERE s.height_cm BETWEEN 170 AND 190 AND s.eye_colour_id IS NULL
SELECT c.colour FROM superhero s JOIN colour c ON s.hair_colour_id = c.id WHERE s.height_cm = 185 AND s.race_id = (SELECT id FROM race WHERE race = 'Human')
SELECT CAST(SUM(CASE WHEN s.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics') THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM superhero s WHERE s.height_cm BETWEEN 150 AND 180
SELECT s.superhero_name FROM superhero s JOIN gender g ON s.gender_id = g.id WHERE g.gender = 'male' AND s.weight_kg > (SELECT AVG(weight_kg) * 0.79 FROM superhero)
SELECT sp.power_name FROM "hero_power" hp JOIN "superpower" sp ON hp.power_id = sp.id WHERE hp.hero_id = 1
SELECT COUNT(*) FROM hero_power JOIN superpower ON hero_power.power_id = superpower.id WHERE superpower.power_name = 'stealth'
SELECT s.full_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'strength' ORDER BY ha.attribute_value DESC LIMIT 1
SELECT s.superhero_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE p.publisher_name = 'Dark Horse Comics' ORDER BY s.id DESC LIMIT 1
SELECT c.colour AS eyes, c2.colour AS hair, c3.colour AS skin FROM superhero s JOIN colour c ON s.eye_colour_id = c.id JOIN colour c2 ON s.hair_colour_id = c2.id JOIN colour c3 ON s.skin_colour_id = c3.id JOIN gender g ON s.gender_id = g.id JOIN publisher p ON s.publisher_id = p.id WHERE g.gender = 'female' AND p.publisher_name = 'Dark Horse Comics'
SELECT p.publisher_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE s.eye_colour_id = s.hair_colour_id AND s.eye_colour_id = s.skin_colour_id AND s.hair_colour_id = s.skin_colour_id
SELECT CAST(SUM(CASE WHEN c.colour = 'blue' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE s.gender_id = (SELECT id FROM gender WHERE gender = 'female')
SELECT COUNT(*) FROM hero_power WHERE hero_id = (SELECT id FROM superhero WHERE superhero_name = 'Amazo')
SELECT s.height_cm FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE c.colour = 'amber'
SELECT s.superhero_name FROM superhero s JOIN colour c1 ON s.eye_colour_id = c1.id JOIN colour c2 ON s.hair_colour_id = c2.id WHERE c1.colour = 'black' AND c2.colour = 'black'
SELECT s.superhero_name FROM superhero s JOIN alignment a ON s.alignment_id = a.id WHERE a.alignment = 'neutral'
SELECT COUNT(*) FROM hero_attribute WHERE attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'strength' ORDER BY attribute_value DESC LIMIT 1)
SELECT CAST(SUM(CASE WHEN g.gender = 'Female' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM superhero s JOIN gender g ON s.gender_id = g.id JOIN publisher p ON s.publisher_id = p.id WHERE p.publisher_name = 'Marvel Comics'
SELECT (SELECT weight_kg FROM superhero WHERE full_name = 'Emil Blonsky') - (SELECT weight_kg FROM superhero WHERE full_name = 'Charles Chandler')
SELECT AVG(height_cm) FROM superhero
SELECT sp.power_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE s.superhero_name = 'Abomination'
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'speed' ORDER BY ha.attribute_value DESC LIMIT 1
SELECT a.attribute_name, ha.attribute_value FROM "hero_attribute" ha JOIN "attribute" a ON ha.attribute_id = a.id JOIN "superhero" s ON ha.hero_id = s.id WHERE s.superhero_name = '3-D Man'
SELECT s.superhero_name FROM superhero s JOIN colour c1 ON s.eye_colour_id = c1.id JOIN colour c2 ON s.hair_colour_id = c2.id WHERE c1.colour = 'blue' AND c2.colour = 'brown'
SELECT p.publisher_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE s.superhero_name IN ('Hawkman', 'Karate Kid', 'Speedy')
SELECT CAST(SUM(CASE WHEN c.colour = 'blue' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM superhero s JOIN colour c ON s.eye_colour_id = c.id
SELECT CAST(SUM(CASE WHEN g.gender = 'male' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN g.gender = 'female' THEN 1 ELSE 0 END) * 100 AS ratio FROM superhero s JOIN gender g ON s.gender_id = g.id
SELECT c.colour FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE s.full_name = 'Karen Beecher-Duncan'
SELECT COUNT(DISTINCT s.id) AS blue_eyes_count, COUNT(DISTINCT s.id) AS no_eye_color_count FROM superhero s WHERE s.weight_kg IS NULL AND s.eye_colour_id IS NOT NULL AND s.eye_colour_id IN (SELECT id FROM colour WHERE colour = 'blue') UNION SELECT COUNT(DISTINCT s.id) AS blue_eyes_count, COUNT(DISTINCT s.id) AS no_eye_color_count FROM superhero s WHERE s.weight_kg IS NULL AND s.eye_colour_id IS NULL
SELECT COUNT(*) FROM superhero s JOIN colour c ON s.skin_colour_id = c.id JOIN alignment a ON s.alignment_id = a.id WHERE c.colour = 'green' AND a.alignment = 'villain'
SELECT DISTINCT s.superhero_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'control wind' ORDER BY s.superhero_name
SELECT g.gender FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id JOIN gender g ON s.gender_id = g.id WHERE sp.power_name = 'Phoenix Force'
SELECT (SELECT COUNT(*) FROM superhero WHERE publisher_id IN (SELECT id FROM publisher WHERE publisher_name = 'DC')) - (SELECT COUNT(*) FROM superhero WHERE publisher_id IN (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')) AS difference
SELECT u1.DisplayName, u1.Reputation, u2.DisplayName, u2.Reputation FROM users u1 JOIN users u2 ON u1.Id = u2.Id WHERE (u1.DisplayName = 'Harlan' OR u1.DisplayName = 'Jarrod Dixon') ORDER BY Reputation DESC LIMIT 1
SELECT DisplayName FROM users WHERE CreationDate LIKE '2011%'
SELECT COUNT(*) FROM users WHERE LastAccessDate > '2014-09-01'
SELECT OwnerDisplayName FROM posts WHERE Title = 'Eliciting priors from experts'
SELECT COUNT(*) FROM posts WHERE OwnerUserId = (SELECT Id FROM users WHERE DisplayName = 'csgillespie')
SELECT OwnerDisplayName FROM posts WHERE Title = 'Examples for teaching: Correlation does not mean causation' AND OwnerUserId = (SELECT LastEditorUserId FROM posts WHERE Id = (SELECT Id FROM posts WHERE Title = 'Examples for teaching: Correlation does not mean causation'))
SELECT COUNT(*) FROM posts WHERE OwnerUserId IN (SELECT Id FROM users WHERE Age > 18) AND Score > 19
SELECT Body FROM posts WHERE Id = (SELECT ExcerptPostId FROM tags WHERE TagName = 'bayesian')
SELECT AVG(p.Score) AS average_score FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'csgillespie'
SELECT CAST(SUM(CASE WHEN u.Age > 18 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Score > 5
SELECT p.FavoriteCount FROM comments c JOIN posts p ON c.PostId = p.Id WHERE c.UserId = 3025 AND c.CreationDate = '2014-04-23 20:29:39'
SELECT CASE WHEN p.AcceptedAnswerId IS NOT NULL THEN 'Yes' ELSE 'No' END AS IsWellFinished FROM posts p JOIN comments c ON p.Id = c.PostId WHERE c.UserId = 23853 AND c.CreationDate = '2013-07-12 09:08:18'
SELECT COUNT(*) FROM posts WHERE OwnerUserId = (SELECT Id FROM users WHERE DisplayName = 'Tiago Pasqualini')
SELECT u.DisplayName FROM users u JOIN votes v ON u.Id = v.UserId WHERE v.PostId = 6347 AND v.VoteTypeId = 1
SELECT COUNT(p.Id) * 1.0 / COUNT(v.Id) AS ratio FROM posts p LEFT JOIN votes v ON p.Id = v.PostId WHERE p.OwnerUserId = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT * FROM comments WHERE Score = 17
SELECT u.DisplayName FROM users u JOIN comments c ON u.Id = c.UserId WHERE c.Text = 'thank you user93!'
SELECT u.DisplayName, u.Reputation FROM users u JOIN posts p ON u.Id = p.OwnerUserId WHERE p.Title = 'Understanding what Dassault iSight is doing?'
SELECT OwnerDisplayName FROM posts WHERE Title = 'Open source tools for visualizing multi-dimensional data'
SELECT c.* FROM comments c JOIN posts p ON c.PostId = p.Id WHERE p.Title = 'Why square the difference instead of taking the absolute value in standard deviation?' AND c.UserId IN ( SELECT DISTINCT ph.UserId FROM postHistory ph JOIN posts p ON ph.PostId = p.Id WHERE p.Title = 'Why square the difference instead of taking the absolute value in standard deviation?' )
SELECT u.DisplayName FROM users u JOIN votes v ON u.Id = v.UserId JOIN posts p ON v.PostId = p.Id WHERE v.BountyAmount = 50 AND LOWER(p.Title) LIKE '%variance%'
SELECT p.Title, ph.Comment, AVG(p.ViewCount) AS AverageViewCount FROM posts p JOIN postHistory ph ON p.Id = ph.PostId JOIN tags t ON p.Id = t.ExcerptPostId WHERE t.TagName = 'humor' GROUP BY p.Id, p.Title, ph.Comment
SELECT COUNT(*) FROM badges GROUP BY UserId HAVING COUNT(*) > 5
SELECT u.DisplayName FROM users u JOIN posts p ON u.Id = p.OwnerUserId JOIN postHistory ph ON p.Id = ph.PostId WHERE u.Views >= 1000 GROUP BY u.Id, u.DisplayName HAVING COUNT(DISTINCT ph.PostId) = 1
SELECT ROUND( (SUM(CASE WHEN YEAR("Date") = 2010 THEN 1 ELSE 0 END) - SUM(CASE WHEN YEAR("Date") = 2011 THEN 1 ELSE 0 END)) * 100.0 / NULLIF(SUM(CASE WHEN YEAR("Date") = 2010 THEN 1 ELSE 0 END) + SUM(CASE WHEN YEAR("Date") = 2011 THEN 1 ELSE 0 END)), 2 ) AS percentage_difference FROM "badges" WHERE "Date" >= '2010-01-01' AND "Date" <= '2011-12-31'
SELECT AVG(u.UpVotes), AVG(u.Age) FROM users u JOIN posts p ON u.Id = p.OwnerUserId WHERE p.OwnerUserId = u.Id GROUP BY u.Id HAVING COUNT(p.Id) > 10
SELECT CAST(SUM(CASE WHEN YEAR(v.CreationDate) = 2010 THEN 1 ELSE 0 END) AS REAL) / NULLIF(SUM(CASE WHEN YEAR(v.CreationDate) IN (2010, 2011) THEN 1 ELSE 0 END), 0) AS ratio FROM votes v
SELECT Id FROM posts WHERE OwnerUserId = (SELECT Id FROM users WHERE DisplayName = 'slashnick') ORDER BY AnswerCount DESC LIMIT 1
SELECT p1.Title, p1.ViewCount, p2.ViewCount FROM posts p1 JOIN posts p2 ON p1.Id = p2.Id JOIN users u1 ON p1.OwnerUserId = u1.Id JOIN users u2 ON p2.OwnerUserId = u2.Id WHERE (u1.DisplayName = 'Harvey Motulsky' OR u2.DisplayName = 'Harvey Motulsky') AND (u1.DisplayName = 'Noah Snyder' OR u2.DisplayName = 'Noah Snyder') ORDER BY p1.ViewCount DESC LIMIT 1
SELECT DISTINCT t.TagName FROM posts p JOIN users u ON p.OwnerUserId = u.Id JOIN tags t ON p.Id = t.ExcerptPostId WHERE u.DisplayName = 'Mark Meckes' AND p.CommentCount = 0
SELECT CAST(SUM(CASE WHEN p.Tags LIKE '%R%' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM posts p WHERE p.OwnerUserId IN (SELECT Id FROM users WHERE DisplayName = 'Community')
SELECT SUM(p1.ViewCount) - SUM(p2.ViewCount) AS difference FROM posts p1 JOIN posts p2 ON p1.Id = p2.Id JOIN users u1 ON p1.OwnerUserId = u1.Id JOIN users u2 ON p2.OwnerUserId = u2.Id WHERE u1.DisplayName = 'Mornington' AND u2.DisplayName = 'Amos'
SELECT AVG(DATEDIFF('month', '2010-01-01', cl.CreationDate)) * 12.0 / COUNT(*) AS avg_monthly_links FROM postLinks cl WHERE cl.CreationDate >= '2010-01-01' AND cl.CreationDate < '2011-01-01' AND EXISTS ( SELECT 1 FROM posts p WHERE p.Id = cl.PostId AND p.AnswerCount <= 2 )
SELECT MIN(v.CreationDate) FROM votes v JOIN users u ON v.UserId = u.Id WHERE u.DisplayName = 'chl'
SELECT u.DisplayName FROM users u JOIN badges b ON u.Id = b.UserId WHERE b.Name = 'Autobiographer' ORDER BY b.Date LIMIT 1
SELECT COUNT(*) FROM users u JOIN posts p ON u.Id = p.OwnerUserId WHERE u.Location = 'United Kingdom' AND p.FavoriteCount >= 4
SELECT Id, Title FROM posts WHERE OwnerUserId = (SELECT Id FROM users WHERE DisplayName = 'Harvey Motulsky') ORDER BY ViewCount DESC LIMIT 1
SELECT p.Id, u.DisplayName FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.CreationDate >= '2010-01-01' AND p.CreationDate < '2011-01-01' ORDER BY p.Score DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN p.OwnerUserId IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS REAL) AS percentage FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.Reputation > 1000 AND strftime('%Y', u.LastAccessDate) = '2011'
SELECT SUM(p.ViewCount) AS total_views, u.DisplayName AS last_editor FROM posts p JOIN users u ON p.LastEditorUserId = u.Id WHERE p.Title = 'Computer Game Datasets'
SELECT COUNT(*) FROM comments c JOIN posts p ON c.PostId = p.Id WHERE p.Score = (SELECT MAX(Score) FROM posts)
SELECT c.Text, u.DisplayName FROM comments c JOIN users u ON c.UserId = u.Id JOIN posts p ON c.PostId = p.Id WHERE p.Title = 'Analysing wind data with R' ORDER BY c.Id DESC LIMIT 10
SELECT CAST(SUM(CASE WHEN p.Score > 50 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) FROM posts p WHERE p.OwnerUserId = (SELECT MAX(u.Reputation) FROM users u)
SELECT "ExcerptPostId", "WikiPostId" FROM "tags" WHERE "TagName" = 'sample'
SELECT u.Reputation, u.UpVotes FROM users u JOIN comments c ON u.Id = c.UserId WHERE c.Text = 'fine, you win :)'
SELECT c.Id, c.Score, c.Text, c.CreationDate, c.PostId, c.UserDisplayName FROM comments c JOIN posts p ON c.PostId = p.Id WHERE p.ViewCount BETWEEN 100 AND 150 ORDER BY c.Score DESC LIMIT 1
SELECT COUNT(*) FROM comments c JOIN posts p ON c.PostId = p.Id WHERE p.CommentCount = 1 AND c.Score = 0
SELECT CAST(SUM(CASE WHEN u.UpVotes = 0 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM comments c JOIN users u ON c.UserId = u.Id WHERE c.Score BETWEEN 5 AND 10
SELECT * FROM "cards" WHERE "hasFoil" = 1
SELECT * FROM "cards" WHERE "borderColor" IS NULL AND "hasFoil" = 0
SELECT c.name, c.printings FROM "cards" c JOIN "legalities" l ON c.uuid = l.uuid WHERE c.rarity = 'mythic' AND c.printings IS NOT NULL AND l.format = 'gladiator' AND l.status = 'banned'
SELECT l.format, l.status FROM legalities l JOIN cards c ON l.uuid = c.uuid WHERE c.type = 'Artifact' AND c.otherFaceIds IS NULL AND l.format = 'Vintage'
SELECT c.id, c.artist FROM "cards" c JOIN "legalities" l ON c.uuid = l.uuid WHERE c.power IS NULL AND l.format = 'commander' AND l.status = 'legal'
SELECT c.name, c.uuid, COALESCE(r.text, 'No rulings found') AS ruling_text, COALESCE(r.degraded_properties, 'No degraded properties found') AS degraded_properties FROM cards c LEFT JOIN rulings r ON c.uuid = r.uuid WHERE c.artist = 'Stephen Daniel'
SELECT c.name, c.artist, c.isPromo FROM cards c JOIN legalities l ON c.uuid = l.uuid GROUP BY c.uuid ORDER BY COUNT(l.id) DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN language = 'Chinese Simplified' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM foreign_data
SELECT COUNT(*) FROM cards WHERE power = 'Infinite'
SELECT borderColor FROM "cards" WHERE name = 'Ancestor''s Chosen'
SELECT r.text FROM rulings r JOIN cards c ON r.uuid = c.uuid WHERE c.name = 'Benalish Knight'
SELECT CAST(SUM(CASE WHEN borderColor = 'borderless' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "cards"
SELECT CAST(SUM(CASE WHEN f.language = 'French' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "cards" c JOIN "foreign_data" f ON c.uuid = f.uuid WHERE c.isStorySpotlight = 1
SELECT COUNT(*) FROM "cards" WHERE "originalType" = 'Summon - Angel' AND "subtypes" != 'Angel'
SELECT id FROM "cards" WHERE "duelDeck" = 'a'
SELECT COUNT(*) FROM cards WHERE borderColor = 'white' AND status = 'banned'
SELECT c.name, c.uuid FROM "cards" c JOIN "foreign_data" fd ON c.uuid = fd.uuid WHERE c.type = 'Artifact' AND c.colorIdentity = 'black' AND fd.language IS NOT NULL
SELECT name, manaCost FROM "cards" WHERE layout = 'normal' AND frameVersion = '2003' AND borderColor = 'black' AND availability = 'paper' AND mtgoFoilId IS NOT NULL
SELECT CAST(SUM(CASE WHEN isStorySpotlight = 1 AND isTextless = 1 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage, id FROM "cards" WHERE isStorySpotlight = 1 GROUP BY id
SELECT COUNT(*) FROM sets WHERE type = 'Commander' AND setCode IN (SELECT setCode FROM set_translations WHERE language = 'pt-BR')
SELECT DISTINCT type FROM cards WHERE type IS NOT NULL
SELECT COUNT(*) FROM "cards" WHERE "power" IS NOT NULL AND "power" != '' AND "text" IS NOT NULL AND "text" != ''
SELECT COUNT(*) FROM cards c JOIN rulings r ON c.uuid = r.uuid WHERE c.type = 'Pre-modern' AND r.text = 'This is a triggered mana ability.' AND c.otherFaceIds IS NULL
SELECT f.name AS foreign_name FROM "foreign_data" f JOIN "cards" c ON f.uuid = c.uuid WHERE c.type = 'Creature' AND c.layout = 'normal' AND c.borderColor = 'black' AND c.artist = 'Matthew D. Wilson' AND f.language = 'French'
SELECT DISTINCT st.language FROM sets s JOIN set_translations st ON s.code = st.setCode WHERE s.block = 'Ravnica' AND s.totalSetSize = 180
SELECT CAST(SUM(CASE WHEN hasContentWarning = 0 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM cards WHERE "type" = 'Commander' AND status = 'Legal'
SELECT CAST(SUM(CASE WHEN f.language = 'French' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "cards" c JOIN "foreign_data" f ON c.uuid = f.uuid WHERE c.power IS NULL
SELECT f.language FROM "foreign_data" f WHERE f.uuid = (SELECT uuid FROM "cards" WHERE multiverseId = 149934)
SELECT CAST(SUM(CASE WHEN layout = 'normal' THEN 1 ELSE 0 END) AS REAL) / COUNT(*) * 100 AS proportion FROM "cards"
SELECT DISTINCT language FROM set_translations WHERE setCode = 'ARC'
SELECT f.language FROM "foreign_data" f WHERE f.uuid = (SELECT uuid FROM "cards" WHERE name = 'A Pedra Fellwar')
SELECT name, convertedManaCost FROM cards WHERE name IN ('Serra Angel', 'Shrine Keeper') ORDER BY convertedManaCost DESC LIMIT 1
SELECT s.name FROM sets s JOIN set_translations st ON s.code = st.setCode JOIN cards c ON c.uuid = st.uuid WHERE c.name = 'Ancestor''s Chosen' AND st.language = 'Italian'
SELECT COUNT(*) > 0 FROM "cards" c JOIN "foreign_data" fd ON c.uuid = fd.uuid WHERE c.setCode = 'AC' AND fd.language = 'ko'
SELECT COUNT(*) FROM "cards" JOIN "sets" ON "cards"."setCode" = "sets"."code" WHERE "sets"."name" = 'Hauptset Zehnte Edition' AND "cards"."artist" = 'Adam Rex'
SELECT translation FROM set_translations WHERE setCode = (SELECT code FROM sets WHERE name = 'Eighth Edition') AND language = 'Simplified Chinese'
SELECT COUNT(*) > 0 FROM cards c JOIN sets s ON c.setCode = s.code WHERE c.name = 'Angel of Mercy' AND s.booster = 'Magic: The Gathering Online'
SELECT COUNT(*) FROM sets s JOIN set_translations st ON s.code = st.setCode WHERE s.block = 'Ice Age' AND st.language = 'Italian'
SELECT COUNT(*) FROM cards WHERE name = 'Adarkar Valkyrie' AND availability = 'Outside the United States'
SELECT COUNT(*) FROM sets s JOIN set_translations st ON s.code = st.setCode WHERE s.baseSetSize < 100
SELECT DISTINCT artist FROM "cards" WHERE "setCode" = 'Coldsnap' AND artist IN ('Jeremy Jarvis', 'Aaron Miller', 'Chippy')
SELECT COUNT(*) FROM "cards" c JOIN "sets" s ON c.setCode = s.code WHERE c.convertedManaCost > 5 AND s.name = 'Coldsnap' AND c.power IS NULL
SELECT flavorText FROM foreign_data WHERE uuid = (SELECT uuid FROM "cards" WHERE name = 'Ancestor''s Chosen') AND language = 'Italian'
SELECT f.text FROM "foreign_data" f JOIN "rulings" r ON f.uuid = r.uuid JOIN "cards" c ON f.uuid = c.uuid JOIN "sets" s ON c.setCode = s.code WHERE s.name = 'Coldsnap' AND f.language = 'Italian'
SELECT f.name FROM "foreign_data" f JOIN "cards" c ON f.uuid = c.uuid JOIN "sets" s ON c.setCode = s.code WHERE s.code = 'Coldsnap' ORDER BY c.convertedManaCost DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN convertedManaCost = 7 THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "cards" WHERE setCode = 'Coldsnap'
SELECT CAST(SUM(CASE WHEN power = '10' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM "cards" WHERE setCode = 'COLD'
SELECT l.format, COUNT(*) AS banned_count FROM legalities l WHERE l.status = 'Banned' GROUP BY l.format ORDER BY banned_count DESC LIMIT 1
SELECT c.name, l.format FROM "cards" c JOIN "legalities" l ON c.uuid = l.uuid WHERE c.edhrecRank = 1 AND l.format = 'Banned'
SELECT c.name, l.format FROM "cards" c JOIN "legalities" l ON c.uuid = l.uuid JOIN "sets" s ON c.setCode = s.code WHERE s.name = 'Hour of Devastation' ORDER BY c.name, l.format
SELECT s.name FROM sets s WHERE s.code IN ( SELECT setCode FROM set_translations WHERE language = 'Japanese' ) AND s.code NOT IN ( SELECT setCode FROM set_translations WHERE language = 'Japanese' ) AND s.code IN ( SELECT setCode FROM set_translations WHERE language = 'Korean' )
SELECT DISTINCT c.frameVersion AS frame_style, c.name, c.text FROM cards c WHERE c.artist = 'Allen Williams' UNION SELECT DISTINCT c.frameVersion AS frame_style, c.name, c.text FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE l.format = 'banned'
SELECT bond_type, COUNT(*) AS count FROM bond GROUP BY bond_type ORDER BY count DESC LIMIT 1
SELECT AVG(o_count) AS avg_oxygen_count FROM ( SELECT COUNT(*) AS o_count FROM "atom" WHERE "element" = 'O' AND "atom_id" IN ( SELECT "atom_id" FROM "connected" WHERE "bond_id" IN ( SELECT "bond_id" FROM "bond" WHERE "bond_type" = 'single' ) ) )
SELECT AVG(CASE WHEN b.bond_type = 'single' THEN 1 ELSE 0 END) FROM molecule m JOIN connected c ON m.molecule_id = c.molecule_id JOIN bond b ON c.bond_id = b.bond_id JOIN atom a ON c.atom_id = a.atom_id WHERE m.label LIKE '%carcinogenic%'
SELECT m.* FROM molecule m JOIN bond b ON m.molecule_id = b.molecule_id JOIN connected c ON b.bond_id = c.bond_id WHERE b.bond_type = 'triple' AND m.label LIKE '%carcinogenic%'
SELECT CAST(SUM(CASE WHEN a.element = 'C' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS carbon_percentage FROM "atom" a JOIN "bond" b ON a.molecule_id = b.molecule_id JOIN "connected" c ON a.atom_id = c.atom_id WHERE b.bond_type = 'double'
SELECT DISTINCT a.element FROM "atom" a JOIN "connected" c ON a.atom_id = c.atom_id JOIN "molecule" m ON a.molecule_id = m.molecule_id WHERE m.label = 'TR004_8_9'
SELECT DISTINCT a.element FROM "atom" a JOIN "connected" c ON a.atom_id = c.atom_id JOIN "bond" b ON c.bond_id = b.bond_id WHERE b.bond_type = 'double'
SELECT m.label, COUNT(*) AS count FROM molecule m JOIN atom a ON m.molecule_id = a.molecule_id WHERE a.element = 'H' GROUP BY m.label ORDER BY count DESC LIMIT 1
SELECT a.element, COUNT(*) AS count FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id JOIN bond b ON a.molecule_id = b.molecule_id JOIN connected c ON a.atom_id = c.atom_id WHERE m.label NOT LIKE '%carcinogenic%' GROUP BY a.element ORDER BY count ASC LIMIT 1
SELECT bond_type FROM bond b JOIN connected c ON b.bond_id = c.bond_id WHERE c.atom_id = 'TR004_8' AND c.atom_id2 = 'TR004_20'
SELECT COUNT(*) FROM atom a JOIN bond b ON a.molecule_id = b.molecule_id JOIN connected c ON a.atom_id = c.atom_id WHERE b.bond_type = 'single' AND (a.element = 'iodine' OR a.element = 'sulfur')
SELECT CAST(SUM(CASE WHEN a.element = 'F' THEN 0 ELSE 1 END) AS REAL) * 100.0 / COUNT(*) FROM molecule m JOIN atom a ON m.molecule_id = a.molecule_id WHERE m.label LIKE '%carcinogenic%'
SELECT CAST(SUM(CASE WHEN b.bond_type = 'triple' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM molecule m JOIN bond b ON m.molecule_id = b.molecule_id
SELECT element FROM atom WHERE molecule_id = 'TR000' ORDER BY element ASC LIMIT 3
SELECT CAST(SUM(CASE WHEN b.bond_type = 'double' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM bond b WHERE b.molecule_id = 'TR008'
SELECT ROUND(COUNT(CASE WHEN m.label = 'carcinogenic' THEN 1 END) * 100.0 / COUNT(*), 3) AS percentage FROM molecule m
SELECT CAST(SUM(CASE WHEN a.element = 'H' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS hydrogen_percentage FROM "atom" a WHERE a.molecule_id = 'TR206'
SELECT a.element, m.label FROM "atom" a JOIN "molecule" m ON a.molecule_id = m.molecule_id JOIN "bond" b ON a.atom_id IN (SELECT atom_id FROM "connected" WHERE bond_id = b.bond_id) JOIN "connected" c ON a.atom_id = c.atom_id WHERE m.molecule_id = 'TR060'
SELECT b.bond_type, COUNT(*) AS bond_count, m.label FROM bond b JOIN molecule m ON b.molecule_id = m.molecule_id WHERE b.molecule_id = 'TR010' GROUP BY b.bond_type ORDER BY bond_count DESC LIMIT 1
SELECT m.label FROM molecule m JOIN bond b ON m.molecule_id = b.molecule_id JOIN connected c ON b.bond_id = c.bond_id WHERE b.bond_type = 'single' AND m.carcinogenic = 0 ORDER BY m.label ASC LIMIT 3
SELECT COUNT(*) FROM "bond" b JOIN "connected" c ON b.bond_id = c.bond_id WHERE b.molecule_id = 'TR009' AND (c.atom_id = '12' OR c.atom_id2 = '12')
SELECT b.bond_type, a1.element AS atom1, a2.element AS atom2 FROM bond b JOIN connected c ON b.bond_id = c.bond_id JOIN atom a1 ON c.atom_id = a1.atom_id JOIN atom a2 ON c.atom_id2 = a2.atom_id WHERE b.bond_id = 'TR001_6_9'
SELECT COUNT(*) FROM connected WHERE atom_id = '19'
SELECT a.element FROM "atom" a JOIN "molecule" m ON a.molecule_id = m.molecule_id WHERE m.label = 'TR004'
SELECT DISTINCT m.molecule_id FROM "atom" a JOIN "molecule" m ON a.molecule_id = m.molecule_id WHERE a.atom_id BETWEEN '21' AND '25' AND m.label = 'carcinogenic'
SELECT b.bond_id, b.bond_type FROM bond b JOIN connected c ON b.bond_id = c.bond_id JOIN atom a1 ON c.atom_id = a1.atom_id JOIN atom a2 ON c.atom_id2 = a2.atom_id WHERE a1.element = 'phosphorus' AND a2.element = 'nitrogen' OR a1.element = 'nitrogen' AND a2.element = 'phosphorus'
SELECT m.label FROM molecule m JOIN bond b ON m.molecule_id = b.molecule_id JOIN connected c ON b.bond_id = c.bond_id WHERE b.bond_type = 'double' GROUP BY m.molecule_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(bond_count) AS avg_bonds FROM ( SELECT COUNT(*) AS bond_count FROM connected JOIN atom ON connected.atom_id = atom.atom_id WHERE atom.element = 'iodine' )
SELECT a.element FROM "atom" a WHERE a.atom_id NOT IN (SELECT DISTINCT atom_id FROM "connected")
SELECT a.atom_id FROM "atom" a JOIN "connected" c ON a.atom_id = c.atom_id JOIN "bond" b ON c.bond_id = b.bond_id WHERE b.bond_type = 'triple' AND a.molecule_id = (SELECT molecule_id FROM "molecule" WHERE label = 'TR041')
SELECT element FROM "atom" WHERE "molecule_id" = 'TR144_8_19'
SELECT DISTINCT a.element FROM "atom" a JOIN "connected" c ON a.atom_id = c.atom_id JOIN "bond" b ON c.bond_id = b.bond_id WHERE b.bond_type = 'triple'
SELECT CAST(SUM(CASE WHEN b.bond_type = 'single' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) FROM "bond" b
SELECT COUNT(DISTINCT a.atom_id) FROM atom a JOIN bond b ON a.molecule_id = b.molecule_id JOIN connected c ON a.atom_id = c.atom_id WHERE b.bond_type = 'triple' AND (a.element = 'phosphorus' OR a.element = 'bromine')
SELECT CAST(SUM(CASE WHEN a.element = 'chlorine' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS chlorine_percentage FROM "atom" a JOIN "bond" b ON a.molecule_id = b.molecule_id JOIN "connected" c ON a.atom_id = c.atom_id WHERE b.bond_type = 'single'
SELECT a.element FROM "atom" a JOIN "connected" c ON a.atom_id = c.atom_id WHERE c.bond_id = 'TR001_10_11'
SELECT CAST(SUM(CASE WHEN a.element = 'chlorine' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.label = 'carcinogenic'
SELECT COUNT(DISTINCT m.molecule_id) AS toxicology_element_count FROM molecule m JOIN atom a ON m.molecule_id = a.molecule_id JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE m.label = 'carcinogenic' ORDER BY a.atom_id LIMIT 1
SELECT CAST(SUM(CASE WHEN a.element = 'Hydrogen' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS ratio, m.label FROM "atom" a JOIN "molecule" m ON a.molecule_id = m.molecule_id WHERE m.molecule_id = 'TR006'
SELECT m.molecule_id, m.label FROM molecule m JOIN atom a ON m.molecule_id = a.molecule_id WHERE m.label NOT LIKE '%carcinogenic%' GROUP BY m.molecule_id HAVING COUNT(a.atom_id) > 5
SELECT COUNT(*) FROM satscores s JOIN schools sch ON s.cds = sch.CDSCode WHERE s.AvgScrMath > 400 AND sch.Virtual = 'Y'
SELECT "CDSCode" FROM "frpm" WHERE ("Enrollment (K-12)" > 500 OR "Enrollment (Ages 5-17)" > 500)
SELECT MAX(f.Percent_%)Eligible_FRPM_Ages_5_17 FROM "frpm" f JOIN "satscores" s ON f."CDSCode" = s."cds" WHERE s."NumGE1500" / s."enroll12" > 0.3
SELECT s."CharterNum", AVG(ss."AvgScrWrite") AS avg_write_score FROM "schools" s JOIN "satscores" ss ON s."CDSCode" = ss."cds" WHERE ss."AvgScrWrite" > 499 GROUP BY s."CDSCode", s."CharterNum" ORDER BY avg_write_score DESC
SELECT s."School", s."Street", s."StreetAbr", s."City", s."Zip" FROM "schools" s JOIN "frpm" f ON s."CDSCode" = f."CDSCode" WHERE ABS(f."Enrollment (K-12)" - f."Enrollment (Ages 5-17)") > 30
SELECT DISTINCT s.SchoolName FROM "schools" s JOIN "frpm" f ON s.CDSCode = f.CDSCode JOIN "satscores" sa ON s.CDSCode = sa.cds WHERE f."Percent (%) Eligible Free (K-12)" > 0.1 AND sa.NumGE1500 >= 1500
SELECT s.FundingType FROM schools s JOIN satscores ss ON s.CDSCode = ss.cds WHERE s.City = 'Riverside' AND ss.AvgScrMath > 400 GROUP BY s.FundingType
SELECT "School Name", "School", "Street", "City", "Zip", "State" FROM "frpm" JOIN "schools" ON "frpm"."CDSCode" = "schools"."CDSCode" WHERE "School Type" = 'High School' AND "County Name" = 'Monterey' AND "FRPM Count (Ages 5-17)" > 800
SELECT s."School", AVG(ss."AvgScrWrite"), s."Phone" FROM "schools" s JOIN "satscores" ss ON s."CDSCode" = ss."cds" WHERE s."OpenDate" > '1991-01-01' OR s."ClosedDate" < '2000-01-01' GROUP BY s."School", s."Phone"
SELECT s."School", s."DOCType" FROM "schools" s JOIN "frpm" f ON s."CDSCode" = f."CDSCode" WHERE s."FundingType" = 'Locally Funded' AND (f."Enrollment (K-12)" - f."Enrollment (Ages 5-17)") > ( SELECT AVG(f2."Enrollment (K-12)" - f2."Enrollment (Ages 5-17)") FROM "frpm" f2 JOIN "schools" s2 ON f2."CDSCode" = s2."CDSCode" WHERE s2."FundingType" = 'Locally Funded' )
SELECT "Percent (%) Eligible Free (K-12)" AS "Eligible Free Rate" FROM "frpm" ORDER BY "Enrollment (K-12)" DESC LIMIT 10
SELECT "School Name", "Percent (%) Eligible Free (K-12)" AS "Eligible Free Rate" FROM "frpm" WHERE "School Code" = '66' ORDER BY "FRPM Count (K-12)" DESC LIMIT 5
SELECT "Street", "City", "Zip", "State" FROM "schools" WHERE "CDSCode" = ( SELECT "CDSCode" FROM "frpm" ORDER BY "Percent (%) Eligible FRPM (K-12)" ASC LIMIT 1 )
SELECT s."AdmFName1", s."AdmLName1" FROM "schools" s JOIN "satscores" ss ON s."CDSCode" = ss."cds" WHERE ss."NumGE1500" = (SELECT MAX("NumGE1500") FROM "satscores") ORDER BY s."AdmFName1", s."AdmLName1"
SELECT AVG(s.NumTstTakr) FROM satscores s JOIN schools sch ON s.cds = sch.CDSCode WHERE sch.City = 'Fresno' AND sch.OpenDate >= '1980-01-01' AND sch.OpenDate <= '1980-12-31'
SELECT "Phone" FROM "schools" WHERE "School" = 'Fresno Unified' AND "CDSCode" IN (SELECT "cds" FROM "satscores" WHERE "AvgScrRead" = (SELECT MAX("AvgScrRead") FROM "satscores" WHERE "cname" = 'Fresno Unified'))
SELECT s.School FROM schools s JOIN satscores ss ON s.CDSCode = ss.cds WHERE s.Virtual = 1 AND s.School IN ( SELECT school_name FROM ( SELECT s.School, AVG(ss.AvgScrRead) AS avg_read FROM schools s JOIN satscores ss ON s.CDSCode = ss.cds GROUP BY s.School ORDER BY avg_read DESC ) LIMIT 5 ) ORDER BY s.School
SELECT s."School", AVG(ss."AvgScrWrite") AS "Average Writing Score" FROM "schools" s JOIN "satscores" ss ON s."CDSCode" = ss."cds" WHERE s."AdmFName1" = 'Ricci' AND s."AdmLName1" = 'Ulrich' GROUP BY s."School"
SELECT "School Name", "Enrollment (K-12)" FROM "frpm" WHERE "School Type" = 'Special' ORDER BY "Enrollment (K-12)" DESC LIMIT 1
SELECT COUNT(*)/12.0 AS monthly_avg_schools FROM schools WHERE County = 'Alameda' AND District = 'Elementary School District' AND OpenDate >= '1980-01-01' AND OpenDate < '1981-01-01'
SELECT CAST(SUM(CASE WHEN "District Type" = 'Merged Unified School District' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN "District Type" = 'Merged Elementary School District' THEN 1 ELSE 0 END) * 100 AS ratio FROM "frpm" WHERE "County Name" = 'Orange County'
SELECT s."Street", s."School" FROM "schools" s JOIN "satscores" ss ON s."CDSCode" = ss."cds" ORDER BY ss."AvgScrMath" DESC LIMIT 7 OFFSET 6
SELECT COUNT(*) FROM "frpm" WHERE "County Name" = 'Los Angeles' AND "Charter School (Y/N)" = 0 AND "Percent (%) Eligible Free (K-12)" < 0.18
SELECT COUNT(*) FROM "frpm" f JOIN "schools" s ON f."CDSCode" = s."CDSCode" WHERE s."School" = 'State Special School' AND s."City" = 'Fremont' AND f."Academic Year" = '2014-2015' AND f."High Grade" >= 17 AND f."Low Grade" <= 5
SELECT "School Name", "Percent (%) Eligible FRPM (Ages 5-17)" FROM "frpm" WHERE "Low Grade" = 'Kindergarten' AND "High Grade" = '9th' AND "County Name" = 'Los Angeles'
SELECT COUNT(*) AS school_count FROM schools WHERE County IN ('San Diego', 'Santa Barbara') AND Virtual = 1
SELECT gsoffered FROM schools ORDER BY Longitude DESC LIMIT 1
SELECT COUNT(DISTINCT s.City) AS num_cities, s.City, COUNT(fpm.CDSCode) AS num_schools FROM "schools" s JOIN "frpm" fpm ON s.CDSCode = fpm.CDSCode WHERE s.Magnet = 1 AND s.GSoffered = 'Kindergarten to 8th grade' GROUP BY s.City
SELECT "frpm"."County Code" FROM "frpm" JOIN "schools" ON "frpm"."CDSCode" = "schools"."CDSCode" WHERE "schools"."AdmFName1" = 'Alusine'
SELECT AdmEmail1 FROM schools WHERE County = 'San Bernardino' AND School = 'San Bernardino City Unified' AND OpenDate >= '2009-01-01' AND OpenDate <= '2010-12-31' AND SchoolType = 'Public Intermediate/Middle School' AND SchoolType = 'Unified School'
SELECT COUNT(*) FROM "account" a JOIN "trans" t ON a."account_id" = t."account_id" WHERE t."type" = 'issuance' AND a."district_id" IN (SELECT "district_id" FROM "district" WHERE "A3" = 'East Bohemia')
SELECT COUNT(DISTINCT d.district_id) FROM district d WHERE d.A10 > 6000 AND d.A10 < 10000
SELECT COUNT(*) FROM client c JOIN district d ON c.district_id = d.district_id WHERE c.gender = 'male' AND d.A10 > 8000
SELECT a.account_id, (SELECT MAX(CAST(CAST(d.A10 AS REAL) / 12 AS REAL)) FROM "district" d WHERE d.district_id = c.district_id) - (SELECT AVG(CAST(CAST(d.A10 AS REAL) / 12 AS REAL)) FROM "district" d WHERE d.district_id = c.district_id) FROM "client" c JOIN "district" d ON c.district_id = d.district_id JOIN "disp" disp ON c.client_id = disp.client_id JOIN "account" a ON disp.account_id = a.account_id WHERE c.gender = 'female' ORDER BY (CAST(CAST(d.A10 AS REAL) / 12 AS REAL) DESC) LIMIT 1
SELECT a.account_id FROM "account" a JOIN "client" c ON a.district_id = c.district_id JOIN "district" d ON c.district_id = d.district_id WHERE a.frequency = 'monthly' ORDER BY c.birth_date DESC, d.A16 DESC LIMIT 1
SELECT a.account_id FROM "account" a JOIN "loan" l ON a.account_id = l.account_id WHERE l.status = 'approved' AND l.date >= '1997-01-01' AND l.date < '1998-01-01' ORDER BY l.amount ASC LIMIT 1
SELECT a.account_id FROM "account" a JOIN "loan" l ON a.account_id = l.account_id WHERE l.duration > 12 AND a.date = '1993-01-01' AND a.date < '1994-01-01' ORDER BY l.amount DESC LIMIT 1
SELECT COUNT(*) FROM client c JOIN district d ON c.district_id = d.district_id WHERE c.gender = 'female' AND c.birth_date < DATE('1950-01-01') AND d.A1 = 'Sokolov'
SELECT d.district_id FROM client c JOIN district d ON c.district_id = d.district_id WHERE c.gender = 'female' AND c.birth_date = '1976-01-29'
SELECT CAST(SUM(CASE WHEN c.gender = 'male' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM client c JOIN district d ON c.district_id = d.district_id WHERE d.A2 = 'south Bohemia' GROUP BY d.district_id ORDER BY d.A16 DESC LIMIT 1
SELECT (t2.balance - t1.balance) * 1.0 / t1.balance * 100 AS increase_rate FROM trans t1 JOIN trans t2 ON t1.account_id = t2.account_id WHERE t1.date = '1993-03-22' AND t2.date = '1998-12-27' AND t1.account_id = ( SELECT a.account_id FROM account a JOIN loan l ON a.account_id = l.account_id WHERE l.date = '1993-07-05' ORDER BY l.date ASC LIMIT 1 )
SELECT CAST(SUM(CASE WHEN status = 'fully paid' THEN amount ELSE 0 END) AS REAL) / NULLIF(SUM(amount), 0) * 100 AS percentage FROM loan
SELECT CAST(SUM(CASE WHEN l.status = 'running' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM loan l WHERE l.amount < 100000
SELECT d.district_id, d.A10 - d.A13 AS unemployment_rate_increment FROM loan l JOIN account a ON l.account_id = a.account_id JOIN client c ON a.account_id = c.account_id JOIN district d ON c.district_id = d.district_id WHERE l.status = 'running' AND d.A13 > 0 AND d.A10 > 0
SELECT d.district_id, COUNT(c.client_id) AS female_count FROM client c JOIN district d ON c.district_id = d.district_id WHERE c.gender = 'female' GROUP BY d.district_id ORDER BY female_count DESC LIMIT 9
SELECT COUNT(*) FROM loan l JOIN account a ON l.account_id = a.account_id WHERE l.date >= '1995-01-01' AND l.date <= '1997-12-31' AND l.amount >= 250000 AND a.frequency = 'monthly'
SELECT d."A1", d."A2", d."A3", d."A4", d."A5", d."A6", d."A7", d."A8", d."A9", d."A10", d."A11", d."A12", d."A13", d."A14", d."A15", d."A16", t."amount" FROM "trans" t JOIN "account" a ON t."account_id" = a."account_id" JOIN "district" d ON a."district_id" = d."district_id" WHERE t."type" = 'withdrawal' AND t."date" >= '1996-01-01' AND t."date" < '1996-02-01' ORDER BY t."amount" DESC LIMIT 10
SELECT COUNT(*) FROM "account" WHERE "district_id" = 1
SELECT COUNT(*) FROM client WHERE gender = 'male'
SELECT t.account_id FROM trans t JOIN card c ON t.account_id = c.disp_id WHERE t.type = 'credit' AND t.amount < (SELECT AVG(amount) FROM trans WHERE type = 'credit' AND strftime('%Y', t.date) = '1998') AND strftime('%Y', t.date) = '1998'
SELECT DISTINCT t.type FROM trans t JOIN account a ON t.account_id = a.account_id JOIN district d ON a.district_id = d.district_id WHERE t.type = 'loan' AND d.A10 > 8000 AND d.A10 <= 9000
SELECT AVG(d.A8) AS avg_crimes FROM district d WHERE d.A8 > 4000 AND EXISTS ( SELECT 1 FROM account a WHERE a.district_id = d.district_id AND strftime('%Y', a.date) >= 1997 )
SELECT * FROM trans WHERE account_id = 3356 AND type = 'withdrawal' AND operation = 'cash'
SELECT CAST(SUM(CASE WHEN c.gender = 'female' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM client c JOIN district d ON c.district_id = d.district_id WHERE d.A10 > 10000
SELECT (SUM(l.amount) FILTER (WHERE l.date >= '1997-01-01') - SUM(l.amount) FILTER (WHERE l.date < '1997-01-01')) * 1.0 / NULLIF(SUM(l.amount) FILTER (WHERE l.date < '1997-01-01'), 0) AS growth_rate FROM loan l JOIN account a ON l.account_id = a.account_id JOIN client c ON a.district_id = c.district_id WHERE c.gender = 'male' AND l.date >= '1996-01-01' AND l.date < '1998-01-01'
SELECT "frequency" AS "frequency_of_statement_request", SUM("amount") AS "total_debit_amount" FROM "trans" WHERE "account_id" = 3539 AND "type" = 'debit' AND "operation" = 'statement release'
SELECT CAST(SUM(CASE WHEN c.gender = 'male' THEN 1 ELSE 0 END) AS REAL) * 100.0 / COUNT(*) AS percentage FROM client c JOIN disp d ON c.client_id = d.client_id JOIN account a ON d.account_id = a.account_id WHERE a.frequency = 'weekly'
SELECT a.account_id FROM "account" a JOIN "client" c ON a.district_id = c.district_id WHERE c.gender = 'female' ORDER BY c.birth_date, a.frequency LIMIT 1
SELECT AVG(l.amount) AS avg_loan_amount FROM loan l JOIN trans t ON l.account_id = t.account_id WHERE l.status = 'running' AND l.status = 'contract' AND l.status = 'issuance'
SELECT c.client_id, (julianday('2023-01-01') - julianday(c.birth_date)) AS age FROM client c JOIN disp d ON c.client_id = d.client_id JOIN card ca ON d.disp_id = ca.disp_id WHERE ca.type = 'credit card' AND d.type = 'loan' AND c.district_id IS NOT NULL
SELECT a.account_id, d.A2 AS district_name, d.A3 AS district_region FROM "account" a JOIN "district" d ON a.district_id = d.district_id WHERE a.date >= '1993-01-01' AND a.date < '1994-01-01'
SELECT a.account_id, a.frequency FROM "account" a JOIN "district" d ON a.district_id = d.district_id WHERE d.A2 = 'east Bohemia' AND a.date >= '1995-01-01' AND a.date <= '2000-12-31'
