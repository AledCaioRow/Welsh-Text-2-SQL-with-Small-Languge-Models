SELECT CAST(SUM(CASE WHEN Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN Currency = 'CZK' THEN 1 ELSE 0 END) FROM customers
SELECT y.CustomerID FROM yearmonth y JOIN customers c ON y.CustomerID = c.CustomerID WHERE y.Date LIKE '2012%' AND c.Segment = 'LAM' GROUP BY y.CustomerID ORDER BY SUM(y.Consumption) ASC LIMIT 1
SELECT AVG(ym.Consumption) FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID WHERE c.Segment = 'SME' AND ym.Date LIKE '2013%'
SELECT SUM(CASE WHEN c.Currency = 'CZK' THEN ym.Consumption ELSE 0 END) - SUM(CASE WHEN c.Currency = 'EUR' THEN ym.Consumption ELSE 0 END) AS difference FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID WHERE ym.Date LIKE '2012%' AND c.Currency IN ('CZK', 'EUR')
SELECT SUBSTR(ym.Date, 1, 4) AS Year FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID WHERE c.Currency = 'CZK' GROUP BY SUBSTR(ym.Date, 1, 4) ORDER BY SUM(ym.Consumption) DESC LIMIT 1
SELECT ym.Date FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID WHERE c.Segment = 'SME' AND ym.Date LIKE '2013%' GROUP BY ym.Date ORDER BY SUM(ym.Consumption) DESC LIMIT 1
WITH annual_consumption AS ( SELECT y.CustomerID, c.Segment, SUM(y.Consumption) AS total_consumption FROM yearmonth y JOIN customers c ON y.CustomerID = c.CustomerID WHERE y.Date LIKE '2013%' AND c.Currency = 'CZK' GROUP BY y.CustomerID, c.Segment ), min_per_segment AS ( SELECT Segment, MIN(total_consumption) AS min_consumption FROM annual_consumption GROUP BY Segment ) SELECT (SELECT min_consumption FROM min_per_segment WHERE Segment = 'SME') - (SELECT min_consumption FROM min_per_segment WHERE Segment = 'LAM') AS SME_minus_LAM, (SELECT min_consumption FROM min_per_segment WHERE Segment = 'LAM') - (SELECT min_consumption FROM min_per_segment WHERE Segment = 'KAM') AS LAM_minus_KAM, (SELECT min_consumption FROM min_per_segment WHERE Segment = 'KAM') - (SELECT min_consumption FROM min_per_segment WHERE Segment = 'SME') AS KAM_minus_SME
WITH consumption_by_segment_year AS ( SELECT c.Segment, SUBSTR(ym.Date, 1, 4) AS Year, SUM(ym.Consumption) AS TotalConsumption FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID WHERE c.Currency = 'EUR' AND SUBSTR(ym.Date, 1, 4) IN ('2012', '2013') AND c.Segment IN ('SME', 'LAM', 'KAM') GROUP BY c.Segment, SUBSTR(ym.Date, 1, 4) ), pct_increase AS ( SELECT a.Segment, ((b.TotalConsumption - a.TotalConsumption) / a.TotalConsumption) * 100 AS PctIncrease FROM consumption_by_segment_year a JOIN consumption_by_segment_year b ON a.Segment = b.Segment WHERE a.Year = '2012' AND b.Year = '2013' ) SELECT (SELECT Segment FROM pct_increase ORDER BY PctIncrease DESC LIMIT 1) AS BiggestIncrease, (SELECT Segment FROM pct_increase ORDER BY PctIncrease ASC LIMIT 1) AS LowestIncrease
SELECT SUM(Consumption) FROM yearmonth WHERE CustomerID = 6 AND Date BETWEEN '201308' AND '201311'
SELECT (SELECT COUNT(*) FROM gasstations WHERE Country = 'CZE' AND Segment = 'Discount') - (SELECT COUNT(*) FROM gasstations WHERE Country = 'SVK' AND Segment = 'Discount') AS Difference
SELECT SUM(CASE WHEN Currency = 'CZK' THEN 1 ELSE 0 END) - SUM(CASE WHEN Currency = 'EUR' THEN 1 ELSE 0 END) AS Difference FROM customers WHERE Segment = 'SME'
SELECT CAST(SUM(CASE WHEN ym.Consumption > 46.73 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM yearmonth ym JOIN customers c ON ym.CustomerID = c.CustomerID WHERE c.Currency = 'LAM'
SELECT CAST(SUM(CASE WHEN Consumption > 528.3 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM yearmonth WHERE Date = '201202'
SELECT MAX(Consumption) FROM yearmonth WHERE Date LIKE '2012%'
SELECT DISTINCT p.Description FROM transactions_1k t JOIN products p ON t.ProductID = p.ProductID WHERE t.Date >= '2013-09-01' AND t.Date <= '2013-09-30'
SELECT DISTINCT g.Country FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE t.Date >= '2013-06-01' AND t.Date <= '2013-06-30'
SELECT COUNT(DISTINCT c.CustomerID) FROM customers c JOIN yearmonth ym ON c.CustomerID = ym.CustomerID WHERE c.Currency = 'EUR' AND ym.Consumption > 1000
SELECT DISTINCT p.Description FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID JOIN products p ON t.ProductID = p.ProductID WHERE g.Country = 'CZE'
SELECT DISTINCT t.Time FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE g.ChainID = 11
SELECT COUNT(*) FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE g.Country = 'CZE' AND t.Date > '2012-01-01'
SELECT c.Currency FROM transactions_1k t JOIN customers c ON t.CustomerID = c.CustomerID WHERE t.Date = '2012-08-24' AND t.Time = '16:25:00'
SELECT c.Segment FROM customers c JOIN transactions_1k t ON c.CustomerID = t.CustomerID WHERE t.Date = '2012-08-23' AND t.Time = '21:20:00'
SELECT COUNT(*) FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE t.Date = '2012-08-26' AND t.Time BETWEEN '08:00:00' AND '09:00:00' AND g.Country = 'CZE'
SELECT g.Country FROM transactions_1k t JOIN gasstations g ON t.GasStationID = g.GasStationID WHERE t.Price = 548.4 AND t.Date = '2012-08-24'
SELECT CAST(SUM(CASE WHEN c.Currency = 'EUR' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(DISTINCT t.CustomerID) FROM transactions_1k t JOIN customers c ON t.CustomerID = c.CustomerID WHERE t.Date = '2012-08-25'
SELECT (ym2012.Consumption - ym2013.Consumption) / ym2012.Consumption AS DecreaseRate FROM transactions_1k t JOIN yearmonth ym2012 ON t.CustomerID = ym2012.CustomerID AND ym2012.Date = '201208' JOIN yearmonth ym2013 ON t.CustomerID = ym2013.CustomerID AND ym2013.Date = '201308' WHERE t.Date = '2012-08-25' AND t.Price = 634.8
SELECT CAST(SUM(CASE WHEN Segment = 'Premium' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM gasstations WHERE Country = 'SVK'
SELECT SUM(Amount) AS TotalAmount, SUM(CASE WHEN Date LIKE '2012-01%' THEN Amount ELSE 0 END) AS Jan2012Amount FROM transactions_1k WHERE CustomerID = 38508
SELECT t.CustomerID, c.Currency, SUM(t.Price) AS TotalSpending, AVG(t.Price / t.Amount) AS AvgPricePerItem FROM transactions_1k t JOIN customers c ON t.CustomerID = c.CustomerID GROUP BY t.CustomerID ORDER BY TotalSpending DESC LIMIT 1
SELECT DISTINCT y.CustomerID, y.Consumption FROM transactions_1k t JOIN yearmonth y ON t.CustomerID = y.CustomerID WHERE t.ProductID = 5 AND t.Price / t.Amount > 29.00 AND y.Date = '201208'
SELECT m2.major_name FROM member m1 JOIN major m2 ON m1.link_to_major = m2.major_id WHERE m1.first_name = 'Angela' AND m1.last_name = 'Sanders'
SELECT COUNT(*) FROM attendance a JOIN member m ON a.link_to_member = m.member_id JOIN event e ON a.link_to_event = e.event_id WHERE e.event_name = "Women's Soccer" AND m.t_shirt_size = 'Medium'
SELECT COUNT(*) FROM event e WHERE e.type = 'Meeting' AND e.event_id IN (SELECT link_to_event FROM attendance GROUP BY link_to_event HAVING COUNT(link_to_member) > 10)
SELECT e.event_name FROM event e JOIN attendance a ON e.event_id = a.link_to_event WHERE e.type != 'Fundraiser' GROUP BY e.event_id, e.event_name HAVING COUNT(a.link_to_member) > 20
SELECT SUM(i.amount) FROM income i JOIN member m ON i.link_to_member = m.member_id WHERE m.position = 'Vice President'
SELECT m.first_name, m.last_name FROM member m JOIN zip_code z ON m.zip = z.zip_code WHERE z.state = 'Illinois'
SELECT e.expense_id, e.expense_description, e.approved FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE ev.event_name = 'October Meeting' AND ev.event_date = '2019-10-08'
SELECT AVG(e.cost) FROM expense e JOIN member m ON e.link_to_member = m.member_id WHERE m.first_name = 'Elijah' AND m.last_name = 'Allen' AND (e.expense_date LIKE '%-09-%' OR e.expense_date LIKE '%-10-%')
SELECT ABS( SUM(CASE WHEN SUBSTR(e.event_date, 1, 4) = '2019' THEN b.spent ELSE 0 END) - SUM(CASE WHEN SUBSTR(e.event_date, 1, 4) = '2020' THEN b.spent ELSE 0 END) ) AS difference FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE SUBSTR(e.event_date, 1, 4) IN ('2019', '2020')
SELECT notes FROM event WHERE type = 'Fundraiser' AND event_date = '2019-09-14'
SELECT phone FROM member WHERE first_name = 'Carlo' AND last_name = 'Jacobs'
SELECT e.status FROM event e JOIN budget b ON e.event_id = b.link_to_event JOIN expense ex ON b.budget_id = ex.link_to_budget WHERE ex.expense_description = 'Post Cards, Posters' AND ex.expense_date = '2019-08-20'
SELECT m2.major_name FROM member m1 JOIN major m2 ON m1.link_to_major = m2.major_id WHERE m1.first_name = 'Brent' AND m1.last_name = 'Thomason'
SELECT COUNT(*) FROM member m JOIN major ma ON m.link_to_major = ma.major_id WHERE ma.major_name = 'Business' AND m.t_shirt_size = 'Medium'
SELECT m.department FROM member me JOIN major m ON me.link_to_major = m.major_id WHERE me.position = 'President'
SELECT i.date_received FROM income i JOIN member m ON i.link_to_member = m.member_id WHERE m.first_name = 'Connor' AND m.last_name = 'Hilton' AND i.source = 'Dues'
SELECT COUNT(*) FROM budget b1 JOIN event e1 ON b1.link_to_event = e1.event_id JOIN budget b2 ON b2.category = 'Advertisement' JOIN event e2 ON b2.link_to_event = e2.event_id WHERE b1.category = 'Advertisement' AND e1.event_name = 'Yearly Kickoff' AND e2.event_name = 'October Meeting' AND b1.amount > b2.amount
SELECT SUM(e.cost) FROM expense e WHERE e.expense_description = 'Pizza'
SELECT COUNT(*) FROM zip_code WHERE county = 'Orange' AND state = 'Virginia'
SELECT m2.major_name FROM member m1 JOIN major m2 ON m1.link_to_major = m2.major_id WHERE m1.phone = '809-555-3360'
SELECT COUNT(a.link_to_member) FROM attendance a JOIN event e ON a.link_to_event = e.event_id WHERE e.event_name = 'Women''s Soccer'
SELECT m.member_id, m.first_name, m.last_name FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.department = 'School of Applied Sciences, Technology and Education'
SELECT e.event_name FROM event e JOIN budget b ON b.link_to_event = e.event_id WHERE e.status = 'Closed' ORDER BY b.spent / b.amount DESC LIMIT 1
SELECT MAX(spent) FROM budget
SELECT SUM(spent) FROM budget WHERE category = 'Food'
SELECT m.first_name, m.last_name FROM member m JOIN attendance a ON m.member_id = a.link_to_member GROUP BY m.member_id, m.first_name, m.last_name HAVING COUNT(a.link_to_event) > 7
SELECT m.first_name, m.last_name FROM budget b JOIN event e ON b.link_to_event = e.event_id JOIN expense ex ON ex.link_to_budget = b.budget_id JOIN member m ON ex.link_to_member = m.member_id WHERE e.event_name = 'Yearly Kickoff'
SELECT e.event_name FROM event e JOIN budget b ON e.event_id = b.link_to_event JOIN expense ex ON b.budget_id = ex.link_to_budget GROUP BY e.event_id, e.event_name ORDER BY SUM(ex.cost) ASC LIMIT 1
SELECT CAST(SUM(CASE WHEN e.event_name = 'Yearly Kickoff' THEN ex.cost ELSE 0 END) AS REAL) * 100 / SUM(ex.cost) AS percentage FROM expense ex JOIN budget b ON ex.link_to_budget = b.budget_id JOIN event e ON b.link_to_event = e.event_id
SELECT source, SUM(amount) AS total_amount FROM income WHERE date_received LIKE '2019-09%' GROUP BY source ORDER BY total_amount DESC LIMIT 1
SELECT COUNT(*) FROM member m JOIN major ma ON m.link_to_major = ma.major_id WHERE ma.major_name = 'Physics Teaching'
SELECT e.event_name FROM event e JOIN budget b ON e.event_id = b.link_to_event WHERE b.category = 'Advertisement' ORDER BY b.spent DESC LIMIT 1
SELECT CASE WHEN COUNT(*) > 0 THEN 'Yes' ELSE 'No' END FROM attendance a JOIN member m ON a.link_to_member = m.member_id JOIN event e ON a.link_to_event = e.event_id WHERE m.first_name = 'Maya' AND m.last_name = 'Mclean' AND e.event_name = 'Women''s Soccer'
SELECT e.cost FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE ev.event_name = 'September Speaker' AND e.expense_description = 'Posters'
SELECT e.event_name FROM event e JOIN budget b ON b.link_to_event = e.event_id WHERE b.event_status = 'Closed' ORDER BY (b.spent - b.amount) DESC LIMIT 1
SELECT e.expense_description, SUM(e.cost) AS total_cost FROM expense e JOIN budget b ON e.link_to_budget = b.budget_id JOIN event ev ON b.link_to_event = ev.event_id WHERE ev.event_name = 'October Meeting' AND e.approved = 'true' GROUP BY e.expense_description
SELECT b.category, b.amount FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.event_name = 'April Speaker' ORDER BY b.amount ASC
SELECT SUM(cost) FROM expense WHERE expense_date = '2019-08-20'
SELECT m.first_name || ' ' || m.last_name AS full_name, SUM(e.cost) AS total_cost FROM member m JOIN expense e ON m.member_id = e.link_to_member WHERE m.member_id = 'rec4BLdZHS2Blfp4v' GROUP BY m.member_id, m.first_name, m.last_name
SELECT DISTINCT e.expense_description FROM expense e JOIN member m ON e.link_to_member = m.member_id WHERE m.first_name = 'Sacha' AND m.last_name = 'Harrison'
SELECT DISTINCT b.category FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.location = 'MU 215'
SELECT m.last_name, maj.department, maj.college FROM member m JOIN major maj ON m.link_to_major = maj.major_id WHERE maj.major_name = 'Environmental Engineering'
SELECT b.category FROM budget b JOIN event e ON b.link_to_event = e.event_id WHERE e.location = 'MU 215' AND e.type = 'Guest Speaker' AND b.spent = 0
SELECT CAST(SUM(CASE WHEN i.amount = 50 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM income i JOIN member m ON i.link_to_member = m.member_id WHERE m.t_shirt_size = 'Medium' AND i.source = 'Student_Club'
SELECT event_name FROM event WHERE type = 'Game' AND status = 'Closed' AND event_date BETWEEN '2019-03-15' AND '2020-03-20'
SELECT m.first_name, m.last_name, m.phone FROM member m WHERE m.member_id IN ( SELECT e.link_to_member FROM expense e WHERE e.cost > (SELECT AVG(cost) FROM expense) )
SELECT m.first_name, m.last_name, e.expense_description, e.cost FROM expense e JOIN member m ON e.link_to_member = m.member_id WHERE e.expense_description IN ('Water', 'Veggie tray', 'Supplies')
SELECT m.first_name, m.last_name, i.amount FROM income i JOIN member m ON i.link_to_member = m.member_id WHERE i.date_received = '9/9/2019'
SELECT Admission, COUNT(*) AS cnt, ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage FROM Patient WHERE SEX = 'M' GROUP BY Admission
SELECT CAST(SUM(CASE WHEN SEX = 'F' AND Birthday > '1930-12-31' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM Patient WHERE SEX = 'F'
SELECT CAST(SUM(CASE WHEN Admission = '+' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN Admission = '-' THEN 1 ELSE 0 END) FROM Patient WHERE Diagnosis = 'SLE'
SELECT DISTINCT P.Diagnosis, L.Date FROM Patient P LEFT JOIN Laboratory L ON P.ID = L.ID WHERE P.ID = 30609
SELECT DISTINCT P.ID, P.SEX, P.Birthday FROM Patient P INNER JOIN Laboratory L ON P.ID = L.ID WHERE L.LDH > 500 OR L.LDH < 100
SELECT DISTINCT P.ID, CAST((JULIANDAY('now') - JULIANDAY(P.Birthday)) / 365.25 AS INTEGER) AS Age FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L."KCT" = '+' OR EXISTS ( SELECT 1 FROM Examination E WHERE E.ID = P.ID AND E."KCT" = '+' )
SELECT DISTINCT P.ID, P.SEX, P.Diagnosis FROM Patient P JOIN Examination E ON P.ID = E.ID WHERE E.Thrombosis = 2
SELECT COUNT(*) FROM Patient WHERE SEX = 'F' AND strftime('%Y', "First Date") = '1997' AND Admission = '+'
SELECT COUNT(DISTINCT E.ID) FROM Examination E JOIN Patient P ON E.ID = P.ID WHERE E.Thrombosis = 3 AND strftime('%Y', E."Examination Date") = '1997' AND P.SEX = 'F'
SELECT E.Symptoms, E.Diagnosis FROM Examination E JOIN Patient P ON E.ID = P.ID ORDER BY P.Birthday DESC LIMIT 1
SELECT L.Date, CAST((JULIANDAY(P."First Date") - JULIANDAY(P.Birthday)) / 365.25 AS INTEGER) AS Age FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE P.Diagnosis = 'SJS' ORDER BY P.Birthday ASC LIMIT 1
SELECT CAST(SUM(CASE WHEN P.SEX = 'M' THEN 1 ELSE 0 END) AS REAL) / NULLIF(SUM(CASE WHEN P.SEX = 'F' THEN 1 ELSE 0 END), 0) AS male_to_female_ratio FROM Patient P WHERE P.ID IN ( SELECT DISTINCT L.ID FROM Laboratory L WHERE (L.UA > 8.0 AND P.SEX = 'M') OR (L.UA > 6.5 AND P.SEX = 'F') )
SELECT COUNT(DISTINCT E.ID) FROM Examination E JOIN Patient P ON E.ID = P.ID WHERE E."Examination Date" >= '1990-01-01' AND E."Examination Date" < '1993-01-01' AND (JULIANDAY(E."Examination Date") - JULIANDAY(P.Birthday)) / 365.25 < 18
SELECT CAST((JULIANDAY(L."Date") - JULIANDAY(P."Birthday")) / 365.25 AS INTEGER) AS Age, P."Diagnosis" FROM Laboratory L JOIN Patient P ON L."ID" = P."ID" WHERE L."HGB" = (SELECT MAX("HGB") FROM Laboratory)
SELECT `aCL IgG`, `aCL IgM`, `aCL IgA` FROM Examination WHERE ID IN (SELECT ID FROM Patient WHERE Diagnosis = 'SLE' AND Description = '1994-02-19') AND `Examination Date` = '1993-11-12'
SELECT (L1."T-CHO" - L2."T-CHO") * 1.0 / L1."T-CHO" AS decrease_rate FROM Patient P JOIN Laboratory L1 ON P.ID = L1.ID JOIN Laboratory L2 ON P.ID = L2.ID WHERE P.Birthday = '1959-02-18' AND strftime('%Y-%m', L1.Date) = '1981-11' AND strftime('%Y-%m', L2.Date) = '1981-12'
SELECT DISTINCT L.ID FROM Laboratory L INNER JOIN Examination E ON L.ID = E.ID WHERE E."Examination Date" BETWEEN '1987-07-06' AND '1996-01-31' AND L.GPT > 30 AND L.ALB < 4 ORDER BY L.ID
SELECT COUNT(DISTINCT E1.ID) FROM Examination E1 WHERE E1.Thrombosis = 2 AND E1."ANA Pattern" = 'S' AND E1."aCL IgM" > (SELECT AVG("aCL IgM") * 1.2 FROM Examination)
SELECT DISTINCT P.ID FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE P.Admission = '+' AND L.Date >= '1991-10-01' AND L.Date <= '1991-10-31' AND L.`T-BIL` >= 0.2 AND L.`T-BIL` <= 1.2
SELECT AVG(L.ALB) FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE P.SEX = 'F' AND L.PLT > 400 AND P.Diagnosis = 'SLE'
SELECT COUNT(DISTINCT P.ID) FROM Patient P INNER JOIN Examination E ON P.ID = E.ID WHERE P.SEX = 'F' AND E.Diagnosis = 'APS'
SELECT CAST(SUM(CASE WHEN SEX = 'F' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM Patient WHERE strftime('%Y', Birthday) = '1980' AND Diagnosis = 'RA'
SELECT CASE WHEN UA >= 2.0 AND UA <= 7.0 THEN 'Yes' ELSE 'No' END AS "Within Normal Range" FROM Laboratory WHERE ID = 57266
SELECT DISTINCT L.ID FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE P.SEX = 'M' AND L.GPT > 60
SELECT DISTINCT P.Diagnosis, P.Birthday FROM Patient P INNER JOIN Laboratory L ON P.ID = L.ID WHERE L.GPT > 60 ORDER BY P.Birthday ASC
SELECT DISTINCT P.ID, P.SEX, P.Birthday FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L.UN >= 29 AND L.UN <= 30
SELECT P.ID, P.SEX FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L."T-BIL" IS NOT NULL AND (L."T-BIL" < 0.2 OR L."T-BIL" > 1.2) GROUP BY P.ID, P.SEX ORDER BY P.SEX
SELECT AVG((JULIANDAY('now') - JULIANDAY(P.Birthday)) / 365.25) FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE P.SEX = 'M' AND L."T-CHO" >= 240
SELECT COUNT(DISTINCT L.ID) FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE L.TG IS NOT NULL AND (L.TG < 50 OR L.TG > 150) AND CAST((JULIANDAY(L.Date) - JULIANDAY(P.Birthday)) / 365.25 AS INTEGER) > 50
SELECT COUNT(DISTINCT P.ID) FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE P.Birthday BETWEEN '1936-01-01' AND '1956-12-31' AND P.SEX = 'M' AND (L.CPK > 250 OR L.CPK < 10)
SELECT DISTINCT P.ID, P.SEX, CAST((JULIANDAY('now') - JULIANDAY(P.Birthday)) / 365.25 AS INTEGER) AS age FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE (L.GLU < 70 OR L.GLU > 120) AND L."T-CHO" BETWEEN 128 AND 220 AND L.GLU IS NOT NULL AND L."T-CHO" IS NOT NULL
SELECT DISTINCT L.ID, P.Diagnosis, CAST((JULIANDAY('now') - JULIANDAY(P.Birthday)) / 365.25 AS INTEGER) AS Age FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE L.RBC < 3.5
SELECT DISTINCT P.ID, P.SEX FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE P.Diagnosis = 'SLE' AND ((P.SEX = 'M' AND L.HGB >= 13.8 AND L.HGB <= 17.2) OR (P.SEX = 'F' AND L.HGB >= 12.1 AND L.HGB <= 15.1)) ORDER BY P.Birthday ASC LIMIT 1
SELECT L.ID, CAST((JULIANDAY('now') - JULIANDAY(P.Birthday)) / 365.25 AS INTEGER) AS age FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE (P.SEX = 'M' AND (L.HCT < 40 OR L.HCT > 54)) OR (P.SEX = 'F' AND (L.HCT < 37 OR L.HCT > 47)) GROUP BY L.ID HAVING COUNT(*) >= 2
SELECT SUM(CASE WHEN PLT < 150 THEN 1 ELSE 0 END) AS lower_than_normal, SUM(CASE WHEN PLT > 400 THEN 1 ELSE 0 END) AS higher_than_normal FROM Laboratory WHERE PLT < 150 OR PLT > 400
SELECT DISTINCT L.ID FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE strftime('%Y', L.Date) = '1984' AND (strftime('%Y', L.Date) - strftime('%Y', P.Birthday)) < 50 AND L.PLT BETWEEN 150 AND 400
SELECT CAST(SUM(CASE WHEN P.SEX = 'F' AND (L.PT < 11.3 OR L.PT > 13.5) THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(DISTINCT P.ID) FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE CAST((JULIANDAY('now') - JULIANDAY(P.Birthday)) / 365.25 AS INTEGER) > 55
SELECT COUNT(DISTINCT P.ID) FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE P.SEX = 'M' AND L.WBC BETWEEN 3.5 AND 9.0 AND (L.FG < 150 OR L.FG > 450)
SELECT COUNT(DISTINCT ID) FROM Laboratory WHERE IGG > 2000
SELECT COUNT(DISTINCT E.ID) FROM Examination E JOIN Laboratory L ON E.ID = L.ID WHERE L.IGG >= 900 AND L.IGG <= 2000 AND E.Symptoms IS NOT NULL AND E.Symptoms != ''
SELECT COUNT(DISTINCT T1.ID) FROM Patient T1 INNER JOIN Laboratory T2 ON T1.ID = T2.ID WHERE T2.IGA BETWEEN 80 AND 500 AND T1."First Date" > '1990-01-01'
SELECT T1.Diagnosis FROM Patient T1 INNER JOIN Laboratory T2 ON T1.ID = T2.ID WHERE T2.IGM > 400 GROUP BY T1.Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(DISTINCT L.ID) FROM Laboratory L LEFT JOIN Patient P ON L.ID = P.ID WHERE L.CRP = '2+' OR L.CRP = '3+' OR L.CRP = '1+' AND (P.Description IS NULL OR P."First Date" IS NULL)
SELECT COUNT(DISTINCT L.ID) FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE (L.CRE >= 1.5 OR L.CRE <= 0.5) AND CAST((JULIANDAY('now') - JULIANDAY(P.Birthday)) / 365.25 AS INTEGER) < 70
SELECT COUNT(DISTINCT L.ID) FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE L.RNP = 'negative' AND P.Admission = '+'
SELECT COUNT(DISTINCT L.ID) FROM Laboratory L JOIN Examination E ON L.ID = E.ID WHERE L.SM = 'negative' AND E.Thrombosis = 0
SELECT COUNT(DISTINCT E.ID) FROM Examination E JOIN Laboratory L ON E.ID = L.ID JOIN Patient P ON E.ID = P.ID WHERE L.SC170 = 'negative' AND P.SEX = 'F' AND (E.Symptoms IS NULL OR E.Symptoms = '')
SELECT COUNT(DISTINCT L.ID) FROM Laboratory L JOIN Patient P ON L.ID = P.ID WHERE L.CENTROMEA = 'negative' AND L.SSB = 'negative' AND P.SEX = 'M'
SELECT P.Birthday FROM Patient P JOIN Laboratory L ON P.ID = L.ID WHERE L.GOT >= 60 ORDER BY P.Birthday DESC LIMIT 1
SELECT COUNT(DISTINCT L.ID) FROM Laboratory L WHERE L.CPK < 250 AND L.PT > 0
SELECT L.name FROM Match M JOIN League L ON M.league_id = L.id WHERE M.season LIKE '%2016%' GROUP BY M.league_id ORDER BY SUM(M.home_team_goal + M.away_team_goal) DESC LIMIT 1
SELECT T.team_long_name FROM Match M JOIN League L ON M.league_id = L.id JOIN Team T ON M.away_team_api_id = T.team_api_id WHERE L.name = 'Scotland Premier League' AND M.season LIKE '2010%' AND M.away_team_goal > M.home_team_goal GROUP BY M.away_team_api_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT team_api_id, buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT L.name FROM Match M JOIN League L ON M.league_id = L.id WHERE M.season LIKE '%2016%' AND M.home_team_goal = M.away_team_goal GROUP BY M.league_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT p.player_name, (strftime('%Y', 'now') - strftime('%Y', p.birthday)) AS age FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE pa.sprint_speed >= 97 AND strftime('%Y', pa.date) BETWEEN '2013' AND '2015'
SELECT L.name, COUNT(*) AS match_count FROM Match M JOIN League L ON M.league_id = L.id GROUP BY M.league_id ORDER BY match_count DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed > 50 AND buildUpPlaySpeed < 60
SELECT DISTINCT T.team_long_name FROM Team T JOIN Team_Attributes TA ON T.team_api_id = TA.team_api_id WHERE TA.date LIKE '2012%' AND TA.buildUpPlayPassing > ( SELECT AVG(buildUpPlayPassing) FROM Team_Attributes WHERE date LIKE '2012%' )
SELECT CAST(SUM(CASE WHEN pa.preferred_foot = 'left' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE strftime('%Y', p.birthday) BETWEEN '1987' AND '1992' GROUP BY p.player_api_id HAVING COUNT(*) > 0
SELECT AVG(pa.long_shots) FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.player_name = 'Ahmed Samir Farag'
SELECT P.player_name FROM Player P JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE P.height > 180 GROUP BY P.player_api_id, P.player_name ORDER BY AVG(PA.heading_accuracy) DESC LIMIT 10
SELECT L.name FROM Match M JOIN League L ON M.league_id = L.id WHERE M.season = '2009/2010' GROUP BY L.name HAVING AVG(M.home_team_goal) > AVG(M.away_team_goal)
SELECT player_name FROM Player WHERE strftime('%Y', birthday) = '1970' AND strftime('%m', birthday) = '10'
SELECT pa.overall_rating FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE p.player_name = 'Gabriel Tamas' AND strftime('%Y', pa.date) = '2011'
SELECT AVG(m.home_team_goal) FROM Match m JOIN Country c ON m.country_id = c.id WHERE m.season = '2010/2011' AND c.name = 'Poland'
SELECT P.player_name, AVG(PA.finishing) AS avg_finishing FROM Player P JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE P.height = (SELECT MAX(height) FROM Player) OR P.height = (SELECT MIN(height) FROM Player) GROUP BY P.player_api_id, P.player_name ORDER BY avg_finishing DESC LIMIT 1
SELECT AVG(pa.overall_rating) FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.height > 170 AND pa.date >= '2010-01-01' AND pa.date < '2016-01-01'
SELECT (SELECT AVG(pa.ball_control) FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE p.player_name = 'Abdou Diallo') - (SELECT AVG(pa.ball_control) FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE p.player_name = 'Aaron Appindangoye') AS difference
SELECT player_name, birthday FROM Player WHERE player_name IN ('Aaron Lennon', 'Abdelaziz Barrada') ORDER BY birthday ASC LIMIT 1
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT COUNT(*) FROM Player_Attributes WHERE preferred_foot = 'left' AND attacking_work_rate = 'low'
SELECT COUNT(DISTINCT P.player_api_id) FROM Player P JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE P.birthday < '1986-01-01' AND PA.defensive_work_rate = 'high' AND PA.attacking_work_rate = 'low'
SELECT DISTINCT P.player_name FROM Player P JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE PA.volleys > 70 AND PA.dribbling > 70
SELECT COUNT(*) FROM Match m JOIN League l ON m.league_id = l.id WHERE l.name = 'Belgium Jupiler League' AND m.date LIKE '2009-04%'
SELECT L.name FROM Match M JOIN League L ON M.league_id = L.id WHERE M.season = '2008/2009' GROUP BY M.league_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT (AVG(CASE WHEN P.player_name = 'Ariel Borysiuk' THEN PA.overall_rating END) - AVG(CASE WHEN P.player_name = 'Paulin Puel' THEN PA.overall_rating END)) * 100.0 / AVG(CASE WHEN P.player_name = 'Paulin Puel' THEN PA.overall_rating END) AS percentage_higher FROM Player P JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE P.player_name IN ('Ariel Borysiuk', 'Paulin Puel')
SELECT AVG(pa.overall_rating) FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE p.player_name = 'Pietro Marino'
SELECT MAX(chanceCreationPassing), chanceCreationPassingClass FROM Team_Attributes WHERE team_api_id = (SELECT team_api_id FROM Team WHERE team_long_name = 'Ajax') GROUP BY chanceCreationPassingClass ORDER BY MAX(chanceCreationPassing) DESC LIMIT 1
SELECT P.player_name FROM Player P JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE PA.overall_rating = 77 AND PA.date LIKE '2016-06-23%' ORDER BY P.birthday ASC LIMIT 1
SELECT pa.overall_rating FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE p.player_name = 'Aaron Mooy' AND pa.date = '2016-02-04 00:00:00'
SELECT pa.attacking_work_rate FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.player_name = 'Francesco Migliore' AND pa.date = '2015-05-01 00:00:00'
SELECT date FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Kevin Constant') AND crossing = (SELECT MAX(crossing) FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = 'Kevin Constant')) ORDER BY date ASC LIMIT 1
SELECT ta.buildUpPlayPassingClass FROM Team_Attributes ta JOIN Team t ON ta.team_api_id = t.team_api_id WHERE t.team_long_name = 'FC Lorient' AND ta.date = '2010-02-22 00:00:00'
SELECT defenceAggressionClass FROM Team_Attributes ta JOIN Team t ON ta.team_api_id = t.team_api_id WHERE t.team_long_name = 'Hannover 96' AND ta.date = '2015-09-10 00:00:00'
SELECT AVG(pa.overall_rating) FROM Player_Attributes pa JOIN Player p ON pa.player_api_id = p.player_api_id WHERE p.player_name = 'Marko Arnautovic' AND pa.date BETWEEN '2007-02-22' AND '2016-04-21'
SELECT (SELECT overall_rating FROM Player_Attributes PA JOIN Player P ON PA.player_api_id = P.player_api_id WHERE P.player_name = 'Landon Donovan' AND PA.date LIKE '2013-07-12%') * 100.0 / (SELECT overall_rating FROM Player_Attributes PA JOIN Player P ON PA.player_api_id = P.player_api_id WHERE P.player_name = 'Jordan Bowery' AND PA.date LIKE '2013-07-12%') - 100.0 AS percentage_higher
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT p.player_name FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id ORDER BY pa.strength DESC LIMIT 1
SELECT DISTINCT P.player_name FROM Player P JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE PA.attacking_work_rate = 'high' AND PA.defensive_work_rate = 'low'
SELECT T.team_short_name FROM Team T JOIN Team_Attributes TA ON T.team_api_id = TA.team_api_id WHERE TA.chanceCreationPassingClass = 'Safe' GROUP BY T.team_short_name
SELECT COUNT(*) FROM Player WHERE player_name LIKE 'Aaron %' AND birthday >= '2000-01-01'
SELECT (SELECT jumping FROM Player_Attributes WHERE player_api_id = 6 ORDER BY date DESC LIMIT 1) - (SELECT jumping FROM Player_Attributes WHERE player_api_id = 23 ORDER BY date DESC LIMIT 1) AS jumping_difference
SELECT player_api_id FROM Player_Attributes WHERE preferred_foot = 'Right' AND potential IS NOT NULL ORDER BY potential ASC LIMIT 4
SELECT COUNT(DISTINCT player_api_id) FROM Player_Attributes WHERE preferred_foot = 'Left' AND crossing = ( SELECT MAX(crossing) FROM Player_Attributes WHERE preferred_foot = 'Left' )
SELECT m.home_team_goal, m.away_team_goal FROM Match m JOIN League l ON m.league_id = l.id WHERE m.date LIKE '2008-09-24%' AND l.name = 'Belgium Jupiler League'
SELECT buildUpPlaySpeedClass FROM Team_Attributes WHERE team_api_id = (SELECT team_api_id FROM Team WHERE team_long_name = 'KSV Cercle Brugge') ORDER BY date DESC LIMIT 1
SELECT PA.finishing, PA.curve FROM Player P JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE P.weight = (SELECT MAX(weight) FROM Player) ORDER BY PA.date DESC LIMIT 1
SELECT L.name, COUNT(*) AS game_count FROM Match M JOIN League L ON M.league_id = L.id WHERE M.season = '2015/2016' GROUP BY L.name ORDER BY game_count DESC LIMIT 4
SELECT T.team_long_name FROM Team T JOIN Match M ON T.team_api_id = M.away_team_api_id GROUP BY T.team_api_id, T.team_long_name ORDER BY SUM(M.away_team_goal) DESC LIMIT 1
SELECT p.player_name FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id ORDER BY pa.overall_rating DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN P.height < 180 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM Player P INNER JOIN Player_Attributes PA ON P.player_api_id = PA.player_api_id WHERE PA.strength > 70
SELECT d.driverRef FROM qualifying q JOIN drivers d ON q.driverId = d.driverId WHERE q.raceId = 20 AND q.q2 IS NULL OR q.q2 = '' AND q.q1 IS NOT NULL AND q.q1 != '' AND q.raceId = 20
SELECT d.surname FROM qualifying q JOIN drivers d ON q.driverId = d.driverId WHERE q.raceId = 19 AND q.q2 != '' AND q.q2 IS NOT NULL ORDER BY q.q2 ASC LIMIT 1
SELECT r.name FROM races r JOIN circuits c ON r.circuitId = c.circuitId WHERE c.country = 'Germany' GROUP BY r.name
SELECT c.lat, c.lng FROM circuits c JOIN races r ON c.circuitId = r.circuitId WHERE r.name = 'Australian Grand Prix' GROUP BY c.circuitId, c.lat, c.lng
SELECT lat, lng FROM circuits c JOIN races r ON c.circuitId = r.circuitId WHERE r.name = 'Abu Dhabi Grand Prix' LIMIT 1
SELECT q1 FROM qualifying WHERE driverId = (SELECT driverId FROM drivers WHERE forename = 'Bruno' AND surname = 'Senna') AND raceId = 354
SELECT number FROM qualifying WHERE raceId = 903 AND q3 = '1:54'
SELECT COUNT(*) FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN status s ON r.statusId = s.statusId WHERE ra.name = 'Bahrain Grand Prix' AND ra.year = 2007 AND s.status != 'Finished' AND r.position IS NULL
SELECT d.forename, d.surname, d.dob FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN status s ON r.statusId = s.statusId WHERE r.raceId = 592 AND s.status = 'Finished' ORDER BY d.dob ASC LIMIT 1
SELECT DISTINCT d.url FROM drivers d JOIN lapTimes lt ON d.driverId = lt.driverId WHERE lt.raceId = 161 AND lt.time = '1:27.000'
SELECT c.lat, c.lng FROM circuits c JOIN races r ON c.circuitId = r.circuitId WHERE r.name = 'Malaysian Grand Prix' LIMIT 1
SELECT c.url FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId WHERE cr.raceId = 9 ORDER BY cr.points DESC LIMIT 1
SELECT d.code FROM qualifying q JOIN drivers d ON q.driverId = d.driverId WHERE q.raceId = 45 AND q.q3 = '1:33'
SELECT s.url FROM seasons s JOIN races r ON s.year = r.year WHERE r.raceId = 901
SELECT d.forename, d.surname, d.dob FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN status s ON r.statusId = s.statusId WHERE r.raceId = 872 AND s.status = 'Finished' ORDER BY d.dob DESC LIMIT 1
SELECT d.nationality FROM results r JOIN drivers d ON r.driverId = d.driverId ORDER BY CAST(r.fastestLapSpeed AS REAL) DESC LIMIT 1
SELECT ROUND( (CAST(r2.fastestLapSpeed AS REAL) - CAST(r1.fastestLapSpeed AS REAL)) / CAST(r1.fastestLapSpeed AS REAL) * 100, 2 ) AS percent_faster FROM results r1 JOIN results r2 ON r1.driverId = r2.driverId JOIN drivers d ON d.driverId = r1.driverId JOIN races ra1 ON ra1.raceId = r1.raceId JOIN races ra2 ON ra2.raceId = r2.raceId WHERE d.forename = 'Paul' AND d.surname = 'di Resta' AND r1.raceId = 853 AND ra2.raceId = ( SELECT ra3.raceId FROM races ra3 JOIN results r3 ON r3.raceId = ra3.raceId WHERE r3.driverId = d.driverId AND (ra3.year > ra1.year OR (ra3.year = ra1.year AND ra3.round > ra1.round)) ORDER BY ra3.year, ra3.round LIMIT 1 )
SELECT CAST(SUM(CASE WHEN s.status = 'Finished' THEN 1 ELSE 0 END) AS REAL) / COUNT(*) AS completion_rate FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN status s ON r.statusId = s.statusId WHERE ra.date = '1983-07-16'
SELECT name FROM races WHERE year = (SELECT MIN(year) FROM races) AND date LIKE (SELECT MIN(year) || '-' || substr(MIN(date), 6, 2) || '%' FROM races WHERE year = (SELECT MIN(year) FROM races))
SELECT d.forename, d.surname, SUM(r.points) AS total_points FROM results r JOIN drivers d ON r.driverId = d.driverId GROUP BY r.driverId ORDER BY total_points DESC LIMIT 1
SELECT d.forename, d.surname, r.name, lt.time FROM lapTimes lt JOIN drivers d ON lt.driverId = d.driverId JOIN races r ON lt.raceId = r.raceId ORDER BY lt.milliseconds ASC LIMIT 1
SELECT AVG(lt.milliseconds) AS avg_lap_time_ms FROM lapTimes lt JOIN drivers d ON lt.driverId = d.driverId JOIN races r ON lt.raceId = r.raceId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' AND r.year = 2009 AND r.name = 'Malaysian Grand Prix'
SELECT ROUND(100.0 * SUM(CASE WHEN r.driverId IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2) AS percentage_not_at_first_track FROM races ra LEFT JOIN ( SELECT res.raceId, res.driverId FROM results res JOIN drivers d ON res.driverId = d.driverId WHERE d.surname = 'Hamilton' ) r ON ra.raceId = r.raceId WHERE ra.year >= 2010 AND ra.round = 1
SELECT d.forename, d.surname, d.nationality, MAX(ds.points) AS max_points FROM drivers d JOIN driverStandings ds ON d.driverId = ds.driverId WHERE d.driverId = ( SELECT driverId FROM driverStandings GROUP BY driverId ORDER BY SUM(wins) DESC LIMIT 1 )
SELECT forename, surname, MIN(dob) as dob, CAST((julianday('now') - julianday(dob)) / 365.25 AS INTEGER) as age FROM drivers WHERE nationality = 'Japanese' ORDER BY dob DESC LIMIT 1
SELECT r.name, c.name, c.location FROM races r JOIN circuits c ON r.circuitId = c.circuitId WHERE r.year = 2005 AND r.date >= '2005-09-01' AND r.date < '2005-10-01'
SELECT r.name FROM results res JOIN races r ON res.raceId = r.raceId JOIN drivers d ON res.driverId = d.driverId WHERE d.forename = 'Alex' AND d.surname = 'Yoong' AND res.number < 20
SELECT r.name, r.year FROM results res JOIN drivers d ON res.driverId = d.driverId JOIN races r ON res.raceId = r.raceId WHERE d.forename = 'Michael' AND d.surname = 'Schumacher' AND res.fastestLapTime IS NOT NULL AND res.fastestLapTime != '' ORDER BY res.fastestLapTime ASC LIMIT 1
SELECT r.name, res.points FROM results res JOIN races r ON res.raceId = r.raceId JOIN drivers d ON res.driverId = d.driverId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' ORDER BY r.date ASC LIMIT 1
SELECT 100.0 * SUM(CASE WHEN c.country = 'Germany' THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM races r JOIN circuits c ON r.circuitId = c.circuitId WHERE r.name = 'European Grand Prix'
SELECT lat, lng FROM circuits WHERE name = 'Silverstone Circuit'
SELECT circuitRef FROM circuits WHERE name = 'Marina Bay Street Circuit'
SELECT nationality FROM drivers ORDER BY dob ASC LIMIT 1
SELECT d.driverRef FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN drivers d ON r.driverId = d.driverId WHERE ra.name = 'Canadian Grand Prix' AND ra.year = 2007 AND r.position = 1
SELECT r.name, res.rank FROM results res JOIN races r ON res.raceId = r.raceId JOIN drivers d ON res.driverId = d.driverId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' AND res.rank IS NOT NULL ORDER BY res.rank ASC LIMIT 1
SELECT MAX(CAST(r.fastestLapSpeed AS REAL)) FROM results r JOIN races ra ON r.raceId = ra.raceId WHERE ra.year = 2009 AND ra.name = 'Spanish Grand Prix'
SELECT r.position FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races ra ON r.raceId = ra.raceId WHERE d.forename = 'Lewis' AND d.surname = 'Hamilton' AND ra.year = 2008 AND ra.name = 'Chinese Grand Prix'
SELECT r.time FROM results r JOIN races ra ON r.raceId = ra.raceId WHERE ra.year = 2008 AND ra.name = 'Chinese Grand Prix' AND r.position = 2
SELECT COUNT(DISTINCT r.driverId) FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN status s ON r.statusId = s.statusId WHERE ra.year = 2008 AND ra.name = 'Chinese Grand Prix' AND s.status = 'Finished'
SELECT ROUND( (1.0 - CAST(winner.milliseconds AS REAL) / last_place.milliseconds) * 100, 2 ) AS faster_percentage FROM results winner JOIN races r ON winner.raceId = r.raceId JOIN results last_place ON last_place.raceId = r.raceId WHERE r.year = 2008 AND r.name = 'Australian Grand Prix' AND winner.positionOrder = 1 AND last_place.positionOrder = ( SELECT MAX(positionOrder) FROM results WHERE raceId = r.raceId AND milliseconds IS NOT NULL )
SELECT COUNT(*) FROM circuits WHERE location = 'Adelaide' AND country = 'Australia'
SELECT MAX(points) FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId WHERE c.nationality = 'British'
SELECT c.name FROM constructorResults cr JOIN constructors c ON cr.constructorId = c.constructorId WHERE cr.raceId = 291 AND cr.points = 0
SELECT COUNT(*) FROM ( SELECT c.constructorId FROM constructors c JOIN constructorResults cr ON c.constructorId = cr.constructorId JOIN races r ON cr.raceId = r.raceId WHERE c.nationality = 'Japanese' AND cr.points = 0 GROUP BY c.constructorId HAVING COUNT(DISTINCT cr.raceId) = 2 )
SELECT ROUND(100.0 * SUM(CASE WHEN s.status = 'Finished' OR s.status LIKE '+%' THEN 1 ELSE 0 END) / COUNT(*), 2) AS completion_percentage FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races ra ON r.raceId = ra.raceId JOIN status s ON r.statusId = s.statusId WHERE d.nationality = 'Japanese' AND ra.year BETWEEN 2007 AND 2009
SELECT r.year, AVG(res.milliseconds / 1000.0) AS avg_time_seconds FROM results res JOIN races r ON res.raceId = r.raceId JOIN driverStandings ds ON ds.raceId = res.raceId AND ds.driverId = res.driverId WHERE r.year < 1975 AND res.position = 1 AND ds.position = 1 AND ds.raceId IN ( SELECT raceId FROM races r2 WHERE r2.year = r.year ORDER BY r2.round DESC LIMIT 1 ) GROUP BY r.year
SELECT r.fastestLap FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN driverStandings ds ON ds.raceId = ra.raceId AND ds.driverId = r.driverId WHERE ra.year = 2009 AND ds.position = 1 AND ra.raceId = (SELECT MAX(ra2.raceId) FROM races ra2 WHERE ra2.year = 2009)
SELECT AVG(CAST(r.fastestLapSpeed AS REAL)) FROM results r JOIN races ra ON r.raceId = ra.raceId WHERE ra.year = 2009 AND ra.name = 'Spanish Grand Prix' AND r.fastestLapSpeed IS NOT NULL AND r.fastestLapSpeed != ''
SELECT CAST(SUM(CASE WHEN d.dob < '1985-01-01' AND lt.lap > 50 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM lapTimes lt JOIN drivers d ON lt.driverId = d.driverId JOIN races r ON lt.raceId = r.raceId WHERE r.year BETWEEN 2000 AND 2005
SELECT COUNT(DISTINCT d.driverId) FROM drivers d JOIN lapTimes lt ON d.driverId = lt.driverId WHERE d.nationality = 'French' AND lt.milliseconds < 120000
SELECT code FROM drivers WHERE nationality = 'American'
SELECT code, number, nationality FROM drivers WHERE dob IS NOT NULL ORDER BY dob DESC LIMIT 3
SELECT driverRef FROM drivers WHERE nationality = 'German' ORDER BY dob ASC LIMIT 1
SELECT DISTINCT d.driverId, d.code FROM drivers d JOIN results r ON d.driverId = r.driverId WHERE strftime('%Y', d.dob) = '1971' AND r.rank = 1
SELECT COUNT(*) FROM results r JOIN status s ON r.statusId = s.statusId WHERE r.raceId BETWEEN 50 AND 100 AND s.status = 'Disqualified'
SELECT name, location, lat, lng, COUNT(*) AS times_held FROM circuits WHERE country = 'Austria' GROUP BY circuitId, name, location, lat, lng
SELECT r.year, r.name, r.date, r.time FROM qualifying q JOIN drivers d ON q.driverId = d.driverId JOIN races r ON q.raceId = r.raceId WHERE d.driverId = (SELECT driverId FROM drivers ORDER BY dob DESC LIMIT 1) ORDER BY r.date ASC LIMIT 1
SELECT d.forename, d.surname, AVG(CAST(p.milliseconds AS REAL)) AS avg_duration FROM drivers d JOIN pitStops p ON d.driverId = p.driverId WHERE d.nationality = 'German' AND d.dob BETWEEN '1980-01-01' AND '1985-12-31' GROUP BY d.driverId ORDER BY avg_duration ASC LIMIT 3
SELECT d.forename, d.surname, r.time FROM results r JOIN drivers d ON r.driverId = d.driverId JOIN races ra ON r.raceId = ra.raceId WHERE ra.name = 'Canadian Grand Prix' AND ra.year = 2008 AND r.position = 1
SELECT c.constructorRef, c.url FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN constructors c ON r.constructorId = c.constructorId WHERE ra.year = 2009 AND ra.name = 'Singapore Grand Prix' AND r.position = 1
SELECT sp.power_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE s.superhero_name = '3-D Man'
SELECT SUM(cr.points) AS total_points, c.name, c.nationality FROM constructorResults cr JOIN races r ON cr.raceId = r.raceId JOIN constructors c ON cr.constructorId = c.constructorId WHERE r.name = 'Monaco Grand Prix' AND r.year BETWEEN 1980 AND 2010 GROUP BY cr.constructorId ORDER BY total_points DESC LIMIT 1
SELECT d.forename, d.surname FROM qualifying q JOIN drivers d ON q.driverId = d.driverId JOIN races r ON q.raceId = r.raceId JOIN circuits c ON r.circuitId = c.circuitId WHERE c.name = 'Marina Bay Street Circuit' AND r.year = 2008 AND q.position = 1
SELECT d.forename, d.surname, d.nationality, ra.name FROM drivers d JOIN results res ON d.driverId = res.driverId JOIN races ra ON res.raceId = ra.raceId WHERE d.dob = (SELECT MAX(dob) FROM drivers WHERE driverId IN (SELECT DISTINCT driverId FROM results)) ORDER BY ra.date ASC LIMIT 1
SELECT COUNT(*) as accident_count FROM results r JOIN races ra ON r.raceId = ra.raceId JOIN status s ON r.statusId = s.statusId WHERE ra.name = 'Canadian Grand Prix' AND s.status = 'Accident' GROUP BY r.driverId ORDER BY accident_count DESC LIMIT 1
SELECT d.forename, d.surname, lt.time, lt.milliseconds FROM lapTimes lt JOIN drivers d ON lt.driverId = d.driverId ORDER BY lt.milliseconds ASC LIMIT 20
SELECT c.name AS circuit_name, MIN(l.milliseconds) AS best_lap_milliseconds, MIN(l.time) AS best_lap_time FROM circuits c JOIN races r ON c.circuitId = r.circuitId JOIN lapTimes l ON r.raceId = l.raceId WHERE c.country = 'Italy' GROUP BY c.circuitId, c.name ORDER BY c.name
SELECT COUNT(DISTINCT s.id) FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'Super Strength' AND s.height_cm > 200
SELECT COUNT(DISTINCT s.id) FROM superhero s JOIN colour c ON s.eye_colour_id = c.id JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE c.colour = 'Blue' AND sp.power_name = 'Agility'
SELECT s.superhero_name FROM superhero s JOIN colour ec ON s.eye_colour_id = ec.id JOIN colour hc ON s.hair_colour_id = hc.id WHERE ec.colour = 'Blue' AND hc.colour = 'Blond'
SELECT superhero_name, height_cm FROM superhero JOIN publisher ON superhero.publisher_id = publisher.id WHERE publisher.publisher_name = 'Marvel Comics' ORDER BY height_cm DESC
SELECT c.colour AS eye_colour, COUNT(*) AS hero_count FROM superhero s JOIN publisher p ON s.publisher_id = p.id JOIN colour c ON s.eye_colour_id = c.id WHERE p.publisher_name = 'Marvel Comics' GROUP BY c.colour ORDER BY hero_count DESC
SELECT s.superhero_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE p.publisher_name = 'Marvel Comics' AND sp.power_name = 'Super Strength'
SELECT p.publisher_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id JOIN publisher p ON s.publisher_id = p.id WHERE a.attribute_name = 'Speed' ORDER BY ha.attribute_value ASC LIMIT 1
SELECT COUNT(*) FROM superhero s JOIN colour c ON s.eye_colour_id = c.id JOIN publisher p ON s.publisher_id = p.id WHERE c.colour = 'Gold' AND p.publisher_name = 'Marvel Comics'
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'Intelligence' ORDER BY ha.attribute_value ASC LIMIT 1
SELECT r.race FROM superhero s JOIN race r ON s.race_id = r.id WHERE s.superhero_name = 'Copycat'
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'Durability' AND ha.attribute_value < 50
SELECT s.superhero_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'Death Touch'
SELECT COUNT(*) FROM superhero s JOIN gender g ON s.gender_id = g.id JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE g.gender = 'Female' AND a.attribute_name = 'Strength' AND ha.attribute_value = 100
SELECT ROUND(COUNT(CASE WHEN a.alignment = 'Neutral' THEN 1 END) * 100.0 / COUNT(*), 2) AS percentage_neutral, COUNT(CASE WHEN a.alignment = 'Neutral' AND p.publisher_name = 'Marvel Comics' THEN 1 END) AS marvel_neutral_count FROM superhero s LEFT JOIN alignment a ON s.alignment_id = a.id LEFT JOIN publisher p ON s.publisher_id = p.id
SELECT MAX(cnt) - MIN(cnt) AS difference FROM (SELECT p.publisher_name, COUNT(s.id) AS cnt FROM publisher p JOIN superhero s ON s.publisher_id = p.id WHERE p.publisher_name IN ('DC Comics', 'Marvel Comics') GROUP BY p.publisher_name) t
SELECT id FROM publisher WHERE publisher_name = 'Star Trek'
SELECT COUNT(*) FROM superhero WHERE full_name IS NULL OR full_name = ''
SELECT AVG(s.weight_kg) FROM superhero s JOIN gender g ON s.gender_id = g.id WHERE g.gender = 'Female' AND s.weight_kg > 0
SELECT sp.power_name FROM hero_power hp JOIN superhero s ON hp.hero_id = s.id JOIN gender g ON s.gender_id = g.id JOIN superpower sp ON hp.power_id = sp.id WHERE g.gender = 'Male' GROUP BY sp.power_name HAVING COUNT(*) >= 5
SELECT s.superhero_name FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE s.height_cm BETWEEN 170 AND 190 AND c.colour = 'No Colour'
SELECT c.colour FROM superhero s JOIN race r ON s.race_id = r.id JOIN colour c ON s.hair_colour_id = c.id WHERE r.race = 'Human' AND s.height_cm = 185
SELECT CAST(SUM(CASE WHEN p.publisher_name = 'Marvel Comics' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE s.height_cm BETWEEN 150 AND 180
SELECT s.superhero_name FROM superhero s JOIN gender g ON s.gender_id = g.id WHERE g.gender = 'Male' AND s.weight_kg > (SELECT AVG(weight_kg) * 0.79 FROM superhero)
SELECT sp.power_name FROM hero_power hp JOIN superpower sp ON hp.power_id = sp.id WHERE hp.hero_id = 1
SELECT COUNT(*) FROM hero_power hp JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'Stealth'
SELECT s.full_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'Strength' ORDER BY ha.attribute_value DESC LIMIT 1
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id JOIN publisher p ON s.publisher_id = p.id WHERE a.attribute_name = 'Durability' AND p.publisher_name = 'Dark Horse Comics' ORDER BY ha.attribute_value DESC LIMIT 1
SELECT ec.colour AS eye_colour, hc.colour AS hair_colour, sc.colour AS skin_colour FROM superhero s JOIN gender g ON s.gender_id = g.id JOIN publisher p ON s.publisher_id = p.id JOIN colour ec ON s.eye_colour_id = ec.id JOIN colour hc ON s.hair_colour_id = hc.id JOIN colour sc ON s.skin_colour_id = sc.id WHERE g.gender = 'Female' AND p.publisher_name = 'Dark Horse Comics'
SELECT s.superhero_name, p.publisher_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE s.eye_colour_id = s.hair_colour_id AND s.hair_colour_id = s.skin_colour_id
SELECT CAST(SUM(CASE WHEN c.colour = 'Blue' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM superhero s JOIN gender g ON s.gender_id = g.id JOIN colour c ON s.skin_colour_id = c.id WHERE g.gender = 'Female'
SELECT COUNT(*) FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id WHERE s.superhero_name = 'Amazo'
SELECT s.height_cm FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE c.colour = 'Amber'
SELECT s.superhero_name FROM superhero s JOIN colour ec ON s.eye_colour_id = ec.id JOIN colour hc ON s.hair_colour_id = hc.id WHERE ec.colour = 'Black' AND hc.colour = 'Black'
SELECT s.superhero_name FROM superhero s JOIN alignment a ON s.alignment_id = a.id WHERE a.alignment = 'Neutral'
SELECT COUNT(*) FROM hero_attribute ha JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'Strength' AND ha.attribute_value = ( SELECT MAX(ha2.attribute_value) FROM hero_attribute ha2 JOIN attribute a2 ON ha2.attribute_id = a2.id WHERE a2.attribute_name = 'Strength' )
SELECT CAST(SUM(CASE WHEN p.publisher_name = 'Marvel Comics' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM superhero s JOIN gender g ON s.gender_id = g.id JOIN publisher p ON s.publisher_id = p.id WHERE g.gender = 'Female'
SELECT (SELECT weight_kg FROM superhero WHERE full_name = 'Emil Blonsky') - (SELECT weight_kg FROM superhero WHERE full_name = 'Charles Chandler') AS weight_difference
SELECT AVG(height_cm) FROM superhero
SELECT sp.power_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE s.superhero_name = 'Abomination'
SELECT s.superhero_name FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE a.attribute_name = 'Speed' ORDER BY ha.attribute_value DESC LIMIT 1
SELECT a.attribute_name, ha.attribute_value FROM superhero s JOIN hero_attribute ha ON s.id = ha.hero_id JOIN attribute a ON ha.attribute_id = a.id WHERE s.superhero_name = '3-D Man'
SELECT s.superhero_name FROM superhero s JOIN colour ec ON s.eye_colour_id = ec.id JOIN colour hc ON s.hair_colour_id = hc.id WHERE ec.colour = 'Blue' AND hc.colour = 'Brown'
SELECT s.superhero_name, p.publisher_name FROM superhero s JOIN publisher p ON s.publisher_id = p.id WHERE s.superhero_name IN ('Hawkman', 'Karate Kid', 'Speedy')
SELECT 100.0 * SUM(CASE WHEN c.colour = 'Blue' THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM superhero s JOIN colour c ON s.eye_colour_id = c.id
SELECT CAST(SUM(CASE WHEN g.gender = 'Male' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN g.gender = 'Female' THEN 1 ELSE 0 END) AS ratio FROM superhero s JOIN gender g ON s.gender_id = g.id
SELECT c.colour FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE s.full_name = 'Karen Beecher-Duncan'
SELECT (SELECT COUNT(*) FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE s.weight_kg = 0 AND c.colour = 'Blue') - (SELECT COUNT(*) FROM superhero s JOIN colour c ON s.eye_colour_id = c.id WHERE s.weight_kg = 0 AND c.colour = 'No Colour') AS difference
SELECT COUNT(*) FROM superhero s JOIN colour c ON s.skin_colour_id = c.id JOIN alignment a ON s.alignment_id = a.id WHERE c.colour = 'Green' AND a.alignment = 'Bad'
SELECT s.superhero_name FROM superhero s JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'Wind Control' ORDER BY s.superhero_name ASC
SELECT g.gender FROM superhero s JOIN gender g ON s.gender_id = g.id JOIN hero_power hp ON s.id = hp.hero_id JOIN superpower sp ON hp.power_id = sp.id WHERE sp.power_name = 'Phoenix Force'
SELECT MAX(CASE WHEN p.publisher_name = 'DC Comics' THEN cnt ELSE 0 END) - MAX(CASE WHEN p.publisher_name = 'Marvel Comics' THEN cnt ELSE 0 END) AS difference, CASE WHEN SUM(CASE WHEN p.publisher_name = 'DC Comics' THEN cnt ELSE 0 END) > SUM(CASE WHEN p.publisher_name = 'Marvel Comics' THEN cnt ELSE 0 END) THEN 'DC Comics' ELSE 'Marvel Comics' END AS more_superheroes FROM ( SELECT publisher_id, COUNT(*) AS cnt FROM superhero GROUP BY publisher_id ) s JOIN publisher p ON s.publisher_id = p.id WHERE p.publisher_name IN ('DC Comics', 'Marvel Comics')
SELECT DisplayName, Reputation FROM users WHERE DisplayName IN ('Harlan', 'Jarrod Dixon') ORDER BY Reputation DESC LIMIT 1
SELECT DisplayName FROM users WHERE strftime('%Y', CreationDate) = '2011'
SELECT COUNT(*) FROM users WHERE LastAccessDate > '2014-09-01'
SELECT u.DisplayName FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Title = 'Eliciting priors from experts'
SELECT COUNT(*) FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'csgillespie'
SELECT u.DisplayName FROM posts p JOIN users u ON p.LastEditorUserId = u.Id WHERE p.Title = 'Examples for teaching: Correlation does not mean causation'
SELECT COUNT(*) FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.Age > 65 AND p.Score > 19
SELECT p.Body FROM tags t JOIN posts p ON t.ExcerptPostId = p.Id WHERE t.TagName = 'bayesian'
SELECT AVG(p.Score) FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'csgillespie'
SELECT CAST(SUM(CASE WHEN u.Age > 65 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Score > 5
SELECT p.FavoriteCount FROM comments c JOIN posts p ON c.PostId = p.Id WHERE c.UserId = 3025 AND c.CreationDate LIKE '2014-04-23 20:29:39%'
SELECT CASE WHEN p.ClosedDate IS NOT NULL THEN 'Yes' ELSE 'No' END AS WellFinished FROM comments c JOIN posts p ON c.PostId = p.Id WHERE c.UserId = 23853 AND c.CreationDate = '2013-07-12T09:08:18'
SELECT COUNT(*) FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'Tiago Pasqualini'
SELECT u.DisplayName FROM votes v JOIN users u ON v.UserId = u.Id WHERE v.Id = 6347
SELECT CAST(COUNT(DISTINCT p.Id) AS FLOAT) / COUNT(DISTINCT v.Id) FROM users u LEFT JOIN posts p ON u.Id = p.OwnerUserId LEFT JOIN votes v ON u.Id = v.UserId WHERE u.Id = 24
SELECT ViewCount FROM posts WHERE Title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT UserId, UserDisplayName FROM comments WHERE Text = 'thank you user93!'
SELECT u.DisplayName, u.Reputation FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Title = 'Understanding what Dassault iSight is doing?'
SELECT u.DisplayName FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE p.Title = 'Open source tools for visualizing multi-dimensional data?'
SELECT c.* FROM comments c WHERE c.UserId IN ( SELECT ph.UserId FROM postHistory ph JOIN posts p ON ph.PostId = p.Id WHERE p.Title = 'Why square the difference instead of taking the absolute value in standard deviation?' AND ph.PostHistoryTypeId IN (4, 5, 6) AND ph.UserId IS NOT NULL )
SELECT DISTINCT u.Id, u.DisplayName FROM votes v JOIN posts p ON v.PostId = p.Id JOIN users u ON v.UserId = u.Id WHERE v.BountyAmount = 50 AND p.Title LIKE '%variance%'
SELECT p.Title, p.Body, AVG(p.ViewCount) AS AvgViewCount FROM posts p WHERE p.Tags LIKE '%<humor>%' GROUP BY p.Id, p.Title, p.Body
SELECT COUNT(*) FROM (SELECT UserId FROM badges GROUP BY UserId HAVING COUNT(*) > 5)
SELECT ph.UserId, u.DisplayName FROM postHistory ph JOIN users u ON ph.UserId = u.Id WHERE u.Views >= 1000 GROUP BY ph.UserId, ph.PostId HAVING COUNT(*) = 1 EXCEPT SELECT ph.UserId, u.DisplayName FROM postHistory ph JOIN users u ON ph.UserId = u.Id WHERE u.Views >= 1000 GROUP BY ph.UserId, ph.PostId HAVING COUNT(*) > 1
SELECT (SUM(CASE WHEN strftime('%Y', Date) = '2010' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) - SUM(CASE WHEN strftime('%Y', Date) = '2011' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS percentage_difference FROM badges WHERE Name = 'Student' AND strftime('%Y', Date) IN ('2010', '2011')
SELECT AVG(u.UpVotes) AS AvgUpVotes, AVG(u.Age) AS AvgAge FROM users u WHERE (SELECT COUNT(*) FROM posts p WHERE p.OwnerUserId = u.Id) > 10
SELECT CAST(SUM(CASE WHEN strftime('%Y', CreationDate) = '2010' THEN 1 ELSE 0 END) AS REAL) / NULLIF(SUM(CASE WHEN strftime('%Y', CreationDate) = '2011' THEN 1 ELSE 0 END), 0) AS ratio FROM votes WHERE strftime('%Y', CreationDate) IN ('2010', '2011')
SELECT Id FROM posts WHERE OwnerDisplayName = 'slashnick' ORDER BY AnswerCount DESC LIMIT 1
SELECT u.DisplayName, SUM(p.ViewCount) AS TotalViews FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName IN ('Harvey Motulsky', 'Noah Snyder') GROUP BY u.DisplayName ORDER BY TotalViews DESC LIMIT 1
SELECT DISTINCT p.Tags FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'Mark Meckes' AND p.Tags IS NOT NULL AND p.Id NOT IN (SELECT PostId FROM comments WHERE PostId IS NOT NULL)
SELECT CAST(SUM(CASE WHEN p.Tags LIKE '%<r>%' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE u.DisplayName = 'Community'
SELECT (SELECT SUM(ViewCount) FROM posts WHERE OwnerDisplayName = 'Mornington') - (SELECT SUM(ViewCount) FROM posts WHERE OwnerDisplayName = 'Amos') AS ViewCountDifference
SELECT COUNT(*) * 1.0 / COUNT(DISTINCT strftime('%m', pl.CreationDate)) AS avg_monthly_links FROM postLinks pl JOIN posts p ON pl.PostId = p.Id WHERE strftime('%Y', pl.CreationDate) = '2010' AND (p.AnswerCount IS NULL OR p.AnswerCount <= 2)
SELECT MIN(v.CreationDate) FROM votes v JOIN users u ON v.UserId = u.Id WHERE u.DisplayName = 'chl'
SELECT u.DisplayName FROM badges b JOIN users u ON b.UserId = u.Id WHERE b.Name = 'Autobiographer' ORDER BY b.Date ASC LIMIT 1
SELECT COUNT(DISTINCT u.Id) FROM users u JOIN posts p ON u.Id = p.OwnerUserId WHERE u.Location = 'United Kingdom' GROUP BY u.Id HAVING SUM(p.FavoriteCount) >= 4
SELECT Id, Title FROM posts WHERE OwnerDisplayName = 'Harvey Motulsky' AND ViewCount IS NOT NULL ORDER BY ViewCount DESC LIMIT 1
SELECT p.Id, u.DisplayName FROM posts p LEFT JOIN users u ON p.OwnerUserId = u.Id WHERE p.CreaionDate >= '2010-01-01' AND p.CreaionDate < '2011-01-01' ORDER BY p.Score DESC LIMIT 1
SELECT CAST(SUM(CASE WHEN u.Reputation > 1000 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS Percentage FROM posts p JOIN users u ON p.OwnerUserId = u.Id WHERE STRFTIME('%Y', p.CreaionDate) = '2011'
SELECT p.ViewCount, u.DisplayName FROM posts p LEFT JOIN users u ON p.LastEditorUserId = u.Id WHERE p.Title = 'Computer Game Datasets'
SELECT COUNT(*) FROM comments WHERE PostId = (SELECT Id FROM posts ORDER BY Score DESC LIMIT 1)
SELECT c.Text, c.UserDisplayName, u.DisplayName FROM comments c JOIN posts p ON c.PostId = p.Id LEFT JOIN users u ON c.UserId = u.Id WHERE p.Title = 'Analysing wind data with R' ORDER BY c.CreationDate DESC LIMIT 10
SELECT CAST(SUM(CASE WHEN Score > 50 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS Percentage FROM posts WHERE OwnerUserId = (SELECT Id FROM users ORDER BY Reputation DESC LIMIT 1)
SELECT ExcerptPostId, WikiPostId FROM tags WHERE TagName = 'sample'
SELECT u.Reputation, u.UpVotes FROM comments c JOIN users u ON c.UserId = u.Id WHERE c.Text = 'fine, you win :)'
SELECT c.Text FROM comments c JOIN posts p ON c.PostId = p.Id WHERE p.ViewCount BETWEEN 100 AND 150 ORDER BY c.Score DESC LIMIT 1
SELECT COUNT(*) FROM comments c JOIN posts p ON c.PostId = p.Id WHERE p.CommentCount = 1 AND c.Score = 0
SELECT CAST(SUM(CASE WHEN u.UpVotes = 0 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM comments c JOIN users u ON c.UserId = u.Id WHERE c.Score BETWEEN 5 AND 10
SELECT name FROM cards WHERE hasFoil = 1 AND rarity = 'mythic'
SELECT * FROM cards WHERE borderColor = 'borderless' AND hasFoil = 0
SELECT c.name FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE c.rarity = 'mythic' AND l.format = 'gladiator' AND l.status = 'Banned'
SELECT l.status, c.name FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE c.types = 'Artifact' AND c.side IS NULL AND l.format = 'vintage'
SELECT c.id, c.artist FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE c.power = '*' AND l.format = 'commander' AND l.status = 'Legal'
SELECT c.name, c.artist, r.date, r.text AS ruling_text, CASE WHEN c.power IS NULL OR c.power = '' THEN 'Missing power' WHEN c.toughness IS NULL OR c.toughness = '' THEN 'Missing toughness' WHEN c.manaCost IS NULL OR c.manaCost = '' THEN 'Missing manaCost' WHEN c.text IS NULL OR c.text = '' THEN 'Missing text' WHEN c.type IS NULL OR c.type = '' THEN 'Missing type' WHEN c.colors IS NULL OR c.colors = '' THEN 'Missing colors' ELSE 'No missing or degraded properties' END AS property_status FROM cards c LEFT JOIN rulings r ON c.uuid = r.uuid WHERE c.artist = 'Stephen Daniel'
SELECT c.name, c.artist, COUNT(r.id) AS ruling_count, c.isPromo FROM cards c JOIN rulings r ON c.uuid = r.uuid GROUP BY c.uuid ORDER BY ruling_count DESC LIMIT 1
SELECT CAST(COUNT(DISTINCT CASE WHEN fd.language = 'Chinese Simplified' THEN fd.uuid END) AS REAL) * 100 / COUNT(DISTINCT c.uuid) AS percentage FROM cards c LEFT JOIN foreign_data fd ON c.uuid = fd.uuid
SELECT COUNT(*) FROM cards WHERE power = '*'
SELECT borderColor FROM cards WHERE name = 'Ancestor''s Chosen'
SELECT r.text FROM rulings r JOIN cards c ON r.uuid = c.uuid WHERE c.name = 'Benalish Knight'
SELECT 100.0 * SUM(CASE WHEN borderColor = 'borderless' THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM cards
SELECT 100.0 * COUNT(DISTINCT CASE WHEN fd.language = 'French' THEN c.uuid END) / COUNT(DISTINCT c.uuid) AS percentage FROM cards c LEFT JOIN foreign_data fd ON c.uuid = fd.uuid WHERE c.isStorySpotlight = 1
SELECT COUNT(*) FROM cards WHERE originalType = 'Summon - Angel' AND subtypes != 'Angel'
SELECT id FROM cards WHERE duelDeck = 'a'
SELECT COUNT(*) FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE l.status = 'Banned' AND c.borderColor = 'white'
SELECT DISTINCT c.name FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid WHERE c.types LIKE '%Artifact%' AND c.colors LIKE '%B%'
SELECT manaCost FROM cards WHERE layout = 'normal' AND frameVersion = '2003' AND borderColor = 'black' AND availability LIKE '%paper%' AND availability LIKE '%mtgo%'
SELECT id, CAST(SUM(CASE WHEN isTextless = 1 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM cards WHERE isStorySpotlight = 1 GROUP BY id
SELECT COUNT(*) FROM set_translations st JOIN sets s ON st.setCode = s.code WHERE st.language = 'Portuguese (Brazil)' AND s.block = 'Commander'
SELECT DISTINCT fd.type FROM foreign_data fd WHERE fd.language = 'German' AND fd.type IS NOT NULL
SELECT COUNT(*) FROM cards WHERE power = '*' AND text LIKE '%triggered ability%'
SELECT COUNT(DISTINCT c.uuid) FROM cards c JOIN legalities l ON c.uuid = l.uuid JOIN rulings r ON c.uuid = r.uuid WHERE l.format = 'premodern' AND r.text = 'This is a triggered mana ability.' AND c.side IS NULL
SELECT fd.name FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid WHERE fd.language = 'French' AND c.type LIKE '%Creature%' AND c.layout = 'normal' AND c.borderColor = 'black' AND c.artist = 'Matthew D. Wilson'
SELECT DISTINCT st.language FROM sets s JOIN set_translations st ON s.code = st.setCode WHERE s.block = 'Ravnica' AND s.baseSetSize = 180
SELECT CAST(SUM(CASE WHEN c.hasContentWarning = 0 THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM legalities l JOIN cards c ON l.uuid = c.uuid WHERE l.format = 'commander' AND l.status = 'Legal'
SELECT CAST(COUNT(DISTINCT CASE WHEN fd.language = 'French' THEN c.uuid END) AS REAL) * 100 / COUNT(DISTINCT c.uuid) AS percentage FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid WHERE c.power IS NULL
SELECT language FROM foreign_data WHERE multiverseid = 149934
SELECT CAST(SUM(CASE WHEN text IS NULL OR text = '' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM cards WHERE layout = 'normal'
SELECT DISTINCT st.language FROM set_translations st JOIN sets s ON st.setCode = s.code WHERE s.mcmName = 'Archenemy' AND s.code = 'ARC'
SELECT language FROM foreign_data WHERE name = 'A Pedra Fellwar'
SELECT name, convertedManaCost FROM cards WHERE name IN ('Serra Angel', 'Shrine Keeper') ORDER BY convertedManaCost DESC LIMIT 1
SELECT st.translation FROM cards c JOIN sets s ON c.setCode = s.code JOIN set_translations st ON s.code = st.setCode WHERE c.name = 'Ancestor''s Chosen' AND st.language = 'Italian'
SELECT CASE WHEN COUNT(*) > 0 THEN 'Yes' ELSE 'No' END AS has_korean_version FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid WHERE c.name = 'Ancestor''s Chosen' AND fd.language = 'Korean'
SELECT COUNT(*) FROM cards c JOIN sets s ON c.setCode = s.code JOIN set_translations st ON st.setCode = s.code WHERE st.translation = 'Hauptset Zehnte Edition' AND c.artist = 'Adam Rex'
SELECT st.translation FROM sets s JOIN set_translations st ON s.code = st.setCode WHERE s.name = 'Eighth Edition' AND st.language = 'Chinese Simplified'
SELECT DISTINCT s.name, s.isOnlineOnly FROM cards c JOIN sets s ON c.setCode = s.code WHERE c.name = 'Angel of Mercy'
SELECT COUNT(DISTINCT s.code) FROM sets s JOIN set_translations st ON s.code = st.setCode WHERE s.block = 'Ice Age' AND st.language = 'Italian' AND st.translation IS NOT NULL
SELECT DISTINCT s.isForeignOnly FROM cards c JOIN sets s ON c.setCode = s.code WHERE c.name = 'Adarkar Valkyrie'
SELECT COUNT(*) FROM sets s JOIN set_translations st ON s.code = st.setCode WHERE st.language = 'Italian' AND s.baseSetSize < 100
SELECT DISTINCT c.artist FROM cards c JOIN sets s ON c.setCode = s.code WHERE s.name = 'Coldsnap' AND c.artist IN ('Jeremy Jarvis', 'Aaron Miller', 'Chippy')
SELECT COUNT(*) FROM cards c JOIN sets s ON c.setCode = s.code WHERE s.name = 'Coldsnap' AND c.convertedManaCost > 5 AND c.power = '*'
SELECT fd.flavorText FROM foreign_data fd JOIN cards c ON fd.uuid = c.uuid WHERE c.name = 'Ancestor''s Chosen' AND fd.language = 'Italian'
SELECT fd.text FROM cards c JOIN sets s ON c.setCode = s.code JOIN foreign_data fd ON c.uuid = fd.uuid WHERE s.name = 'Coldsnap' AND fd.language = 'Italian'
SELECT fd.name FROM cards c JOIN foreign_data fd ON c.uuid = fd.uuid JOIN sets s ON c.setCode = s.code WHERE s.name = 'Coldsnap' AND fd.language = 'Italian' AND c.convertedManaCost = ( SELECT MAX(c2.convertedManaCost) FROM cards c2 JOIN sets s2 ON c2.setCode = s2.code WHERE s2.name = 'Coldsnap' )
SELECT 100.0 * SUM(CASE WHEN c.convertedManaCost = 7 THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM cards c JOIN sets s ON c.setCode = s.code WHERE s.name = 'Coldsnap'
SELECT CAST(SUM(CASE WHEN c.power = '*' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM cards c JOIN sets s ON c.setCode = s.code WHERE s.name = 'Coldsnap' AND c.power IS NOT NULL
SELECT l.format, c.name FROM legalities l JOIN cards c ON l.uuid = c.uuid WHERE l.status = 'Banned' AND l.format = ( SELECT format FROM legalities WHERE status = 'Banned' GROUP BY format ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT c.name, l.format FROM cards c JOIN legalities l ON c.uuid = l.uuid WHERE c.edhrecRank = 1 AND l.status = 'Banned'
SELECT c.name, l.format FROM cards c JOIN sets s ON c.setCode = s.code JOIN legalities l ON c.uuid = l.uuid WHERE s.name = 'Hour of Devastation' AND l.status = 'Legal'
SELECT DISTINCT s.name FROM sets s JOIN set_translations st_kr ON s.code = st_kr.setCode AND st_kr.language = 'Korean' WHERE s.code NOT IN ( SELECT setCode FROM set_translations WHERE language = 'Japanese' )
SELECT c.name, c.frameVersion, l.format, l.status FROM cards c LEFT JOIN legalities l ON c.uuid = l.uuid AND l.status = 'Banned' WHERE c.artist = 'Allen Williams'
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(oxygen_count) FROM ( SELECT b.molecule_id, COUNT(DISTINCT a.atom_id) AS oxygen_count FROM bond b JOIN atom a ON a.molecule_id = b.molecule_id AND a.element = 'o' WHERE b.bond_type = '-' GROUP BY b.molecule_id )
SELECT COUNT(DISTINCT T1.molecule_id) * 1.0 / COUNT(DISTINCT T1.bond_id) FROM bond AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = '+' AND T1.bond_type = '-'
SELECT DISTINCT m.molecule_id FROM molecule m JOIN bond b ON m.molecule_id = b.molecule_id WHERE m.label = '+' AND b.bond_type = '#'
SELECT CAST(SUM(CASE WHEN a.element = 'c' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(DISTINCT a.atom_id) FROM atom a INNER JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.molecule_id IN ( SELECT DISTINCT molecule_id FROM bond WHERE bond_type = '=' )
SELECT a.element FROM connected c JOIN atom a ON a.atom_id = c.atom_id OR a.atom_id = c.atom_id2 WHERE c.bond_id = 'TR004_8_9' GROUP BY a.element
SELECT DISTINCT a.element FROM atom a JOIN connected c ON a.atom_id = c.atom_id JOIN bond b ON c.bond_id = b.bond_id WHERE b.bond_type = '='
SELECT m.label FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE a.element = 'h' GROUP BY m.label ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.element FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.label = '-' GROUP BY a.element ORDER BY COUNT(*) ASC LIMIT 1
SELECT b.bond_type FROM connected c JOIN bond b ON c.bond_id = b.bond_id WHERE (c.atom_id = 'TR004_8' AND c.atom_id2 = 'TR004_20') OR (c.atom_id = 'TR004_20' AND c.atom_id2 = 'TR004_8')
SELECT COUNT(DISTINCT a.atom_id) FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id JOIN bond b ON b.molecule_id = m.molecule_id WHERE a.element IN ('i', 's') AND b.bond_type = '-'
SELECT 100.0 * SUM(CASE WHEN m.molecule_id NOT IN (SELECT DISTINCT a.molecule_id FROM atom a WHERE a.element = 'f') THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM molecule m WHERE m.label = '+'
SELECT CAST(SUM(CASE WHEN m.label = '+' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(DISTINCT m.molecule_id) FROM bond b JOIN molecule m ON b.molecule_id = m.molecule_id WHERE b.bond_type = '#'
SELECT element FROM atom WHERE molecule_id = 'TR000' GROUP BY element ORDER BY element ASC LIMIT 3
SELECT ROUND(CAST(SUM(CASE WHEN bond_type = ' = ' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*), 5) AS percentage FROM bond WHERE molecule_id = 'TR008'
SELECT ROUND(CAST(SUM(CASE WHEN label = '+' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*), 3) AS percentage FROM molecule
SELECT CAST(SUM(CASE WHEN element = 'h' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) AS percentage FROM atom WHERE molecule_id = 'TR206'
SELECT a.element, m.label FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.molecule_id = 'TR060'
SELECT b.bond_type, m.label, COUNT(b.bond_type) AS cnt FROM bond b JOIN molecule m ON b.molecule_id = m.molecule_id WHERE b.molecule_id = 'TR010' GROUP BY b.bond_type ORDER BY cnt DESC LIMIT 1
SELECT DISTINCT m.molecule_id FROM molecule m JOIN bond b ON m.molecule_id = b.molecule_id WHERE b.bond_type = '-' AND m.label = '-' ORDER BY m.molecule_id ASC LIMIT 3
SELECT COUNT(*) FROM connected c JOIN bond b ON c.bond_id = b.bond_id WHERE b.molecule_id = 'TR009' AND (c.atom_id = 'TR009_12' OR c.atom_id2 = 'TR009_12')
SELECT b.bond_type, c.atom_id, c.atom_id2 FROM bond b JOIN connected c ON b.bond_id = c.bond_id WHERE b.bond_id = 'TR001_6_9'
SELECT COUNT(*) FROM connected WHERE atom_id LIKE '%_19' OR atom_id2 LIKE '%_19'
SELECT DISTINCT a.element FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.molecule_id = 'TR004'
SELECT DISTINCT m.molecule_id FROM molecule m JOIN atom a ON m.molecule_id = a.molecule_id WHERE m.label = '+' AND CAST(SUBSTR(a.molecule_id, 3) AS INTEGER) BETWEEN 21 AND 25
SELECT DISTINCT c.bond_id FROM connected c JOIN atom a1 ON c.atom_id = a1.atom_id JOIN atom a2 ON c.atom_id2 = a2.atom_id WHERE (a1.element = 'p' AND a2.element = 'n') OR (a1.element = 'n' AND a2.element = 'p')
SELECT m.label FROM bond b JOIN molecule m ON b.molecule_id = m.molecule_id WHERE b.bond_type = '=' GROUP BY b.molecule_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT CAST(COUNT(c.bond_id) AS REAL) / COUNT(DISTINCT a.atom_id) FROM atom a JOIN connected c ON a.atom_id = c.atom_id OR a.atom_id = c.atom_id2 WHERE a.element = 'i'
SELECT DISTINCT a.element FROM atom a WHERE a.atom_id NOT IN ( SELECT atom_id FROM connected UNION SELECT atom_id2 FROM connected )
SELECT DISTINCT a.atom_id, a.element FROM atom a JOIN connected c ON a.atom_id = c.atom_id OR a.atom_id = c.atom_id2 JOIN bond b ON c.bond_id = b.bond_id WHERE b.molecule_id = 'TR041' AND b.bond_type = '#'
SELECT a1.element AS element1, a2.element AS element2 FROM connected c JOIN atom a1 ON c.atom_id = a1.atom_id JOIN atom a2 ON c.atom_id2 = a2.atom_id WHERE c.bond_id = 'TR144_8_19'
SELECT DISTINCT a.element FROM connected c JOIN bond b ON c.bond_id = b.bond_id JOIN atom a ON c.atom_id = a.atom_id WHERE b.bond_type = '#'
SELECT ROUND(CAST(SUM(CASE WHEN m.label = '+' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*), 5) AS percentage FROM bond b JOIN molecule m ON b.molecule_id = m.molecule_id WHERE b.bond_type = '-'
SELECT COUNT(DISTINCT a.atom_id) FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.molecule_id IN ( SELECT DISTINCT b.molecule_id FROM bond b WHERE b.bond_type = '#' ) AND m.molecule_id IN ( SELECT DISTINCT a2.molecule_id FROM atom a2 WHERE a2.element IN ('p', 'br') )
SELECT CAST(SUM(CASE WHEN T1.element = 'cl' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(T1.atom_id) FROM atom AS T1 INNER JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id INNER JOIN bond AS T3 ON T2.molecule_id = T3.molecule_id WHERE T3.bond_type = '-'
SELECT a.element FROM connected c JOIN atom a ON a.atom_id = c.atom_id WHERE c.bond_id = 'TR001_10_11' UNION ALL SELECT a.element FROM connected c JOIN atom a ON a.atom_id = c.atom_id2 WHERE c.bond_id = 'TR001_10_11'
SELECT 100.0 * SUM(CASE WHEN a.element = 'cl' THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM atom a JOIN molecule m ON a.molecule_id = m.molecule_id WHERE m.label = '+'
SELECT T1.molecule_id, T2.element FROM molecule T1 JOIN atom T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = '+' AND T2.atom_id = T1.molecule_id || '_4'
SELECT CAST(SUM(CASE WHEN T1.element = 'h' THEN 1 ELSE 0 END) AS REAL) / COUNT(T1.atom_id) AS ratio, T2.label FROM atom T1 INNER JOIN molecule T2 ON T1.molecule_id = T2.molecule_id WHERE T1.molecule_id = 'TR006' GROUP BY T2.label
SELECT m.molecule_id FROM molecule m JOIN atom a ON m.molecule_id = a.molecule_id WHERE m.label = '-' GROUP BY m.molecule_id HAVING COUNT(a.atom_id) > 5
SELECT COUNT(*) FROM satscores s JOIN schools sc ON s.cds = sc.CDSCode WHERE s.AvgScrMath > 400 AND sc.Virtual = 'F'
SELECT CDSCode FROM frpm WHERE "Enrollment (K-12)" > 500
SELECT MAX(f."Percent (%) Eligible Free (Ages 5-17)") FROM frpm f JOIN satscores s ON f.CDSCode = s.cds WHERE CAST(s.NumGE1500 AS REAL) / s.NumTstTakr > 0.3
SELECT s.sname, s.AvgScrWrite, sc.CharterNum FROM satscores s LEFT JOIN schools sc ON s.cds = sc.CDSCode WHERE s.AvgScrWrite > 499 ORDER BY s.AvgScrWrite DESC
SELECT T1."School Name", T2.Street, T2.City, T2.Zip, T2.State FROM frpm T1 INNER JOIN schools T2 ON T1.CDSCode = T2.CDSCode WHERE ABS(T1."Enrollment (K-12)" - T1."Enrollment (Ages 5-17)") > 30
SELECT s.School FROM schools s JOIN frpm f ON s.CDSCode = f.CDSCode JOIN satscores sat ON s.CDSCode = sat.cds WHERE f."Percent (%) Eligible Free (K-12)" > 0.1 AND sat.NumGE1500 > 0
SELECT s.School, s.FundingType FROM schools s JOIN satscores sat ON s.CDSCode = sat.cds WHERE s.County = 'Riverside' AND sat.AvgScrMath > 400
SELECT s.School, s.Street, s.City, s.State, s.Zip FROM schools s JOIN frpm f ON s.CDSCode = f.CDSCode WHERE s.County = 'Monterey' AND f."FRPM Count (Ages 5-17)" > 800 AND s.EILCode = 'HS'
SELECT s.School, sat.AvgScrWrite, s.Phone FROM schools s JOIN satscores sat ON s.CDSCode = sat.cds WHERE (s.OpenDate > '1991-12-31' OR s.ClosedDate < '2000-01-01') AND sat.AvgScrWrite IS NOT NULL
SELECT T1.School, T1.DOCType FROM schools T1 INNER JOIN frpm T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = 'Locally funded' AND (T2."Enrollment (K-12)" - T2."Enrollment (Ages 5-17)") > (SELECT AVG(T4."Enrollment (K-12)" - T4."Enrollment (Ages 5-17)") FROM schools T3 INNER JOIN frpm T4 ON T3.CDSCode = T4.CDSCode WHERE T3.FundingType = 'Locally funded')
SELECT T1.`Percent (%) Eligible Free (K-12)` FROM frpm T1 WHERE T1.`Enrollment (K-12)` IS NOT NULL ORDER BY T1.`Enrollment (K-12)` DESC LIMIT 2 OFFSET 9
SELECT f."School Name", f."FRPM Count (K-12)", f."Percent (%) Eligible FRPM (K-12)" FROM frpm f JOIN schools s ON f.CDSCode = s.CDSCode WHERE s.SOC = '66' ORDER BY f."FRPM Count (K-12)" DESC LIMIT 5
SELECT s.Street, s.City, s.Zip, s.State FROM satscores sat JOIN schools s ON sat.cds = s.CDSCode WHERE sat.NumTstTakr > 0 AND sat.NumGE1500 IS NOT NULL ORDER BY CAST(sat.NumGE1500 AS REAL) / sat.NumTstTakr ASC LIMIT 1
SELECT s.AdmFName1, s.AdmLName1 FROM schools s JOIN satscores sat ON s.CDSCode = sat.cds WHERE sat.NumGE1500 = (SELECT MAX(NumGE1500) FROM satscores)
SELECT AVG(T2.NumTstTakr) FROM schools T1 INNER JOIN satscores T2 ON T1.CDSCode = T2.cds WHERE T1.County = 'Fresno' AND T1.OpenDate BETWEEN '1980-01-01' AND '1980-12-31'
SELECT s.Phone FROM schools s JOIN satscores sat ON s.CDSCode = sat.cds WHERE sat.dname = 'Fresno Unified' AND sat.AvgScrRead IS NOT NULL ORDER BY sat.AvgScrRead ASC LIMIT 1
SELECT T.sname, T.cname, T.AvgScrRead FROM ( SELECT s.sname, s.cname, s.AvgScrRead, RANK() OVER (PARTITION BY s.cname ORDER BY s.AvgScrRead DESC) as rnk FROM satscores s JOIN schools sc ON s.cds = sc.CDSCode WHERE sc.Virtual = 'Y' AND s.AvgScrRead IS NOT NULL ) T WHERE T.rnk <= 5 ORDER BY T.cname, T.rnk
SELECT s.School, sat.AvgScrWrite FROM schools s JOIN satscores sat ON s.CDSCode = sat.cds WHERE s.AdmFName1 = 'Ricci' AND s.AdmLName1 = 'Ulrich'
SELECT s.School, f."Enrollment (K-12)" FROM schools s JOIN frpm f ON s.CDSCode = f.CDSCode WHERE s.SOCType = 'State Special Schools' ORDER BY f."Enrollment (K-12)" DESC LIMIT 1
SELECT COUNT(*) / 12.0 FROM schools WHERE County = 'Alameda' AND DOCType = 'Elementary School District' AND strftime('%Y', OpenDate) = '1980'
SELECT CAST(SUM(CASE WHEN DOCType = 'Unified School District' THEN 1 ELSE 0 END) AS REAL) / SUM(CASE WHEN DOCType = 'Elementary School District' THEN 1 ELSE 0 END) AS ratio FROM schools WHERE County = 'Orange' AND StatusType = 'Merged'
SELECT T1.Street, T1.School FROM schools T1 INNER JOIN satscores T2 ON T1.CDSCode = T2.cds WHERE T2.AvgScrMath IS NOT NULL ORDER BY T2.AvgScrMath DESC LIMIT 1 OFFSET 6
SELECT COUNT(*) FROM frpm WHERE "County Name" = 'Los Angeles' AND "Charter School (Y/N)" = 0 AND "Percent (%) Eligible Free (K-12)" < 0.18
SELECT f."Enrollment (Ages 5-17)" FROM frpm f JOIN schools s ON f.CDSCode = s.CDSCode WHERE s.City = 'Fremont' AND f."School Type" = 'State Special Schools' AND f."Academic Year" = '2014-2015'
SELECT s.School, f."Percent (%) Eligible FRPM (Ages 5-17)" FROM schools s INNER JOIN frpm f ON s.CDSCode = f.CDSCode WHERE s.County = 'Los Angeles' AND s.GSserved = 'K-9'
SELECT s.County, COUNT(*) AS num_schools FROM schools s WHERE s.County IN ('San Diego', 'Santa Barbara') AND s.Virtual = 'Y' GROUP BY s.County ORDER BY num_schools DESC LIMIT 1
SELECT GSoffered FROM schools ORDER BY Longitude DESC LIMIT 1
SELECT s.City, COUNT(*) AS num_schools, SUM(CASE WHEN f."NSLP Provision Status" = 'Multiple Provision Types' THEN 1 ELSE 0 END) AS num_multiple_provision FROM schools s JOIN frpm f ON s.CDSCode = f.CDSCode WHERE s.Magnet = 1 AND s.GSserved = 'K-8' GROUP BY s.City
SELECT f."Percent (%) Eligible Free (K-12)", f."District Code" FROM frpm f JOIN schools s ON f.CDSCode = s.CDSCode WHERE s.AdmFName1 = 'Alusine' OR s.AdmFName2 = 'Alusine' OR s.AdmFName3 = 'Alusine'
SELECT s.AdmEmail1 FROM schools s WHERE s.County = 'San Bernardino' AND s.District = 'San Bernardino City Unified' AND s.OpenDate BETWEEN '2009-01-01' AND '2010-12-31' AND s.SOCType IN ('Intermediate/Middle Schools', 'Unified Schools') AND s.DOCType LIKE '%Public%' AND s.AdmEmail1 IS NOT NULL AND s.AdmEmail1 != ''
SELECT COUNT(a.account_id) FROM account a JOIN district d ON a.district_id = d.district_id WHERE a.frequency = 'POPLATEK PO OBRATU' AND d.A3 = 'east Bohemia'
SELECT COUNT(*) FROM district WHERE A11 > 6000 AND A11 < 10000
SELECT COUNT(*) FROM client c JOIN district d ON c.district_id = d.district_id WHERE c.gender = 'M' AND d.A3 = 'north Bohemia' AND d.A11 > 8000
SELECT d.client_id, d.account_id, dist.A11 AS avg_salary, (SELECT MAX(CAST(dist2.A11 AS REAL)) FROM district dist2) - CAST(dist.A11 AS REAL) AS salary_gap FROM client c JOIN disp d ON c.client_id = d.client_id JOIN district dist ON c.district_id = dist.district_id WHERE c.gender = 'F' AND c.birth_date = (SELECT MIN(c2.birth_date) FROM client c2 WHERE c2.gender = 'F') ORDER BY CAST(dist.A11 AS REAL) ASC LIMIT 1
SELECT T1.account_id FROM disp T1 JOIN client T2 ON T1.client_id = T2.client_id JOIN district T3 ON T2.district_id = T3.district_id WHERE T2.birth_date = (SELECT MAX(birth_date) FROM client) ORDER BY T3.A11 DESC LIMIT 1
SELECT a.account_id FROM account a JOIN loan l ON a.account_id = l.account_id WHERE l.status IN ('A', 'C') AND strftime('%Y', l.date) = '1997' AND a.frequency = 'POPLATEK TYDNE' AND l.amount = ( SELECT MIN(l2.amount) FROM loan l2 WHERE l2.status IN ('A', 'C') AND strftime('%Y', l2.date) = '1997' )
SELECT l.account_id FROM loan l JOIN account a ON l.account_id = a.account_id WHERE l.duration > 12 AND strftime('%Y', a.date) = '1993' ORDER BY l.amount DESC LIMIT 1
SELECT COUNT(DISTINCT c.client_id) FROM client c JOIN disp d ON c.client_id = d.client_id JOIN account a ON d.account_id = a.account_id JOIN district dist ON c.district_id = dist.district_id WHERE c.gender = 'F' AND c.birth_date < '1950-01-01' AND dist.A2 = 'Sokolov'
SELECT d.A2 FROM client c JOIN disp dp ON c.client_id = dp.client_id JOIN account a ON dp.account_id = a.account_id JOIN district d ON a.district_id = d.district_id WHERE c.gender = 'F' AND c.birth_date = '1976-01-29'
SELECT CAST(SUM(CASE WHEN c.gender = 'M' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(c.client_id) FROM client c JOIN district d ON c.district_id = d.district_id WHERE d.district_id = ( SELECT district_id FROM district WHERE A3 = 'south Bohemia' ORDER BY A4 DESC LIMIT 1 )
SELECT (t2.balance - t1.balance) * 1.0 / t1.balance AS increase_rate FROM loan l JOIN account a ON l.account_id = a.account_id JOIN trans t1 ON t1.account_id = a.account_id AND t1.date = '1993-03-22' JOIN trans t2 ON t2.account_id = a.account_id AND t2.date = '1998-12-27' WHERE l.date = '1993-07-05' ORDER BY l.loan_id ASC LIMIT 1
SELECT CAST(SUM(CASE WHEN status = 'A' THEN amount ELSE 0 END) AS REAL) * 100 / SUM(amount) FROM loan
SELECT CAST(SUM(CASE WHEN status = 'C' THEN 1 ELSE 0 END) AS REAL) * 100 / COUNT(*) FROM loan WHERE amount < 100000
SELECT d.A2 AS district_name, d.A3 AS region, (CAST(d.A13 AS REAL) - CAST(d.A12 AS REAL)) AS unemployment_rate_increment FROM loan l JOIN account a ON l.account_id = a.account_id JOIN district d ON a.district_id = d.district_id WHERE l.status = 'D'
SELECT d.A2, COUNT(*) AS num_female FROM client c JOIN district d ON c.district_id = d.district_id WHERE c.gender = 'F' GROUP BY c.district_id ORDER BY num_female DESC LIMIT 9
SELECT COUNT(*) FROM loan l JOIN account a ON l.account_id = a.account_id WHERE l.date BETWEEN '1995-01-01' AND '1997-12-31' AND l.amount >= 250000 AND a.frequency = 'POPLATEK MESICNE' AND l.status = 'A'
SELECT d.A2 AS district_name, SUM(t.amount) AS total_withdrawal FROM trans t JOIN account a ON t.account_id = a.account_id JOIN district d ON a.district_id = d.district_id WHERE t.type = 'VYDAJ' AND t.operation != 'VYBER KARTOU' AND t.date >= '1996-01-01' AND t.date < '1996-02-01' GROUP BY d.A2 ORDER BY total_withdrawal DESC LIMIT 10
SELECT COUNT(DISTINCT l.account_id) FROM loan l JOIN account a ON l.account_id = a.account_id WHERE l.status = 'C' AND a.district_id = 1
SELECT COUNT(*) FROM client WHERE gender = 'M' AND district_id = ( SELECT district_id FROM district ORDER BY A15 DESC LIMIT 1 OFFSET 1 )
SELECT DISTINCT t.account_id FROM trans t WHERE t.k_symbol = '' AND t.date BETWEEN '1998-01-01' AND '1998-12-31' AND t.amount < ( SELECT AVG(t2.amount) FROM trans t2 WHERE t2.k_symbol = '' AND t2.date BETWEEN '1998-01-01' AND '1998-12-31' )
SELECT DISTINCT d.type FROM disp d JOIN account a ON d.account_id = a.account_id JOIN district dist ON a.district_id = dist.district_id WHERE d.account_id NOT IN (SELECT account_id FROM loan) AND dist.A11 > 8000 AND dist.A11 <= 9000
SELECT AVG(d.A15) FROM district d WHERE d.A15 > 4000 AND d.district_id IN ( SELECT a.district_id FROM account a WHERE a.date >= '1997-01-01' )
SELECT t.* FROM trans t JOIN account a ON t.account_id = a.account_id JOIN disp d ON d.account_id = a.account_id WHERE d.client_id = 3356 AND t.operation = 'withdrawal in cash'
SELECT 100.0 * SUM(CASE WHEN c.gender = 'F' THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM client c JOIN disp d ON c.client_id = d.client_id JOIN account a ON d.account_id = a.account_id JOIN district dist ON a.district_id = dist.district_id WHERE d.type = 'OWNER' AND dist.A11 > 10000
SELECT (SUM(CASE WHEN STRFTIME('%Y', l.date) = '1997' THEN l.amount ELSE 0 END) - SUM(CASE WHEN STRFTIME('%Y', l.date) = '1996' THEN l.amount ELSE 0 END)) * 100.0 / SUM(CASE WHEN STRFTIME('%Y', l.date) = '1996' THEN l.amount ELSE 0 END) AS growth_rate FROM loan l JOIN account a ON l.account_id = a.account_id JOIN disp d ON a.account_id = d.account_id JOIN client c ON d.client_id = c.client_id WHERE c.gender = 'M' AND d.type = 'OWNER' AND STRFTIME('%Y', l.date) IN ('1996', '1997')
SELECT a.frequency, t.k_symbol FROM account a, trans t WHERE a.account_id = 3 AND t.account_id = 3 AND t.amount = 3539 AND t.type = 'VYDAJ'
SELECT 100.0 * SUM(CASE WHEN a.frequency = 'POPLATEK TYDNE' THEN 1 ELSE 0 END) / COUNT(*) AS percentage FROM client c JOIN disp d ON c.client_id = d.client_id JOIN account a ON d.account_id = a.account_id WHERE c.gender = 'M'
SELECT T1.account_id FROM disp T1 JOIN client T2 ON T1.client_id = T2.client_id JOIN district T3 ON T2.district_id = T3.district_id WHERE T2.gender = 'F' ORDER BY T2.birth_date ASC, T3.A11 ASC LIMIT 1
SELECT AVG(l.amount) FROM loan l JOIN account a ON l.account_id = a.account_id WHERE l.status = 'C' AND a.frequency = 'POPLATEK PO OBRATU'
SELECT DISTINCT c.client_id, CAST((JULIANDAY('now') - JULIANDAY(c.birth_date)) / 365.25 AS INTEGER) AS age FROM client c JOIN disp d ON c.client_id = d.client_id JOIN card ca ON d.disp_id = ca.disp_id JOIN loan l ON d.account_id = l.account_id WHERE ca.type = 'gold' AND l.status IN ('A', 'C')
SELECT a.account_id, d.A2 AS district_name, d.A3 AS district_region FROM account a JOIN district d ON a.district_id = d.district_id WHERE a.frequency = 'POPLATEK PO OBRATU' AND strftime('%Y', a.date) = '1993'
SELECT a.account_id, a.frequency FROM account a JOIN district d ON a.district_id = d.district_id WHERE d.A3 = 'east Bohemia' AND strftime('%Y', a.date) BETWEEN '1995' AND '2000'
