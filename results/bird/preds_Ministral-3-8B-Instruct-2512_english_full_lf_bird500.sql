SELECT count(*) , currency FROM customers GROUP BY currency
SELECT T1.customerid FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = 'LAM' AND T2.date LIKE "2012%" ORDER BY T2.consumption ASC LIMIT 1
SELECT avg(consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = 'SME' AND T1.date LIKE "2013%"
SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Currency = "CZK" AND T1.Date LIKE "2012%"
SELECT T2.date FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = 'CZK' GROUP BY date ORDER BY sum(T2.consumption) DESC LIMIT 1
SELECT T2.date FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.segment = 'SME' AND T2.date LIKE "2013%" ORDER BY T2.consumption DESC LIMIT 1
SELECT avg(T1.Consumption) , T2.Segment FROM yearmonth AS T1 JOIN customers AS T2 ON T1.CustomerID = T2.CustomerID WHERE T1.Date LIKE "2013/%" GROUP BY T2.Segment
SELECT T1.Segment , max(T2.Consumption) , min(T2.Consumption) , max(T2.Consumption) - min(T2.Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date LIKE "2012%" UNION SELECT T1.Segment , max(T2.Consumption) , min(T2.Consumption) , max(T2.Consumption) - min(T2.Consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date LIKE "2013%"
SELECT sum(consumption) FROM yearmonth WHERE customerid = 6 AND date LIKE "2013-%" AND date LIKE "%08%" UNION SELECT sum(consumption) FROM yearmonth WHERE customerid = 6 AND date LIKE "2013-%" AND date LIKE "%09%" UNION SELECT sum(consumption) FROM yearmonth WHERE customerid = 6 AND date LIKE "2013-%" AND date LIKE "%10%" UNION SELECT sum(consumption) FROM yearmonth WHERE customerid = 6 AND date LIKE "2013-%" AND date LIKE "%11%"
SELECT count(*) - count(*) FROM gasstations WHERE country = 'Czech Republic' AND segment = 'Discount' INTERSECT SELECT count(*) - count(*) FROM gasstations WHERE country = 'Slovakia' AND segment = 'Discount'
SELECT count(*) FROM customers WHERE currency = 'Czech koruna' AND segment = 'SME' - SELECT count(*) FROM customers WHERE currency = 'Euro' AND segment = 'SME'
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.segment = 'LAM' AND T2.consumption > 46.73
SELECT count(*) FROM yearmonth WHERE date LIKE "2012-02-%" AND consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE date LIKE "2012%"
SELECT T2.Description FROM transactions_1k AS T1 JOIN products AS T2 ON T1.ProductID = T2.ProductID WHERE T1.Date LIKE "2013-09-%"
SELECT T1.country FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.date LIKE "2013-06%"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = "EUR" AND T2.consumption > 1000
SELECT T2.Description FROM transactions_1k AS T1 JOIN products AS T2 ON T1.ProductID = T2.ProductID JOIN gasstations AS T3 ON T1.GasStationID = T3.GasStationID WHERE T3.Country = "Czech Republic"
SELECT DISTINCT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.chainid = 11
SELECT count(*) FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.gasstationid = T2.gasstationid WHERE T1.country = "Czech Republic" AND T2.date > "2012/1/1"
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/24" AND T2.Time = "16:25:00"
SELECT T1.segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid WHERE T2.date = "2012/8/23" AND T2.time = "21:20:00"
SELECT count(*) FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.gasstationid = T2.gasstationid WHERE T1.country = 'CZE' AND T2.date = '2012/8/26' AND T2.time LIKE '8:%'
SELECT T1.nationality FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid WHERE T2.date = "2012/8/24" AND T2.amount = 548.4
SELECT count(*) FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = 'EUR' AND T2.date = '2012/8/25'
SELECT T1.customerid , 100 * (T2.consumption - T1.consumption) / T1.consumption FROM yearmonth AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.date LIKE "2012/%" AND T2.date LIKE "2013/%"
SELECT count(*) FROM gasstations WHERE country = "SVK" AND segment = "premium"
SELECT sum(amount) FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid WHERE T1.customerid = 38508
SELECT T1.customerid , avg(T1.price) , T2.currency FROM transactions_1k AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid GROUP BY T1.customerid ORDER BY sum(T1.amount) DESC LIMIT 1
SELECT T1.CustomerID , T2.Consumption FROM customers AS T1 JOIN yearmonth AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012-08" AND T1.Segment = (SELECT T1.Segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.ProductID = 5 AND T2.Price > 29.00)
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Angela" AND T2.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = "Women's Soccer" AND T1.t_shirt_size = "medium"
SELECT count(*) FROM ( SELECT * FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id GROUP BY T1.link_to_event HAVING count(*) > 10 ) WHERE T2.type = 'meeting'
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T2.link_to_event HAVING count(*) > 20 INTERSECT SELECT event_name FROM event WHERE TYPE = 'Fundraiser'
SELECT sum(T1.amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = 'Vice President'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = "Illinois" AND T1.position = "Student_Club"
SELECT T1.expense_id , T1.expense_date , T1.cost , T1.approved FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.link_to_event WHERE T2.event_date = '2019-10-08'
SELECT avg(T1.cost) FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Elijah" AND T2.last_name = "Allen" AND T1.expense_date LIKE "9/%" OR T1.expense_date LIKE "10/%"
SELECT sum(amount) FROM budget WHERE event_status = 'Planned' AND date(event_date) LIKE '2019%' - sum(amount) FROM budget WHERE event_status = 'Planned' AND date(event_date) LIKE '2020%'
SELECT notes FROM income WHERE date_received = '2019/9/14'
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event JOIN expense AS T3 ON T2.budget_id = T3.link_to_budget WHERE T3.expense_description = "Post Cards , Posters" AND T3.expense_date = "2019/8/20"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Brent" AND T2.last_name = "Thomason"
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "Business" AND T2.t_shirt_size = "Medium"
SELECT T1.department FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.position = 'President'
SELECT T1.date_received FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Connor" AND T2.last_name = "Hilton"
SELECT count(*) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T1.category = "Advertisement" AND T2.event_name = "Yearly Kickoff" INTERSECT SELECT count(*) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T1.category = "Advertisement" AND T2.event_name = "October Meeting"
SELECT sum(T1.cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T1.expense_description = 'pizza'
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "Virginia"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.phone = "809-555-3360"
SELECT count(*) FROM attendance AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Women's Soccer"
SELECT T2.first_name , T2.last_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.department = "School of Applied Sciences , Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(spent) FROM budget WHERE category = 'food'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T1.member_id HAVING count(*) > 7
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member JOIN budget AS T3 ON T3.budget_id = T2.link_to_budget WHERE T3.event_status = 'Yearly Kickoff'
SELECT T1.event_name FROM event AS T1 JOIN expense AS T2 ON T1.event_id = T2.link_to_budget GROUP BY T1.event_id ORDER BY sum(T2.cost) ASC LIMIT 1
SELECT sum(T1.cost) , T1.event_name FROM expense AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = 'Yearly Kickoff'
SELECT source FROM income WHERE date_received LIKE "2019-09-%" ORDER BY amount DESC LIMIT 1
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = 'Physics Teaching'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = 'Advertisement' ORDER BY T2.amount DESC LIMIT 1
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T3.member_id = T2.link_to_member WHERE T3.first_name = 'Maya' AND T3.last_name = 'Mclean' AND T1.event_name = 'Women\'s Soccer'
SELECT sum(T1.cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.event_id WHERE T2.event_name = 'September Speaker' AND T1.expense_description = 'posters'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' AND T2.spent - T2.amount > (SELECT max(spent - amount) FROM budget WHERE event_status = 'closed')
SELECT sum(T1.cost) , T1.expense_description FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.budget_id WHERE T2.event_name = 'October Meeting' GROUP BY T1.expense_description
SELECT category FROM budget WHERE link_to_event = (SELECT event_id FROM event WHERE event_name = 'April Speaker') ORDER BY amount
SELECT sum(cost) FROM expense WHERE expense_date = "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v" GROUP BY T1.member_id
SELECT T1.expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Sacha" AND T2.last_name = "Harrison"
SELECT TYPE FROM event WHERE LOCATION = "MU 215"
SELECT T1.last_name , T2.department , T2.college FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Environmental Engineering"
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215' AND T2.type = 'guest speaker' AND T1.spent = 0
SELECT count(*) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.t_shirt_size = 'medium' AND T1.amount = 50
SELECT event_name FROM event WHERE status = 'closed' AND TYPE = 'game' AND event_date BETWEEN '2019-03-15' AND '2020-03-20'
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'water' OR T2.expense_description = 'veggie tray' OR T2.expense_description = 'supplies' GROUP BY T1.member_id
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = "9/9/2019"
SELECT Admission , count(*) FROM patient WHERE sex = 'male' GROUP BY Admission
SELECT count(*) FROM patient WHERE birthday > 1930 AND sex = 'F'
SELECT count(*) , sex FROM patient WHERE diagnosis = 'SLE' GROUP BY sex
SELECT T1.Date FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.ID = 30609
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.LDH > 220
SELECT T1.id , T2.birthday FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T1.PT > 15
SELECT T1.id , T1.sex , T1.diagnosis FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.thrombosis = 3
SELECT count(*) FROM patient WHERE sex = 'F' AND birthday LIKE "1997/%" AND admission = "Yes"
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.thrombosis = (SELECT max(thrombosis) FROM examination WHERE examination date LIKE "1997/%") AND T1.sex = "F"
SELECT T1.Symptoms , T1.Diagnosis FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T2.Birthday DESC LIMIT 1
SELECT T1.date , T2.birthday FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T2.diagnosis = "SJS" ORDER BY T2.birthday LIMIT 1
SELECT count(*) , sex FROM patient WHERE id IN (SELECT id FROM laboratory WHERE UA > 7.0) GROUP BY sex
SELECT count(*) FROM patient WHERE birthday > "1973-12-31" AND first date BETWEEN "1990-01-01" AND "1993-12-31"
SELECT T2.Diagnosis , T1.Birthday FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID ORDER BY T1.HGB DESC LIMIT 1
SELECT T1.aCL IgG , T1.aCL IgM FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = "SLE" AND T2.Description = "1994/2/19" INTERSECT SELECT aCL IgG , aCL IgM FROM Examination WHERE Examination Date = "1993/11/12"
SELECT (T-CHO in November - T-CHO in December) / T-CHO in November FROM Laboratory WHERE id IN (SELECT id FROM patient WHERE birthday = "1959-2-18") AND date LIKE "1981-%"
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.date BETWEEN "1987/7/6" AND "1996/1/31" AND T2.GPT > 30 AND T2.ALB < 4
SELECT count(*) FROM examination WHERE thrombosis = 2 AND ANA pattern = "S" AND aCL IgM > (SELECT avg(aCL IgM) FROM examination) * 1.2
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.date LIKE "1991-10%" AND T2.T-BIL < 1.2
SELECT avg(T1.ALB) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.Diagnosis = "SLE" AND T1.PLT > 400 AND T2.sex = "F"
SELECT count(*) FROM patient WHERE diagnosis = "APS" AND sex = "F"
SELECT count(*) FROM patient WHERE birthday LIKE "1980/%" AND diagnosis = "RA"
SELECT UA FROM Laboratory WHERE ID = 57266
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'male' AND T2.GPT > 40
SELECT T1.Diagnosis FROM patient AS T1 JOIN laboratory AS T2 ON T1.ID = T2.ID WHERE T2.GPT > 40 ORDER BY T1.Birthday
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.UN > 20 AND T2.UN < 40
SELECT T1.sex , count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.T-BIL > 21 OR T2.T-BIL < 1 GROUP BY T1.sex
SELECT avg(T1.age) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.T-CHO > 200
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.TG > 150 AND T1.birthday < "1973-01-01"
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.birthday LIKE "1936-%" OR T1.birthday LIKE "1937-%" OR T1.birthday LIKE "1938-%" OR T1.birthday LIKE "1939-%" OR T1.birthday LIKE "1940-%" OR T1.birthday LIKE "1941-%" OR T1.birthday LIKE "1942-%" OR T1.birthday LIKE "1943-%" OR T1.birthday LIKE "1944-%" OR T1.birthday LIKE "1945-%" OR T1.birthday LIKE "1946-%" OR T1.birthday LIKE "1947-%" OR T1.birthday LIKE "1948-%" OR T1.birthday LIKE "1949-%" OR T1.birthday LIKE "1950-%" OR T1.birthday LIKE "1951-%" OR T1.birthday LIKE "1
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.GLU < 6.1 OR T2.GLU > 9.9 AND T2.T-CHO < 5.18 OR T2.T-CHO > 6.48
SELECT T1.id , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.RBC < (SELECT avg(RBC) FROM laboratory)
SELECT id , sex FROM patient WHERE diagnosis = 'SLE' AND id NOT IN (SELECT id FROM laboratory WHERE hgb < 12) ORDER BY birthday LIMIT 1
SELECT T1.id , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.HCT > 0.45 GROUP BY T1.id HAVING count(*) >= 2
SELECT count(*) , PLT FROM Laboratory WHERE PLT < 150000 UNION SELECT count(*) , PLT FROM Laboratory WHERE PLT > 450000
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.date LIKE "1984/%" AND T1.birthday > "1974-12-31" AND T2.PLT < 450
SELECT count(*) , sex FROM patient WHERE birthday < "1968-01-01" INTERSECT SELECT sex FROM patient WHERE birthday < "1968-01-01" JOIN laboratory ON patient.id = laboratory.id WHERE PT > 1.2
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'male' AND T2.WBC < 10.0 AND T2.FG < 2.0 OR T2.FG > 4.5
SELECT count(*) FROM laboratory WHERE IGG > 1500
SELECT count(*) FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.IGG < 150 AND T2.symptoms = 1
SELECT count(*) FROM patient WHERE id NOT IN (SELECT id FROM examination WHERE aCL IgA > 100) AND birthday > 1990/1/1
SELECT Diagnosis FROM Examination WHERE IGM > 100 GROUP BY Diagnosis ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM patient WHERE id NOT IN (SELECT id FROM laboratory WHERE CRP = 'abnormal')
SELECT count(*) FROM laboratory WHERE CRE > 1.2 OR CRE < 0.6 AND T-CHO < 70
SELECT count(*) FROM patient WHERE id NOT IN (SELECT id FROM laboratory WHERE RNP = 'Positive') AND admission = 'Yes'
SELECT count(*) FROM examination WHERE SM = 'Negative' AND thrombosis = 0
SELECT count(*) FROM patient WHERE id NOT IN (SELECT id FROM examination WHERE aCL IgG > 10) AND sex = 'F' AND id NOT IN (SELECT id FROM examination WHERE symptoms = 1)
SELECT count(*) FROM patient WHERE id NOT IN (SELECT id FROM laboratory WHERE anti-centromere > 1.0 OR anti-SSB > 1.0) AND sex = 'male'
SELECT min(T1.birthday) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.GOT > 40
SELECT count(*) FROM laboratory WHERE CPK < 190 AND PT > 11
SELECT T2.name FROM MATCH AS T1 JOIN LEAGUE AS T2 ON T1.league_id = T2.id WHERE T1.season = 2016 ORDER BY T1.home_team_goal + T1.away_team_goal DESC LIMIT 1
SELECT away_team_api_id FROM MATCH WHERE country_id = 3 AND season = 2010 GROUP BY away_team_api_id ORDER BY count(*) DESC LIMIT 1
SELECT buildUpPlaySpeed FROM Team_Attributes ORDER BY buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = 2016 AND T2.home_team_goal = T2.away_team_goal GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 1
SELECT T1.player_name , T1.birthday FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.sprint_speed >= 97 AND T2.date BETWEEN "2013-01-01" AND "2015-12-31"
SELECT T1.name , count(*) FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeedSpeed > 50 AND buildUpPlaySpeedSpeed < 60
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date LIKE "2012/%")
SELECT count(*) FROM player AS T1 JOIN player_attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.birthday LIKE "1987-%" OR T1.birthday LIKE "1988-%" OR T1.birthday LIKE "1989-%" OR T1.birthday LIKE "1990-%" OR T1.birthday LIKE "1991-%" OR T1.birthday LIKE "1992-%" AND T2.preferred_foot = "left"
SELECT avg(T1.long_shots) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ahmed Samir Farag"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.height > 180 ORDER BY avg(T2.heading_accuracy) DESC LIMIT 10
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = '2009/2010' GROUP BY T2.league_id HAVING avg(T2.home_team_goal) > avg(T2.away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970-10-%"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date LIKE "2011%"
SELECT avg(home_team_goal) FROM MATCH WHERE country_id = (SELECT id FROM Country WHERE name = "Poland") AND season = "2010/2011"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id GROUP BY T1.player_api_id ORDER BY avg(T2.finishing) DESC LIMIT 1 UNION SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id GROUP BY T1.player_api_id ORDER BY avg(T2.finishing) ASC LIMIT 1
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date LIKE "2010-%" OR T1.date LIKE "2011-%" OR T1.date LIKE "2012-%" OR T1.date LIKE "2013-%" OR T1.date LIKE "2014-%" OR T1.date LIKE "2015-%"
SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Abdou Diallo" INTERSECT SELECT avg(T1.ball_control) - avg(T2.ball_control) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Appindangoye"
SELECT player_name FROM Player WHERE player_name = "Aaron Lennon" OR player_name = "Abdelaziz Barrada" ORDER BY birthday DESC LIMIT 1
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = "left" AND aggression = "low"
SELECT count(*) FROM Player WHERE birthday LIKE "19%"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM MATCH AS T1 JOIN LEAGUE AS T2 ON T1.league_id = T2.id WHERE T2.name = "Belgium Jupiler League" AND T1.season = "2008/2009"
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 1
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Ariel Borysiuk" UNION SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Paulin Puel"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , chanceCreationPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_short_name = "Ajax"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.date = "2016/6/23" AND T2.overall_rating = 77 ORDER BY T1.birthday DESC LIMIT 1
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Mooy" AND T1.date = "2016/2/4"
SELECT attacking_work_rate FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Francesco Migliore" AND T1.date = "2015/5/1"
SELECT date FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Kevin Constant" AND crossing = (SELECT max(crossing) FROM Player_Attributes WHERE player_api_id = (SELECT player_api_id FROM Player WHERE player_name = "Kevin Constant") ) ORDER BY date ASC LIMIT 1
SELECT buildUpPlayPassingClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "FC Lorient" AND T1.date = "2010/2/22"
SELECT defenceAggressionClass FROM Team_Attributes WHERE team_api_id = (SELECT team_api_id FROM Team WHERE team_long_name = "Hannover 96") AND date = "2015/9/10"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date BETWEEN "2007/2/22" AND "2016/4/21"
SELECT ((T1.overall_rating - T2.overall_rating) / T2.overall_rating) * 100 FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Landon Donovan" AND T1.date = "2013/7/12"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 5
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_1 OR T1.player_api_id = T2.home_player_2 OR T1.player_api_id = T2.home_player_3 OR T1.player_api_id = T2.home_player_4 OR T1.player_api_id = T2.home_player_5 OR T1.player_api_id = T2.home_player_6 OR T1.player_api_id = T2.home_player_7 OR T1.player_api_id = T2.home_player_8 OR T1.player_api_id = T2.home_player_9 OR T1.player_api_id = T2.home_player_10 OR T1.player_api_id = T2.home_player_11 WHERE T2.home_player_X1 = 1 OR T2.home_player_X2 = 1 OR T2.home_player_X3 = 1 OR T2.home_player_X4 = 1 OR T2.home_player_X5 = 1 OR T2.home_player_X6 = 1 OR T
SELECT T2.team_short_name FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.chanceCreationPassingClass = "Low"
SELECT count(*) FROM Player WHERE birthday LIKE "199%.%Aaron"
SELECT jumping - jumping FROM Player_Attributes WHERE player_api_id = 6 INTERSECT SELECT jumping - jumping FROM Player_Attributes WHERE player_api_id = 23
SELECT player_api_id FROM Player_Attributes WHERE potential < 80 AND preferred_foot = "right" ORDER BY potential ASC LIMIT 4
SELECT count(*) FROM Player_Attributes WHERE potential = (SELECT max(potential) FROM Player_Attributes) AND crossing = (SELECT max(crossing) FROM Player_Attributes) AND preferred_foot = "left"
SELECT T1.home_team_goal , T1.away_team_goal FROM MATCH AS T1 JOIN LEAGUE AS T2 ON T1.league_id = T2.id JOIN Country AS T3 ON T2.country_id = T3.id WHERE T3.name = "Belgium" AND T2.name = "Jupiler League" AND T1.date = "2008-09-24"
SELECT T1.buildUpPlaySpeedClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "KSV Cercle Brugge"
SELECT T1.finishing , T1.curve FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 4
SELECT T2.team_long_name FROM Match AS T1 JOIN Team AS T2 ON T1.away_team_api_id = T2.team_api_id GROUP BY T1.away_team_api_id ORDER BY sum(T1.away_team_goal) DESC LIMIT 1
SELECT DISTINCT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT count(*) FROM Player WHERE height < 180 INTERSECT SELECT T1.player_api_id FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.strength > 70
SELECT T1.driverref FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Australian Grand Prix" AND T2.statusid = 3
SELECT T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.round = 19 AND T2.q2 = (SELECT min(q2) FROM qualifying WHERE raceid = 19)
SELECT T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany"
SELECT lat , lng FROM circuits WHERE name = "Australian Grand Prix"
SELECT T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "Abu Dhabi Grand Prix"
SELECT q1 FROM qualifying AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid WHERE T2.forename = "Bruno" AND T2.surname = "Senna" AND T1.raceid = 354
SELECT number FROM qualifying WHERE raceid = 903 AND q3 = "0:01:54"
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Bahrain Grand Prix" AND T2.year = 2007 AND T1.statusid != 1
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND T2.position = "Finished" ORDER BY T1.dob LIMIT 1
SELECT T1.forename , T1.surname , T1.url FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 161 AND T2.time = "0:01:27"
SELECT lat , lng FROM circuits WHERE name = "Malaysian Grand Prix"
SELECT T1.url FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.round = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.q3 = "0:01:33" AND T2.raceid = 45
SELECT T1.url FROM seasons AS T1 JOIN races AS T2 ON T1.year = T2.year WHERE T2.round = 901
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.raceid = 872 AND T2.position = "Finished" ORDER BY T1.dob DESC LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid ORDER BY T2.fastestlapspeed DESC LIMIT 1
SELECT fastestlapspeed FROM results WHERE number = 853 UNION SELECT fastestlapspeed FROM results WHERE number = 854
SELECT count(*) / (SELECT count(*) FROM drivers) FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.date = "1983/7/16"
SELECT name FROM races WHERE YEAR = (SELECT min(YEAR) FROM races) AND month(date) = (SELECT min(month(date)) FROM races)
SELECT T1.forename , T1.surname , T2.points FROM drivers AS T1 JOIN driverstandings AS T2 ON T1.driverid = T2.driverid ORDER BY T2.points DESC LIMIT 1
SELECT T1.forename , T1.surname , T3.name FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T2.milliseconds = (SELECT min(milliseconds) FROM results)
SELECT avg(T1.milliseconds) FROM laptimes AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T1.raceid = T3.raceid WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" AND T3.name = "Malaysian Grand Prix"
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T1.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T2.year != 2010 AND T1.grid != 1
SELECT T1.forename , T1.surname , T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverstandings AS T2 ON T1.driverid = T2.driverid GROUP BY T1.driverid ORDER BY count(*) DESC LIMIT 1
SELECT forename , surname , YEAR(date) - YEAR(dob) FROM drivers WHERE nationality = "Japanese" ORDER BY YEAR(date) - YEAR(dob) ASC LIMIT 1
SELECT T1.name , T2.name , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T1.year = 2005 AND T1.month = 9
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.grid < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Michael" AND T3.surname = "Schumacher" AND T2.milliseconds = (SELECT max(milliseconds) FROM results WHERE driverid = T3.driverid)
SELECT T1.name , T2.points FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T1.name LIMIT 1
SELECT count(*) FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany"
SELECT lat , lng FROM circuits WHERE name = "Silverstone Circuit"
SELECT circuitref FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob LIMIT 1
SELECT T1.driverref FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND T2.rank = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T2.position LIMIT 1
SELECT max(T1.fastestlapspeed) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Spanish Grand Prix"
SELECT T2.rank FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.year = 2008 AND T1.name = "Chinese Grand Prix" AND T3.forename = "Lewis" AND T3.surname = "Hamilton"
SELECT T1.time FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.name = "Australian Grand Prix" AND T2.rank = 2 AND YEAR = 2008
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Chinese Grand Prix" AND T2.year = 2008
SELECT (T1.milliseconds - T2.milliseconds) / T2.milliseconds * 100 FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Australian Grand Prix" AND T1.position = 1 INTERSECT SELECT (T1.milliseconds - T2.milliseconds) / T2.milliseconds * 100 FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Australian Grand Prix" AND T1.position = 15
SELECT count(*) FROM circuits WHERE name = "Adelaide Street Circuit" AND country = "Australia"
SELECT max(T1.points) FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 291 AND T2.points = 0
SELECT count(*) FROM constructorResults AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid WHERE T2.nationality = "Japanese" AND T1.points = 0
SELECT count(*) , sum(T1.laps) , avg(T1.laps) FROM results AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid WHERE T2.nationality = "Japanese" AND T1.year BETWEEN 2007 AND 2009
SELECT avg(T1.milliseconds) , T2.year FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T2.champion = "Yes" AND T2.year < 1975 GROUP BY T2.year
SELECT max(T1.fastestlap) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year = 2009
SELECT avg(T2.fastestlapspeed) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.name = "Spanish Grand Prix"
SELECT count(*) FROM results AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid WHERE T2.dob < "1985-12-31" AND T1.laps > 50 AND T1.year BETWEEN 2000 AND 2005
SELECT count(*) FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "French" AND T2.milliseconds < 120000
SELECT code FROM drivers WHERE nationality = "American"
SELECT code FROM drivers ORDER BY dob DESC LIMIT 3
SELECT driverRef FROM drivers WHERE nationality = "German" ORDER BY dob ASC LIMIT 1
SELECT T1.driverid , T1.code FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T1.dob LIKE "1971%" AND T2.fastestlaptime = (SELECT min(fastestlaptime) FROM results)
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.round BETWEEN 50 AND 100 AND T1.statusid = 3
SELECT count(*) , name , lat , lng FROM circuits WHERE country = "Austria"
SELECT T1.year , T3.name , T3.date , T3.time FROM races AS T1 JOIN qualifying AS T2 ON T1.raceid = T2.raceid JOIN races AS T3 ON T1.raceid = T3.raceid JOIN drivers AS T4 ON T2.driverid = T4.driverid WHERE T4.dob = (SELECT min(dob) FROM drivers)
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN pitstops AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "German" AND T1.dob LIKE "198%" GROUP BY T1.driverid ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.forename , T1.surname , T2.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND T3.year = 2008 AND T2.position = 1
SELECT T1.name , T1.url FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Singapore Grand Prix" AND T2.position = 1
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id WHERE T3.superhero_name = '3-D Man'
SELECT T1.name , T1.nationality , max(T2.points) FROM constructors AS T1 JOIN constructorResults AS T2 ON T1.constructorid = T2.constructorid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Monaco Grand Prix" AND T3.year BETWEEN 1980 AND 2010 GROUP BY T1.constructorid
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid JOIN circuits AS T4 ON T3.circuitid = T4.circuitid WHERE T4.name = "Marina Bay Street Circuit" AND T3.year = 2008 AND T2.position = 1 ORDER BY T2.q3 LIMIT 1
SELECT T1.forename , T1.surname , T1.nationality , T3.name FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid ORDER BY T1.dob DESC LIMIT 1
SELECT count(*) FROM results AS T1 JOIN status AS T2 ON T1.statusid = T2.statusid JOIN races AS T3 ON T3.raceid = T1.raceid WHERE T3.name = "Canadian Grand Prix" AND T2.status = "Accident"
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid ORDER BY fastestlap LIMIT 20
SELECT min(T1.milliseconds) , T1.lap , T2.name FROM laptimes AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN circuits AS T3 ON T2.circuitid = T3.circuitid WHERE T3.country = "Italy" GROUP BY T1.lap
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = "Super Strength" AND T1.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN colour AS T4 ON T4.id = T1.eye_colour_id WHERE T4.colour = "blue" AND T3.power_name = "Agility"
SELECT superhero_name FROM superhero WHERE eye_colour_id = 3 AND hair_colour_id = 1
SELECT superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' ORDER BY T1.height_cm DESC
SELECT superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' ORDER BY T1.eye_colour_id
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN publisher AS T4 ON T4.id = T1.publisher_id WHERE T4.publisher_name = 'Marvel Comics' AND T3.power_name = 'Super Strength'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.weight_kg LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN colour AS T3 ON T1.eye_colour_id = T3.id WHERE T2.publisher_name = 'Marvel Comics' AND T3.colour = 'gold'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'intelligence') ORDER BY T2.attribute_value LIMIT 1
SELECT T1.race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = 'Copycat'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_value < 50 AND T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'durability')
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Death touch'
SELECT count(*) FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T3.gender = 'Female' AND T2.attribute_value = 100 AND T2.attribute_id = (SELECT id FROM attribute WHERE attribute_name = 'Strength')
SELECT count(*) , publisher_id FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = "selfish" OR T2.alignment = "lawful good" GROUP BY publisher_id
SELECT publisher_name , COUNT(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id GROUP BY T2.id ORDER BY COUNT(*) DESC LIMIT 2
SELECT publisher_id FROM superhero WHERE superhero_name = 'Star Trek'
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Female'
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id JOIN superhero AS T3 ON T2.hero_id = T3.id JOIN gender AS T4 ON T3.gender_id = T4.id WHERE T4.gender = 'male'
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 AND eye_colour_id = "null"
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.race_id = (SELECT id FROM race WHERE race = 'Human') AND T2.height_cm = 185
SELECT publisher_id , count(*) FROM superhero WHERE height_cm BETWEEN 150 AND 180 GROUP BY publisher_id
SELECT superhero_name FROM superhero WHERE weight_kg > (SELECT percentile_cont(0.79) FROM superhero) AND gender_id = 1
SELECT t1.power_name FROM superpower AS t1 JOIN hero_power AS t2 ON t1.id = t2.power_id WHERE t2.hero_id = 1
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = 'stealth'
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'strength' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id JOIN publisher AS T4 ON T4.id = T1.publisher_id WHERE T4.publisher_name = 'Dark Horse Comics' AND T3.power_name = 'durability' GROUP BY T1.superhero_name ORDER BY count(*) DESC LIMIT 1
SELECT T1.eye_colour_id , T1.hair_colour_id , T1.skin_colour_id FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Dark Horse Comics' AND T1.gender_id = 1
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.eye_colour_id = T2.hair_colour_id AND T2.hair_colour_id = T2.skin_colour_id
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T3.gender = 'female' AND T2.colour = 'blue'
SELECT count(*) FROM hero_power AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id WHERE T2.superhero_name = 'Amazo'
SELECT height_cm FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = "amber")
SELECT superhero_name FROM superhero WHERE eye_colour_id = 1 AND hair_colour_id = 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = 'neutral'
SELECT count(*) FROM hero_attribute WHERE attribute_id = (SELECT attribute_id FROM attribute WHERE attribute_name = 'strength' ) AND attribute_value = (SELECT max(attribute_value) FROM hero_attribute WHERE attribute_id = (SELECT attribute_id FROM attribute WHERE attribute_name = 'strength' ) )
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id JOIN gender AS T3 ON T1.gender_id = T3.id WHERE T3.gender = 'Female' AND T2.publisher_name = 'Marvel Comics'
SELECT weight_kg - weight_kg FROM superhero WHERE superhero_name = "Emil Blonsky" AND weight_kg - weight_kg FROM superhero WHERE superhero_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT t2.power_name FROM hero_power AS t1 JOIN superpower AS t2 ON t1.power_id = t2.id JOIN superhero AS t3 ON t1.hero_id = t3.id WHERE t3.superhero_name = 'Abomination'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'speed' ORDER BY T1.height_cm DESC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T2.hero_id = (SELECT id FROM superhero WHERE superhero_name = '3-D Man')
SELECT superhero_name FROM superhero WHERE eye_colour_id = 3 AND hair_colour_id = 2
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Hawkman' INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Karate Kid' INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Speedy'
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = "blue"
SELECT count(*) , gender_id FROM superhero GROUP BY gender_id
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = "Karen Beecher-Duncan"
SELECT count(*) - count(*) FROM superhero WHERE weight_kg = "null" AND eye_colour_id = (SELECT id FROM colour WHERE colour = "blue")
SELECT count(*) FROM superhero AS T1 JOIN colour AS T2 ON T1.skin_colour_id = T2.id WHERE T2.colour = "green" AND T1.alignment_id = 2
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'control wind' ORDER BY T1.superhero_name
SELECT T1.gender FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Phoenix Force'
SELECT count(*) , publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE publisher_name = 'DC Comics' OR publisher_name = 'Marvel Comics' GROUP BY publisher_name
SELECT T1.DisplayName FROM users AS T1 JOIN users AS T2 ON T1.Id = T2.Id WHERE T1.DisplayName = "Harlan" AND T2.DisplayName = "Jarrod Dixon" AND T1.Reputation > T2.Reputation
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011%"
SELECT count(*) FROM users WHERE LastAccessDate > "2014/9/1"
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = "Eliciting priors from experts"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.displayname = "csgillespie"
SELECT T1.LastEditorDisplayName FROM posts AS T1 JOIN users AS T2 ON T1.LastEditorUserId = T2.Id WHERE T1.Title = "Examples for teaching: Correlation does not mean causation"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.age > 25 AND T1.score > 19
SELECT T1.body FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid WHERE T2.tagname = "bayesian"
SELECT avg(T1.score) FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.DisplayName = "csgillespie"
SELECT count(*) FROM posts WHERE score > 5 AND owneruserid IN (SELECT id FROM users WHERE age > 60)
SELECT T1.FavoriteCount FROM posts AS T1 JOIN comments AS T2 ON T1.id = T2.postid WHERE T2.UserId = 3025 AND T2.CreationDate = "2014-04-23 20:29:39"
SELECT T1.Body , T1.AnswerCount , T1.CommentCount FROM posts AS T1 JOIN comments AS T2 ON T1.Id = T2.PostId WHERE T2.UserId = 23853 AND T2.CreationDate = "2013-07-12 09:08:18"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.DisplayName = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId WHERE T2.Id = 6347
SELECT count(*) , T1.id FROM users AS T1 JOIN votes AS T2 ON T1.id = T2.userid WHERE T1.id = 24
SELECT viewcount FROM posts WHERE title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT UserDisplayName FROM comments WHERE TEXT = 'thank you user93!'
SELECT T1.DisplayName , T1.Reputation FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId WHERE T2.Title = 'Understanding what Dassault iSight is doing?'
SELECT OwnerDisplayName FROM posts WHERE Title = 'Open source tools for visualizing multi-dimensional data?'
SELECT T1.Text FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.Id = T2.UserId JOIN posts AS T3 ON T2.PostId = T3.Id WHERE T3.Title LIKE "%variance%" AND T2.BountyAmount = 50
SELECT avg(T1.viewcount) , T1.title , T2.comment FROM posts AS T1 JOIN postHistory AS T2 ON T1.id = T2.postid WHERE T1.tags LIKE '%humor%'
SELECT count(*) FROM badges GROUP BY userId HAVING count(*) > 5
SELECT T1.id FROM users AS T1 JOIN postHistory AS T2 ON T1.id = T2.userid GROUP BY T2.postid HAVING count(*) = 1 INTERSECT SELECT T1.id FROM users AS T1 JOIN postHistory AS T2 ON T1.id = T2.userid GROUP BY T2.postid HAVING count(*) > 1 EXCEPT SELECT T1.id FROM users AS T1 JOIN postHistory AS T2 ON T1.id = T2.userid GROUP BY T2.postid HAVING count(*) = 1 INTERSECT SELECT T1.id FROM users AS T1 JOIN postHistory AS T2 ON T1.id = T2.userid GROUP BY T2.postid HAVING count(*) > 1 INTERSECT SELECT id FROM users WHERE views >= 1000
SELECT count(*) , YEAR(date) FROM badges WHERE name = "Student" GROUP BY YEAR(date)
SELECT avg(T1.UpVotes) , avg(T2.Age) FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T1.Id HAVING count(*) > 10
SELECT count(*) , YEAR(CreationDate) FROM votes WHERE YEAR(CreationDate) >= 2010 GROUP BY YEAR(CreationDate)
SELECT id FROM posts WHERE ownerdisplayname = "slashnick" ORDER BY answercount DESC LIMIT 1
SELECT T1.title FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.displayname = 'Harvey Motulsky' INTERSECT SELECT T1.title FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.displayname = 'Noah Snyder' ORDER BY T1.viewcount DESC LIMIT 1
SELECT T1.TagName FROM tags AS T1 JOIN posts AS T2 ON T1.Id = T2.TagId WHERE T2.OwnerDisplayName = "Mark Meckes" AND T2.CommentCount = 0
SELECT count(*) FROM posts WHERE communityowneddate != "null" AND tags LIKE "%R%"
SELECT avg(T1.ViewCount) - avg(T2.ViewCount) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Mornington" INTERSECT SELECT avg(T1.ViewCount) - avg(T2.ViewCount) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Amos"
SELECT avg(T1.ViewCount) FROM posts AS T1 JOIN postLinks AS T2 ON T1.Id = T2.PostId WHERE T1.AnswerCount <= 2 AND T2.CreationDate LIKE "2010/%"
SELECT CreationDate FROM votes AS T1 JOIN users AS T2 ON T1.UserId = T2.Id WHERE T2.DisplayName = "chl" ORDER BY CreationDate ASC LIMIT 1
SELECT T1.DisplayName FROM users AS T1 JOIN badges AS T2 ON T1.Id = T2.UserId WHERE T2.Name = "Autobiographer" ORDER BY T2.Date ASC LIMIT 1
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.location = "United Kingdom" AND T2.favoritecount >= 4
SELECT T1.id , T1.title FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.DisplayName = "Harvey Motulsky" ORDER BY T1.ViewCount DESC LIMIT 1
SELECT T1.id , T1.OwnerDisplayName FROM posts AS T1 JOIN votes AS T2 ON T1.id = T2.postid WHERE T2.creationdate LIKE "2010%" ORDER BY T2.bountyamount DESC LIMIT 1
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.reputation > 1000 AND T1.creationdate LIKE "2011%"
SELECT sum(T1.ViewCount) , T1.OwnerDisplayName FROM posts AS T1 JOIN posthistory AS T2 ON T1.id = T2.postid WHERE T1.Title = 'Computer Game Datasets'
SELECT count(*) FROM comments AS T1 JOIN posts AS T2 ON T1.postid = T2.id WHERE T2.score = (SELECT max(score) FROM posts)
SELECT T1.Text , T1.UserDisplayName FROM comments AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT count(*) * 100.0 / T1.AnswerCount FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.reputation = (SELECT max(reputation) FROM users) AND T1.score > 50
SELECT excerptpostid , wikipostid FROM tags WHERE tagname = "sample"
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.Id = T2.UserId WHERE T2.Text = "fine , you win :)"
SELECT T1.text FROM comments AS T1 JOIN posts AS T2 ON T1.postid = T2.id WHERE T2.viewcount >= 100 AND T2.viewcount <= 150 ORDER BY T1.score DESC LIMIT 1
SELECT count(*) FROM comments AS T1 JOIN posts AS T2 ON T1.postid = T2.id WHERE T2.commentcount = 1 AND T1.score = 0
SELECT count(*) FROM users AS T1 JOIN comments AS T2 ON T1.id = T2.userid WHERE T2.score >= 5 AND T2.score <= 10 AND T1.upvotes = 0
SELECT DISTINCT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.flavortext = "incredibly powerful foils"
SELECT * FROM cards WHERE borderColor = "borderless" AND availability = "available"
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "gladiator" AND T1.rarity = "Mythic Rare"
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = "Artifact" AND T2.layout != "Transform" AND T1.format = "Vintage"
SELECT id , artist FROM cards WHERE power = "unknown" INTERSECT SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "commander"
SELECT T1.name , T2.text , T1.scryfall_id FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid JOIN set_translations AS T3 ON T3.setcode = T1.setcode WHERE T3.translation = "Stephen Daniel"
SELECT T1.name , T1.artist , T1.isPromo FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T1.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.language = "Chinese Simplified"
SELECT count(*) FROM cards WHERE power = "infinite"
SELECT borderColor FROM cards WHERE name = "Ancestor's Chosen"
SELECT text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) FROM cards WHERE borderColor = "borderless"
SELECT count(*) FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.isStorySpotlight = 1 AND T2.language = "French"
SELECT count(*) FROM cards WHERE originalType = "Summon - Angel" AND subtypes != "Angel"
SELECT id FROM cards WHERE duelDeck = "Duel Deck A"
SELECT count(*) FROM cards WHERE borderColor = "white" AND isBanned = 1
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.color_identity = "black" AND T1.type = "Artifact"
SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "black" AND availability = "paper and mtgo"
SELECT id FROM cards WHERE isStorySpotlight = 1 AND isTextless = 1 ORDER BY id
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.block = "Commander" AND T1.language = "Brazilian Portuguese"
SELECT T1.type FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid
SELECT count(*) FROM cards WHERE power = "unknown" AND text LIKE "%triggered ability%"
SELECT count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = "This is a triggered mana ability." AND T1.layout != "Transform"
SELECT T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.layout = "normal" AND T2.borderColor = "black" AND T2.artist = "Matthew D. Wilson" AND T2.type = "Creature" AND T1.language = "French"
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.block = "Ravnica" AND count(*) = 180
SELECT count(*) FROM cards WHERE id IN ( SELECT id FROM legalities WHERE format = "Commander" ) AND hasContentWarning = 0
SELECT count(*) FROM cards WHERE power = "null" UNION SELECT count(*) FROM foreign_data WHERE language = "French"
SELECT T1.language FROM foreign_data AS T1 JOIN cards AS T2 ON T1.multiverseid = T2.multiverseid WHERE T2.multiverseid = 149934
SELECT count(*) FROM cards WHERE layout != "normal"
SELECT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.name = "Archenemy on the Magic Card Market" AND T2.code = "ARC"
SELECT T1.language FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "A Pedra Fellwar"
SELECT name FROM cards WHERE convertedManaCost = (SELECT max(convertedManaCost) FROM cards WHERE name = "Serra Angel" OR name = "Shrine Keeper")
SELECT T2.translation FROM cards AS T1 JOIN set_translations AS T2 ON T1.setcode = T2.setcode WHERE T1.name = "Ancestor's Chosen" AND T2.language = "Italian"
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.name LIKE "%Ancestor's Chosen%" AND T2.language = "Korean"
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.name = "Hauptset Zehnte Edition" AND T1.artist = "Adam Rex"
SELECT T2.translation FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setcode WHERE T1.name = "Eighth Edition" AND T2.language = "Simplified Chinese"
SELECT T1.name FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setcode WHERE T2.name = "Angel of Mercy" AND T1.isOnlineOnly = 1
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.block = "Ice Age" AND T1.language = "Italian"
SELECT T1.name FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setcode WHERE T2.name = "Adarkar Valkyrie" AND T1.isForeignOnly = 1
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T1.language = "Italian" AND T2.baseSetSize < 100
SELECT T1.artist FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.name = "Coldsnap" AND T1.artist = "Jeremy Jarvis" OR T1.artist = "Aaron Miller" OR T1.artist = "Chippy"
SELECT count(*) FROM cards WHERE convertedManaCost > 5 AND setCode = "Coldsnap" AND power = "unknown"
SELECT flavorText FROM foreign_data WHERE name = "Ancestor's Chosen" AND LANGUAGE = "italian"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = "Coldsnap" WHERE T1.date = (SELECT max(date) FROM rulings WHERE uuid IN (SELECT uuid FROM cards JOIN sets ON sets.code = "Coldsnap"))
SELECT T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = T2.setcode WHERE T3.name = "Coldsnap" ORDER BY T2.convertedManaCost DESC LIMIT 1
SELECT count(*) FROM cards WHERE convertedManaCost = 7 AND setCode = "Coldsnap"
SELECT count(*) FROM cards WHERE setCode = "Coldsnap" AND convertedManaCost >= 100
SELECT T1.format , T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = "banned" GROUP BY T1.format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecRank = 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = T1.setcode WHERE T3.name = 'Hour of Devastation'
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setcode WHERE T2.language = 'Korean' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setcode WHERE T2.language = 'Japanese'
SELECT T1.frameVersion , T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Allen Williams" UNION SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "Banned"
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(count(DISTINCT T1.atom_id)) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'single' AND T1.element = 'O'
SELECT avg(count(*)) FROM bond WHERE bond_type = 'single'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' INTERSECT SELECT label FROM molecule WHERE carcinogenic = 1
SELECT avg(T1.element = 'C') * 100 FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'double'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_id = 'TR004_8_9'
SELECT T3.element FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T1.bond_type = 'double'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'Hydrogen' GROUP BY T1.label ORDER BY count(*) DESC LIMIT 1
SELECT element FROM atom WHERE molecule_id NOT IN (SELECT molecule_id FROM carcinogen) GROUP BY element ORDER BY count(*) ASC LIMIT 1
SELECT T2.bond_type FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id WHERE T1.atom_id = 'TR004_8' AND T1.atom_id2 = 'TR004_20'
SELECT count(*) FROM atom WHERE element = 'I' AND molecule_id IN (SELECT molecule_id FROM bond WHERE bond_type = 'single') UNION SELECT count(*) FROM atom WHERE element = 'S' AND molecule_id IN (SELECT molecule_id FROM bond WHERE bond_type = 'single')
SELECT count(*) FROM molecule WHERE carcinogenic = 1 AND molecule_id NOT IN (SELECT molecule_id FROM atom WHERE element = 'F')
SELECT count(*) FROM bond WHERE bond_type = "triple"
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR000" ORDER BY T1.element LIMIT 3
SELECT count(*) FROM bond WHERE molecule_id = "TR008" AND bond_type = "double"
SELECT count(*) * 100.0 / (SELECT count(*) FROM molecule) FROM molecule WHERE label = 'carcinogenic'
SELECT count(*) FROM atom WHERE molecule_id = "TR206" AND element = "H"
SELECT T1.element , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "toxicology" AND T2.molecule_id = "TR060"
SELECT T1.bond_type , T2.label FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.molecule_id = 'TR010' GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1 UNION SELECT 'N/A' , 'No' FROM molecule WHERE molecule_id = 'TR010'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single' EXCEPT SELECT label FROM molecule WHERE carcinogenic = 1 ORDER BY label
SELECT count(*) FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T1.atom_id = T3.atom_id WHERE T3.molecule_id = "TR009" AND T3.atom_id = 12
SELECT T1.bond_type , T2.element , T3.element FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T1.bond_id = 'TR001_6_9'
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'C' AND T2.atom_id BETWEEN 21 AND 25
SELECT T2.bond_type FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T1.element = 'phosphorus' INTERSECT SELECT T2.bond_type FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T1.element = 'nitrogen'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(T1.bond_count) FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.element = 'Iodine'
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id JOIN molecule AS T4 ON T4.molecule_id = T3.molecule_id WHERE T4.label = "TR041" AND T3.bond_type = "triple"
SELECT element FROM atom WHERE molecule_id = "TR144_8_19"
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple'
SELECT count(*) FROM bond WHERE bond_type = 'single'
SELECT count(*) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple' AND T1.element = 'phosphorus' OR T1.element = 'bromine'
SELECT count(*) , sum(T1.atom_id) FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'single' AND T1.element = 'Cl'
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR001_10_11'
SELECT avg(T1.element_percent) FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.label = 'carcinogenic' AND T2.element = 'chlorine'
SELECT count(*) , T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'carcinogenic' GROUP BY T2.molecule_id ORDER BY T2.molecule_id ASC LIMIT 1 OFFSET 3
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' AND T1.molecule_id = 'TR006'
SELECT T1.molecule_id FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id GROUP BY T1.molecule_id HAVING count(*) > 5
SELECT count(*) FROM schools WHERE virtual = 1 AND cds IN (SELECT cds FROM satscores WHERE avgscrmath > 400)
SELECT cdscode FROM frpm WHERE enrollment (k-12) > 500
SELECT max(T1.Percent_Eligible_Free__Ages_5-17_) FROM frpm AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T2.NumGE1500 > 0.3
SELECT AvgScrWrite , CharterNum FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE AvgScrWrite > 499 ORDER BY AvgScrWrite
SELECT T1.schoolname , T2.street FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE abs(T1.enrollment (K-12) - T1.enrollment (Ages 5-17)) > 30
SELECT T1.schoolname FROM frpm AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.Percent_Eligible_Free__K-12__ > 0.1 INTERSECT SELECT T2.sname FROM frpm AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T2.NumGE1500 >= 1500
SELECT T1.fundingtype FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.county = "Riverside" AND T2.avgscrmath > 400
SELECT T1.school , T1.mailstreet , T1.mailcity , T1.mailzip FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.county = "Monterey" AND T2.free meal count (ages 5-17) > 800
SELECT T1.sname , T1.avgscrwrite , T2.phone FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.opendate > 1991 OR T2.closeddate < 2000
SELECT T1.school , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.FundingType = "Local"
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 10
SELECT T1.Percent_Eligible_Free_(K-12) FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE T2.ownershipcode = 66 ORDER BY T1.Free_Meal_Count_(K-12) DESC LIMIT 5
SELECT street , city , zip , state FROM schools ORDER BY AvgScrWrite ASC LIMIT 1
SELECT T1.admfname1 , T1.admlname1 FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds ORDER BY T2.NumGE1500 DESC LIMIT 1
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.OpenDate >= "1980-01-01" AND T2.OpenDate <= "1980-12-31" AND T2.County = "Fresno"
SELECT T1.phone FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.district = "Fresno Unified" ORDER BY T2.avgscrread LIMIT 1
SELECT T1.school FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.virtual = 1 ORDER BY T2.avgscrread DESC LIMIT 5
SELECT T1.sname , avg(T1.avgscrwrite) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.admfname3 = "Ricci" AND T2.admlname3 = "Ulrich" GROUP BY T1.sname
SELECT T1.state , T1.school FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T2.low grade = "1" AND T2.high grade = "12" GROUP BY T1.state ORDER BY sum(T2.enrollment (k-12)) DESC LIMIT 1
SELECT count(*) , date(OpenDate) FROM schools WHERE county = "Alameda" AND district = "Elementary School District" AND OpenDate LIKE "1980%" GROUP BY date(OpenDate)
SELECT count(*) , "District Type" FROM frpm WHERE county name = "Orange" GROUP BY "District Type"
SELECT T1.street , T1.school FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds ORDER BY T2.avgscrmath DESC LIMIT 1 OFFSET 6
SELECT count(*) FROM frpm WHERE county name = "Los Angeles" AND charter school (y/n) = 0 AND percent (%) eligible free (k-12) < 0.18
SELECT enrollment FROM frpm WHERE school name = "State Special School" AND county name = "Fremont" AND academic year = "2014-15"
SELECT T1.schoolname , T1.Percent_Eligible_FRPM__Ages_5-17_ FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE T2.county = "Los Angeles" AND T1.lowgrade = "Kindergarten" AND T1.highgrade = "9"
SELECT count(*) FROM schools WHERE county = "San Diego" AND virtual = 1 UNION SELECT count(*) FROM schools WHERE county = "Santa Barbara" AND virtual = 1
SELECT high grade - low grade FROM schools ORDER BY longitude DESC LIMIT 1
SELECT count(*) , T1.city FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.magnet = 1 AND T2.low grade = "K" AND T2.high grade = "8" GROUP BY T1.city
SELECT T1.District Code FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT T1.admemail1 , T1.admemail2 , T1.admemail3 FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.county = "San Bernardino" AND T1.district = "City of San Bernardino City Unified" AND T1.OpenDate >= "2009-01-01" AND T1.OpenDate <= "2010-12-31" AND T2.schooltype = "Public Intermediate/Middle Schools" OR T2.schooltype = "Unified Schools"
SELECT count(*) FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T3.A2 = 'East Bohemia'
SELECT count(*) FROM district WHERE avg(A8) > 6000 AND avg(A8) < 10000
SELECT count(*) FROM client AS T1 JOIN account AS T2 ON T1.client_id = T2.account_id WHERE T1.gender = 'male' AND T2.frequency > 8000 AND T1.district_id IN (SELECT district_id FROM district WHERE A2 = 'North Bohemia')
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'female' GROUP BY T1.account_id ORDER BY avg(T1.amount) LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id GROUP BY T1.account_id ORDER BY avg(T1.amount) DESC LIMIT 1
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.date LIKE "1997/%" ORDER BY T2.amount ASC LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.duration > 12 ORDER BY T2.amount DESC LIMIT 1
SELECT count(*) FROM client WHERE birth_date < 1950 AND gender = 'female' AND district_id = (SELECT district_id FROM district WHERE A2 = "Sokolov")
SELECT T1.A2 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN client AS T3 ON T1.district_id = T3.district_id WHERE T3.gender = 'female' AND T3.birth_date = '1976/1/29'
SELECT sum(T1.A8) , sum(T1.A14) , sum(T1.A15) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T1.A2 = 'South Bohemia' GROUP BY T1.A14 ORDER BY sum(T1.A8) DESC LIMIT 1
SELECT T1.client_id , T2.balance - T3.balance FROM client AS T1 JOIN trans AS T2 ON T1.client_id = T2.client_id WHERE T2.date = '1998/12/27' INTERSECT SELECT T1.client_id , T2.balance - T3.balance FROM client AS T1 JOIN trans AS T2 ON T1.client_id = T2.client_id WHERE T2.date = '1993/3/22'
SELECT sum(amount) FROM loan WHERE status = 'Fully Paid'
SELECT status , count(*) FROM loan WHERE amount < 100000 GROUP BY status
SELECT T1.A8 , T1.A9 - T1.A10 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN loan AS T3 ON T2.account_id = T3.account_id WHERE T3.status = 'running'
SELECT T1.A8 , T1.A16 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T2.frequency = 'Female' GROUP BY T1.district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T2.frequency = 'Monthly' AND T1.amount >= 250000 AND T1.date BETWEEN '1995-01-01' AND '1997-12-31'
SELECT T1.A2 , T1.A3 , T1.A4 , T1.A5 , T1.A6 , T1.A7 , T1.A8 , T1.A9 , T1.A10 , T1.A11 , T1.A12 , T1.A13 , T1.A14 , T1.A15 , T1.A16 FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id JOIN trans AS T3 ON T2.account_id = T3.account_id WHERE T3.date LIKE "1996-01-%" AND T3.type = "withdrawal" ORDER BY T3.amount DESC LIMIT 10
SELECT count(*) FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T1.district_id = 1 AND T2.status = 'running'
SELECT count(*) FROM client WHERE district_id = (SELECT district_id FROM district ORDER BY A14 DESC LIMIT 1 OFFSET 1) AND gender = 'male'
SELECT account_id FROM trans WHERE amount < (SELECT avg(amount) FROM trans WHERE date LIKE "1998/%")
SELECT T1.type FROM card AS T1 JOIN account AS T2 ON T1.disp_id = T2.account_id JOIN district AS T3 ON T2.district_id = T3.district_id WHERE T3.A10 > 8000 AND T3.A10 < 9000 AND T1.type NOT IN (SELECT T4.type FROM loan AS T4 JOIN account AS T5 ON T4.account_id = T5.account_id)
SELECT avg(A8) FROM district WHERE A8 > 4000 AND district_id IN (SELECT district_id FROM account WHERE date LIKE "1997%")
SELECT T1.operation FROM trans AS T1 JOIN client AS T2 ON T1.account_id = T2.client_id WHERE T2.client_id = 3356 AND T1.type = 'withdrawal'
SELECT count(*) FROM client WHERE district_id IN (SELECT district_id FROM district GROUP BY district_id HAVING avg(A8) > 10000) AND gender = 'W'
SELECT T1.gender , T2.date , sum(T2.amount) FROM client AS T1 JOIN loan AS T2 ON T1.client_id = T2.client_id WHERE T2.date LIKE "1996%" GROUP BY T2.date UNION SELECT T1.gender , T2.date , sum(T2.amount) FROM client AS T1 JOIN loan AS T2 ON T1.client_id = T2.client_id WHERE T2.date LIKE "1997%" GROUP BY T2.date
SELECT frequency FROM account WHERE account_id = 3
SELECT count(*) FROM client WHERE gender = 'male' AND client_id IN (SELECT client_id FROM disp WHERE type = 'weekly')
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'female' GROUP BY T1.account_id ORDER BY avg(T1.amount) , T2.birth_date DESC LIMIT 1
SELECT avg(amount) FROM loan WHERE status = 'running'
SELECT T1.client_id , T1.gender , T1.birth_date FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id WHERE T2.type = 'Credit' INTERSECT SELECT T1.client_id , T1.gender , T1.birth_date FROM client AS T1 JOIN loan AS T2 ON T1.client_id = T2.client_id
SELECT T1.account_id , T2.A2 , T2.A3 FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T1.date = 1993
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'east Bohemia' AND T1.date BETWEEN '1995-01-01' AND '2000-12-31'
