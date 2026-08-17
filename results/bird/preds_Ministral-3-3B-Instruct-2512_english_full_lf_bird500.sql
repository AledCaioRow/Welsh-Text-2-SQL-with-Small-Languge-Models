SELECT count(*) FROM customers WHERE currency = 'EUR' / count(*) FROM customers WHERE currency = 'CZK'
SELECT T1.customerid FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T2.date LIKE "2012-%" AND T1.segment = "LAM" ORDER BY T2.consumption ASC LIMIT 1
SELECT avg(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = 'SME' AND T1.date LIKE "2013-%"
SELECT sum(T1.Consumption) - sum(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.currency = 'CZK' INTERSECT SELECT sum(T1.Consumption) - sum(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.currency = 'EUR' AND date LIKE "2012-%"
SELECT T1.year FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.currency = 'CZK' GROUP BY YEAR(T1.date) ORDER BY sum(T1.consumption) DESC LIMIT 1
SELECT T1.date FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = 'SME' AND date LIKE "2013-%" ORDER BY consumption DESC LIMIT 1
SELECT avg(T1.Consumption) - avg(T2.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.currency = 'CZK' AND T1.date LIKE "2013-%" GROUP BY T2.segment ORDER BY avg(T1.Consumption)
SELECT T1.segment , min(T2.consumption) , max(T2.consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = 'EUR' AND T2.date LIKE "2012/%" INTERSECT SELECT T1.segment , min(T2.consumption) , max(T2.consumption) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = 'EUR' AND T2.date LIKE "2013/%"
SELECT sum(T1.Consumption) FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.customerid = 6 AND T1.date BETWEEN "2013-08-01" AND "2013-11-31"
SELECT count(*) FROM gasstations WHERE country = "Czech Republic" AND segment = "Discount" MINUS SELECT count(*) FROM gasstations WHERE country = "Slovakia" AND segment = "Discount"
SELECT count(*) FROM customers WHERE segment = 'SME' AND currency = 'CZK' - count(*) FROM customers WHERE segment = 'SME' AND currency = 'EUR'
SELECT count(*) , T1.segment FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T2.consumption > 46.73 GROUP BY T1.segment
SELECT count(*) , 100.0 FROM yearmonth WHERE date LIKE "2012-02-%" AND consumption > 528.3
SELECT max(Consumption) FROM yearmonth WHERE date LIKE "2012/%"
SELECT T1.Description FROM products AS T1 JOIN transactions_1k AS T2 ON T1.ProductID = T2.ProductID WHERE T2.Date LIKE "2013-09-%"
SELECT DISTINCT T2.country FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T1.date LIKE "6/%"
SELECT count(*) FROM customers AS T1 JOIN yearmonth AS T2 ON T1.customerid = T2.customerid WHERE T1.currency = 'EUR' AND T2.consumption > 1000
SELECT T3.Description FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid JOIN products AS T3 ON T1.productid = T3.productid WHERE T2.country = 'Czech Republic'
SELECT DISTINCT T1.Time FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T2.chainid = 11
SELECT count(*) FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.gasstationid = T2.gasstationid WHERE T1.country = 'Czech Republic' AND T2.date > '2012-01-01'
SELECT T1.Currency FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012/8/24" AND T2.Time = "16:25:00"
SELECT T1.segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.customerid = T2.customerid WHERE T2.date = "2012/8/23" AND T2.time = "21:20:00"
SELECT count(*) FROM gasstations AS T1 JOIN transactions_1k AS T2 ON T1.gasstationid = T2.gasstationid WHERE T1.country = 'CZE' AND T2.date = '2012-08-26' AND T2.time BETWEEN '8:00' AND '9:00'
SELECT T1.Segment FROM customers AS T1 JOIN transactions_1k AS T2 ON T1.CustomerID = T2.CustomerID WHERE T2.Date = "2012-08-24" AND T2.Amount = 548.4
SELECT count(*) FROM customers WHERE currency = 'EUR' AND date = '2012/8/25' / SELECT count(*) FROM customers WHERE date = '2012/8/25'
SELECT T1.customerid , T2.segment , T2.consumption , T2.consumption - T3.consumption , T2.consumption - T3.consumption / T2.consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid JOIN yearmonth AS T3 ON T1.customerid = T3.customerid WHERE T1.date = '2012-08-25' AND T2.segment = 'Gold' AND T3.date = '2013-08-25'
SELECT count(*) FROM gasstations WHERE country = "SVK" AND segment = "Premium" / SELECT count(*) FROM gasstations WHERE country = "SVK"
SELECT sum(T1.amount) FROM transactions_1k AS T1 JOIN gasstations AS T2 ON T1.gasstationid = T2.gasstationid WHERE T1.customerid = 38508 AND T1.date LIKE "2012-01-%"
SELECT T1.CustomerID , avg(T1.Price) , T2.Currency FROM transactions_1k AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid GROUP BY T1.customerid ORDER BY sum(T1.amount) DESC LIMIT 1
SELECT T1.consumption FROM yearmonth AS T1 JOIN customers AS T2 ON T1.customerid = T2.customerid WHERE T2.segment = 'Group 2' AND T1.date LIKE "2012-08-%" AND T1.customerid IN ( SELECT T3.customerid FROM transactions_1k AS T3 JOIN products AS T4 ON T3.productid = T4.productid WHERE T4.productid = 5 AND T3.amount > 29.00 )
SELECT major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = "Angela" AND T2.last_name = "Sanders"
SELECT count(*) FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN major AS T3 ON T3.major_id = T1.link_to_major WHERE T3.major_name = "Student_Club" AND T1.t_shirt_size = "M" AND T2.link_to_event = "Women's Soccer"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.first_name = "Student" AND T3.last_name = "Club" AND T1.type = "Meeting" GROUP BY T1.event_id HAVING count(*) > 10
SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event GROUP BY T2.link_to_event HAVING count(*) > 20 EXCEPT SELECT T1.event_name FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.type = 'Fundraiser'
SELECT sum(T1.amount) FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.position = 'Vice President'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN zip_code AS T2 ON T1.zip = T2.zip_code WHERE T2.state = 'IL' AND T1.position = 'Student_Club'
SELECT T1.expense_description FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.event_id WHERE T2.event_name = "October Meeting" AND T2.event_date = "2019-10-08"
SELECT avg(T1.cost) FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Elijah" AND T2.last_name = "Allen" AND T1.expense_date LIKE "9/%" OR T1.expense_date LIKE "10/%"
SELECT sum(T1.amount) - sum(T2.amount) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_date LIKE "2019%" - sum(T1.amount) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_date LIKE "2020%"
SELECT notes FROM event WHERE event_date LIKE "2019/9/14"
SELECT phone FROM member WHERE first_name = "Carlo" AND last_name = "Jacobs"
SELECT T1.status FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event JOIN member AS T3 ON T2.link_to_member = T3.member_id WHERE T3.first_name = "Post Cards" AND T3.last_name = "Posters" AND T1.event_date = "2019/8/20"
SELECT T2.major_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T1.first_name = "Brent" AND T1.last_name = "Thomason"
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = "Business" AND T2.t_shirt_size = "medium"
SELECT T1.department FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.first_name = 'President'
SELECT T1.date_received FROM income AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = "Connor" AND T2.last_name = "Hilton"
SELECT count(*) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "Yearly Kickoff" AND T1.category = "Advertisement" INTERSECT SELECT count(*) FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.event_name = "October Meeting" AND T1.category = "Advertisement"
SELECT sum(T1.cost) FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Pizza Party'
SELECT count(*) FROM zip_code WHERE county = "Orange" AND state = "VA"
SELECT T1.major_name FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T2.phone = "809-555-3360"
SELECT count(*) FROM event AS T1 JOIN attendance AS T2 ON T1.event_id = T2.link_to_event WHERE T1.event_name = "Women's Soccer"
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.department = "School of Applied Sciences , Technology and Education"
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T1.status = 'closed' ORDER BY T2.spent / T2.amount DESC LIMIT 1
SELECT max(spent) FROM budget
SELECT sum(amount) FROM budget WHERE category = 'Food'
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member GROUP BY T2.link_to_member HAVING count(*) > 7
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN budget AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Yearly Kickoff'
SELECT T1.event_name FROM event AS T1 JOIN expense AS T2 ON T1.event_id = T2.link_to_budget ORDER BY T2.cost LIMIT 1
SELECT T1.event_name , T2.cost , T2.cost / sum(T2.cost) FROM event AS T1 JOIN expense AS T2 ON T1.event_id = T2.link_to_event WHERE T1.event_name = 'Yearly Kickoff'
SELECT SOURCE FROM income WHERE date_received LIKE "9/%" ORDER BY amount DESC LIMIT 1
SELECT count(*) FROM major AS T1 JOIN member AS T2 ON T1.major_id = T2.link_to_major WHERE T1.major_name = 'Physics Teaching' AND T2.position = 'Student_Club'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.category = 'Advertisement' ORDER BY T2.amount DESC LIMIT 1
SELECT T1.first_name , T1.last_name FROM member AS T1 JOIN attendance AS T2 ON T1.member_id = T2.link_to_member JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'Women's Soccer' AND T1.first_name = 'Maya' AND T1.last_name = 'Mclean'
SELECT sum(T1.cost) FROM expense AS T1 JOIN event AS T2 ON T1.link_to_budget = T2.event_id WHERE T2.event_name = 'September Speaker'
SELECT T1.event_name FROM event AS T1 JOIN budget AS T2 ON T1.event_id = T2.link_to_event WHERE T2.event_status = 'closed' ORDER BY T2.amount LIMIT 1
SELECT sum(T1.cost) , T2.expense_description FROM expense AS T1 JOIN budget AS T2 ON T1.link_to_budget = T2.budget_id JOIN event AS T3 ON T2.link_to_event = T3.event_id WHERE T3.event_name = 'October Meeting'
SELECT category FROM budget WHERE link_to_event = (SELECT event_id FROM event WHERE event_name = 'April Speaker') ORDER BY amount ASC
SELECT sum(cost) FROM expense WHERE expense_date LIKE "8/20/2019"
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T1.member_id = "rec4BLdZHS2Blfp4v" GROUP BY T1.member_id
SELECT T1.expense_description FROM expense AS T1 JOIN member AS T2 ON T1.link_to_member = T2.member_id WHERE T2.first_name = 'Sacha' AND T2.last_name = 'Harrison'
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215'
SELECT T1.last_name , T2.department , T2.college FROM member AS T1 JOIN major AS T2 ON T1.link_to_major = T2.major_id WHERE T2.major_name = "Environmental Engineering"
SELECT T1.category FROM budget AS T1 JOIN event AS T2 ON T1.link_to_event = T2.event_id WHERE T2.location = 'MU 215' INTERSECT SELECT category FROM budget WHERE spent = 0 AND event_status = 'guestspeaker'
SELECT count(*) , T1.first_name , T1.last_name FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T1.t_shirt_size = 'medium' AND T2.amount = 50 AND T2.source = 'Student_Club' GROUP BY T1.first_name , T1.last_name
SELECT event_name FROM event WHERE event_date BETWEEN "2019-03-15" AND "2020-03-20" AND status = "closed" AND event_name = "game"
SELECT T1.first_name , T1.last_name , T1.phone FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.cost > (SELECT avg(cost) FROM expense)
SELECT T1.first_name , T1.last_name , sum(T2.cost) FROM member AS T1 JOIN expense AS T2 ON T1.member_id = T2.link_to_member WHERE T2.expense_description = 'water' OR T2.expense_description = 'veggie tray' OR T2.expense_description = 'supplies' GROUP BY T1.member_id
SELECT T1.first_name , T1.last_name , T2.amount FROM member AS T1 JOIN income AS T2 ON T1.member_id = T2.link_to_member WHERE T2.date_received = '9/9/2019'
SELECT count(*) , sex FROM patient GROUP BY sex HAVING count(*) > 500
SELECT count(*) / 100 * sex FROM patient WHERE birthday > 1930
SELECT count(*) FROM patient WHERE diagnosis = 'SLE' AND SEX = 'F'
SELECT T1.Description , T2.date FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.id = 30609
SELECT T1.id , T1.sex , T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE LDH > 400
SELECT id , sex , birthday FROM patient WHERE diagnosis = 'Thrombosis'
SELECT T1.id , T1.sex , T1.diagnosis FROM patient AS T1 JOIN examination AS T2 ON T1.id = T2.id WHERE T2.thrombosis = 1
SELECT count(*) FROM patient WHERE sex = 'F' AND first date = '1997-01-01' AND admission = 'Hospital' AND description = 'Outpatient clinic'
SELECT count(*) FROM patient WHERE sex = 'F' AND first date >= '1997-01-01' AND diagnosis = 'Thrombosis'
SELECT T1.symptoms , T1.diagnosis FROM examination AS T1 JOIN patient AS T2 ON T1.id = T2.id ORDER BY T2.birthday LIMIT 1
SELECT max(T1.date) , age(T1.patient_id , T2.birthday) FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.id = T2.id WHERE T2.description = 'SJS'
SELECT count(*) , sex FROM patient WHERE uric acid > 4 OR uric acid < 0.5 GROUP BY sex
SELECT count(*) FROM patient WHERE birthday < (date('1993-01-01') - interval '3 years')
SELECT T1.birthday , T1.sex , T1.first_date , T1.admission , T1.description , T1.diagnosis FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id ORDER BY T2.hgb DESC LIMIT 1
SELECT T1.aCL IgG FROM Examination AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T2.First Date = "1994/2/19" AND T1.examination date = "1993/11/12"
SELECT T2.TG - T1.TG / T1.TG FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.date LIKE "1981/11/%" INTERSECT SELECT T2.TG - T1.TG / T1.TG FROM Laboratory AS T1 JOIN Patient AS T2 ON T1.ID = T2.ID WHERE T1.date LIKE "1981/12/%" AND T2.birthday = "1959/2/18"
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.date BETWEEN "1987-07-06" AND "1996-01-31" AND T2.gpt > 30 AND T2.alb < 4
SELECT count(*) FROM examination WHERE thrombosis = 2 AND ANA pattern = 'S' AND aCL IgM >= (SELECT avg(aCL IgM) + 0.2 * avg(aCL IgM) FROM examination)
SELECT DISTINCT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.admission = 'outpatient' AND T2.date LIKE '1991-10-%' AND T2.T-BIL <= 1.2
SELECT avg(T2.ALB) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'F' AND T1.diagnosis = 'SLE' AND T2.PLT > 400
SELECT count(*) FROM patient WHERE diagnosis = 'APS' AND sex = 'F'
SELECT count(*) FROM patient WHERE birthday LIKE "1980%" AND diagnosis = "RA" AND sex = "F" / SELECT count(*) FROM patient WHERE birthday LIKE "1980%" AND diagnosis = "RA"
SELECT count(*) FROM laboratory WHERE id = 57266 AND UA BETWEEN 0 AND 6
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.gpt > 40
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.ALP > 50 ORDER BY T1.Birthday ASC
SELECT id , sex , birthday FROM patient WHERE un >= 1.5
SELECT T1.sex , count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.T-BIL > 1.2 OR T2.T-BIL < 0.3 GROUP BY T1.sex
SELECT avg(T1.age) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.T-CHO > 250 AND T1.sex = 'M'
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.TG > 150 AND T1.birthday < date('now') - interval '50' years
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.birthday BETWEEN "1936-01-01" AND "1956-12-31" AND T1.sex = "M" AND T2.cpk > 100
SELECT id , sex , DATEDIFF(CURRENT_DATE , birthday) FROM patient WHERE GLU > 110 OR GLU < 60 INTERSECT SELECT id , sex , DATEDIFF(CURRENT_DATE , birthday) FROM patient WHERE T-CHO < 130 OR T-CHO > 200
SELECT id , birthday FROM patient WHERE hgb < 12
SELECT id , sex FROM patient WHERE diagnosis = 'SLE' AND HGB > 12 ORDER BY birthday DESC LIMIT 1
SELECT T1.id , T1.age FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id GROUP BY T1.id HAVING count(*) >= 2 AND T2.hct > 35
SELECT count(*) , PLT FROM Laboratory WHERE PLT < 400 UNION SELECT count(*) , PLT FROM Laboratory WHERE PLT > 600
SELECT T1.id FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.date LIKE "1984%" AND T1.birthday > date("1934", "-50", "day") AND T2.plt = 200
SELECT count(*) , sex FROM patient WHERE birthday < date_add('now' , -55) AND PT > 12 INTERSECT SELECT count(*) , sex FROM patient WHERE birthday < date_add('now' , -55) AND PT < 10
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T1.sex = 'M' AND T2.wbc = 4.5 AND T2.fg != 1.5
SELECT count(*) FROM Laboratory WHERE IGG > 10
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.igg = "normal" AND T1.description LIKE "%symptoms%"
SELECT count(*) FROM patient WHERE first date > '1990/1/1' AND iga = 1
SELECT T1.Diagnosis FROM Patient AS T1 JOIN Laboratory AS T2 ON T1.ID = T2.ID WHERE T2.IGM > 100 GROUP BY T1.Diagnosis ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM patient WHERE id NOT IN ( SELECT id FROM laboratory WHERE CRP = 'Abnormal' )
SELECT count(*) FROM Laboratory WHERE CRE > 1.2 AND T-CHO < 70
SELECT count(*) FROM patient WHERE sex = 'F' AND birthday > '1950-01-01' AND admission = 'Yes' AND diagnosis = 'Normal'
SELECT count(*) FROM patient WHERE SEX = 'F' AND birthday > '1980-01-01' AND description = 'normal' AND first date > '2000-01-01' AND diagnosis != 'Thrombosis'
SELECT count(*) FROM patient WHERE sex = 'F' AND id NOT IN (SELECT id FROM examination WHERE symptoms = 'yes') AND anti-scl70 = 'normal'
SELECT count(*) FROM patient WHERE sex = 'M' AND T1.aCL IgM = 0 AND T1.aCL IgA = 0 AND T2.SSA = 0 AND T2.SSB = 0
SELECT T1.birthday FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.GOT > 40
SELECT count(*) FROM patient AS T1 JOIN laboratory AS T2 ON T1.id = T2.id WHERE T2.cpk BETWEEN 0 AND 195 AND T1.sex = 'M'
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = '2016' GROUP BY T2.league_id ORDER BY sum(T2.home_team_goal + T2.away_team_goal) DESC LIMIT 1
SELECT T1.team_short_name FROM Team AS T1 JOIN MATCH AS T2 ON T1.team_api_id = T2.away_team_api_id JOIN LEAGUE AS T3 ON T2.league_id = T3.id JOIN Country AS T4 ON T3.country_id = T4.id WHERE T4.name = 'Scotland Premier League' AND T2.season = 2010 ORDER BY T2.away_team_goal DESC LIMIT 1
SELECT T1.team_long_name , T2.buildUpPlaySpeed FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id ORDER BY T2.buildUpPlaySpeed DESC LIMIT 4
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = '2016' AND T2.home_team_goal = T2.away_team_goal GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT birthday FROM Player WHERE sprint_speed >= 97 AND date BETWEEN "2013-01-01" AND "2015-12-31"
SELECT T1.name , count(*) FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT team_fifa_api_id FROM Team_Attributes WHERE buildUpPlaySpeed BETWEEN 50 AND 60
SELECT T1.team_long_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.date = "2012" AND T2.buildUpPlayPassing > (SELECT avg(buildUpPlayPassing) FROM Team_Attributes WHERE date = "2012")
SELECT preferred_foot FROM Player WHERE birthday BETWEEN "1987" AND "1992" GROUP BY preferred_foot ORDER BY count(*) DESC LIMIT 1
SELECT avg(long_shots) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Ahmed Samir Farag"
SELECT player_name FROM Player WHERE height > 180 INTERSECT SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id GROUP BY T1.player_api_id ORDER BY avg(T2.heading_accuracy) DESC LIMIT 10
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = '2009/2010' GROUP BY T1.id HAVING avg(T2.home_team_goal) > avg(T2.away_team_goal)
SELECT player_name FROM Player WHERE birthday LIKE "1970-10-%"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Gabriel Tamas" AND T1.date = "2011"
SELECT avg(home_team_goal) FROM Match WHERE season = "2010/2011" AND country_id = (SELECT id FROM Country WHERE name = "Poland")
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T1.height DESC LIMIT 1 UNION SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T1.height ASC LIMIT 1 GROUP BY T1.player_name ORDER BY avg(T2.finishing) DESC LIMIT 1
SELECT avg(T1.overall_rating) FROM Player_attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.height > 170 AND T1.date BETWEEN "2010-01-01" AND "2015-12-31"
SELECT avg(ball_control) - avg(ball_control) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Abdou Diallo" EXCEPT SELECT avg(ball_control) - avg(ball_control) FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T1.player_name = "Aaron Appindangoye"
SELECT birthday FROM Player WHERE player_name = "Aaron Lennon" INTERSECT SELECT birthday FROM Player WHERE player_name = "Abdelaziz Barrada"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 1
SELECT count(*) FROM Player_Attributes WHERE preferred_foot = "left" AND attacking_work_rate >= "7"
SELECT count(*) FROM Player AS T1 JOIN Team_Attributes AS T2 ON T1.player_api_id = T2.team_api_id WHERE T1.birthday < "1986-01-01" AND T2.buildUpPlaySpeedClass = "high" AND T2.defenceAggressionClass = "high"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.volleys > 70 AND T2.dribbling > 70
SELECT count(*) FROM Country AS T1 JOIN League AS T2 ON T1.id = T2.country_id JOIN MATCH AS T3 ON T2.id = T3.league_id WHERE T1.name = "Belgium" AND T2.name = "Jupiler League" AND T3.season = "2009" AND T3.date LIKE "2009-04-%"
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = '2008/2009' GROUP BY T2.league_id ORDER BY count(*) DESC LIMIT 1
SELECT overall_rating(Ariel Borysiuk) - overall_rating(Paulin Puel) FROM Player_Attributes
SELECT avg(T1.overall_rating) FROM Player_attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Pietro Marino"
SELECT max(chanceCreationPassing) , buildUpPlayPassingClass FROM Team_Attributes WHERE team_fifa_api_id = "Ajax"
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.date = "2016/6/23" AND T2.overall_rating = 77 ORDER BY T1.birthday DESC LIMIT 1
SELECT T1.overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Aaron Mooy" AND T1.date = "2016/2/4"
SELECT T1.attacking_work_rate FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Francesco Migliore" AND T1.date = "2015/5/1"
SELECT T1.date FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Kevin Constant" ORDER BY T1.crossing DESC LIMIT 1
SELECT T2.buildUpPlayPassingClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_long_name = "FC Lorient" AND T2.date = "2010/2/22"
SELECT T2.defenceAggressionClass FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T1.team_long_name = "Hannover 96" AND T2.date = "2015-09-10"
SELECT avg(T1.overall_rating) FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Marko Arnautovic" AND T1.date BETWEEN "2007-02-22" AND "2016-04-21"
SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Landon Donovan" AND T1.date = "2013-07-12" INTERSECT SELECT overall_rating FROM Player_Attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.player_name = "Jordan Bowery" AND T1.date = "2013-07-12"
SELECT player_name FROM Player ORDER BY height DESC LIMIT 10
SELECT player_name FROM Player ORDER BY strength DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_1 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_2 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_3 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_4 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_5 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_6 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_7 UNION SELECT T1.player_name FROM Player AS T1 JOIN Match AS T2 ON T1.player_api_id = T2.home_player_8 UNION SELECT T1.player_name FROM Player AS
SELECT T1.team_short_name FROM Team AS T1 JOIN Team_Attributes AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.chanceCreationPassingClass = 'safe'
SELECT count(*) FROM Player WHERE birthday > "1990" AND player_name LIKE "Aaron"
SELECT jumping - jumping FROM Player WHERE player_api_id = 6 AND player_api_id = 23
SELECT T1.player_api_id FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id WHERE T2.preferred_foot = "right" AND T2.potential = (SELECT min(potential) FROM Player_Attributes WHERE preferred_foot = "right") ORDER BY overall_rating DESC LIMIT 4
SELECT count(*) FROM Player_Attributes WHERE potential = ( SELECT max(potential) FROM Player_Attributes ) AND preferred_foot = "left" AND crossing = ( SELECT max(crossing) FROM Player_Attributes )
SELECT home_team_goal - away_team_goal FROM Match WHERE date = "2008-09-24" AND league_id = (SELECT id FROM League AS T1 JOIN Country AS T2 ON T1.country_id = T2.id WHERE T2.name = "Belgium" AND T1.name = "Jupiler League")
SELECT buildUpPlaySpeedClass FROM Team_Attributes AS T1 JOIN Team AS T2 ON T1.team_api_id = T2.team_api_id WHERE T2.team_long_name = "KSV Cercle Brugge"
SELECT T1.finishing , T1.curve FROM Player_attributes AS T1 JOIN Player AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.weight DESC LIMIT 1
SELECT T1.name FROM League AS T1 JOIN MATCH AS T2 ON T1.id = T2.league_id WHERE T2.season = '2015-2016' GROUP BY T1.id ORDER BY count(*) DESC LIMIT 4
SELECT T1.team_long_name FROM Team AS T1 JOIN MATCH AS T2 ON T1.team_api_id = T2.away_team_api_id ORDER BY T2.away_team_goal DESC LIMIT 1
SELECT T1.player_name FROM Player AS T1 JOIN Player_Attributes AS T2 ON T1.player_api_id = T2.player_api_id ORDER BY T2.strength DESC LIMIT 1
SELECT count(*) / 100 FROM Player WHERE height < 180 AND overall_rating > 70
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 20 AND T2.statusid = 1
SELECT T1.surname FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 19 AND T2.q3 = "Best" ORDER BY T2.lap LIMIT 1
SELECT T2.name FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T1.country = "Germany"
SELECT T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "Australian Grand Prix"
SELECT T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "Abu Dhabi Grand Prix"
SELECT T1.q1 FROM qualifying AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid WHERE T2.forename = "Bruno" AND T2.surname = "Senna" AND T1.raceid = 354
SELECT T1.number FROM qualifying AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Quan 100" AND T1.q3 = "0:01:54"
SELECT count(*) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.name = "Bahrain Grand Prix" AND YEAR = 2007 AND T2.statusid != (SELECT statusid FROM status WHERE status = "Finished")
SELECT T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 592 ORDER BY T1.dob DESC LIMIT 1
SELECT T1.forename , T1.surname , T1.url FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 161 AND T2.time = "0:01:27"
SELECT T1.name , T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T2.name = "Malaysian Grand Prix"
SELECT T1.url FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 9 ORDER BY T2.points DESC LIMIT 1
SELECT T1.code FROM drivers AS T1 JOIN qualifying AS T2 ON T1.driverid = T2.driverid WHERE T2.q3 = "0:01:33" AND T2.raceid = 45
SELECT T2.url FROM races AS T1 JOIN seasons AS T2 ON T1.year = T2.year WHERE T1.round = 901
SELECT T1.surname FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T2.raceid = 872 AND T2.position = "Finished" ORDER BY T1.dob LIMIT 1
SELECT T1.nationality FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid ORDER BY T2.fastestlapspeed DESC LIMIT 1
SELECT fastestlapspeed - fastestlapspeedspeed FROM results WHERE number = 853 UNION SELECT fastestlapspeedspeed FROM results WHERE number != 853 ORDER BY raceid ASC LIMIT 1
SELECT count(*) , T1.number FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Italian Grand Prix" AND YEAR = 1983 AND date = "16/07/1983" GROUP BY T1.number
SELECT name FROM races WHERE YEAR = (SELECT YEAR FROM races ORDER BY YEAR , round ASC LIMIT 1) AND date LIKE "1950-01-01"
SELECT T1.forename , T1.surname , T2.points FROM drivers AS T1 JOIN driverstandings AS T2 ON T1.driverid = T2.driverid ORDER BY T2.points DESC LIMIT 1
SELECT T1.forename , T1.surname , T2.name FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid ORDER BY T2.milliseconds DESC LIMIT 1
SELECT avg(T2.time) FROM races AS T1 JOIN laptimes AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.name = "Malaysian Grand Prix" AND T3.forename = "Lewis" AND T3.surname = "Hamilton" AND T1.year = 2009
SELECT count(*) , T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.year = 2010 AND T3.forename = "Lewis" AND T3.surname = "Hamilton" AND T2.position != 1 GROUP BY T1.name HAVING count(*) > (SELECT count(*) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.year = 2010 AND T3.forename = "Lewis" AND T3.surname = "Hamilton" GROUP BY T1.name ORDER BY count(*) DESC LIMIT 1)
SELECT T1.nationality , max(T2.points) FROM drivers AS T1 JOIN driverstandings AS T2 ON T1.driverid = T2.driverid GROUP BY T1.forename , T1.surname ORDER BY count(*) DESC LIMIT 1
SELECT min(dob) , forename , surname FROM drivers WHERE nationality = "Japanese"
SELECT T1.name , T2.name , T2.location FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T1.year = 2005 AND MONTH(T1.date) = 9
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Alex" AND T3.surname = "Yoong" AND T2.number < 20
SELECT T1.name , T1.year FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Michael" AND T3.surname = "Schumacher" ORDER BY T2.fastestlapspeed DESC LIMIT 1
SELECT T1.name , T3.points FROM races AS T1 JOIN drivers AS T2 JOIN results AS T3 ON T1.raceid = T3.raceid AND T2.driverid = T3.driverid WHERE T2.forename = "Lewis" AND T2.surname = "Hamilton" ORDER BY T3.resultid ASC LIMIT 1
SELECT count(*) , T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany" UNION SELECT count(*) , T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Europe" EXCEPT SELECT count(*) , T1.name FROM races AS T1 JOIN circuits AS T2 ON T1.circuitid = T2.circuitid WHERE T2.country = "Germany"
SELECT lat , lng FROM circuits WHERE name = "Silverstone"
SELECT circuitref FROM circuits WHERE name = "Marina Bay Street Circuit"
SELECT nationality FROM drivers ORDER BY dob LIMIT 1
SELECT T1.driverRef FROM drivers AS T1 JOIN results AS T2 ON T1.driverId = T2.driverId JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND YEAR = 2007 AND T2.position = 1
SELECT T1.name FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.forename = "Lewis" AND T3.surname = "Hamilton" ORDER BY T2.rank DESC LIMIT 1
SELECT max(T2.fastestlapspeed) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.name = "Spanish Grand Prix" AND YEAR = 2009
SELECT T1.rank FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Chinese Grand Prix" AND YEAR = 2008 AND T1.driverid = ( SELECT driverid FROM drivers WHERE forename = "Lewis" AND surname = "Hamilton" )
SELECT T1.time FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "AustChineseralian Grand Prix" AND YEAR = 2008 ORDER BY T1.rank LIMIT 1
SELECT count(DISTINCT T1.driverid) FROM results AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T1.raceid = T3.raceid WHERE T3.name = "Chinese Grand Prix" AND YEAR = 2008
SELECT T1.milliseconds - T2.milliseconds FROM results AS T1 JOIN drivers AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T1.raceid = T3.raceid WHERE T3.name = "Australian Grand Prix" AND YEAR = 2008 ORDER BY T1.position LIMIT 1 , 1
SELECT count(*) FROM circuits WHERE name = "Adelaide" AND country = "Australia"
SELECT max(T1.points) FROM constructorstandings AS T1 JOIN constructors AS T2 ON T1.constructorid = T2.constructorid WHERE T2.nationality = "British"
SELECT T1.name FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid WHERE T2.raceid = 291 AND T2.points = 0
SELECT count(*) FROM constructors AS T1 JOIN constructorstandings AS T2 ON T1.constructorid = T2.constructorid WHERE T1.nationality = "Japanese" AND T2.points = 0 GROUP BY T2.raceid HAVING count(*) = 2
SELECT T1.name , T2.position , T2.laps , T2.milliseconds , T3.forename , T3.surname , T3.dob , T3.nationality FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.nationality = "Japanese" AND T1.year BETWEEN 2007 AND 2009
SELECT avg(T1.time) , YEAR FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T2.position = "1" AND YEAR < 1975 GROUP BY YEAR
SELECT max(T1.fastestlap) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.year = 2009
SELECT avg(T2.fastestlapspeed) FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid WHERE T1.name = "Spanish Grand Prix" AND T1.year = 2009
SELECT count(*) FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.year BETWEEN 2000 AND 2005 AND T1.dob < "1985" AND T2.laps > 50
SELECT count(*) FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "French" AND T2.time < "02:00.00"
SELECT code FROM drivers WHERE nationality = "American"
SELECT driverid , count(*) FROM drivers WHERE nationality = "Netherlands" GROUP BY driverid ORDER BY dob DESC LIMIT 3
SELECT driverRef FROM drivers WHERE nationality = "German" AND dob = (SELECT max(dob) FROM drivers WHERE nationality = "German")
SELECT T1.driverid , T1.code FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid WHERE T1.dob = "1971-01-01" ORDER BY T2.fastestlaptime DESC LIMIT 1
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Disqualified" AND T1.raceid BETWEEN 50 AND 100
SELECT count(*) , T1.name , T1.location , T1.lat , T1.lng FROM circuits AS T1 JOIN races AS T2 ON T1.circuitid = T2.circuitid WHERE T1.country = "Austria" GROUP BY T1.circuitid
SELECT T1.year , T1.name , T1.time FROM races AS T1 JOIN qualifying AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T3.dob = (SELECT max(dob) FROM drivers)
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN pitstops AS T2 ON T1.driverid = T2.driverid WHERE T1.nationality = "German" AND T1.dob BETWEEN "1980-01-01" AND "1985-12-31" GROUP BY T1.driverid ORDER BY avg(T2.duration) LIMIT 3
SELECT T1.forename , T1.surname , T3.time FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Canadian Grand Prix" AND YEAR = 2008 ORDER BY T2.position LIMIT 1
SELECT T3.url FROM races AS T1 JOIN constructorstandings AS T2 ON T1.raceid = T2.raceid JOIN constructors AS T3 ON T2.constructorid = T3.constructorid WHERE T1.name = "Singapore Grand Prix" AND T1.year = 2009 AND T2.position = 1
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = "3-D Man"
SELECT T1.name , T1.nationality , T2.points FROM constructors AS T1 JOIN constructorStandings AS T2 ON T1.constructorId = T2.constructorId JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Monaco Grand Prix" AND T3.year BETWEEN 1980 AND 2010 ORDER BY T2.points DESC LIMIT 1
SELECT T3.forename , T3.surname FROM races AS T1 JOIN qualifying AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.name = "Marina Bay Street Circuit" AND T1.year = 2008 AND T2.position = 1 AND T2.lap = 3
SELECT T1.nationality , T3.name , min(T1.dob) FROM drivers AS T1 JOIN results AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid GROUP BY T1.forename , T1.surname ORDER BY T1.dob LIMIT 1
SELECT count(*) FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = "Canadian Grand Prix" AND T1.driverid = ( SELECT driverid FROM results GROUP BY driverid ORDER BY count(*) DESC LIMIT 1 )
SELECT T1.forename , T1.surname FROM drivers AS T1 JOIN laptimes AS T2 ON T1.driverid = T2.driverid JOIN races AS T3 ON T2.raceid = T3.raceid WHERE T3.name = "Formula_1" ORDER BY T2.milliseconds LIMIT 20
SELECT T1.lap , T2.name FROM laptimes AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid JOIN circuits AS T3 ON T2.circuitid = T3.circuitid WHERE T3.country = "Italy"
SELECT count(*) FROM hero_power AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id WHERE T1.power_id = (SELECT id FROM superpower WHERE power_name = "Super Strength") AND T2.height_cm > 200
SELECT count(*) FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.eye_colour_id IN (SELECT id FROM colour WHERE colour = "blue") AND T3.power_name = "Agility"
SELECT superhero_name FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = 'blue') AND hair_colour_id = (SELECT id FROM colour WHERE colour = 'blond')
SELECT T1.superhero_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Marvel Comics' ORDER BY T1.height_cm DESC
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id JOIN publisher AS T3 ON T1.publisher_id = T3.id WHERE T3.publisher_name = 'Marvel Comics' GROUP BY T2.colour ORDER BY count(*) DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'Super Strength' AND T1.publisher_id = (SELECT id FROM publisher WHERE publisher_name = 'Marvel Comics')
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id ORDER BY T2.height_cm LIMIT 1
SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T1.eye_colour_id = (SELECT id FROM colour WHERE colour = 'gold') AND T2.publisher_name = 'Marvel Comics'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'IQ' ORDER BY T2.attribute_value LIMIT 1
SELECT T1.race FROM race AS T1 JOIN superhero AS T2 ON T1.id = T2.race_id WHERE T2.superhero_name = 'Copycat'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id WHERE T2.attribute_value < 50
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T3.power_name = 'death touch'
SELECT count(*) FROM hero_attribute AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id JOIN gender AS T3 ON T2.gender_id = T3.id WHERE T3.gender = 'Female' AND T1.attribute_value = 100
SELECT count(*) , publisher_name FROM alignment AS T1 JOIN superhero AS T2 ON T1.id = T2.alignment_id JOIN publisher AS T3 ON T2.publisher_id = T3.id WHERE T1.alignment = 'Self-interested' OR T1.alignment = 'Moral code' GROUP BY T3.publisher_name HAVING T3.publisher_name = 'Marvel Comics'
SELECT count(*) , publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id GROUP BY publisher_name ORDER BY count(*) DESC LIMIT 1
SELECT publisher_id FROM superhero WHERE superhero_name = "Star Trek"
SELECT count(*) FROM superhero WHERE full_name = "null"
SELECT avg(weight_kg) FROM superhero AS T1 JOIN gender AS T2 ON T1.gender_id = T2.id WHERE T2.gender = 'Female'
SELECT T3.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.id WHERE T1.gender_id = (SELECT id FROM gender WHERE gender = 'male')
SELECT superhero_name FROM superhero WHERE height_cm BETWEEN 170 AND 190 EXCEPT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.hair_colour_id WHERE T2.height_cm = 185 AND T2.race_id = (SELECT id FROM race WHERE race = 'Human')
SELECT publisher_name , count(*) FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.height_cm BETWEEN 150 AND 180 GROUP BY T1.publisher_name ORDER BY count(*) DESC LIMIT 1
SELECT superhero_name FROM superhero WHERE gender_id = (SELECT id FROM gender WHERE gender = 'male') AND weight_kg > (SELECT 79 FROM superhero GROUP BY weight_kg ORDER BY weight_kg ASC LIMIT 1)
SELECT T1.power_name FROM superpower AS T1 JOIN hero_power AS T2 ON T1.id = T2.power_id WHERE T2.hero_id = 1
SELECT count(*) FROM hero_power AS T1 JOIN superpower AS T2 ON T1.power_id = T2.id WHERE T2.power_name = 'stealth'
SELECT T1.full_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'strength' ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.hero_id JOIN attribute AS T3 ON T2.attribute_id = T3.id WHERE T3.attribute_name = 'durability' AND T1.publisher_id = (SELECT publisher_id FROM publisher WHERE publisher_name = 'Dark Horse Comics') ORDER BY T2.attribute_value DESC LIMIT 1
SELECT T1.eye_colour , T1.hair_colour , T1.skin_colour FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = 'Dark Horse Comics' AND T1.gender_id = (SELECT id FROM gender WHERE gender = 'Female')
SELECT T1.superhero_name , T2.publisher_name FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T1.eye_colour_id = T1.hair_colour_id AND T1.eye_colour_id = T1.skin_colour_id
SELECT count(*) * 100.0 / T1.count(*) FROM (SELECT * FROM superhero AS T1 JOIN colour AS T2 ON T2.id = T1.eye_colour_id JOIN gender AS T3 ON T3.id = T1.gender_id WHERE T3.gender = 'Female' AND T2.colour = 'blue') AS T4 GROUP BY T3.gender
SELECT count(*) FROM hero_power AS T1 JOIN superhero AS T2 ON T1.hero_id = T2.id WHERE T2.superhero_name = "Amazo"
SELECT T1.height_cm FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'amber'
SELECT superhero_name FROM superhero WHERE eye_colour_id = 1 AND hair_colour_id = 1
SELECT T1.superhero_name FROM superhero AS T1 JOIN alignment AS T2 ON T1.alignment_id = T2.id WHERE T2.alignment = 'Neutral'
SELECT count(*) FROM hero_attribute WHERE attribute_value = (SELECT max(attribute_value) FROM hero_attribute WHERE attribute_name = 'strength')
SELECT 100 * count(*) / (SELECT count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id WHERE T2.publisher_name = "Marvel Comics" AND T1.gender_id = 1)
SELECT weight_kg - height_cm FROM superhero WHERE full_name = "Emil Blonsky" - SELECT weight_kg - height_cm FROM superhero WHERE full_name = "Charles Chandler"
SELECT avg(height_cm) FROM superhero
SELECT T2.power_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id WHERE T1.superhero_name = 'Abomination'
SELECT superhero_name FROM superhero ORDER BY height_cm DESC LIMIT 1
SELECT T1.attribute_name , T2.attribute_value FROM attribute AS T1 JOIN hero_attribute AS T2 ON T1.id = T2.attribute_id WHERE T2.hero_id = (SELECT id FROM superhero WHERE full_name = '3-D Man')
SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.eye_colour_id = T2.id WHERE T2.colour = 'blue' INTERSECT SELECT T1.superhero_name FROM superhero AS T1 JOIN colour AS T2 ON T1.hair_colour_id = T2.id WHERE T2.colour = 'brown'
SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Hawkman' INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Karate Kid' INTERSECT SELECT T1.publisher_name FROM publisher AS T1 JOIN superhero AS T2 ON T1.id = T2.publisher_id WHERE T2.superhero_name = 'Speedy'
SELECT count(*) , 100.0 * count(*) / 1000 FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T1.colour = 'blue'
SELECT count(*) , gender_id FROM superhero GROUP BY gender_id
SELECT T1.colour FROM colour AS T1 JOIN superhero AS T2 ON T1.id = T2.eye_colour_id WHERE T2.full_name = "Karen Beecher-Duncan"
SELECT count(*) FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = 'blue') EXCEPT SELECT count(*) FROM superhero WHERE eye_colour_id = (SELECT id FROM colour WHERE colour = 'blue') AND weight_kg = "null"
SELECT count(*) FROM alignment AS T1 JOIN superhero AS T2 ON T1.id = T2.alignment_id JOIN colour AS T3 ON T3.id = T2.skin_colour_id WHERE T3.colour = 'green'
SELECT T1.superhero_name FROM superhero AS T1 JOIN hero_power AS T2 ON T1.id = T2.hero_id JOIN superpower AS T3 ON T2.power_id = T3.power_id WHERE T3.power_name = 'control wind' ORDER BY T1.superhero_name
SELECT T1.gender FROM gender AS T1 JOIN superhero AS T2 ON T1.id = T2.gender_id JOIN hero_power AS T3 ON T2.id = T3.hero_id JOIN superpower AS T4 ON T4.id = T3.power_id WHERE T4.power_name = 'Phoenix Force'
SELECT publisher_name , count(*) FROM superhero AS T1 JOIN publisher AS T2 ON T1.publisher_id = T2.id GROUP BY T2.publisher_name ORDER BY count(*) DESC LIMIT 1
SELECT max(Reputation) FROM users WHERE DisplayName = "Harlan" INTERSECT SELECT max(Reputation) FROM users WHERE DisplayName = "Jarrod Dixon"
SELECT DisplayName FROM users WHERE CreationDate LIKE "2011/%"
SELECT count(*) FROM users WHERE LastAccessDate > '2014-9-1'
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.OwnerUserId WHERE T2.title = "Eliciting priors from experts"
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.displayname = 'csgillespie'
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.lasteditoruserid WHERE T2.title = 'Examples for teaching: Correlation does not mean causation'
SELECT count(*) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.age > 50 AND T1.score > 19
SELECT T1.body FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid WHERE T2.tagname = 'bayesian'
SELECT avg(T1.Score) FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "csgillespie"
SELECT count(*) , T1.id FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.id WHERE T1.score > 5 AND T2.age > 50 GROUP BY T1.id HAVING count(*) >= 2 UNION SELECT count(*) , T1.id FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.id WHERE T1.score > 5 AND T2.age <= 50 GROUP BY T1.id HAVING count(*) >= 2
SELECT count(*) FROM posts AS T1 JOIN comments AS T2 ON T1.id = T2.postid JOIN users AS T3 ON T3.id = T2.userid WHERE T3.displayname = 'User No.3025' AND T2.creationdate = '2014-04-23 20:29:39'
SELECT T1.Title FROM posts AS T1 JOIN comments AS T2 ON T1.id = T2.postid WHERE T2.creationdate = '2013-07-12 09:08:18' AND T2.userid = 23853
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.displayname = "Tiago Pasqualini"
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.id = T2.userid WHERE T2.id = 6347
SELECT count(*) FROM posts AS T1 JOIN votes AS T2 ON T1.id = T2.postid WHERE T1.OwnerUserId = 24
SELECT count(*) FROM posts WHERE title = 'Integration of Weka and/or RapidMiner into Informatica PowerCenter/Developer'
SELECT Text FROM comments WHERE Score = 17
SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId WHERE T2.Text = 'thank you user93!'
SELECT T2.Reputation FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = 'Understanding what Dassault iSight is doing?'
SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.OwnerUserId WHERE T2.title = 'Open source tools for visualizing multi-dimensional data'
SELECT T1.Text FROM postHistory AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.Title = 'Why square the difference instead of taking the absolute value in standard deviation?'
SELECT T1.DisplayName FROM users AS T1 JOIN votes AS T2 ON T1.id = T2.userid JOIN posts AS T3 ON T3.id = T2.postid WHERE T3.title LIKE '%variance%' AND T2.bountyamount = 50
SELECT T1.Title , T1.CommentCount FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid WHERE T2.tagname = 'humor' GROUP BY T2.tagname HAVING count(*) >= 1 ORDER BY avg(T1.viewcount)
SELECT count(*) FROM badges GROUP BY userid HAVING count(*) > 5
SELECT T1.DisplayName FROM users AS T1 JOIN postHistory AS T2 ON T1.Id = T2.UserId GROUP BY T2.UserId HAVING count(*) = 1 INTERSECT SELECT T1.DisplayName FROM users AS T1 JOIN posts AS T2 ON T1.Id = T2.OwnerUserId GROUP BY T2.OwnerUserId HAVING sum(T2.Views) >= 1000
SELECT name , count(*) FROM badges WHERE date LIKE "2010%" UNION SELECT name , count(*) FROM badges WHERE date LIKE "2011%" GROUP BY name HAVING count(*) >= 1000
SELECT avg(T1.UpVotes) , avg(T2.Age) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid GROUP BY T1.id HAVING count(*) > 10
SELECT voteypeid , COUNT(*) FROM votes WHERE creationdate LIKE "2010%" UNION SELECT voteypeid , COUNT(*) FROM votes WHERE creationdate LIKE "2011%" GROUP BY voteypeid ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.id FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.displayname = 'slashnick' ORDER BY T1.AnswerCount DESC LIMIT 1
SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Harvey Motulsky" INTERSECT SELECT T1.Title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T2.DisplayName = "Noah Snyder"
SELECT DISTINCT T2.tags FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid JOIN users AS T3 ON T1.owneruserid = T3.id WHERE T3.displayname = 'Mark Meckes' EXCEPT SELECT DISTINCT T2.tags FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid JOIN comments AS T3 ON T1.id = T3.postid
SELECT count(*) , T1.title FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid WHERE T1.communityowneddate > '1699-12-31' AND T2.tagname = 'R' GROUP BY T1.title HAVING count(*) >= 2 UNION SELECT count(*) , T1.title FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid WHERE T1.communityowneddate > '1699-12-31' AND T2.tagname = 'R' GROUP BY T1.title HAVING count(*) = 1 UNION SELECT count(*) , T1.title FROM posts AS T1 JOIN tags AS T2 ON T1.id = T2.excerptpostid WHERE T1.communityowneddate > '1699-12-31' AND T2.tagname = 'R' GROUP BY T1.title HAVING count(*) = 1 UNION SELECT count(*) , T1.title FROM posts AS T1 JOIN tags AS
SELECT T1.Title , T2.Title , T1.ViewCount - T2.ViewCount FROM posts AS T1 JOIN posts AS T2 ON T1.OwnerUserId = T2.OwnerUserId WHERE T1.DisplayName = "Mornington" AND T2.DisplayName = "Amos"
SELECT avg(T1.postlinks.count) FROM postlinks AS T1 JOIN posts AS T2 ON T1.postid = T2.id WHERE T2.answercount <= 2 AND T1.creationdate LIKE "2010/%"
SELECT T1.CreationDate FROM votes AS T1 JOIN users AS T2 ON T1.userid = T2.id WHERE T2.displayname = 'chl' ORDER BY T1.creationdate ASC LIMIT 1
SELECT T2.DisplayName FROM badges AS T1 JOIN users AS T2 ON T1.UserId = T2.Id ORDER BY T1.Date ASC LIMIT 1
SELECT count(*) FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.owneruserid WHERE T1.location = 'United Kingdom' GROUP BY T1.id HAVING sum(T2.favoritecount) >= 4
SELECT T1.id , T1.title FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.id WHERE T2.displayname = 'Harvey Motulsky' ORDER BY T1.viewcount DESC LIMIT 1
SELECT T1.id , T1.ownerdisplayname FROM posts AS T1 JOIN votes AS T2 ON T1.id = T2.postid WHERE T2.creationdate LIKE "2010/%" ORDER BY T2.bountyamount DESC LIMIT 1
SELECT count(*) / 1.0 * 100 FROM users AS T1 JOIN posts AS T2 ON T1.id = T2.creationdate WHERE T1.reputation > 1000 AND T1.creationdate >= "2011-01-01"
SELECT sum(T1.ViewCount) , T2.DisplayName FROM posts AS T1 JOIN users AS T2 ON T1.OwnerUserId = T2.Id WHERE T1.Title = 'Computer Game Datasets' ORDER BY T1.CreaionDate DESC LIMIT 1
SELECT count(*) FROM comments AS T1 JOIN posts AS T2 ON T1.postid = T2.id ORDER BY T2.score DESC LIMIT 1
SELECT T1.Text , T2.DisplayName FROM postHistory AS T1 JOIN users AS T2 ON T1.UserId = T2.Id JOIN posts AS T3 ON T1.PostId = T3.Id WHERE T3.Title = 'Analysing wind data with R' ORDER BY T1.CreationDate DESC LIMIT 10
SELECT count(*) , title FROM posts AS T1 JOIN users AS T2 ON T1.owneruserid = T2.id WHERE T2.reputation = (SELECT max(reputation) FROM users) AND T1.score > 50 GROUP BY title HAVING count(*) > 1 ORDER BY count(*) DESC LIMIT 1
SELECT ExcerptPostId , WikiPostId FROM tags WHERE TagName = "sample"
SELECT T1.Reputation , T1.UpVotes FROM users AS T1 JOIN comments AS T2 ON T1.id = T2.userid WHERE T2.text = "fine , you win :) "
SELECT T1.Text FROM postHistory AS T1 JOIN posts AS T2 ON T1.PostId = T2.Id WHERE T2.ViewCount BETWEEN 100 AND 150 ORDER BY T1.Score DESC LIMIT 1
SELECT count(*) FROM comments WHERE score = 0 AND postid IN (SELECT postid FROM comments GROUP BY postid HAVING count(*) = 1)
SELECT count(*) FROM comments WHERE score BETWEEN 5 AND 10 AND userid IN (SELECT id FROM users WHERE upvotes = 0) / count(*) FROM comments WHERE score BETWEEN 5 AND 10
SELECT T1.name FROM cards AS T1 JOIN cards AS T2 ON T1.id = T2.cardKingdomFoilId WHERE T2.power = "19"
SELECT DISTINCT id FROM cards WHERE bordercolor = "none" EXCEPT SELECT DISTINCT id FROM cards WHERE hasfoil = 1
SELECT T1.name FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = 'gladiator' AND T1.rarity = 'mythic'
SELECT T1.status FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.type = "Artifact" AND T2.isFoil = 0
SELECT id , artist FROM cards WHERE power = "?" UNION SELECT T1.id , T1.artist FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T2.format = "commander"
SELECT T1.name , T3.text , T2.isMissing , T2.isDegraded FROM cards AS T1 JOIN cardproperties AS T2 ON T1.id = T2.cardid JOIN rulings AS T3 ON T1.id = T3.uuid WHERE T3.text LIKE "%Stephen Daniel%"
SELECT T1.name , T1.artist , T1.isPromo FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid GROUP BY T2.uuid ORDER BY count(*) DESC LIMIT 1
SELECT count(*) , T1.name FROM cards AS T1 JOIN set_translations AS T2 ON T1.setCode = T2.setCode WHERE T2.language = 'zh-cn' GROUP BY T1.setCode HAVING count(*) > 0 UNION SELECT count(*) , 'Total' FROM cards WHERE setCode = 'Total'
SELECT count(*) FROM cards WHERE power = "∞"
SELECT borderColor FROM cards WHERE name = "Ancestor's Chosen"
SELECT text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Benalish Knight"
SELECT count(*) , 100.0 * count(*) / total() FROM cards WHERE bordercolor = "none"
SELECT count(*) , T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.isStorySpotlight AND T1.language = 'fr' GROUP BY T1.name HAVING count(*) > 1 UNION SELECT count(*) , T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.isStorySpotlight AND T1.language = 'fr' GROUP BY T1.name HAVING count(*) = 1 UNION SELECT count(*) , T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.isStorySpotlight AND T1.language = 'fr' GROUP BY T1.name HAVING count(*) < 1 UNION SELECT count(*) , T1.name FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.isStorySpotlight AND T1.language = 'fr' GROUP BY T1.name HAVING count(*) = 0 UNION SELECT count(*) , T1.name
SELECT count(*) FROM cards WHERE originaltype = "Summon - Angel" AND subtypes != "Angel"
SELECT id FROM cards WHERE duelDeck = 'a'
SELECT count(*) FROM cards WHERE bordercolor = "white" AND isreserved = 1
SELECT T1.name FROM cards AS T1 JOIN set_translations AS T2 ON T1.uuid = T2.uuid WHERE T1.type = 'Artifact' AND T1.colors = 'Black' INTERSECT SELECT T3.name FROM cards AS T3 JOIN set_translations AS T4 ON T3.uuid = T4.uuid WHERE T3.type = 'Artifact' AND T3.colors = 'Black' AND T4.language = 'foreign'
SELECT manaCost FROM cards WHERE layout = "normal" AND frameVersion = "2003" AND borderColor = "black" AND availability = "paper" INTERSECT SELECT manaCost FROM cards WHERE availability = "mtgo"
SELECT id FROM cards WHERE isStorySpotlight = 1 AND isTextless = 1 ORDER BY id
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = "pt-BR" AND T2.block = "Commander"
SELECT DISTINCT T1.type FROM cards AS T1 JOIN set_translations AS T2 ON T1.setcode = T2.setcode WHERE T2.language = "German"
SELECT count(*) FROM cards WHERE power = "?" AND text LIKE "%triggered ability%"
SELECT count(*) FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = "This is a triggered mana ability." AND T1.isPromo = 0
SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.type = "Creature" AND T1.layout = "normal" AND T1.borderColor = "black" AND T2.language = "fr" AND T1.artist = "Matthew D. Wilson"
SELECT T2.language FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T1.block = 'Ravnica' AND T1.totalSetSize = 180
SELECT count(*) FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.format = "Commander" AND T2.hasContentWarning = 0
SELECT count(*) , T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.power = "null" GROUP BY T1.name HAVING T1.name IN (SELECT T1.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.language = "fr") UNION SELECT count(*) , "100%" FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T1.power = "null" AND T2.language = "fr"
SELECT T1.language FROM foreign_data AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T2.multiverseid = 149934
SELECT count(*) FROM cards WHERE layout != "normal"
SELECT DISTINCT T1.language FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.name = 'Archenemy' AND T2.code = 'ARC'
SELECT language FROM foreign_data WHERE name = "A Pedra Fellwar"
SELECT faceConvertedManaCost FROM cards WHERE faceName = "Serra Angel" - SELECT faceConvertedManaCost FROM cards WHERE faceName = "Shrine Keeper"
SELECT T1.name FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setCode WHERE T2.name = "Ancestor's Chosen"
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.translation = "Ancestor's Chosen" AND T2.language = "ko"
SELECT count(*) FROM cards AS T1 JOIN set_translations AS T2 ON T1.setcode = T2.setcode JOIN foreign_data AS T3 ON T1.uuid = T3.uuid WHERE T2.language = "de" AND T3.name = "Adam Rex"
SELECT translation FROM set_translations WHERE setCode = "Eighth Edition" AND LANGUAGE = "simplified chinese"
SELECT T1.name FROM sets AS T1 JOIN cards AS T2 ON T1.code = T2.setCode WHERE T2.name = "Angel of Mercy" AND T1.isOnlineOnly = 1
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T2.block = "Ice Age" AND T1.language = "italian"
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code JOIN set_translations AS T3 ON T2.code = T3.setcode WHERE T3.language = 'en' AND T1.name = 'Adarkar Valkyrie' EXCEPT SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code JOIN set_translations AS T3 ON T2.code = T3.setcode WHERE T3.language = 'es' AND T1.name = 'Adarkar Valkyrie'
SELECT count(*) FROM set_translations AS T1 JOIN sets AS T2 ON T1.setCode = T2.code WHERE T1.language = "italian" AND T2.baseSetSize < 100
SELECT T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.name = 'Coldsnap' INTERSECT SELECT T3.name FROM cards AS T3 JOIN sets AS T4 ON T3.setcode = T4.code WHERE T4.name = 'Coldsnap' AND T3.artist = 'Jeremy Jarvis' UNION SELECT T3.name FROM cards AS T3 JOIN sets AS T4 ON T3.setcode = T4.code WHERE T4.name = 'Coldsnap' AND T3.artist = 'Aaron Miller' UNION SELECT T3.name FROM cards AS T3 JOIN sets AS T4 ON T3.setcode = T4.code WHERE T4.name = 'Coldsnap' AND T3.artist = 'Chippy'
SELECT count(*) FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T1.convertedmanacost > 5 AND T1.power = "?" AND T2.name = "Coldsnap"
SELECT T1.flavorText FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Ancestor's Chosen" AND T2.language = "italian"
SELECT T1.text FROM rulings AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T2.setcode = T3.code WHERE T3.name = 'Coldsnap' AND T1.language = 'italian'
SELECT T1.translation FROM set_translations AS T1 JOIN cards AS T2 ON T1.setCode = T2.setCode ORDER BY T2.convertedManaCost DESC LIMIT 1
SELECT count(*) , convertedManaCost FROM cards WHERE convertedManaCost = 7 AND setCode = "CS" GROUP BY convertedManaCost ORDER BY count(*) DESC LIMIT 1
SELECT count(*) , T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T2.name = 'Coldsnap' INTERSECT SELECT count(*) , T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T1.power = '4' INTERSECT SELECT count(*) , T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T1.power = '5' INTERSECT SELECT count(*) , T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T1.power = '6' INTERSECT SELECT count(*) , T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T1.power = '7' INTERSECT SELECT count(*) , T1.name FROM cards AS T1 JOIN sets AS T2 ON T1.setcode = T2.code WHERE T1.power = '8'
SELECT T1.format , T2.name FROM legalities AS T1 JOIN cards AS T2 ON T1.uuid = T2.uuid WHERE T1.status = 'banned' GROUP BY T1.format ORDER BY count(*) DESC LIMIT 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid WHERE T1.edhrecrank = 1
SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = 'HOR' INTERSECT SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = 'HOR' UNION SELECT T1.name , T2.format FROM cards AS T1 JOIN legalities AS T2 ON T1.uuid = T2.uuid JOIN sets AS T3 ON T3.code = 'HOR'
SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'ko' EXCEPT SELECT T1.name FROM sets AS T1 JOIN set_translations AS T2 ON T1.code = T2.setCode WHERE T2.language = 'ja'
SELECT T1.frameEffects , T2.name FROM cards AS T1 JOIN foreign_data AS T2 ON T1.uuid = T2.uuid WHERE T2.name = "Allen Williams" INTERSECT SELECT T1.name FROM cards AS T1 JOIN rulings AS T2 ON T1.uuid = T2.uuid WHERE T2.text = "This card is banned"
SELECT bond_type FROM bond GROUP BY bond_type ORDER BY count(*) DESC LIMIT 1
SELECT avg(count(*) ) FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id JOIN bond AS T3 ON T1.molecule_id = T3.molecule_id WHERE T3.bond_type = 'single'
SELECT avg(count(*) , T1.label) FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'single'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'triple' INTERSECT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'C'
SELECT count(*) , element FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE bond_type = 'double' GROUP BY element
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_id = 'TR004_8_9'
SELECT T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_type = 'double'
SELECT T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'H' GROUP BY T2.label ORDER BY count(*) DESC LIMIT 1
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label != 'carcinogenic' GROUP BY T1.element ORDER BY count(*) ASC LIMIT 1
SELECT T1.bond_type FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id JOIN atom AS T4 ON T2.atom_id2 = T4.atom_id WHERE T3.element = 'H' AND T4.element = 'H'
SELECT count(*) FROM atom WHERE element = 'I' INTERSECT SELECT count(*) FROM atom WHERE element = 'S'
SELECT count(*) / 100 FROM molecule WHERE label = 'carcinogenic' AND molecule_id NOT IN (SELECT molecule_id FROM atom WHERE element = 'F')
SELECT count(*) , 100.0 * count(*) / count(*) FROM bond WHERE bond_type = 'triple'
SELECT element FROM atom WHERE molecule_id = 'TR000' ORDER BY element
SELECT count(*) / 2.0 * 100 FROM bond WHERE molecule_id = 'TR008' AND bond_type = 'double'
SELECT count(*) / 100.0 * 100 FROM molecule WHERE label = 'carcinogenic'
SELECT sum(T1.atom_id) / 100.0 * 100 FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN molecule AS T3 ON T3.molecule_id = T1.molecule_id WHERE T3.label = 'TR206' AND T1.element = 'H'
SELECT T1.element , T2.label FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'toxicology' AND T1.molecule_id = 'TR060'
SELECT T1.bond_type , T2.label FROM bond AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = 'TR010' GROUP BY T1.bond_type ORDER BY count(*) DESC LIMIT 1
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id JOIN connected AS T3 ON T2.bond_id = T3.bond_id WHERE T2.bond_type = 'single' AND T3.atom_id < T3.atom_id2 ORDER BY T1.label LIMIT 3
SELECT count(*) FROM connected AS T1 JOIN bond AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T1.atom_id = T3.atom_id WHERE T3.atom_id = 12 AND T2.molecule_id = 'TR009'
SELECT T1.bond_type , T3.element , T3.element FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T2.atom_id2 = T3.atom_id AND T2.bond_id = 'TR001_6_9'
SELECT count(*) FROM connected WHERE atom_id = 19
SELECT T1.element FROM atom AS T1 JOIN molecule AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.label = "TR004"
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.atom_id BETWEEN 21 AND 25 AND T1.label = 'carcinogenic'
SELECT T1.bond_id FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'P' INTERSECT SELECT T1.bond_id FROM bond AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'N'
SELECT T1.label FROM molecule AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.bond_type = 'double' GROUP BY T1.molecule_id ORDER BY count(*) DESC LIMIT 1
SELECT avg(count(*) , T1.bond_id) FROM bond AS T1 JOIN connected AS T2 ON T1.bond_id = T2.bond_id JOIN atom AS T3 ON T2.atom_id = T3.atom_id WHERE T3.element = 'I'
SELECT element FROM atom WHERE atom_id NOT IN (SELECT atom_id FROM connected)
SELECT T1.atom_id FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_type = 'triple' AND T1.molecule_id = 'TR041'
SELECT element FROM atom WHERE molecule_id = 'TR144_8_19'
SELECT T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.atom_id = T2.atom_id WHERE T2.bond_type = 'triple'
SELECT count(*) / 100.0 FROM bond WHERE bond_type = 'single'
SELECT count(*) FROM atom WHERE element = 'P' OR element = 'Br' INTERSECT SELECT count(*) FROM connected AS T1 JOIN atom AS T2 ON T1.bond_id = T2.bond_id JOIN bond AS T3 ON T3.bond_id = T1.bond_id WHERE T3.bond_type = 'triple'
SELECT count(*) , T1.element FROM atom AS T1 JOIN bond AS T2 ON T1.molecule_id = T2.molecule_id WHERE T1.element = 'Cl' GROUP BY T2.molecule_id HAVING count(*) = 1
SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id JOIN bond AS T3 ON T2.bond_id = T3.bond_id WHERE T3.bond_id = 'TR001_10_11'
SELECT count(*) , element FROM atom WHERE molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic') AND element = 'Cl' GROUP BY element
SELECT count(*) FROM (SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = (SELECT atom_id FROM atom ORDER BY molecule_id ASC LIMIT 4) INTERSECT SELECT T1.element FROM atom AS T1 JOIN connected AS T2 ON T1.atom_id = T2.atom_id WHERE T2.atom_id2 = (SELECT atom_id FROM atom ORDER BY molecule_id ASC LIMIT 4) AND T1.molecule_id IN (SELECT molecule_id FROM molecule WHERE label = 'carcinogenic'))
SELECT count(*) , T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'H' AND T1.label = 'TR006'
SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id GROUP BY T1.molecule_id HAVING count(*) > 5 EXCEPT SELECT T1.label FROM molecule AS T1 JOIN atom AS T2 ON T1.molecule_id = T2.molecule_id WHERE T2.element = 'C'
SELECT count(*) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cds WHERE avgscrmath > 400 AND T2.virtual = 'Y'
SELECT cds FROM frpm GROUP BY cds HAVING sum(enrollment (k-12)) > 500
SELECT max(T1.Percent (%) Eligible Free (Ages 5-17)) FROM frpm AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T2.AvgScrRead > 0.3
SELECT T1.charternum , T2.avgscrwrite FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T2.avgscrwrite > 499 ORDER BY T2.avgscrwrite DESC
SELECT T1.school , T1.street , T1.streetabbr FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T2.enrollment(k-12) - T2.enrollment(ages 5-17) > 30
SELECT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T1.numge1500 >= 1500 INTERSECT SELECT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T1.avgscrread >= 0.1 INTERSECT SELECT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T1.avgscrmath >= 0.1 INTERSECT SELECT T1.sname FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T1.avgscrwrite >= 0.1
SELECT T1.fundingtype FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds GROUP BY T2.cds HAVING avg(T2.AvgScrMath) > 400 INTERSECT SELECT T1.fundingtype FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds GROUP BY T2.cds HAVING avg(T2.AvgScrMath) > 400 WHERE T1.county = "Riverside"
SELECT T1.school FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.county = "Monterey" AND T2.Free Meal Count (Ages 5-17) > 800
SELECT t1.sname , avg(t2.AvgScrWrite) , t1.charternum FROM schools AS t1 JOIN satscores AS t2 ON t1.cdscode = t2.cds WHERE t1.opendate > 1991 OR t1.closedate < 2000 GROUP BY t1.cdscode
SELECT T1.school , T1.DOCType FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.fundingtype = "Local" ORDER BY abs(T2.enrollment(k-12) - T2.enrollment(ages 5-17)) DESC LIMIT 10
SELECT Percent (%) Eligible Free (K-12) FROM frpm ORDER BY Enrollment (K-12) DESC LIMIT 10
SELECT T1.CountyName , T1.SchoolName , T1.Percent (%) Eligible Free (K-12) FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.NCESchool = 66 ORDER BY T1.Free Meal Count (K-12) DESC LIMIT 5
SELECT street , city , zip , state FROM schools ORDER BY gsoffered LIMIT 1
SELECT t1.admfname1 , t1.admlname1 FROM schools AS t1 JOIN satscores AS t2 ON t1.cdscode = t2.cds WHERE t2.numge1500 = 1 ORDER BY t2.enroll12 DESC LIMIT 1
SELECT avg(T1.NumTstTakr) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cdscode WHERE T2.city = 'Fresno' AND T2.opendate BETWEEN '1980-01-01' AND '1980-12-31'
SELECT T1.phone FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.county = 'Fresno' ORDER BY T2.AvgScrRead LIMIT 1
SELECT T1.school FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds WHERE T1.virtual = 'Y' ORDER BY T2.AvgScrRead DESC LIMIT 5
SELECT T1.sname , avg(T2.AvgScrWrite) FROM satscores AS T1 JOIN schools AS T2 ON T1.cds = T2.cds WHERE T2.AdmFName1 = "Ricci" AND T2.AdmLName1 = "Ulrich" GROUP BY T1.cds
SELECT T1.State FROM schools AS T1 JOIN satscores AS T2 ON T1.CDSCode = T2.cds WHERE T2.enroll12 = ( SELECT max(enroll12) FROM satscores)
SELECT count(*) FROM schools WHERE state = 'CA' AND county = 'Alameda' AND opendate LIKE "1980-%" AND district = "Elementary School District"
SELECT count(*) FROM schools WHERE county = "Orange" AND ncesschool = "Unified School District" / count(*) FROM schools WHERE county = "Orange" AND ncesschool = "Elementary School District"
SELECT T1.street FROM schools AS T1 JOIN satscores AS T2 ON T1.cdscode = T2.cds ORDER BY T2.AvgScrMath DESC LIMIT 7 OFFSET 0
SELECT count(*) FROM frpm WHERE countyname = "Los Angeles" AND percent(%) eligible free (k-12) < 0.18
SELECT T2.Enrollment (Ages 5-17) FROM schools AS T1 JOIN frpm AS T2 ON T1.CDSCode = T2.CDSCode WHERE T1.State = "State Special" AND T1.City = "Fremont" AND T2.Academic Year = "2014-15"
SELECT T1.school , T1.Percent (%) Eligible FRPM (Ages 5-17) FROM frpm AS T1 JOIN schools AS T2 ON T1.cdscode = T2.cdscode WHERE T2.county = "Los Angeles" AND T1.low grade = "Kindergarten" AND T1.high grade = "9th"
SELECT count(*) FROM schools WHERE county = "San Diego" AND virtual = 1 UNION SELECT count(*) FROM schools WHERE county = "Santa Barbara" AND virtual = 1 ORDER BY count(*) DESC LIMIT 1
SELECT GSoffered FROM schools ORDER BY LONGITUDE DESC LIMIT 1
SELECT count(*) , T1.city FROM schools AS T1 JOIN frpm AS T2 ON T1.cdscode = T2.cdscode WHERE T1.magnet = 1 AND T2.lowgrade = "K" AND T2.highgrade = "8" GROUP BY T1.city
SELECT T1.Percent (%) Eligible Free (K-12) , T1.DistrictCode FROM frpm AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.AdmFName1 = "Alusine"
SELECT T1.AdmEmail1 FROM admins AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.County = "San Bernardino" AND T2.City = "San Bernardino City Unified" AND T2.OpenDate >= "2009-01-01" AND T2.OpenDate <= "2010-12-31" AND T2.SchoolType = "Public Intermediate/Middle Schools" UNION SELECT T1.AdmEmail2 FROM admins AS T1 JOIN schools AS T2 ON T1.CDSCode = T2.CDSCode WHERE T2.County = "San Bernardino" AND T2.City = "San Bernardino City Unified" AND T2.OpenDate >= "2009-01-01" AND T2.OpenDate <= "2010-12-31" AND T2.SchoolType = "Unified Schools"
SELECT count(*) FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T2.type = 'issuance' AND T3.A2 = 'East Bohemia'
SELECT count(*) FROM ( SELECT district_id FROM client WHERE gender = 'F' GROUP BY district_id HAVING avg(T1.amount) BETWEEN 6000 AND 10000 )
SELECT count(*) FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN account AS T3 ON T2.account_id = T3.account_id JOIN district AS T4 ON T3.district_id = T4.district_id WHERE T1.gender = 'M' AND T4.A2 = 'North Bohemia' AND avg(T3.frequency) > 8000
SELECT max(T1.frequency) - min(T1.frequency) FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'F'
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id GROUP BY T1.account_id ORDER BY avg(T2.birth_date) LIMIT 1
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.date LIKE "1997-%" ORDER BY T2.amount LIMIT 1 UNION SELECT T1.account_id FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.type = "weekly issuance statement"
SELECT T1.account_id FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id WHERE T2.duration > 12 GROUP BY T1.account_id ORDER BY sum(T2.amount) DESC LIMIT 1 INTERSECT SELECT account_id FROM account WHERE date = '1993-01-01'
SELECT count(*) FROM client WHERE gender = 'F' AND birth_date > '1950' AND district_id = (SELECT district_id FROM district WHERE A2 = 'Sokolov')
SELECT t1.district_id FROM district AS t1 JOIN client AS t2 ON t1.district_id = t2.district_id WHERE t2.gender = 'F' AND t2.birth_date = "1976-01-29"
SELECT count(*) , district_id FROM client WHERE gender = 'M' GROUP BY district_id ORDER BY count(*) DESC LIMIT 1 UNION SELECT count(*) , district_id FROM client WHERE gender = 'F' GROUP BY district_id ORDER BY count(*) DESC LIMIT 1 SELECT 100 * count(*) / sum(count(*)) FROM (SELECT count(*) , district_id FROM client WHERE gender = 'M' GROUP BY district_id ORDER BY count(*) DESC LIMIT 1 UNION SELECT count(*) , district_id FROM client WHERE gender = 'F' GROUP BY district_id ORDER BY count(*) DESC LIMIT 1) WHERE district_id = (SELECT district_id FROM district ORDER BY A8 DESC LIMIT 1)
SELECT T1.gender , T1.birth_date , T2.client_id , T3.account_id , T4.balance FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN loan AS T3 ON T2.account_id = T3.account_id JOIN trans AS T4 ON T2.account_id = T4.account_id WHERE T3.date = '1993-7-5' AND T3.status = 'Approved' INTERSECT SELECT T1.gender , T1.birth_date , T2.client_id , T3.account_id , T4.balance FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN loan AS T3 ON T2.account_id = T3.account_id JOIN trans AS T4 ON T2.account_id = T4.account_id WHERE T4.date = '1993-3-22' INTERSECT SELECT T1.gender , T1.birth_date , T2.client_id , T3.account_id , T4.balance FROM client AS T1
SELECT sum(amount) / sum(payments) FROM loan WHERE status = 'Paid'
SELECT count(*) , 100.0 * sum(T1.status = 'Yes') / count(*) FROM loan AS T1 JOIN account AS T2 ON T1.account_id = T2.account_id WHERE T1.amount < 100000
SELECT T1.district_id , T1.A8 FROM district AS T1 JOIN loan AS T2 ON T1.district_id = T2.account_id WHERE T2.status = 'Yes' INTERSECT SELECT T1.district_id , T1.A8 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'Female'
SELECT district_id FROM client WHERE gender = 'F' GROUP BY district_id ORDER BY count(*) DESC LIMIT 9
SELECT count(*) FROM account AS T1 JOIN loan AS T2 ON T1.account_id = T2.account_id JOIN card AS T3 ON T1.account_id = T3.account_id WHERE T3.issued >= "1995-01-01" AND T3.issued <= "1997-12-31" AND T2.amount >= 250000 AND T1.frequency = "Monthly"
SELECT T1.district_id , T2.amount FROM district AS T1 JOIN trans AS T2 ON T1.district_id = T2.account_id WHERE T2.date LIKE "1996-01-%" AND T2.type = 'Withdrawal' GROUP BY T1.district_id ORDER BY sum(T2.amount) DESC LIMIT 10
SELECT count(*) FROM account AS T1 JOIN disp AS T2 ON T1.account_id = T2.account_id JOIN client AS T3 ON T2.client_id = T3.client_id JOIN district AS T4 ON T4.district_id = T3.district_id WHERE T4.A2 = "Branch" AND T1.frequency = "running"
SELECT count(*) FROM client WHERE gender = 'M' AND district_id = (SELECT district_id FROM district WHERE A8 = 1995 ORDER BY count(*) DESC LIMIT 2)
SELECT T1.account_id FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id WHERE T2.type = 'Credit' AND T2.amount < (SELECT avg(amount) FROM trans WHERE date LIKE "1998%")
SELECT T1.type FROM card AS T1 JOIN disp AS T2 ON T1.disp_id = T2.disp_id JOIN account AS T3 ON T2.account_id = T3.account_id JOIN district AS T4 ON T3.district_id = T4.district_id GROUP BY T3.district_id HAVING avg(T4.A8) > 8000 AND avg(T4.A8) < 9000
SELECT avg(A8) FROM district WHERE A2 = 1995 AND A8 > 4000 INTERSECT SELECT T1.district_id FROM district AS T1 JOIN account AS T2 ON T1.district_id = T2.district_id WHERE T2.date >= "1997"
SELECT T1.amount FROM order AS T1 JOIN client AS T2 ON T1.account_to = T2.client_id WHERE T2.client_id = 3356 AND T1.k_symbol = 'Cash'
SELECT avg(T1.A9) FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id JOIN disp AS T3 ON T3.client_id = T2.client_id WHERE T1.A9 > 10000 GROUP BY T2.gender ORDER BY count(*) DESC LIMIT 1
SELECT T1.A10 , T1.A11 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'male' AND T1.A9 = 1996 INTERSECT SELECT T1.A10 , T1.A11 FROM district AS T1 JOIN client AS T2 ON T1.district_id = T2.district_id WHERE T2.gender = 'male' AND T1.A9 = 1997
SELECT T1.frequency , sum(T2.amount) FROM account AS T1 JOIN order AS T2 ON T1.account_id = T2.account_id WHERE T1.account_id = 3 GROUP BY T1.account_id
SELECT count(*) , 100.0 * count(*) / count(*) FROM client AS T1 JOIN disp AS T2 ON T1.client_id = T2.client_id JOIN account AS T3 ON T2.account_id = T3.account_id WHERE T3.frequency = "Weekly" AND T1.gender = "Male"
SELECT T1.account_id FROM account AS T1 JOIN client AS T2 ON T1.disp_id = T2.client_id WHERE T2.gender = 'F' ORDER BY T2.birth_date DESC LIMIT 1
SELECT avg(amount) FROM loan WHERE status = 'On running contract'
SELECT T1.client_id , T1.gender , T1.birth_date FROM client AS T1 JOIN card AS T2 ON T1.client_id = T2.client_id WHERE T2.type = 'Credit' INTERSECT SELECT T1.client_id , T1.gender , T1.birth_date FROM client AS T1 JOIN loan AS T2 ON T1.client_id = T2.client_id
SELECT T1.account_id , T3.A2 , T3.A15 FROM account AS T1 JOIN trans AS T2 ON T1.account_id = T2.account_id JOIN district AS T3 ON T1.district_id = T3.district_id WHERE T2.date > '1993-01-01'
SELECT T1.account_id , T1.frequency FROM account AS T1 JOIN district AS T2 ON T1.district_id = T2.district_id WHERE T2.A2 = 'east Bohemia' AND T1.date BETWEEN '1995-01-01' AND '2000-12-31'
