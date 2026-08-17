SELECT count(*) FROM club
SELECT count(*) FROM club
SELECT Name FROM club ORDER BY Name ASC
SELECT Name FROM club ORDER BY Name
SELECT Manager, Captain FROM club
SELECT Manager, Captain FROM club
SELECT Name FROM club WHERE Manufacturer != "Nike"
SELECT Name FROM club WHERE Manufacturer != 'Nike'
SELECT "Name" FROM player ORDER BY "Wins_count" ASC
SELECT T1.Name FROM player AS T1 JOIN club AS T2 ON T1.Club_ID = T2.Club_ID ORDER BY T1.Wins_count
SELECT T1.Name FROM player AS T1 JOIN club AS T2 ON T1.Club_ID = T2.Club_ID ORDER BY T1.Earnings DESC LIMIT 1
SELECT T1.Name FROM player AS T1 JOIN club AS T2 ON T1.Club_ID = T2.Club_ID ORDER BY T1.Earnings DESC LIMIT 1
SELECT DISTINCT T1.Country FROM player AS T1 WHERE T1.Earnings > 1200000
SELECT Country FROM player WHERE Earnings > 1200000
SELECT T1.Country FROM player AS T1 JOIN club AS T2 ON T1.Club_ID = T2.Club_ID WHERE T1.Wins_count > 2 ORDER BY T1.Earnings DESC LIMIT 1
SELECT T1.Country FROM player AS T1 JOIN club AS T2 ON T1.Club_ID = T2.Club_ID WHERE T1.Wins_count > 2 ORDER BY T1.Earnings DESC LIMIT 1
SELECT T1.Name, T2.Name FROM player AS T1 JOIN club AS T2 ON T1.Club_ID = T2.Club_ID
SELECT player.Name, club.Name FROM player INNER JOIN club ON player.Club_ID = club.Club_ID
SELECT DISTINCT T1.Name FROM club AS T1 JOIN player AS T2 ON T1.Club_ID = T2.Club_ID WHERE T2.Wins_count > 2
SELECT DISTINCT club.Name FROM club JOIN player ON club.Club_ID = player.Club_ID WHERE player.Wins_count > 2
SELECT T1.Name FROM player AS T1 JOIN club AS T2 ON T1.Club_ID = T2.Club_ID WHERE T2.Manager = "Sam Allardyce"
SELECT T1.Name FROM player AS T1 JOIN club AS T2 ON T1.Club_ID = T2.Club_ID WHERE T2.Manager = "Sam Allardyce"
SELECT T1.Name FROM club AS T1 JOIN player AS T2 ON T1.Club_ID = T2.Club_ID GROUP BY T1.Club_ID ORDER BY AVG(T2.Earnings) DESC
SELECT Name FROM club ORDER BY (SELECT AVG(Earnings) FROM player WHERE player.Club_ID = club.Club_ID) DESC
SELECT Manufacturer, COUNT(Club_ID) FROM club GROUP BY Manufacturer
SELECT Manufacturer, COUNT(Club_ID) FROM club GROUP BY Manufacturer
SELECT Manufacturer FROM club GROUP BY Manufacturer ORDER BY COUNT(*) DESC LIMIT 1
SELECT Manufacturer FROM club GROUP BY Manufacturer ORDER BY COUNT(*) DESC LIMIT 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(*) > 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(*) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(*) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(*) > 1
SELECT Name FROM club WHERE Club_ID NOT IN (SELECT Club_ID FROM player)
SELECT Name FROM club WHERE Club_ID NOT IN (SELECT Club_ID FROM player)
SELECT T1.Country FROM player AS T1 WHERE T1.Earnings > 1400000 OR T1.Earnings < 1100000
SELECT DISTINCT Country FROM player WHERE Earnings > 1400000 AND EXISTS (SELECT 1 FROM player WHERE Earnings < 1100000 AND Player_ID != ?)
SELECT COUNT(DISTINCT Country) FROM player
SELECT DISTINCT T1.Country FROM player AS T1
SELECT Earnings FROM player WHERE Country IN ("Australia", "Zimbabwe")
SELECT Earnings FROM player WHERE Country IN ('Australia', 'Zimbabwe')
SELECT C.customer_id, C.customer_first_name, C.customer_last_name FROM Customers AS C JOIN Orders AS O ON C.customer_id = O.customer_id GROUP BY C.customer_id HAVING COUNT(O.order_id) > 2 AND COUNT(O.order_id) >= 3
SELECT C.customer_id, C.customer_first_name, C.customer_last_name FROM Customers AS C JOIN Orders AS O ON C.customer_id = O.customer_id GROUP BY C.customer_id HAVING COUNT(O.order_id) > 2 AND COUNT(O.order_id) >= 3
SELECT O.order_id, O.order_status_code, count(OI.order_item_id) AS number_of_products FROM Orders AS O JOIN Order_Items AS OI ON O.order_id = OI.order_id GROUP BY O.order_id, O.order_status_code
SELECT COUNT(order_item_id), Orders.order_status_code, Orders.order_id FROM Orders JOIN Order_Items ON Orders.order_id = Order_Items.order_id GROUP BY Orders.order_id
SELECT date_order_placed FROM Orders WHERE date_order_placed = '00:00:00' OR date_order_placed = '01:00:00' OR date_order_placed = '02:00:00' OR date_order_placed = '03:00:00' OR date_order_placed = '04:00:00' OR date_order_placed = '05:00:00' OR date_order_placed = '06:00:00' OR date_order_placed = '07:00:00' OR date_order_placed = '08:00:00' OR date_order_placed = '09:00:00' OR date_order_placed = '10:00:00' OR date_order_placed = '11:00:00' OR date_order_placed = '12:00:00' OR date_order_placed = '13:00:00' OR date_order_placed =
SELECT date_order_placed FROM Orders ORDER BY date_order_placed UNION ALL SELECT date_order_placed FROM Orders WHERE order_id IN ( SELECT order_id FROM Order_Items GROUP BY order_id HAVING count(*) > 1 )
SELECT T1.customer_first_name, T1.customer_middle_initial, T1.customer_last_name FROM Customers AS T1 WHERE T1.customer_id NOT IN (SELECT customer_id FROM Orders)
SELECT C.customer_first_name, C.customer_last_name, C.customer_middle_initial FROM Customers AS C JOIN Customer_Payment_Methods AS CPM ON C.customer_id = CPM.customer_id WHERE C.customer_id NOT IN (SELECT customer_id FROM Orders)
SELECT product_id, product_name, product_price, product_color FROM Products WHERE product_id NOT IN (SELECT product_id FROM Order_Items GROUP BY product_id HAVING COUNT(*) >= 2)
SELECT T1.product_id, T1.product_name, T1.product_price, T1.product_color FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id GROUP BY T1.product_id HAVING count(T2.order_id) < 2
SELECT O.order_id, O.date_order_placed FROM Orders AS O JOIN Order_Items AS OI ON O.order_id = OI.order_id GROUP BY O.order_id HAVING count(OI.order_item_id) >= 2
SELECT O.order_id, O.date_order_placed FROM "Orders" AS O JOIN Order_Items AS OI ON O.order_id = OI.order_id GROUP BY O.order_id HAVING COUNT(OI.order_item_id) >= 2
SELECT T1.product_id, T1.product_name, T1.product_price FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id GROUP BY T1.product_id ORDER BY COUNT(T2.order_id) DESC LIMIT 1
SELECT T1.product_id, T1.product_name, T1.product_price FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id GROUP BY T1.product_id ORDER BY COUNT(T2.order_item_id) DESC LIMIT 1
SELECT order_id, SUM(product_price) FROM Orders AS o JOIN Order_Items AS oi ON o.order_id = oi.order_id JOIN Products AS p ON oi.product_id = p.product_id GROUP BY order_id ORDER BY SUM(product_price) ASC LIMIT 1
SELECT order_id, SUM(product_price) FROM Orders JOIN Order_Items ON Orders.customer_id = Order_Items.order_id GROUP BY order_id ORDER BY SUM(product_price) LIMIT 1
SELECT payment_method_code FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT payment_method_code FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.gender_code, COUNT(DISTINCT p.product_id) AS number_of_products FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(DISTINCT p.product_id) AS num_products_bought FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.gender_code
SELECT gender_code, count(*) FROM Customers GROUP BY gender_code
SELECT gender_code, count(*) FROM Customers GROUP BY gender_code
SELECT DISTINCT C.customer_first_name, C.customer_middle_initial, C.customer_last_name, CPM.payment_method_code FROM Customers AS C JOIN Customer_Payment_Methods AS CPM ON C.customer_id = CPM.customer_id
SELECT C.customer_first_name, C.customer_middle_initial, C.customer_last_name, COALESCE(CPM.payment_method_code, 'N/A') FROM Customers AS C LEFT JOIN Customer_Payment_Methods AS CPM ON C.customer_id = CPM.customer_id
SELECT i."invoice_status_code", i."invoice_date", s."shipment_date" FROM Invoices AS i JOIN Shipments AS s ON i."invoice_number" = s."invoice_number"
SELECT invoice_status_code, invoice_date, shipment_date FROM Invoices JOIN Shipments ON Invoices.invoice_number = Shipments.invoice_number
SELECT P.product_name, S.shipment_date FROM Products AS P JOIN Order_Items AS OI ON P.product_id = OI.product_id JOIN Shipments AS S ON OI.order_id = S.order_id
SELECT T1.product_name FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id JOIN Shipments AS T3 ON T2.order_id = T3.order_id
SELECT T1.order_item_status_code, T2.shipment_tracking_number FROM Order_Items AS T1 INNER JOIN Shipments AS T2 ON T1.order_id = T2.order_id
SELECT OI.order_item_status_code, S.shipment_tracking_number FROM Order_Items AS OI JOIN Shipments AS S ON OI.order_id = S.order_id AND OI.order_item_id = S.shipment_id
SELECT T1.product_name, T1.product_color FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id JOIN Shipments AS T3 ON T2.order_id = T3.order_id
SELECT T1.product_name, T1.product_color FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id JOIN Shipments AS T3 ON T2.order_id = T3.order_id
SELECT DISTINCT T1.product_name, T1.product_price, T1.product_description FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id JOIN Orders AS T3 ON T2.order_id = T3.order_id JOIN Customers AS T4 ON T3.customer_id = T4.customer_id WHERE T4.gender_code = 'F'
SELECT T1.product_name, T1.product_price, T1.product_description FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id JOIN Orders AS T3 ON T2.order_id = T3.order_id JOIN Customers AS T4 ON T3.customer_id = T4.customer_id WHERE T4.gender_code = 'F'
SELECT DISTINCT i.invoice_status_code FROM Invoices i JOIN Orders o ON i.invoice_number = o.order_id WHERE NOT EXISTS (SELECT 1 FROM Shipments s WHERE s.invoice_number = i.invoice_number)
SELECT DISTINCT i.invoice_status_code FROM Invoices i JOIN Orders o ON i.invoice_number = o.order_id WHERE i.invoice_status_code != 'shipped'
SELECT O.order_id, O.date_order_placed, SUM(P.product_price) AS total_cost FROM "Orders" AS O JOIN "Order_Items" AS OI ON O.order_id = OI.order_id JOIN "Products" AS P ON OI.product_id = P.product_id GROUP BY O.order_id, O.date_order_placed
SELECT O.order_id, O.date_order_placed, SUM(P.product_price) AS total_amount_paid FROM "Orders" AS O JOIN Order_Items AS OI ON O.order_id = OI.order_id JOIN Products AS P ON OI.product_id = P.product_id GROUP BY O.order_id, O.date_order_placed
SELECT count(customer_id) FROM Customers
SELECT count(DISTINCT customer_id) FROM Orders
SELECT COUNT(DISTINCT order_item_status_code) FROM Order_Items
SELECT DISTINCT order_item_status_code FROM Order_Items
SELECT DISTINCT payment_method_code FROM Customer_Payment_Methods
SELECT DISTINCT payment_method_code FROM Customer_Payment_Methods
SELECT "login_name", "login_password" FROM Customers WHERE "phone_number" LIKE '+12%'
SELECT "login_name", "login_password" FROM Customers WHERE "phone_number" LIKE '+12%'
SELECT product_size FROM Products WHERE product_name LIKE '%Dell%'
SELECT product_size FROM Products WHERE product_name LIKE '%Dell%'
SELECT product_price, product_size FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT product_price, product_size FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT count(*) FROM Products WHERE product_id NOT IN ( SELECT product_id FROM Order_Items )
SELECT COUNT(product_id) FROM Products WHERE product_id NOT IN (SELECT product_id FROM Order_Items)
SELECT count(*) FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Customer_Payment_Methods)
SELECT COUNT(customer_id) FROM Customers WHERE customer_id NOT IN ( SELECT customer_id FROM Customer_Payment_Methods )
SELECT "order_status_code", "date_order_placed" FROM "Orders"
SELECT "order_status_code", "date_order_placed" FROM "Orders"
SELECT address_line_1, town_city, county FROM Customers WHERE country = 'USA'
SELECT DISTINCT "address_line_1", "town_city", "county" FROM Customers WHERE country = 'United States'
SELECT C.customer_first_name, P.product_name FROM Customers AS C JOIN Orders AS O ON C.customer_id = O.customer_id JOIN Order_Items AS OI ON O.order_id = OI.order_id JOIN Products AS P ON OI.product_id = P.product_id
SELECT C.customer_first_name, P.product_name FROM Customers AS C JOIN Orders AS O ON C.customer_id = O.customer_id JOIN Order_Items AS OI ON O.order_id = OI.order_id JOIN Products AS P ON OI.product_id = P.product_id
SELECT COUNT(DISTINCT shipment_id) FROM Shipment_Items
SELECT COUNT(DISTINCT product_id) FROM Order_Items AS oi JOIN Shipments AS s ON oi.order_item_id = s.order_item_id
SELECT avg(product_price) FROM Products
SELECT avg(product_price) FROM Products
SELECT avg(product_price) FROM Products WHERE product_id IN (SELECT product_id FROM Order_Items)
SELECT avg(product_price) FROM Products AS p JOIN Order_Items AS oi ON p.product_id = oi.product_id
SELECT customer_id, email_address, town_city, county FROM Customers WHERE gender_code IN ( SELECT gender_code FROM Customers GROUP BY gender_code ORDER BY COUNT(*) LIMIT 1 )
SELECT C.email_address, C.town_city, C.county FROM Customers AS C JOIN Orders AS O ON C.customer_id = O.customer_id GROUP BY C.customer_id ORDER BY COUNT(O.order_id) DESC LIMIT 1
SELECT O.date_order_placed FROM Orders AS O JOIN Customer_Payment_Methods AS CPM ON O.customer_id = CPM.customer_id GROUP BY O.customer_id HAVING COUNT(CPM.payment_method_code) >= 2
SELECT T1.date_order_placed FROM Orders AS T1 JOIN Customer_Payment_Methods AS T2 ON T1.customer_id = T2.customer_id GROUP BY T1.customer_id HAVING COUNT(T2.payment_method_code) >= 2
SELECT DISTINCT order_status_code FROM Orders ORDER BY count(order_id) ASC LIMIT 2 OFFSET 1
SELECT DISTINCT order_status_code FROM Orders ORDER BY count(order_id) LIMIT 1
SELECT T1.product_id, T1.product_description FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id GROUP BY T1.product_id HAVING COUNT(T2.order_item_id) > 3
SELECT Products.product_id, Products.product_description FROM Products INNER JOIN Order_Items ON Products.product_id = Order_Items.product_id GROUP BY Products.product_id HAVING COUNT(Order_Items.order_item_id) > 3
SELECT Invoices.invoice_date, Invoices.invoice_number FROM Invoices JOIN Shipments ON Invoices.invoice_number = Shipments.invoice_number GROUP BY Invoices.invoice_number HAVING COUNT(Shipments.shipment_id) >= 2
SELECT Invoice_number, date_invoice FROM "Invoices" WHERE invoice_number IN ( SELECT invoice_number FROM Shipments GROUP BY invoice_number HAVING COUNT(*) >= 2 )
SELECT shipment_tracking_number, shipment_date FROM Shipments
SELECT shipment_tracking_number, shipment_date FROM Shipments
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT Name FROM director WHERE Age > (SELECT AVG(Age) FROM director)
SELECT Name FROM director ORDER BY Age DESC LIMIT 1
SELECT count(*) FROM channel WHERE Internet LIKE '%bbc%'
SELECT DISTINCT COUNT(DISTINCT Digital_terrestrial_channel) FROM channel
SELECT "Title" FROM "program" ORDER BY "Start_Year" DESC
SELECT d.Name FROM director AS d JOIN program AS p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID ORDER BY COUNT(p.Program_ID) DESC LIMIT 1
SELECT T1.Name, T1.Age FROM director AS T1 JOIN program AS T2 ON T1.Director_ID = T2.Director_ID GROUP BY T1.Director_ID ORDER BY COUNT(T2.Program_ID) DESC LIMIT 1
SELECT Title FROM program ORDER BY Start_Year DESC LIMIT 1
SELECT c.Name, c.Internet FROM channel AS c JOIN program AS p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID HAVING COUNT(p.Program_ID) > 1
SELECT c.Name, COUNT(p.Program_ID) AS Number_of_Programs FROM channel AS c JOIN program AS p ON c.Channel_ID = p.Channel_ID GROUP BY c.Name
SELECT count(*) FROM channel WHERE Channel_ID NOT IN (SELECT Channel_ID FROM program)
SELECT T1.Name FROM director AS T1 INNER JOIN program AS T2 ON T1.Director_ID = T2.Director_ID WHERE T2.Title = 'Dracula'
SELECT c.Name, c.Internet FROM channel c JOIN director_admin da ON c.Channel_ID = da.Channel_ID GROUP BY c.Channel_ID ORDER BY COUNT(da.Director_ID) DESC LIMIT 1
SELECT Name FROM director WHERE Age BETWEEN 30 AND 60
SELECT DISTINCT c.Name FROM channel AS c JOIN director_admin AS da ON c.Channel_ID = da.Channel_ID JOIN director AS d ON da.Director_ID = d.Director_ID WHERE d.Age < 40 OR d.Age > 60
SELECT Channel_ID, Name FROM channel WHERE Channel_ID NOT IN (SELECT Channel_ID FROM director_admin WHERE Director_ID = (SELECT Director_ID FROM director WHERE Name = 'Hank Baskett'))
SELECT COUNT(Radio_ID) FROM radio
SELECT T1.Transmitter FROM radio AS T1 ORDER BY T1.ERP_kW
SELECT "tv_show_name", "Original_Airdate" FROM "tv_show"
SELECT Station_name FROM city_channel WHERE Affiliation != "ABC"
SELECT Radio_ID FROM radio WHERE ERP_kW > 150 OR ERP_kW < 30
SELECT T1.Transmitter FROM radio AS T1 ORDER BY T1.ERP_kW DESC LIMIT 1
SELECT avg(ERP_kW) FROM radio
SELECT "Affiliation", count(*) FROM city_channel GROUP BY "Affiliation"
SELECT Affiliation FROM city_channel GROUP BY Affiliation ORDER BY COUNT(*) DESC LIMIT 1
SELECT Affiliation FROM city_channel GROUP BY Affiliation HAVING COUNT(*) > 3
SELECT "City", "Station_name" FROM city_channel ORDER BY "Station_name" ASC
SELECT T1.Transmitter, T2.City FROM radio AS T1 JOIN city_channel_radio AS T3 ON T1.Radio_ID = T3.Radio_ID JOIN city_channel AS T2 ON T3.City_channel_ID = T2.ID
SELECT T1.Transmitter, T2.Station_name FROM radio AS T1 JOIN city_channel_radio AS T3 ON T1.Radio_ID = T3.Radio_ID JOIN city_channel AS T2 ON T3.City_channel_ID = T2.ID ORDER BY T1.ERP_kW DESC
SELECT T1.Transmitter, COUNT(T2.City_channel_ID) FROM radio AS T1 INNER JOIN city_channel_radio AS T2 ON T1.Radio_ID = T2.Radio_ID GROUP BY T1.Transmitter
SELECT DISTINCT Transmitter FROM radio WHERE City_channel_ID IS NULL
SELECT T1.Model FROM vehicle AS T1 INNER JOIN vehicle_driver AS T2 ON T1.Vehicle_ID = T2.Vehicle_ID WHERE T1.Top_Speed = ( SELECT MAX(Top_Speed) FROM vehicle WHERE Power > 6000 ) AND T1.Power > 6000
SELECT T1.Model FROM vehicle AS T1 JOIN vehicle_driver AS T2 ON T1.Vehicle_ID = T2.Vehicle_ID WHERE T1.Power > 6000 ORDER BY T1.Top_Speed DESC LIMIT 1
SELECT T1.Name FROM driver AS T1 WHERE T1.Citizenship = 'United States'
SELECT Name FROM driver WHERE Citizenship = 'United States'
SELECT Driver_ID FROM vehicle_driver GROUP BY Driver_ID ORDER BY COUNT(Vehicle_ID) LIMIT 1
SELECT Driver_ID, COUNT(Vehicle_ID) FROM vehicle_driver GROUP BY Driver_ID ORDER BY COUNT(Vehicle_ID) DESC LIMIT 1
SELECT max(Power), avg(Power) FROM vehicle WHERE Builder = 'Zhuzhou'
SELECT max(Power), avg(Power) FROM vehicle WHERE Builder = "Zhuzhou"
SELECT Vehicle_ID FROM vehicle_driver GROUP BY Vehicle_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT Vehicle_ID FROM vehicle_driver GROUP BY Vehicle_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT "Top_Speed", "Power" FROM vehicle WHERE "Build_Year" = "1996"
SELECT "Top_Speed", "Power" FROM vehicle WHERE "Build_Year" = '1996'
SELECT "Build_Year", "Model", "Builder" FROM vehicle
SELECT "Build_Year", "Model", "Builder" FROM vehicle
SELECT count("Driver_ID") FROM vehicle_driver WHERE "Vehicle_ID" IN (SELECT Vehicle_ID FROM vehicle WHERE Build_Year = '2012')
SELECT count(DISTINCT Driver_ID) FROM vehicle_driver WHERE strftime('%Y', Build_Year) = '2012'
SELECT count(*) FROM driver WHERE Racing_Series = 'NASCAR'
SELECT count(*) FROM driver WHERE Racing_Series = 'NASCAR'
SELECT avg(Top_Speed) FROM vehicle
SELECT avg(Top_Speed) FROM vehicle
SELECT DISTINCT Driver_ID FROM vehicle_driver WHERE Vehicle_ID IN (SELECT Vehicle_ID FROM vehicle WHERE Power > 5000) JOIN driver ON vehicle_driver.Driver_ID = driver.Driver_ID
SELECT T1.Name FROM driver AS T1 JOIN vehicle_driver AS T2 ON T1.Driver_ID = T2.Driver_ID JOIN vehicle AS T3 ON T2.Vehicle_ID = T3.Vehicle_ID WHERE T3.Power > 5000
SELECT Model FROM vehicle WHERE Total_Production > '100' OR Top_Speed > 150
SELECT T1.Model FROM vehicle AS T1 WHERE T1.Total_Production > 100 OR T1.Top_Speed > 150
SELECT "Model", "Build_Year" FROM vehicle WHERE "Model" LIKE '%DJ%'
SELECT Model, Build_Year FROM vehicle WHERE Model LIKE '%DJ%'
SELECT Model FROM vehicle WHERE Vehicle_ID NOT IN (SELECT Vehicle_ID FROM vehicle_driver)
SELECT T1."Model" FROM vehicle T1 WHERE T1."Vehicle_ID" not in (select "Vehicle_ID" from vehicle_driver)
SELECT T1.Vehicle_ID, T1.Model FROM vehicle AS T1 JOIN vehicle_driver AS T2 ON T1.Vehicle_ID = T2.Vehicle_ID GROUP BY T1.Vehicle_ID, T1.Model HAVING COUNT(T2.Driver_ID) >= 2 OR T1.Builder = 'Ziyang'
SELECT v.Vehicle_ID, v.Model FROM vehicle AS v JOIN vehicle_driver AS vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID, v.Model HAVING COUNT(vd.Driver_ID) = 2 OR v.Builder = 'Ziyang'
SELECT T1.Vehicle_ID, T1.Model FROM vehicle AS T1 JOIN vehicle_driver AS T2 ON T1.Vehicle_ID = T2.Vehicle_ID WHERE T2.Driver_ID IN (SELECT Driver_ID FROM driver WHERE Name = 'Jeff Gordon') OR EXISTS (SELECT 1 FROM vehicle_driver AS T3 WHERE T1.Vehicle_ID = T3.Vehicle_ID AND T3.Driver_ID IN (SELECT Driver_ID FROM driver WHERE Name = 'Jeff Gordon'))
SELECT T1.Vehicle_ID, T1.Model FROM vehicle AS T1 JOIN vehicle_driver AS T2 ON T1.Vehicle_ID = T2.Vehicle_ID WHERE T2.Driver_ID IN (SELECT Driver_ID FROM driver WHERE Name = 'Jeff Gordon')
SELECT count(*) FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT COUNT(*) FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT name FROM driver ORDER BY name
SELECT name FROM driver ORDER BY name
SELECT "Racing_Series", COUNT(Driver_ID) FROM driver GROUP BY "Racing_Series"
SELECT Racing_Series, COUNT(Driver_ID) FROM driver GROUP BY Racing_Series
SELECT T1.Name, T1.Citizenship FROM driver AS T1 JOIN vehicle_driver AS T2 ON T1.Driver_ID = T2.Driver_ID JOIN vehicle AS T3 ON T2.Vehicle_ID = T3.Vehicle_ID WHERE T3.Model = 'DJ1'
SELECT T1.Name, T1.Citizenship FROM driver AS T1 JOIN vehicle_driver AS T2 ON T1.Driver_ID = T2.Driver_ID JOIN vehicle AS T3 ON T2.Vehicle_ID = T3.Vehicle_ID WHERE T3.Model = 'DJ1'
SELECT COUNT(Driver_ID) FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM vehicle_driver)
SELECT COUNT(Driver_ID) FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM vehicle_driver)
SELECT count(*) FROM Exams
SELECT count(*) FROM Exams
SELECT DISTINCT Subject_Code FROM Exams ORDER BY Subject_Code
SELECT DISTINCT Subject_Code FROM Exams ORDER BY Subject_Code
SELECT Exam_Name FROM Exams WHERE Subject_Code != "Database"
SELECT Exam_Date, Exam_Name FROM Exams WHERE Subject_Code != "Database"
SELECT Exam_Date FROM Exams WHERE Subject_Code LIKE '%data%' ORDER BY Exam_Date DESC
SELECT Exam_Date FROM Exams WHERE Subject_Code LIKE '%data%' ORDER BY Exam_Date DESC
SELECT Type_of_Question_Code, COUNT(*) AS question_count FROM Questions GROUP BY Type_of_Question_Code
SELECT Type_of_Question_Code, COUNT(*) FROM Questions GROUP BY Type_of_Question_Code
SELECT DISTINCT T1.Student_Answer_Text FROM Student_Assessments AS T1 JOIN Students AS T2 ON T1.Student_Answer_ID = T2.Student_Answer_ID WHERE T1.Assessment = 'Normal'
SELECT DISTINCT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal'
SELECT COUNT(DISTINCT Comments) FROM Student_Answers
SELECT COUNT(DISTINCT Comments) FROM Student_Answers
SELECT Student_Answer_Text FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY COUNT(Student_Answer_ID) DESC
SELECT Student_Answer_Text FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY COUNT(Student_Answer_Text) DESC
SELECT Students.First_Name, Student_Answers.Date_of_Answer FROM Students JOIN Student_Answers ON Students.Student_ID = Student_Answers.Student_ID
SELECT S.First_Name, SA.Date_of_Answer FROM Students AS S JOIN Student_Answers AS SA ON S.Student_ID = SA.Student_ID
SELECT Students.Email_Adress, Student_Answers.Date_of_Answer FROM Students JOIN Student_Answers ON Students.Student_ID = Student_Answers.Student_ID ORDER BY Student_Answers.Date_of_Answer DESC
SELECT Students.Email_Adress, Student_Answers.Date_of_Answer FROM Students JOIN Student_Answers ON Students.Student_ID = Student_Answers.Student_ID ORDER BY Student_Answers.Date_of_Answer DESC
SELECT Assessment FROM Student_Assessments GROUP BY Assessment ORDER BY COUNT(*) ASC LIMIT 1
SELECT Assessment FROM Student_Assessments GROUP BY Assessment ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT T1.First_Name FROM Students AS T1 JOIN Student_Answers AS T2 ON T1.Student_ID = T2.Student_ID GROUP BY T1.First_Name HAVING COUNT(T2.Student_Answer_ID) >= 2
SELECT DISTINCT T1.First_Name FROM Students AS T1 JOIN Student_Answers AS T2 ON T1.Student_ID = T2.Student_ID GROUP BY T1.Student_ID HAVING COUNT(*) >= 2
SELECT Valid_Answer_Text FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY COUNT(*) DESC LIMIT 1
SELECT Valid_Answer_Text FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY COUNT(*) DESC LIMIT 1
SELECT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT "Gender_MFU", COUNT("Student_ID") FROM Students GROUP BY "Gender_MFU"
SELECT Gender_MFU, COUNT(*) FROM Students GROUP BY Gender_MFU
SELECT Last_Name FROM Students WHERE Gender_MFU IN ('F', 'M')
SELECT DISTINCT T1.Last_Name FROM Students AS T1 WHERE T1.Gender_MFU IN ("F", "M")
SELECT T1.First_Name FROM Students AS T1 WHERE T1.Student_ID NOT IN ( SELECT Student_ID FROM Student_Answers )
SELECT DISTINCT T1.First_Name FROM Students AS T1 WHERE T1.Student_ID NOT IN (SELECT Student_ID FROM Student_Answers)
SELECT T1."Student_Answer_Text" FROM Student_Answers AS T1 JOIN Student_Assessments AS T2 ON T1."Student_Answer_ID" = T2."Student_Answer_ID" WHERE T1."Comments" LIKE '%Normal%' AND T1."Comments" LIKE '%Absent%'
SELECT DISTINCT T1.Student_Answer_Text FROM Student_Answers AS T1 INNER JOIN Student_Assessments AS T2 ON T1.Student_Answer_ID = T2.Student_Answer_ID WHERE T2.Comments LIKE "%Normal%" AND T2.Comments LIKE "%Absent%"
SELECT Type_of_Question_Code FROM Questions GROUP BY Type_of_Question_Code HAVING COUNT(Question_ID) >= 3
SELECT DISTINCT Type_of_Question_Code FROM Questions WHERE Question_ID IN (SELECT Question_ID FROM Questions_in_Exams GROUP BY Question_ID HAVING COUNT(*) >= 3)
SELECT * FROM Students
SELECT * FROM Students
SELECT COUNT(*) FROM Addresses
SELECT count(*) FROM Addresses
SELECT address_id, address_details FROM Addresses
SELECT "address_id", "address_details" FROM Addresses
SELECT count(*) FROM Products
SELECT count(*) FROM Products
SELECT "product_id", "product_type_code", "product_name" FROM Products
SELECT product_id, product_type_code, product_name FROM Products
SELECT product_price FROM Products WHERE product_name = 'Monitor'
SELECT product_price FROM Products WHERE product_name = 'Monitor'
SELECT MIN(product_price), AVG(product_price), MAX(product_price) FROM Products
SELECT MIN(product_price), AVG(product_price), MAX(product_price) FROM Products
SELECT avg(product_price) FROM Products WHERE product_type_code = 'Clothes'
SELECT avg(product_price) FROM Products WHERE product_type_code = 'Clothes'
SELECT COUNT(*) FROM Products WHERE product_type_code = 'hardware'
SELECT count(*) FROM Products WHERE product_type_code = 'Hardware'
SELECT product_name FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT product_name FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT product_name FROM Products WHERE product_type_code = 'hardware' AND product_price > (SELECT AVG(product_price) FROM Products WHERE product_type_code = 'hardware')
SELECT product_name FROM Products WHERE product_type_code = 'Hardware' AND product_price > (SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Hardware')
SELECT product_name FROM Products WHERE product_type_code = 'Clothes' ORDER BY product_price DESC LIMIT 1
SELECT product_name FROM Products WHERE product_type_code = 'Clothes' ORDER BY product_price DESC LIMIT 1
SELECT product_id, product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC LIMIT 1
SELECT product_id, product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC LIMIT 1
SELECT product_name FROM Products ORDER BY product_price DESC
SELECT product_name FROM Products ORDER BY product_price DESC
SELECT product_name FROM Products WHERE product_type_code = 'hardware' ORDER BY product_price ASC
SELECT product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC
SELECT product_type_code, COUNT(*) FROM Products GROUP BY product_type_code
SELECT product_type_code, COUNT(*) FROM Products GROUP BY product_type_code
SELECT product_type_code, AVG(product_price) FROM Products GROUP BY product_type_code
SELECT product_type_code, AVG(product_price) FROM Products GROUP BY product_type_code
SELECT product_type_code FROM Products GROUP BY product_type_code HAVING count(*) >= 2
SELECT DISTINCT product_type_code FROM Products GROUP BY product_type_code HAVING count(*) >= 2
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(customer_id) FROM Customers
SELECT count(customer_id) FROM Customers
SELECT "customer_id", "customer_name" FROM "Customers"
SELECT customer_id, customer_name FROM Customers
SELECT customer_address, customer_phone, customer_email FROM Customers WHERE customer_name = 'Jeromy'
SELECT customer_address, customer_phone, customer_email FROM Customers WHERE customer_name = 'Jeromy'
SELECT payment_method_code, COUNT(customer_id) FROM Customers GROUP BY payment_method_code
SELECT payment_method_code, COUNT(customer_id) FROM Customers GROUP BY payment_method_code
SELECT payment_method_code FROM Customers GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT payment_method_code FROM Customers
SELECT customer_name FROM Customers WHERE payment_method_code = ( SELECT payment_method_code FROM Customers GROUP BY payment_method_code ORDER BY COUNT(*) LIMIT 1 )
SELECT T1.customer_name FROM Customers AS T1 INNER JOIN Customer_Orders AS T2 ON T1.customer_id = T2.customer_id GROUP BY T1.customer_name ORDER BY COUNT(DISTINCT T1.payment_method_code) LIMIT 1
SELECT T1.payment_method_code, T1.customer_number FROM Customers AS T1 WHERE T1.customer_name = 'Jeromy'
SELECT T1.payment_method_code, T1.customer_number FROM Customers AS T1 WHERE T1.customer_name = "Jeromy"
SELECT DISTINCT payment_method_code FROM Customers
SELECT DISTINCT payment_method_code FROM Customers
SELECT product_id, product_type_code FROM Products ORDER BY product_name
SELECT product_id, product_type_code FROM Products ORDER BY product_name
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM Customer_Orders
SELECT count(*) FROM Customer_Orders
SELECT T1.order_id, T1.order_date, T1.order_status_code FROM Customer_Orders AS T1 JOIN Customers AS T2 ON T1.customer_id = T2.customer_id WHERE T2.customer_name = 'Jeromy'
SELECT order_id, order_date, order_status_code FROM Customer_Orders WHERE customer_id IN (SELECT customer_id FROM Customers WHERE customer_name = 'Jeromy')
SELECT T1.customer_name, T1.customer_id, COUNT(T2.order_id) AS number_of_orders FROM Customers AS T1 INNER JOIN Customer_Orders AS T2 ON T1.customer_id = T2.customer_id GROUP BY T1.customer_id
SELECT C.customer_name, C.customer_id, COUNT(CO.order_id) AS number_of_orders FROM Customers AS C JOIN Customer_Orders AS CO ON C.customer_id = CO.customer_id GROUP BY C.customer_name, C.customer_id
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id ORDER BY COUNT(co.order_id) DESC LIMIT 1
SELECT C.customer_id, C.customer_name, C.customer_phone, C.customer_email FROM Customers AS C JOIN Customer_Orders AS CO ON C.customer_id = CO.customer_id GROUP BY C.customer_id ORDER BY COUNT(CO.order_id) DESC LIMIT 1
SELECT order_status_code, COUNT(*) FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code, COUNT(*) FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code FROM Customer_Orders GROUP BY order_status_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT order_status_code FROM Customer_Orders GROUP BY order_status_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(customer_id) FROM Customers WHERE customer_id NOT IN ( SELECT customer_id FROM Customer_Orders )
SELECT COUNT(customer_id) FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Customer_Orders)
SELECT T1.product_name FROM Products AS T1 WHERE NOT EXISTS (SELECT 1 FROM Order_Items AS T2 WHERE T1.product_id = T2.product_id)
SELECT T1.product_name FROM Products AS T1 WHERE NOT EXISTS (SELECT 1 FROM Order_Items AS T2 WHERE T1.product_id = T2.product_id)
SELECT COUNT(product_id) FROM Order_Items WHERE product_id IN (SELECT product_id FROM Products WHERE product_name = 'Monitor')
SELECT COUNT(T1.product_id) FROM Products AS T1 JOIN Order_Items AS T2 ON T1.product_id = T2.product_id WHERE T1.product_type_code = 'Monitor'
SELECT COUNT(DISTINCT customer_id) FROM Customers INNER JOIN Customer_Orders ON Customers.customer_id = Customer_Orders.customer_id INNER JOIN Order_Items ON Customer_Orders.order_id = Order_Items.order_id INNER JOIN Products ON Order_Items.product_id = Products.product_id WHERE Products.product_name = 'Monitor'
SELECT COUNT(DISTINCT customer_id) FROM Customers WHERE customer_number LIKE '%Monitor%'
SELECT count(customer_id) FROM Customers WHERE customer_id IN (SELECT customer_id FROM Customer_Orders)
SELECT count(DISTINCT customer_id) FROM Customers
SELECT "customer_id" FROM "Customers" WHERE "customer_id" NOT IN (SELECT "customer_id" FROM "Customer_Orders")
SELECT customer_id FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Customer_Orders)
SELECT order_date, order_id FROM Customer_Orders WHERE order_quantity > 6 OR order_quantity > 3
SELECT "order_id", "order_date" FROM "Customer_Orders" WHERE "order_quantity" > '6' OR strLen("order_quantity") > '3'
SELECT COUNT(*) FROM building
SELECT COUNT(*) FROM building
SELECT Name FROM building ORDER BY Number_of_Stories ASC
SELECT Name FROM building ORDER BY Number_of_Stories
SELECT Address FROM building ORDER BY Completed_Year DESC
SELECT Address FROM building ORDER BY Completed_Year DESC
SELECT max(Number_of_Stories) FROM building WHERE Completed_Year != 1980
SELECT max(Number_of_Stories) FROM building WHERE Completed_Year != 1980
SELECT avg(Population) FROM region
SELECT AVG(Population) FROM region
SELECT Name FROM region ORDER BY Name ASC
SELECT Name FROM region ORDER BY Name
SELECT Name FROM region WHERE Area > 10000
SELECT Name FROM region WHERE Area > 10000
SELECT Name FROM region WHERE Population = (SELECT MAX(Population) FROM region)
SELECT Name FROM region ORDER BY Population DESC LIMIT 1
SELECT Name FROM region ORDER BY Area DESC LIMIT 5
SELECT Name FROM region ORDER BY Area DESC LIMIT 5
SELECT building.Name, region.Name FROM building JOIN region ON building.Region_ID = region.Region_ID
SELECT building.Name, region.Name FROM building JOIN region ON building.Region_ID = region.Region_ID
SELECT T1.Name FROM region AS T1 JOIN building AS T2 ON T1.Region_ID = T2.Region_ID GROUP BY T1.Region_ID HAVING count(T2.Building_ID) > 1
SELECT T1.Name FROM region AS T1 INNER JOIN building AS T2 ON T1.Region_ID = T2.Region_ID GROUP BY T1.Region_ID HAVING COUNT(T2.Building_ID) > 1
SELECT T1.Capital FROM region AS T1 JOIN building AS T2 ON T1.Region_ID = T2.Region_ID GROUP BY T1.Region_ID ORDER BY COUNT(T2.Building_ID) DESC LIMIT 1
SELECT T1.Name FROM region AS T1 JOIN building AS T2 ON T1.Region_ID = T2.Region_ID GROUP BY T1.Region_ID ORDER BY COUNT(T2.Building_ID) DESC LIMIT 1
SELECT building.Address, region.Capital FROM building JOIN region ON building.Region_ID = region.Region_ID
SELECT building.Address, region.Name FROM building JOIN region ON building.Region_ID = region.Region_ID
SELECT T1.Number_of_Stories FROM building AS T1 INNER JOIN region AS T2 ON T1.Region_ID = T2.Region_ID WHERE T2.Name = "Abruzzo"
SELECT T1.Number_of_Stories FROM building AS T1 JOIN region AS T2 ON T1.Region_ID = T2.Region_ID WHERE T2.Name = "Abruzzo"
SELECT Completed_Year, COUNT(*) FROM building GROUP BY Completed_Year
SELECT Completed_Year, COUNT(*) FROM building GROUP BY Completed_Year
SELECT max(Completed_Year) FROM building
SELECT max(Completed_Year) FROM building
SELECT T1.Name FROM region AS T1 WHERE T1.Region_ID NOT IN (SELECT Region_ID FROM building)
SELECT Name FROM region WHERE Population = 0
SELECT DISTINCT Completed_Year FROM building WHERE Number_of_Stories > 20 EXCEPT SELECT DISTINCT Completed_Year FROM building WHERE Number_of_Stories < 15
SELECT DISTINCT Completed_Year FROM building WHERE Number_of_Stories > 20 OR Number_of_Stories < 15
SELECT DISTINCT Address FROM building
SELECT DISTINCT Address FROM building
SELECT "Completed_Year" FROM building ORDER BY "Number_of_Stories" DESC
SELECT Completed_Year FROM building ORDER BY Number_of_Stories DESC
SELECT Channel_Details FROM Channels ORDER BY Channel_Details
SELECT Channel_Details FROM Channels ORDER BY Channel_Details
SELECT COUNT(Service_ID) FROM Services
SELECT count(*) FROM Services
SELECT Analytical_Layer_Type_Code FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT Analytical_Layer_Type_Code FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.Service_Details FROM Services AS T1 INNER JOIN Customers_and_Services AS T2 ON T1.Service_ID = T2.Service_ID INNER JOIN Customers AS T3 ON T2.Customer_ID = T3.Customer_ID WHERE T3.Customer_Details = "Hardy Kutch"
SELECT Service_Details FROM Services WHERE Service_ID IN ( SELECT Service_ID FROM Customers_and_Services WHERE Customer_Details = "Hardy Kutch" )
SELECT T1.Service_Details FROM Services AS T1 JOIN Customers_and_Services AS T2 ON T1.Service_ID = T2.Service_ID GROUP BY T1.Service_ID HAVING COUNT(T2.Service_ID) > 3
SELECT T1.Service_Details FROM Services AS T1 JOIN Customers_and_Services AS T2 ON T1.Service_ID = T2.Service_ID GROUP BY T1.Service_ID HAVING COUNT(T2.Customers_and_Services_ID) > 3
SELECT C.Customer_Details FROM Customers AS C JOIN Customers_and_Services AS CAS ON C.Customer_ID = CAS.Customer_ID GROUP BY C.Customer_ID ORDER BY COUNT(CAS.Service_ID) DESC LIMIT 1
SELECT C.Customer_Details FROM Customers AS C JOIN Customers_and_Services AS CAS ON C.Customer_ID = CAS.Customer_ID GROUP BY C.Customer_Details ORDER BY COUNT(CAS.Service_ID) DESC LIMIT 1
SELECT T1.Customer_Details FROM Customers AS T1 JOIN Customers_and_Services AS T2 ON T1.Customer_ID = T2.Customer_ID GROUP BY T1.Customer_ID ORDER BY COUNT(T2.Service_ID) DESC LIMIT 1
SELECT T1.Customer_Details FROM Customers AS T1 JOIN Customers_and_Services AS T2 ON T1.Customer_ID = T2.Customer_ID GROUP BY T1.Customer_ID ORDER BY COUNT(T2.Service_ID) DESC LIMIT 1
SELECT C.Customer_Details FROM Customers AS C WHERE C.Customer_ID NOT IN ( SELECT Customer_ID FROM Customers_and_Services )
SELECT T1.Customer_Details FROM Customers AS T1 WHERE T1.Customer_ID NOT IN (SELECT Customer_ID FROM Customers_and_Services)
SELECT T1.Customer_Details FROM Customers AS T1 JOIN Customers_and_Services AS T2 ON T1.Customer_ID = T2.Customer_ID JOIN Services AS T3 ON T2.Service_ID = T3.Service_ID GROUP BY T1.Customer_ID ORDER BY COUNT(T2.Service_ID) LIMIT 1
SELECT DISTINCT T1.Customer_Details FROM Customers AS T1 JOIN Customers_and_Services AS T2 ON T1.Customer_ID = T2.Customer_ID JOIN Services AS T3 ON T2.Service_ID = T3.Service_ID GROUP BY T1.Customer_Details ORDER BY COUNT(T2.Service_ID) LIMIT 1
SELECT COUNT(DISTINCT Customers_and_Services_Details) FROM Customers_and_Services
SELECT LENGTH(SUM(CAST(Service_Details AS TEXT) + Customer_Details)) FROM Services INNER JOIN Customers_and_Services ON Services.Service_ID = Customers_and_Services.Service_ID
SELECT "Customer_Details" FROM Customers WHERE "Customer_Details" LIKE "%Kutch%"
SELECT Customer_Details FROM Customers WHERE Customer_Details LIKE '%Kutch%'
SELECT T1.Service_Details FROM Services AS T1 JOIN Customers_and_Services AS T2 ON T1.Service_ID = T2.Service_ID JOIN Customer_Interactions AS T3 ON T1.Service_ID = T3.Service_ID WHERE T2.Customer_ID = (SELECT Customer_ID FROM Customers WHERE Customer_Details = 'Hardy Kutch') OR T3.Status_Code = 'good'
SELECT T1.Service_Details FROM Services AS T1 JOIN Customers_and_Services AS T2 ON T1.Service_ID = T2.Service_ID WHERE T2.Customer_ID = (SELECT Customer_ID FROM Customers WHERE Customer_Details = 'Hardy Kutch') OR T2.Customers_and_Services_Details LIKE '%good%'
SELECT T1.Service_Details FROM Services AS T1 INNER JOIN Customers_and_Services AS T2 ON T1.Service_ID = T2.Service_ID INNER JOIN Customer_Interactions AS T3 ON T2.Service_ID = T3.Service_ID WHERE T2.Customer_ID = 'Hardy Kutch' AND T3.Status_Code = 'bad'
SELECT Services.Service_Details FROM Services JOIN Customers_and_Services ON Services.Service_ID = Customers_and_Services.Service_ID JOIN Customers ON Customers_and_Services.Customer_ID = Customers.Customer_ID JOIN Customer_Interactions ON Customers_and_Services.Customers_and_Services_ID = Customer_Interactions.Customers_and_Services_ID WHERE Customers.Customer_Details = 'Hardy Kutch' AND Customer_Interactions.Status_Code = 'bad'
SELECT T1.Service_Details FROM Services AS T1 INNER JOIN Customers_and_Services AS T2 ON T1.Service_ID = T2.Service_ID INNER JOIN Customer_Interactions AS T3 ON T2.Customers_and_Services_ID = T3.Service_ID WHERE T3.Services_and_Channels_Details = '15 ij'
SELECT Services_and_Channels_Details FROM Services JOIN Customers_and_Services ON Services.Service_ID = Customers_and_Services.Service_ID JOIN Customer_Interactions ON Customers_and_Services.Customers_and_Services_ID = Customer_Interactions.Service_ID WHERE Customer_Interactions.Services_and_Channels_Details = '15 ij'
SELECT C.Customer_Details FROM Customers AS C JOIN Customers_and_Services AS CAS ON C.Customer_ID = CAS.Customer_ID JOIN Customer_Interactions AS CI ON CAS.Customers_and_Services_ID = CI.Customers_and_Services_ID JOIN Channels AS CH ON CI.Channel_ID = CH.Channel_ID WHERE CI.Status_Code = 'Stuck' AND CH.Channel_Details = 'bad'
SELECT C.Customer_Details FROM Customers AS C JOIN Customers_and_Services AS CAS ON C.Customer_ID = CAS.Customer_ID JOIN Customer_Interactions AS CI ON CAS.Customers_and_Services_ID = CI.Customers_and_Services_ID JOIN Channels AS CH ON CI.Channel_ID = CH.Channel_ID JOIN Services AS S ON CI.Service_ID = S.Service_ID WHERE CI.Status_Code = 'Stuck' AND S.Service_Details = 'bad' AND CH.Channel_Details = 'bad'
SELECT count(*) FROM Integration_Platform WHERE Integration_Platform_Details = 'Successful'
SELECT COUNT(*) FROM Integration_Platform WHERE Integration_Platform_Details LIKE '%Success%'
SELECT T1.Customer_Details FROM Customers AS T1 JOIN Customer_Interactions AS T2 ON T1.Customer_ID = T2.Customer_ID JOIN Integration_Platform AS T3 ON T2.Customer_Interaction_ID = T3.Customer_Interaction_ID WHERE T3.Integration_Platform_Details = 'failed'
SELECT T1.Customer_Details FROM Customers AS T1 INNER JOIN Customer_Interactions AS T2 ON T1.Customer_ID = T2.Customer_ID WHERE T2.Integration_Platform_Details = 'Fail'
SELECT Service_Details FROM Services WHERE Service_ID NOT IN (SELECT Service_ID FROM Customers_and_Services)
SELECT "Service_Details" FROM Services WHERE "Service_ID" NOT IN (SELECT "Service_ID" FROM Customers_and_Services)
SELECT Analytical_Layer_Type_Code, COUNT(*) FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code
SELECT Analytical_Layer_Type_Code, COUNT(*) FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code
SELECT "Service_Details" FROM Services WHERE "Service_Details" LIKE "%unsatisfied%"
SELECT T1.Service_Details FROM Services AS T1 JOIN Customers_and_Services AS T2 ON T1.Service_ID = T2.Service_ID WHERE T2.Customers_and_Services_Details LIKE "%unsatisfied%"
SELECT COUNT(id) FROM Vehicles
SELECT count(*) FROM Vehicles
SELECT name FROM Vehicles ORDER BY Model_year DESC
SELECT "name" FROM "Vehicles" ORDER BY "Model_year" DESC
SELECT DISTINCT "Type_of_powertrain" FROM Vehicles
SELECT DISTINCT Type_of_powertrain FROM Vehicles
SELECT Vehicles.name, Vehicles.Type_of_powertrain, Vehicles.Annual_fuel_cost FROM Vehicles WHERE Vehicles.Model_year = 2013 OR Vehicles.Model_year = 2014
SELECT Vehicles.name, Vehicles.Type_of_powertrain, Vehicles.Annual_fuel_cost FROM Vehicles WHERE Vehicles.Model_year IN (2013, 2014)
SELECT DISTINCT Type_of_powertrain FROM Vehicles WHERE Model_year IN (2014, 2013)
SELECT DISTINCT Vehicles.Type_of_powertrain FROM Vehicles WHERE Vehicles.Model_year = 2013 INTERSECT SELECT DISTINCT Vehicles.Type_of_powertrain FROM Vehicles WHERE Vehicles.Model_year = 2014
SELECT Type_of_powertrain, count(id) FROM Vehicles GROUP BY Type_of_powertrain
SELECT "Type_of_powertrain" FROM Vehicles
SELECT Type_of_powertrain FROM Vehicles GROUP BY Type_of_powertrain ORDER BY COUNT(*) DESC LIMIT 1
SELECT Type_of_powertrain FROM Vehicles GROUP BY Type_of_powertrain ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(Annual_fuel_cost) AS average_annual_fuel_cost, MAX(Annual_fuel_cost) AS maximum_annual_fuel_cost, MIN(Annual_fuel_cost) AS minimum_annual_fuel_cost FROM Vehicles
SELECT MIN(Annual_fuel_cost), MAX(Annual_fuel_cost), AVG(Annual_fuel_cost) FROM Vehicles
SELECT Vehicles.name, Vehicles.Model_year FROM Vehicles WHERE Vehicles.City_fuel_economy_rate <= Vehicles.Highway_fuel_economy_rate
SELECT Vehicles.name, Vehicles.Model_year FROM Vehicles WHERE Vehicles.City_fuel_economy_rate <= Vehicles.Highway_fuel_economy_rate
SELECT T1.Type_of_powertrain FROM Vehicles AS T1 GROUP BY T1.Type_of_powertrain HAVING count(*) >= 2 ORDER BY T1.Type_of_powertrain
SELECT T1.Type_of_powertrain, AVG(T2.Annual_fuel_cost) FROM Vehicles AS T1 JOIN Renting_history AS T2 ON T1.id = T2.vehicles_id GROUP BY T1.Type_of_powertrain HAVING COUNT(T1.id) >= 2
SELECT name, age, membership_credit FROM Customers
SELECT name, age, membership_credit FROM Customers
SELECT name, age FROM Customers WHERE membership_credit = (SELECT MAX(membership_credit) FROM Customers)
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT avg(C.age) FROM Customers AS C JOIN Discount AS D ON C.id = D.membership_credit WHERE D.membership_credit > (SELECT avg(membership_credit) FROM Discount)
SELECT avg(C.age) FROM Customers AS C WHERE C.membership_credit > (SELECT avg(membership_credit) FROM Customers)
SELECT * FROM Discount
SELECT * FROM Discount
SELECT T1.name, SUM(T2.total_hours) FROM Vehicles AS T1 JOIN Renting_history AS T2 ON T1.id = T2.vehicles_id GROUP BY T1.name
SELECT T1.name, SUM(T2.total_hours) FROM Vehicles AS T1 JOIN Renting_history AS T2 ON T1.id = T2.vehicles_id GROUP BY T1.name
SELECT name FROM Vehicles WHERE id NOT IN (SELECT vehicles_id FROM Renting_history)
SELECT T1.name FROM Vehicles AS T1 WHERE T1.id NOT IN (SELECT vehicles_id FROM Renting_history)
SELECT C.name FROM Customers AS C JOIN Renting_history AS RH ON C.id = RH.customer_id GROUP BY C.id HAVING COUNT(RH.id) >= 2
SELECT C.name FROM Customers AS C JOIN Renting_history AS RH ON C.id = RH.customer_id GROUP BY C.id HAVING COUNT(RH.id) >= 2
SELECT T1.name, T1.Model_year FROM Vehicles AS T1 JOIN Renting_history AS T2 ON T1.id = T2.vehicles_id GROUP BY T1.id ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT T1.name, T1.Model_year FROM Vehicles AS T1 JOIN Renting_history AS T2 ON T1.id = T2.vehicles_id GROUP BY T1.id ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT T1.name FROM Vehicles AS T1 JOIN Renting_history AS T2 ON T1.id = T2.vehicles_id ORDER BY T2.total_hours DESC
SELECT Vehicles.name FROM Vehicles JOIN Renting_history ON Vehicles.id = Renting_history.vehicles_id ORDER BY Renting_history.total_hours DESC
SELECT D.name FROM Discount AS D JOIN Renting_history AS RH ON D.id = RH.discount_id GROUP BY D.name ORDER BY COUNT(RH.id) DESC LIMIT 1
SELECT T1.name FROM Discount AS T1 JOIN Renting_history AS T2 ON T1.id = T2.discount_id GROUP BY T1.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT Vehicles.name, Vehicles.Type_of_powertrain FROM Vehicles JOIN Renting_history ON Vehicles.id = Renting_history.vehicles_id WHERE Renting_history.total_hours > 30
SELECT Vehicles.name, Vehicles.Type_of_powertrain FROM Vehicles JOIN Renting_history ON Vehicles.id = Renting_history.vehicles_id WHERE Renting_history.total_hours > 30
SELECT Type_of_powertrain, AVG(Combined_fuel_economy_rate) FROM Vehicles GROUP BY Type_of_powertrain
SELECT Type_of_powertrain, AVG(Combined_fuel_economy_rate) AS avg_combined_fuel_economy, AVG(City_fuel_economy_rate) AS avg_city_fuel_economy, AVG(Highway_fuel_economy_rate) AS avg_highway_fuel_economy FROM Vehicles GROUP BY Type_of_powertrain
SELECT average(amount_of_loan) FROM Student_Loans
SELECT average(amount_of_loan) FROM Student_Loans
SELECT s."bio_data", s."student_id" FROM Students AS s JOIN Classes AS c ON s."student_id" = c."student_id" GROUP BY s."student_id" HAVING COUNT(c."class_id") >= 2 UNION SELECT s."bio_data", s."student_id" FROM Students AS s JOIN Detention AS d ON s."student_id" = d."student_id" GROUP BY s."student_id" HAVING COUNT(d."detention_id") < 2
SELECT s."bio_data", s.student_id FROM Students AS s JOIN Classes AS c ON s.student_id = c.student_id GROUP BY s.student_id HAVING COUNT(c.class_id) >= 2 OR ( SELECT COUNT(*) FROM Detention AS d WHERE d.student_id = s.student_id HAVING COUNT(*) < 2 )
SELECT T.teacher_details FROM Teachers AS T JOIN Classes AS C ON T.teacher_id = C.teacher_id WHERE C.class_details LIKE '%data%' AND NOT EXISTS ( SELECT 1 FROM Classes AS C2 WHERE C2.class_details LIKE '%net%' AND C2.teacher_id = T.teacher_id )
SELECT T.teacher_details FROM Teachers AS T JOIN Classes AS C ON T.teacher_id = C.teacher_id WHERE C.class_details LIKE '%data%' AND NOT C.class_details LIKE '%net%'
SELECT T1.bio_data FROM Students AS T1 WHERE T1.student_id NOT IN ( SELECT student_id FROM Detention ) AND T1.student_id NOT IN ( SELECT student_id FROM Student_Loans )
SELECT s."bio_data" FROM Students AS s WHERE NOT EXISTS ( SELECT 1 FROM Detention WHERE Detention."student_id" = s."student_id" ) AND NOT EXISTS ( SELECT 1 FROM Student_Loans WHERE Student_Loans."student_id" = s."student_id" )
SELECT Student_Loans.amount_of_loan, Student_Loans.date_of_loan FROM Student_Loans JOIN Achievements ON Student_Loans.student_id = Achievements.student_id GROUP BY Student_Loans.student_id HAVING COUNT(Achievements.achievement_id) >= 2
SELECT T1.amount_of_loan, T1.date_of_loan FROM Student_Loans AS T1 JOIN Achievements AS T2 ON T1.student_id = T2.student_id WHERE T2.student_id IN (SELECT student_id FROM Achievements GROUP HAVING COUNT(*) >= 2)
SELECT Teachers.teacher_details, Teachers.teacher_id FROM Teachers JOIN Classes ON Teachers.teacher_id = Classes.teacher_id GROUP BY Teachers.teacher_id ORDER BY COUNT(Classes.class_id) DESC LIMIT 1
SELECT T.teacher_details, T.teacher_id FROM Teachers AS T JOIN Classes AS C ON T.teacher_id = C.teacher_id GROUP BY T.teacher_id ORDER BY COUNT(C.class_id) DESC LIMIT 1
SELECT DISTINCT T1.detention_summary FROM Detention AS T1
SELECT DISTINCT T1.detention_summary FROM Detention AS T1
SELECT Students."bio_data", Students."student_details", Students_Addresses."address_type_description"
SELECT Students.bio_data, Students.student_details, Students_Addresses.address_type_description FROM Students JOIN Students_Addresses ON Students.student_id = Students_Addresses.student_id
SELECT Addresses.address_details, Students.bio_data FROM Students JOIN Students_Addresses ON Students.student_id = Students_Addresses.student_id JOIN Addresses ON Students_Addresses.address_id = Addresses.address_id
SELECT "Students"."bio_data", "Addresses"."address_details" FROM "Students" INNER JOIN "Students_Addresses" ON "Students"."student_id" = "Students_Addresses"."student_id" INNER JOIN "Addresses" ON "Students_Addresses"."address_id" = "Addresses"."address_id"
SELECT "bio_data", "date_of_transcript" FROM Students JOIN Transcripts ON Students.student_id = Transcripts.student_id
SELECT "bio_data", "date_of_transcript" FROM Students JOIN Transcripts ON Students.student_id = Transcripts.student_id
SELECT behaviour_monitoring_details FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY COUNT(*) DESC LIMIT 1
SELECT behaviour_monitoring_details, COUNT(*) FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY COUNT(*) DESC LIMIT 1
SELECT s."bio_data", s."student_details" FROM Students AS s JOIN Achievements AS a ON s."student_id" = a."student_id" JOIN Ref_Achievement_Type AS r ON a."achievement_type_code" = r."achievement_type_code" WHERE r."achievement_type_description" = 'Pass' LIMIT 1
SELECT s."bio_data", s."student_details" FROM Students AS s JOIN Transcripts AS t ON s."student_id" = t."student_id" JOIN Behaviour_Monitoring AS bm ON s."student_id" = bm."student_id" WHERE s."bio_data" = ( SELECT bio_data FROM Students GROUP BY bio_data ORDER BY COUNT(student_id) DESC LIMIT 1 ) AND bm."student_id" IN ( SELECT student_id FROM Behaviour_Monitoring GROUP BY student_id HAVING COUNT(*) = 3 )
SELECT T1.bio_data FROM Students AS T1 INNER JOIN Behaviour_Monitoring AS T2 ON T1.student_id = T2.student_id WHERE T2.behaviour_monitoring_details = ( SELECT behaviour_monitoring_details FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT bio_data FROM Students INNER JOIN Behaviour_Monitoring ON Students.student_id = Behaviour_Monitoring.student_id GROUP BY bio_data ORDER BY COUNT(behaviour_monitoring_details) DESC LIMIT 1
SELECT s."bio_data", se."event_date" FROM Students AS s JOIN Student_Events AS se ON s."student_id" = se."student_id"
SELECT s."bio_data", se."event_date" FROM Students AS s JOIN Student_Events AS se ON s."student_id" = se."student_id"
SELECT COUNT(DISTINCT T1.student_id), T2.event_type_description FROM Student_Events AS T1 JOIN Ref_Event_Types AS T2 ON T1.event_type_code = T2.event_type_code GROUP BY T1.event_type_code ORDER BY COUNT(DISTINCT T1.student_id) DESC LIMIT 1
SELECT REF_Event_Types.event_type_description, COUNT(Student_Events.student_id) AS num_students FROM Student_Events JOIN REF_Event_Types ON Student_Events.event_type_code = REF_Event_Types.event_type_code GROUP BY REF_Event_Types.event_type_code ORDER BY num_students DESC LIMIT 1
SELECT Achievements.achievement_details, Ref_Achievement_Type.achievement_type_description FROM Achievements JOIN Ref_Achievement_Type ON Achievements.achievement_type_code = Ref_Achievement_Type.achievement_type_code
SELECT Achievements."achievement_details", Ref_Achievement_Type."achievement_type_description" FROM Achievements JOIN Ref_Achievement_Type ON Achievements."achievement_type_code" = Ref_Achievement_Type."achievement_type_code"
SELECT COUNT(T1.teacher_id) FROM Teachers AS T1 JOIN Classes AS T2 ON T1.teacher_id = T2.teacher_id JOIN Students AS T3 JOIN Achievements AS T4 ON T2.student_id = T3.student_id WHERE T4.achievement_type_code IS NULL
SELECT COUNT(T1.teacher_id) FROM Teachers AS T1 WHERE T1.teacher_id NOT IN ( SELECT teacher_id FROM Achievements )
SELECT "date_of_transcript", "transcript_details" FROM "Transcripts"
SELECT "date_of_transcript", "transcript_details" FROM "Transcripts"
SELECT "Ref_Achievement_Type".achievement_type_code, "Achievements".achievement_details, "Achievements".date_achievement FROM "Ref_Achievement_Type" INNER JOIN "Achievements" ON "Ref_Achievement_Type".achievement_type_code = "Achievements".achievement_type_code
SELECT Ref_Achievement_Type.achievement_type_code, Ref_Achievement_Type.achievement_type_description, Achievements.achievement_details, Achievements.date_achievement FROM Ref_Achievement_Type JOIN Achievements ON Ref_Achievement_Type.achievement_type_code = Achievements.achievement_type_code
SELECT datetime_detention_start, datetime_detention_end FROM Detention
SELECT datetime_detention_start, datetime_detention_end FROM Detention
SELECT "bio_data" FROM Students WHERE "bio_data" LIKE '%Suite%'
SELECT "bio_data" FROM Students WHERE "student_details" LIKE '%Suite%'
SELECT T1.teacher_details, S1.bio_data FROM Teachers AS T1 JOIN Classes AS C ON T1.teacher_id = C.teacher_id JOIN Students AS S1 ON C.student_id = S1.student_id
SELECT Teachers.teacher_details AS teacher_details, Students.student_details AS student_details FROM Classes JOIN Teachers ON Classes.teacher_id = Teachers.teacher_id JOIN Students ON Classes.student_id = Students.student_id
SELECT COUNT(DISTINCT teacher_id), teacher_id FROM Classes GROUP BY teacher_id ORDER BY COUNT(DISTINCT teacher_id) DESC LIMIT 1
SELECT Teachers.teacher_id, COUNT(Classes.class_id) AS number_of_courses FROM Teachers JOIN Classes ON Teachers.teacher_id = Classes.teacher_id GROUP BY Teachers.teacher_id ORDER BY number_of_courses DESC LIMIT 1
SELECT COUNT(DISTINCT student_id), student_id FROM Classes GROUP BY student_id ORDER BY COUNT(DISTINCT student_id) DESC LIMIT 1
SELECT Students.student_id, COUNT(Classes.class_id) AS number_of_courses FROM Students JOIN Classes ON Students.student_id = Classes.student_id GROUP BY Students.student_id ORDER BY number_of_courses DESC LIMIT 1
SELECT S."student_id", S."bio_data" FROM Students AS S JOIN Classes AS C ON S."student_id" = C."student_id" GROUP BY S."student_id" HAVING COUNT(C."class_id") = 2
SELECT Students.student_id, Students.bio_data FROM Students INNER JOIN Classes ON Students.student_id = Classes.student_id GROUP BY Students.student_id HAVING COUNT(Classes.class_id) = 2
SELECT Ref_Detention_Type.detention_type_code, Ref_Detention_Type.detention_type_description FROM Ref_Detention_Type JOIN Detention ON Ref_Detention_Type.detention_type_code = Detention.detention_type_code GROUP BY Ref_Detention_Type.detention_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT event_type_code, event_type_description FROM Ref_Detention_Type ORDER BY event_type_code LIMIT 1
SELECT Students.bio_data, Students.student_details FROM Students JOIN Student_Loans ON Students.student_id = Student_Loans.student_id WHERE Student_Loans.amount_of_loan > ( SELECT AVG(amount_of_loan) FROM Student_Loans )
SELECT bio_data, student_details FROM Students WHERE student_id IN (SELECT student_id FROM Student_Loans WHERE amount_of_loan > (SELECT AVG(amount_of_loan) FROM Student_Loans))
SELECT MAX(date_of_loan) FROM Student_Loans
SELECT MIN(date_of_loan) FROM Student_Loans
SELECT s."bio_data" FROM Students AS s JOIN Student_Loans AS sl ON s."student_id" = sl."student_id" ORDER BY sl."amount_of_loan" LIMIT 1
SELECT S.bio_data FROM Students AS S JOIN Student_Loans AS SL ON S.student_id = SL.student_id ORDER BY SL.amount_of_loan LIMIT 1
SELECT T1.date_of_transcript FROM Transcripts AS T1 INNER JOIN Student_Loans AS T2 ON T1.student_id = T2.student_id ORDER BY T2.amount_of_loan DESC LIMIT 1
SELECT T1.date_of_transcript FROM Transcripts AS T1 INNER JOIN Student_Loans AS T2 ON T1.student_id = T2.student_id ORDER BY T2.amount_of_loan DESC LIMIT 1
SELECT T.teacher_details FROM Teachers AS T JOIN Classes AS C ON T.teacher_id = C.teacher_id JOIN Transcripts AS Tr ON C.student_id = Tr.student_id ORDER BY Tr.date_of_transcript LIMIT 1
SELECT T.teacher_details FROM Teachers AS T JOIN Classes AS C ON T.teacher_id = C.teacher_id JOIN Transcripts AS Tr ON C.student_id = Tr.student_id ORDER BY Tr.date_of_transcript LIMIT 1
SELECT "Students".student_id, SUM(Student_Loans.amount_of_loan) AS total_loan_amount FROM Students JOIN Student_Loans ON Students.student_id = Student_Loans.student_id GROUP BY Students.student_id
SELECT "Students".student_id, SUM(Student_Loans.amount_of_loan) FROM Students JOIN Student_Loans ON Students.student_id = Student_Loans.student_id GROUP BY "Students".student_id
SELECT Students.student_id, Students.bio_data, COUNT(Classes.class_id) AS course_count FROM Students JOIN Classes ON Students.student_id = Classes.student_id GROUP BY Students.student_id, Students.bio_data
SELECT Students.student_id, Students.bio_data, COUNT(Classes.class_id) AS number_of_courses FROM Students JOIN Classes ON Students.student_id = Classes.student_id GROUP BY Students.student_id, Students.bio_data
SELECT COUNT(DISTINCT student_id) FROM Detention
SELECT count(DISTINCT student_id) FROM Detention
SELECT Ref_Address_Types.address_type_code, Ref_Address_Types.address_type_description FROM Ref_Address_Types GROUP BY Ref_Address_Types.address_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT Ref_Address_Types.address_type_description FROM Ref_Address_Types INNER JOIN Students_Addresses ON Ref_Address_Types.address_type_code = Students_Addresses.address_type_code GROUP BY Ref_Address_Types.address_type_code ORDER BY COUNT(Students_Addresses.student_address_id) DESC LIMIT 1
SELECT T1.bio_data FROM Students AS T1 INNER JOIN Student_Events AS T2 ON T1.student_id = T2.student_id LEFT JOIN Student_Loans AS T3 ON T1.student_id = T3.student_id WHERE T3.student_id IS NULL
SELECT s."bio_data" FROM Students AS s WHERE s.student_id NOT IN ( SELECT student_id FROM Student_Loans )
SELECT T1.date_from, T1.date_to FROM Students_Addresses AS T1 JOIN Transcripts AS T2 ON T1.student_id = T2.student_id WHERE T2.transcript_id IN (SELECT transcript_id FROM Transcripts WHERE student_id IN (SELECT student_id FROM Transcripts GROUP BY student_id HAVING COUNT(*) = 2))
SELECT T1.datetime_detention_start, T1.datetime_detention_end FROM Detention AS T1 INNER JOIN Transcripts AS T2 ON T1.student_id = T2.student_id GROUP BY T1.student_id HAVING COUNT(T2.transcript_id) = 2
SELECT datetime_detention_start FROM "Detention"
SELECT datetime_detention_start FROM Detention
SELECT Name FROM Author
SELECT Name FROM Author
SELECT "Name", "Address" FROM Client
SELECT Name, Address FROM Client
SELECT "Title", "ISBN", "SalePrice" FROM "Book"
SELECT "Title", "ISBN", "SalePrice" FROM "Book"
SELECT count(*) FROM Book
SELECT count(*) FROM Book
SELECT count(*) FROM Author
SELECT count(*) FROM Author
SELECT count(IdClient) FROM Client
SELECT count(*) FROM Client
SELECT "Name", "Address" FROM Client ORDER BY "Name" ASC
SELECT "Name", "Address" FROM Client ORDER BY "Name"
SELECT "Title", "Name" FROM "Book" JOIN "Author_Book" ON "Book"."ISBN" = "Author_Book"."ISBN" JOIN "Author" ON "Author_Book"."Author" = "Author"."idAuthor"
SELECT "Title", "Name" FROM "Book" JOIN "Author" ON "Book"."Author" = "Author"."idAuthor"
SELECT T1.IdOrder, T2.Name FROM Orders AS T1 JOIN Client AS T2 ON T1.IdClient = T2.IdClient
SELECT T1.IdOrder, T2.Name FROM Orders AS T1 JOIN Client AS T2 ON T1.IdClient = T2.IdClient
SELECT T1.Name, COUNT(T1.ISBN) FROM Author AS T1 JOIN Author_Book AS T2 ON T1.idAuthor = T2.Author GROUP BY T1.Name
SELECT T1.Name, COUNT(T1.ISBN) FROM Author AS T1 JOIN Author_Book AS T2 ON T1.idAuthor = T2.Author GROUP BY T1.Name
SELECT Book.ISBN, COUNT(Books_Order.IdOrder) AS NumberOfOrders FROM Book JOIN Books_Order ON Book.ISBN = Books_Order.ISBN GROUP BY Book.ISBN
SELECT Book.ISBN, Books_Order.amount FROM Book JOIN Books_Order ON Book.ISBN = Books_Order.ISBN
SELECT Book.ISBN, SUM(Books_Order.amount) FROM Book JOIN Books_Order ON Book.ISBN = Books_Order.ISBN GROUP BY Book.ISBN
SELECT Book.ISBN, Books_Order.amount FROM Book JOIN Books_Order ON Book.ISBN = Books_Order.ISBN
SELECT T1.Title FROM Book AS T1 INNER JOIN Books_Order AS T2 ON T1.ISBN = T2.ISBN ORDER BY T2.amount DESC LIMIT 1
SELECT T1.Title FROM Book AS T1 JOIN Books_Order AS T2 ON T1.ISBN = T2.ISBN GROUP BY T1.Title ORDER BY SUM(T2.amount) DESC LIMIT 1
SELECT T1.Title, T1.PurchasePrice FROM Book AS T1 JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN ORDER BY T2.amount DESC LIMIT 1
SELECT T1.Title, T1.PurchasePrice FROM Book AS T1 JOIN Books_Order AS T2 ON T1.ISBN = T2.ISBN WHERE (SELECT sum(amount) FROM Books_Order WHERE ISBN = T1.ISBN) = (SELECT max(sum(amount)) FROM Books_Order)
SELECT T1.Title FROM Book AS T1 INNER JOIN Books_Order AS T2 ON T1.ISBN = T2.ISBN
SELECT T1.Title FROM Book AS T1 JOIN Books_Order AS T2 ON T1.ISBN = T2.ISBN WHERE T2.IdOrder IN (SELECT IdOrder FROM Orders WHERE DateOrder < strftime('%Y-%m-%d', 'now'))
SELECT DISTINCT T1."Name" FROM Client WHERE T1."IdClient" IN (SELECT T2."IdClient" FROM Orders)
SELECT Name FROM Client
SELECT C.Name, COUNT(O.IdOrder) AS NumberOfOrders FROM Client AS C JOIN Orders AS O ON C.IdClient = O.IdClient GROUP BY C.Name
SELECT C.Name, COUNT(COALESCE(O.IdClient, C.IdClient)) AS NumberOfOrders FROM Client AS C LEFT JOIN Orders AS O ON C.IdClient = O.IdClient GROUP BY C.Name
SELECT c.Name FROM Client AS c JOIN Orders AS o ON c.IdClient = o.IdClient GROUP BY c.IdClient ORDER BY COUNT(o.IdOrder) DESC LIMIT 1
SELECT c.Name FROM Client AS c JOIN Orders AS o ON c.IdClient = o.IdClient GROUP BY c.IdClient ORDER BY COUNT(o.IdOrder) DESC LIMIT 1
SELECT C.Name, SUM(BO.amount) AS TotalAmount FROM Client AS C JOIN Orders AS O ON C.IdClient = O.IdClient JOIN Books_Order AS BO ON O.IdOrder = BO.IdOrder GROUP BY C.Name
SELECT C.Name, SUM(B.amount) AS TotalAmount FROM Client AS C JOIN Orders AS O ON C.IdClient = O.IdClient JOIN Books_Order AS BO ON O.IdOrder = BO.IdOrder JOIN Book AS B ON BO.ISBN = B.ISBN GROUP BY C.Name
SELECT C.Name FROM Client AS C JOIN Orders AS O ON C.IdClient = O.IdClient JOIN Books_Order AS BO ON O.IdOrder = BO.IdOrder GROUP BY C.Name ORDER BY SUM(BO.amount) DESC LIMIT 1
SELECT T1.Name FROM Client AS T1 JOIN Orders AS T2 ON T1.IdClient = T2.IdClient JOIN Books_Order AS T3 ON T2.IdOrder = T3.IdOrder JOIN Book AS T4 ON T3.ISBN = T4.ISBN GROUP BY T1.Name ORDER BY SUM(T3.amount) DESC LIMIT 1
SELECT "Title" FROM "Book" WHERE "ISBN" NOT IN (SELECT "ISBN" FROM "Books_Order")
SELECT T1.Title FROM Book AS T1 WHERE NOT EXISTS (SELECT T2.ISBN FROM Books_Order AS T2 INNER JOIN Orders AS T3 ON T2.IdOrder = T3.IdOrder)
SELECT Name FROM Client WHERE IdClient NOT IN (SELECT IdClient FROM Orders)
SELECT Name FROM Client WHERE IdClient NOT IN (SELECT IdClient FROM Orders)
SELECT max(SalePrice), min(SalePrice) FROM Book
SELECT max(SalePrice) FROM Book
SELECT avg(PurchasePrice), avg(SalePrice) FROM Book
SELECT avg(PurchasePrice) FROM Book
SELECT max(SalePrice - PurchasePrice) FROM Book
SELECT MAX((SalePrice - PurchasePrice)) FROM Book
SELECT Title FROM Book WHERE SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book WHERE SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book ORDER BY SalePrice ASC LIMIT 1
SELECT Title FROM Book WHERE SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book ORDER BY PurchasePrice DESC LIMIT 1
SELECT Title FROM Book ORDER BY PurchasePrice DESC LIMIT 1
SELECT AVG(T1.SalePrice) FROM Book AS T1 INNER JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN INNER JOIN Author AS T3 ON T2.Author = T3.idAuthor WHERE T3.Name = 'George Orwell'
SELECT avg(SalePrice) FROM Book AS b JOIN Author_Book AS ab ON b.ISBN = ab.ISBN WHERE ab.Author = 1
SELECT T1.SalePrice FROM Book AS T1 JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN WHERE T2.Author = (SELECT idAuthor FROM Author WHERE Name = 'Plato')
SELECT T1.SalePrice FROM Book AS T1 JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN WHERE T2.Author = (SELECT idAuthor FROM Author WHERE Name = 'Plato')
SELECT T1.Title FROM Book AS T1 JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN WHERE T2.Author = (SELECT idAuthor FROM Author WHERE Name = 'George Orwell') ORDER BY T1.SalePrice LIMIT 1
SELECT T1.Title FROM Book AS T1 JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN WHERE T2.Author = (SELECT idAuthor FROM Author WHERE Name = 'George Orwell') ORDER BY T1.SalePrice ASC LIMIT 1
SELECT T1.Title FROM Book AS T1 INNER JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN INNER JOIN Author AS T3 ON T2.Author = T3.idAuthor WHERE T3.Name = 'Plato' ORDER BY T1.SalePrice LIMIT 1
SELECT T1.Title FROM Book AS T1 JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN JOIN Author AS T3 ON T2.Author = T3.idAuthor WHERE T3.Name = "Plato" AND T1.SalePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT T1.Name FROM Author AS T1 JOIN Author_Book AS T2 ON T1.idAuthor = T2.Author WHERE T2.ISBN = (SELECT ISBN FROM Book WHERE Title = "Pride and Prejudice")
SELECT T1.Name FROM Author AS T1 INNER JOIN Book AS T2 ON T1.idAuthor = T2.Author WHERE T2.Title = 'Pride and Prejudice'
SELECT T1.Title FROM Book AS T1 JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN JOIN Author AS T3 ON T2.Author = T3.idAuthor WHERE T3.Name LIKE '%Plato%'
SELECT T1.Title FROM Book AS T1 JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN JOIN Author AS T3 ON T2.Author = T3.idAuthor WHERE T3.Name LIKE "%Plato%"
SELECT COUNT(T1.IdOrder) FROM Orders AS T1 JOIN Books_Order AS T2 ON T1.IdOrder = T2.IdOrder JOIN Book AS T3 ON T2.ISBN = T3.ISBN WHERE T3.Title = 'Pride and Prejudice'
SELECT COUNT(T1.IdOrder) FROM Books_Order AS T1 JOIN Book AS T2 ON T1.ISBN = T2.ISBN WHERE T2.Title = 'Pride and Prejudice'
SELECT T1.IdOrder FROM Orders AS T1 JOIN Books_Order AS T2 ON T1.IdOrder = T2.IdOrder JOIN Book AS T3 ON T2.ISBN = T3.ISBN WHERE T3.Title = 'Pride and Prejudice' OR T3.Title = 'The Little Prince'
SELECT T1.IdOrder FROM Orders AS T1 JOIN Books_Order AS T2 ON T1.IdOrder = T2.IdOrder JOIN Book AS T3 ON T2.ISBN = T3.ISBN WHERE T3.Title = 'Pride & Prejudice' AND T3.Title = 'The Little Prince'
SELECT T1.ISBN FROM Books_Order AS T1 JOIN Orders AS T2 JOIN Client AS T3 WHERE T3.Name = 'Peter Doe' AND T2.IdOrder = T1.IdOrder
SELECT T1.ISBN FROM Books_Order AS T1 JOIN Orders AS T2 JOIN Client AS T3 WHERE T3.Name = 'Peter Doe' AND T2.IdOrder = T1.IdOrder UNION SELECT T1.ISBN FROM Books_Order AS T1 JOIN Orders AS T2 JOIN Client AS T3 WHERE T3.Name = 'James Smith' AND T2.IdOrder = T1.IdOrder
SELECT T1.Title FROM Book AS T1 INNER JOIN Author_Book AS T2 ON T1.ISBN = T2.ISBN INNER JOIN Orders AS T3 ON T2.ISBN = T3.ISBN WHERE T3.IdClient = (SELECT IdClient FROM Client WHERE Name = 'Peter Doe') AND T3.IdClient != (SELECT IdClient FROM Client WHERE Name = 'James Smith')
SELECT T1.Title FROM Book AS T1 JOIN Books_Order AS T2 ON T1.ISBN = T2.ISBN WHERE T2.IdOrder IN (SELECT IdOrder FROM Orders WHERE IdClient = 'Peter Doe') EXCEPT SELECT T1.Title FROM Book AS T1 JOIN Books_Order AS T2 ON T1.ISBN = T2.ISBN WHERE T2.IdOrder IN (SELECT IdOrder FROM Orders WHERE IdClient = 'James Smith')
SELECT T1."Name" FROM Client AS T1 INNER JOIN Orders AS T2 ON T1."IdClient" = T2."IdClient" INNER JOIN Books_Order AS T3 ON T2."IdOrder" = T3."IdOrder" INNER JOIN Book AS T4 ON T3."ISBN" = T4."ISBN" WHERE T4."Title" = "Pride and Prejudice"
SELECT T1.Name FROM Client AS T1 INNER JOIN Orders AS T2 ON T1.IdClient = T2.IdClient INNER JOIN Books_Order AS T3 ON T2.IdOrder = T3.IdOrder INNER JOIN Book AS T4 ON T3.ISBN = T4.ISBN WHERE T4.Title = 'Pride and Prejudice'
SELECT count(*) FROM book
SELECT Title FROM book ORDER BY Title ASC
SELECT "Title" FROM book ORDER BY "Pages" DESC
SELECT "Type", "Release" FROM book
SELECT Title, MAX(Chapters) AS max_chapters, MIN(Chapters) AS min_chapters FROM book GROUP BY Title
SELECT Title FROM book WHERE Type != "Poet"
SELECT avg(Rating) FROM review
SELECT "Title", "Rating" FROM book, review
SELECT review.Rating FROM review JOIN book ON review.Book_ID = book.Book_ID ORDER BY book.Chapters DESC LIMIT 1
SELECT Rank FROM review WHERE Book_ID = (SELECT Book_ID FROM book ORDER BY Pages ASC LIMIT 1) ORDER BY Rating DESC LIMIT 1
SELECT T1.Title FROM book AS T1 JOIN review AS T2 ON T1.Book_ID = T2.Book_ID ORDER BY T2.Rank DESC LIMIT 1
SELECT avg(Readers_in_Million) FROM review WHERE Book_ID IN (SELECT Book_ID FROM book WHERE Type = "Novel")
SELECT "Type", COUNT(*) FROM book GROUP BY "Type"
SELECT Type FROM book GROUP BY Type ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT Type FROM book GROUP BY Type HAVING COUNT(Book_ID) >= 3
SELECT T1.Title FROM book AS T1 JOIN review AS T2 ON T1.Book_ID = T2.Book_ID ORDER BY T2.Rating
SELECT "Title", "Audio" FROM book ORDER BY Readers_in_Million DESC
SELECT COUNT(Book_ID) FROM book WHERE Book_ID NOT IN ( SELECT Book_ID FROM review )
SELECT DISTINCT Type FROM book WHERE Chapters > 75 OR Chapters < 50
SELECT COUNT(DISTINCT Type) FROM book
SELECT "Type", "Title" FROM book WHERE "Book_ID" NOT IN (SELECT "Book_ID" FROM review)
SELECT count(*) FROM customer
SELECT count(*) FROM customer
SELECT Name FROM customer ORDER BY Level_of_Membership
SELECT "Name" FROM customer ORDER BY "Level_of_Membership" ASC
SELECT "Nationality", "Card_Credit" FROM customer
SELECT "Nationality", "Card_Credit" FROM customer
SELECT Name FROM customer WHERE Nationality = "England" OR Nationality = "Australia"
SELECT Name FROM customer WHERE Nationality = "England" OR Nationality = "Australia"
SELECT AVG(Card_Credit) FROM customer WHERE Level_of_Membership > 1
SELECT AVG(Card_Credit) FROM customer WHERE Level_of_Membership > 1
SELECT T1.Card_Credit FROM customer AS T1 JOIN customer ON T1.Customer_ID = customer.Customer_ID ORDER BY T1.Level_of_Membership DESC LIMIT 1
SELECT T1.Card_Credit FROM customer AS T1 WHERE T1.Level_of_Membership = (SELECT MAX(Level_of_Membership) FROM customer)
SELECT "Nationality", COUNT(*) FROM customer GROUP BY "Nationality"
SELECT "Nationality", COUNT("Customer_ID") FROM customer GROUP BY "Nationality"
SELECT Nationality FROM customer GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT Nationality FROM customer GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT Nationality FROM customer WHERE Card_Credit < 50 OR Card_Credit > 75
SELECT DISTINCT Nationality FROM customer WHERE Card_Credit > 50 AND Card_Credit < 75
SELECT c.Name, co.Dish_Name FROM customer AS c JOIN customer_order AS co ON c.Customer_ID = co.Customer_ID
SELECT c.Name, co.Dish_Name FROM customer AS c JOIN customer_order AS co ON c.Customer_ID = co.Customer_ID
SELECT T1.Name, T3.Dish_Name FROM customer AS T1 JOIN customer_order AS T2 ON T1.Customer_ID = T2.Customer_ID JOIN customer_order AS T3 ON T2.Dish_Name = T3.Dish_Name ORDER BY T2.Quantity DESC
SELECT T1.Name, T3.Dish_Name FROM customer AS T1 JOIN customer_order AS T2 ON T1.Customer_ID = T2.Customer_ID JOIN branch AS T3 ON T2.Branch_ID = T3.Branch_ID ORDER BY T2.Quantity DESC
SELECT c.Name, SUM(co.Quantity) AS Total_Quantity FROM customer AS c JOIN customer_order AS co ON c.Customer_ID = co.Customer_ID GROUP BY c.Name
SELECT c.Name, SUM(co.Quantity) AS Total_Quantity FROM customer AS c JOIN customer_order AS co ON c.Customer_ID = co.Customer_ID GROUP BY c.Name
SELECT c.Name FROM customer AS c JOIN customer_order AS co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID HAVING SUM(co.Quantity) > 1
SELECT T1.Name FROM customer AS T1 JOIN customer_order AS T2 ON T1.Customer_ID = T2.Customer_ID GROUP BY T1.Customer_ID HAVING SUM(T2.Quantity) > 1
SELECT DISTINCT Manager FROM branch
SELECT DISTINCT Manager FROM branch
SELECT Name FROM customer WHERE Customer_ID NOT IN (SELECT Customer_ID FROM customer_order)
SELECT Name FROM customer WHERE Customer_ID NOT IN (SELECT Customer_ID FROM customer_order)
SELECT COUNT(*) FROM member
SELECT Name FROM member ORDER BY Age
SELECT "Name", "Nationality" FROM member
SELECT Name FROM member WHERE Nationality NOT LIKE 'England'
SELECT Name FROM member WHERE Age = 19 OR Age = 20
SELECT Name FROM member ORDER BY Age DESC LIMIT 1
SELECT Nationality, COUNT(*) FROM member GROUP BY Nationality
SELECT Nationality FROM member GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT Nationality FROM member
SELECT T1.Name, T2.Club_Name FROM member AS T1 JOIN club_leader AS T3 ON T1.Member_ID = T3.Member_ID JOIN club AS T2 ON T3.Club_ID = T2.Club_ID
SELECT T1.Team_Leader FROM club AS T1 JOIN club_leader AS T2 ON T1.Club_ID = T2.Club_ID WHERE T1.Overall_Ranking > 100
SELECT T1.Team_Leader FROM club AS T1 JOIN club_leader AS T2 ON T1.Club_ID = T2.Club_ID WHERE T2.Year_Join < '2018'
SELECT T1.Team_Leader FROM club AS T1 JOIN club_leader AS T2 ON T1.Club_ID = T2.Club_ID WHERE T1.Club_Name = "Houston"
SELECT T1.Name FROM member AS T1 WHERE T1.Member_ID NOT IN (SELECT Club_ID FROM club_leader)
SELECT DISTINCT member.Nationality FROM member WHERE member.Age > 22 AND member.Age < 19
SELECT avg(m.Age) FROM member AS m JOIN club_leader AS cl ON m.Member_ID = cl.Member_ID WHERE cl.Club_ID IN (SELECT Club_ID FROM club)
SELECT Club_Name FROM club WHERE Club_Name LIKE '%state%'
SELECT T2.Collection_Subset_Name FROM Collection_Subset_Members AS T1 JOIN Collection_Subsets AS T2 ON T1.Collection_Subset_ID = T2.Collection_Subset_ID
SELECT Collection_Subset_Name FROM Collection_Subsets
SELECT "Collecrtion_Subset_Details" FROM Collection_Subsets WHERE "Collection_Subset_Name" = 'Top collection'
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Top collection'
SELECT T1.Document_Subset_Name FROM Document_Subsets AS T1 JOIN Document_Subset_Members AS T2 ON T1.Document_Subset_ID = T2.Document_Subset_ID
SELECT DISTINCT Document_Subset_Name FROM Document_Subsets
SELECT Document_Subset_Details FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000'
SELECT "Document_Subset_Details" FROM Document_Subsets WHERE "Document_Subset_Name" = 'Best for 2000'
SELECT "Document_Object_ID" FROM "Document_Objects"
SELECT Document_Object_ID FROM Document_Objects
SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin'
SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin'
SELECT T1.Owner FROM Document_Objects AS T1 WHERE T1.Description = 'Braeden Collection'
SELECT T1.Owner FROM Document_Objects AS T1 INNER JOIN Documents_in_Collections AS T2 ON T1.Document_Object_ID = T2.Document_Object_ID INNER JOIN Collections AS T3 ON T2.Collection_ID = T3.Collection_ID WHERE T3.Collection_Name = 'Braeden Collection'
SELECT T1.Owner FROM Document_Objects AS T1 INNER JOIN Documents_in_Collections AS T2 ON T1.Document_Object_ID = T2.Document_Object_ID INNER JOIN Collections AS T3 ON T2.Collection_ID = T3.Collection_ID WHERE T1.Description = 'Marlin'
SELECT T1.Owner FROM Document_Objects AS T1 INNER JOIN Documents_in_Collections AS T2 ON T1.Document_Object_ID = T2.Document_Object_ID WHERE T1.Owner = 'Marlin' AND T2.Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin' )
SELECT DISTINCT Description FROM Document_Objects
SELECT DISTINCT "Other_Details" FROM Document_Objects
SELECT COUNT(Document_Object_ID) FROM "Document_Objects" WHERE Owner = 'Marlin'
SELECT COUNT(Document_Objects.Document_Object_ID) FROM Document_Objects WHERE Document_Objects.Owner = "Marlin"
SELECT Document_Object_ID FROM Document_Objects WHERE Document_Object_ID NOT IN (SELECT Related_Document_Object_ID FROM Document_Subset_Members)
SELECT Document_Object_ID FROM Document_Objects WHERE Parent_Document_Object_ID IS NULL
SELECT Document_Objects.Document_Object_ID, COUNT(Document_Objects.Document_Object_ID) AS Number_of_Child_Documents FROM Document_Objects AS Document_Objects INNER JOIN Document_Objects AS Parent_Document_Objects ON Document_Objects.Parent_Document_Object_ID = Parent_Document_Objects.Document_Object_ID GROUP BY Document_Objects.Document_Object_ID
SELECT Document_Objects.Document_Object_ID, COUNT(Document_Objects.Document_Object_ID) AS Number_of_Child_Documents FROM Document_Objects JOIN Document_Objects ON Document_Objects.Parent_Document_Object_ID = Document_Objects.Document_Object_ID GROUP BY Document_Objects.Document_Object_ID
SELECT Collection_Name FROM Collections
SELECT Collection_Name FROM Collections
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Collection_Name FROM Collections WHERE Collection_ID = ( SELECT Related_Collection_ID FROM Collection_Subset_Members WHERE Collection_Subset_ID = ( SELECT Collection_Subset_ID FROM Collection_Subsets WHERE Collection_Subset_Name = 'Nice' ) )
SELECT Collection_Name FROM Collections WHERE Parent_Collection_ID = ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Nice' )
SELECT Collection_Name FROM Collections WHERE Collection_ID NOT IN (SELECT Related_Collection_ID FROM Collection_Subset_Members)
SELECT Collection_Name FROM Collections WHERE Collection_ID NOT IN (SELECT Related_Collection_ID FROM Collection_Subset_Members)
SELECT Document_Object_ID FROM Document_Objects WHERE Document_Object_ID IN ( SELECT Related_Document_Object_ID FROM Document_Subset_Members )
SELECT Document_Object_ID FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL
SELECT COUNT(DISTINCT Collection_ID) FROM Collections WHERE Parent_Collection_ID = ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best' )
SELECT COUNT(Collection_ID) FROM Collections AS c JOIN Collection_Subset_Members AS csm ON c.Collection_ID = csm.Related_Collection_ID WHERE c.Collection_Name = 'Best'
SELECT Document_Objects.Document_Object_ID FROM Document_Objects JOIN Document_Subset_Members ON Document_Objects.Document_Object_ID = Document_Subset_Members.Related_Document_Object_ID WHERE Document_Objects.Owner = 'Ransom'
SELECT Document_Object_ID FROM "Document_Objects" WHERE Owner = 'Ransom'
SELECT Collection_Subset_ID, Collection_Subset_Name, COUNT(Collection_ID) AS Number_of_Collections FROM Collection_Subset_Members GROUP BY Collection_Subset_ID, Collection_Subset_Name
SELECT Collection_Subset_ID, Collection_Subset_Name, COUNT(Collection_ID) AS Number_of_Collections FROM Collection_Subset_Members GROUP BY Collection_Subset_ID, Collection_Subset_Name
SELECT Document_Object_ID, COUNT(*) AS Number_of_Child FROM Document_Objects o JOIN Document_Subset_Members dsm ON o.Document_Object_ID = dsm.Related_Document_Object_ID GROUP BY Document_Object_ID ORDER BY Number_of_Child DESC LIMIT 1
SELECT Document_Object_ID, COUNT(*) FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL GROUP BY Document_Object_ID
SELECT Document_Object_ID, COUNT(*) AS num_related_documents FROM Document_Subset_Members GROUP BY Document_Object_ID ORDER BY num_related_documents ASC LIMIT 1
SELECT Document_Object_ID FROM Document_Objects GROUP BY Document_Object_ID ORDER BY COUNT(*) LIMIT 1
SELECT Document_Object_ID, COUNT(*) AS Number_of_Related_Documents FROM Documents_in_Collections GROUP BY Document_Object_ID HAVING COUNT(*) BETWEEN 2 AND 4
SELECT Document_Object_ID, COUNT(Related_Document_Object_ID) AS num_related_items FROM Document_Subset_Members JOIN Document_Objects ON Document_Subset_Members.Related_Document_Object_ID = Document_Objects.Document_Object_ID GROUP BY Document_Object_ID HAVING COUNT(Related_Document_Object_ID) BETWEEN 2 AND 4
SELECT DISTINCT T1.Owner FROM Document_Objects AS T1 INNER JOIN Document_Subset_Members AS T2 ON T1.Document_Object_ID = T2.Related_Document_Object_ID INNER JOIN Document_Subsets AS T3 ON T2.Document_Subset_ID = T3.Document_Subset_ID WHERE T3.Document_Subset_Name = 'Braeden'
SELECT DISTINCT D.Owner FROM Document_Objects AS D JOIN Document_Subset_Members AS DSM ON D.Document_Object_ID = DSM.Related_Document_Object_ID JOIN Document_Subsets AS DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID WHERE DS.Document_Subset_Name LIKE '%Braeden%' AND D.Owner = 'Braeden'
SELECT DISTINCT T1.Document_Subset_Name FROM Document_Subsets AS T1 JOIN Document_Subset_Members AS T2 ON T1.Document_Subset_ID = T2.Document_Subset_ID JOIN Document_Objects AS T3 ON T2.Related_Document_Object_ID = T3.Document_Object_ID WHERE T3.Owner = 'Braeden'
SELECT DISTINCT ds.Document_Subset_Name FROM Document_Subsets AS ds JOIN Document_Subset_Members AS dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Document_Objects AS do ON dsm.Related_Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Braeden'
SELECT "Document_Subset_ID", "Document_Subset_Name", COUNT(DISTINCT "Document_Object_ID") AS "Number_of_Documents" FROM "Document_Subsets" JOIN "Document_Subset_Members" ON "Document_Subsets"."Document_Subset_ID" = "Document_Subset_Members"."Document_Subset_ID" GROUP BY "Document_Subset_ID", "Document_Subset_Name"
SELECT d.Document_Subset_ID, d.Document_Subset_Name, COUNT(DISTINCT d.Document_Object_ID) AS Number_of_Different_Documents FROM Document_Subsets AS d JOIN Document_Subset_Members AS dm ON d.Document_Subset_ID = dm.Document_Subset_ID JOIN Document_Objects AS d_o ON dm.Document_Object_ID = d_o.Document_Object_ID GROUP BY d.Document_Subset_ID, d.Document_Subset_Name
SELECT Document_Subset_ID, Document_Subset_Name, COUNT(DISTINCT Document_Object_ID) AS Number_of_Documents FROM Document_Subsets INNER JOIN Document_Subset_Members ON Document_Subsets.Document_Subset_ID = Document_Subset_Members.Document_Subset_ID INNER JOIN Document_Objects ON Document_Subset_Members.Related_Document_Object_ID = Document_Objects.Document_Object_ID GROUP BY Document_Subset_ID, Document_Subset_Name ORDER BY Number_of_Documents DESC LIMIT 1
SELECT ds.Document_Subset_Name, dsm.Document_Subset_ID, COUNT(DISTINCT dso.Document_Object_ID) AS Number_of_Documents FROM Document_Subsets AS ds JOIN Document_Subset_Members AS dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Document_Objects AS dso ON dsm.Related_Document_Object_ID = dso.Document_Object_ID GROUP BY ds.Document_Subset_Name, ds.Document_Subset_ID ORDER BY Number_of_Documents DESC LIMIT 1
SELECT T1.Document_Object_ID FROM Document_Objects AS T1 INNER JOIN Document_Subset_Members AS T2 ON T1.Document_Object_ID = T2.Document_Object_ID INNER JOIN Document_Subsets AS T3 ON T2.Document_Subset_ID = T3.Document_Subset_ID WHERE T3.Document_Subset_Name = 'Best for 2000'
SELECT T1.Document_Object_ID FROM Document_Objects AS T1 INNER JOIN Document_Subset_Members AS T2 ON T1.Document_Object_ID = T2.Document_Object_ID INNER JOIN Document_Subsets AS T3 ON T2.Document_Subset_ID = T3.Document_Subset_ID WHERE T3.Document_Subset_Name = 'Best for 2000'
SELECT "Document_Subset_Name" AS Document_Subset_Name, "Document_Object_ID" AS Document_ID FROM "Document_Subsets" JOIN "Document_Subset_Members" ON "Document_Subsets"."Document_Subset_ID" = "Document_Subset_Members"."Document_Subset_ID" JOIN "Document_Objects" ON "Document_Subset_Members"."Related_Document_Object_ID" = "Document_Objects"."Document_Object_ID"
SELECT ds.Document_Subset_Name, do.Document_Object_ID FROM Document_Subsets AS ds JOIN Document_Subset_Members AS dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Document_Objects AS do ON dsm.Related_Document_Object_ID = do.Document_Object_ID
SELECT T1.Collection_Name FROM Collections AS T1 JOIN Documents_in_Collections AS T2 ON T1.Collection_ID = T2.Collection_ID JOIN Document_Objects AS T3 ON T2.Document_Object_ID = T3.Document_Object_ID WHERE T3.Owner = 'Ransom '
SELECT C.Collection_Name FROM Collections AS C JOIN Documents_in_Collections AS DIC ON C.Collection_ID = DIC.Collection_ID JOIN Document_Objects AS DO ON DIC.Document_Object_ID = DO.Document_Object_ID WHERE DO.Owner = 'Ransom'
SELECT COUNT(Collection_ID), Document_Object_ID FROM Documents_in_Collections GROUP BY Document_Object_ID
SELECT count(DISTINCT Collection_ID) FROM Documents_in_Collections
SELECT COUNT(Doi) FROM Documents_in_Collections AS Doi JOIN Collections AS Col ON Doi.Collection_ID = Col.Collection_ID WHERE Col.Collection_Name = 'Best'
SELECT COUNT(D.Document_Object_ID) FROM Documents_in_Collections AS D JOIN Collections AS C ON D.Collection_ID = C.Collection_ID WHERE C.Collection_Name = 'Best'
SELECT Document_Objects.Document_Object_ID FROM Document_Objects JOIN Documents_in_Collections ON Document_Objects.Document_Object_ID = Documents_in_Collections.Document_Object_ID JOIN Collections ON Documents_in_Collections.Collection_ID = Collections.Collection_ID WHERE Collections.Collection_Name = 'Best'
SELECT COUNT(Document_Object_ID) FROM Document_Objects JOIN Documents_in_Collections ON Document_Objects.Document_Object_ID = Documents_in_Collections.Document_Object_ID JOIN Collections ON Documents_in_Collections.Collection_ID = Collections.Collection_ID WHERE Collections.Collection_Name = 'Best'
SELECT Collections.Collection_Name, Collections.Collection_ID, COUNT(Documents_in_Collections.Document_Object_ID) AS Number_of_Documents FROM Collections JOIN Documents_in_Collections ON Collections.Collection_ID = Documents_in_Collections.Collection_ID GROUP BY Collections.Collection_ID, Collections.Collection_Name ORDER BY Number_of_Documents DESC LIMIT 1
SELECT C.Collection_Name, C.Collection_ID, ( SELECT COUNT(*) FROM Documents_in_Collections WHERE Collection_ID = C.Collection_ID ) AS document_count FROM Collections AS C WHERE C.Collection_Name = 'Best' ORDER BY document_count DESC LIMIT 1
SELECT D.Document_Object_ID FROM Document_Objects AS D JOIN Document_Subset_Members AS DSM ON D.Document_Object_ID = DSM.Document_Object_ID JOIN Document_Subsets AS DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID WHERE DS.Document_Subset_Name = 'Best for 2000' AND D.Description = 'Best'
SELECT Document_Object_ID FROM Document_Objects WHERE Document_Object_ID IN ( SELECT Related_Document_Object_ID FROM Document_Subset_Members WHERE Document_Subset_ID IN ( SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000' ) ) AND Document_Object_ID IN ( SELECT Document_Object_ID FROM Collections WHERE Collection_Name = 'Best' )
SELECT D.Document_Object_ID FROM Document_Objects AS D JOIN Documents_in_Collections AS DIC ON D.Document_Object_ID = DIC.Document_Object_ID JOIN Collections AS C ON DIC.Collection_ID = C.Collection_ID WHERE C.Collection_Name = 'Best' AND D.Document_Object_ID NOT IN ( SELECT Related_Document_Object_ID FROM Document_Subset_Members WHERE Document_Subset_ID = ( SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name = '2000' ) )
SELECT Document_Object_ID FROM "Document_Objects" WHERE Document_Object_ID NOT IN ( SELECT Document_Object_ID FROM "Document_Subset_Members" WHERE Document_Subset_ID = ( SELECT Document_Subset_ID FROM "Document_Subsets" WHERE Document_Subset_Name = 'Best for 2000' ) ) AND Collection_ID IN ( SELECT Collection_ID FROM "Collections" WHERE Collection_Name = 'Best' )
SELECT T1.Document_Object_ID FROM Document_Objects AS T1 INNER JOIN Document_Subset_Members AS T2 ON T1.Document_Object_ID = T2.Document_Object_ID INNER JOIN Document_Subsets AS T3 ON T2.Document_Subset_ID = T3.Document_Subset_ID WHERE T3.Document_Subset_Name = 'Best for 2000' OR T3.Document_Subset_Name = 'Best'
SELECT D.Document_Object_ID FROM Document_Objects AS D JOIN Document_Subset_Members AS DSM ON D.Document_Object_ID = DSM.Document_Object_ID JOIN Document_Subsets AS DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID WHERE DS.Document_Subset_Name = 'Best for 2000'
SELECT T1.Collection_Name FROM Collections AS T1 JOIN Collection_Subset_Members AS T2 ON T1.Collection_ID = T2.Related_Collection_ID WHERE T2.Collection_Subset_ID = ( SELECT Collection_Subset_ID FROM Collection_Subsets WHERE Collection_Subset_Name = 'Best' )
SELECT T1.Collection_Name FROM Collections AS T1 INNER JOIN Collection_Subset_Members AS T2 ON T1.Collection_ID = T2.Related_Collection_ID WHERE T2.Collection_Subset_ID = ( SELECT Collection_Subset_ID FROM Collection_Subsets WHERE Collection_Subset_Name = 'Best' )
SELECT COUNT(Collection_ID) FROM Collections AS c JOIN Collection_Subset_Members AS cms ON c.Collection_ID = cms.Related_Collection_ID WHERE cms.Collection_Subset_ID = (SELECT Collection_Subset_ID FROM Collection_Subsets WHERE Collection_Subset_Name = 'Best')
SELECT COUNT(DISTINCT Collection_ID) FROM Collections AS c JOIN Collection_Subset_Members AS csm ON c.Collection_ID = csm.Collection_ID JOIN Collections AS related_collection ON csm.Related_Collection_ID = related_collection.Collection_ID WHERE related_collection.Collection_Name = 'Best'
SELECT T1.Collection_Subset_Name FROM Collection_Subsets AS T1 INNER JOIN Collection_Subset_Members AS T2 ON T1.Collection_Subset_ID = T2.Collection_Subset_ID INNER JOIN Collections AS T3 ON T2.Collection_ID = T3.Collection_ID WHERE T3.Collection_Name = 'Best'
SELECT T1.Collection_Subset_Name FROM Collection_Subset_Members AS T1 INNER JOIN Collections AS T2 ON T1.Related_Collection_ID = T2.Collection_ID WHERE T2.Collection_Name = 'Best'
SELECT count(*) FROM songs WHERE name LIKE '%Love%'
SELECT name FROM songs ORDER BY name ASC
SELECT "name", "language" FROM songs
SELECT MAX(voice_sound_quality) FROM performance_score AS ps JOIN songs AS s ON ps.songs_id = s.id
SELECT T1.voice_sound_quality, T1.rhythm_tempo, T1.stage_presence FROM performance_score AS T1 JOIN participants AS T2 ON T1.participant_id = T2.id WHERE T2.name = 'Freeway'
SELECT id, language, original_artist FROM songs WHERE name != 'Love'
SELECT "name", "original_artist" FROM "songs" WHERE "english_translation" = 'All the streets of love'
SELECT DISTINCT pss.stage_presence FROM performance_score AS pss JOIN songs AS s ON pss.songs_id = s.id WHERE s.language = 'English'
SELECT T1.id, T1.name FROM participants AS T1 JOIN performance_score AS T2 ON T1.id = T2.participant_id GROUP BY T1.id, T1.name HAVING COUNT(T2.songs_id) >= 2
SELECT participants.id, participants.name, participants.popularity FROM participants JOIN performance_score ON participants.id = performance_score.participant_id GROUP BY participants.id ORDER BY COUNT(performance_score.songs_id)
SELECT p.id, p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id WHERE ps.voice_sound_quality = 5 OR ps.rhythm_tempo = 5
SELECT T1.voice_sound_quality FROM performance_score AS T1 JOIN songs AS T2 ON T1.songs_id = T2.id WHERE T2.name = 'The Balkan Girls' AND T2.english_translation = 'The Balkan Girls'
SELECT s.name FROM songs AS s JOIN performance_score AS ps ON s.id = ps.songs_id GROUP BY s.name ORDER BY COUNT(ps.songs_id) DESC LIMIT 1
SELECT COUNT(*) FROM performance_score WHERE stage_presence < 7 OR stage_presence > 9
SELECT COUNT(songs_id) FROM songs
SELECT language, AVG(rhythm_tempo) FROM songs JOIN performance_score ON songs.id = performance_score.songs_id GROUP BY language
SELECT DISTINCT T1.name FROM participants AS T1 INNER JOIN performance_score AS T2 ON T1.id = T2.participant_id INNER JOIN songs AS T3 ON T2.songs_id = T3.id WHERE T3.english_translation = 'English'
SELECT DISTINCT p.name, p.popularity FROM participants AS p JOIN performance_score AS ps ON p.id = ps.participant_id JOIN songs AS s ON ps.songs_id = s.id WHERE s.language IN ('Croatian', 'English')
SELECT name FROM songs WHERE name LIKE '%Is%'
SELECT DISTINCT original_artist FROM songs WHERE rhythm_tempo > 5 ORDER BY voice_sound_quality DESC
SELECT count(*) FROM City
SELECT count(*) FROM City
SELECT DISTINCT state FROM City
SELECT DISTINCT state FROM City
SELECT count(DISTINCT country) FROM City
SELECT COUNT(DISTINCT country) FROM City
SELECT city_name, city_code, state, country FROM City
SELECT city_name, city_code, state, country FROM City
SELECT latitude, longitude FROM City WHERE city_name = "Baltimore"
SELECT latitude, longitude FROM City WHERE city_name = "Baltimore"
SELECT city_name FROM City WHERE state = 'PA'
SELECT city_name FROM City WHERE state = 'PA'
SELECT count(*) FROM City WHERE country = 'Canada'
SELECT count(*) FROM City WHERE country = 'Canada'
SELECT city_name FROM City WHERE country = 'USA' ORDER BY latitude
SELECT T1.city_name FROM City AS T1 WHERE T1.country = 'USA' ORDER BY T1.latitude
SELECT state, COUNT(*) FROM City GROUP BY state
SELECT state, count(city_code) FROM City GROUP BY state
SELECT country, COUNT(city_code) FROM City GROUP BY country
SELECT country, COUNT(*) FROM City GROUP BY country
SELECT DISTINCT state FROM City GROUP BY state HAVING COUNT(*) >= 2
SELECT DISTINCT state FROM City
SELECT state FROM City GROUP BY state ORDER BY COUNT(*) DESC LIMIT 1
SELECT state FROM City GROUP BY state ORDER BY COUNT(*) DESC LIMIT 1
SELECT country FROM City GROUP BY country ORDER BY COUNT(*) LIMIT 1
SELECT DISTINCT country FROM City ORDER BY COUNT(*) LIMIT 1
SELECT Fname, LName FROM Student WHERE city_code LIKE 'MD%'
SELECT Fname, Lname FROM Student WHERE city_code LIKE 'MD'
SELECT count(*) FROM Student WHERE country = 'China'
SELECT count(*) FROM Student WHERE country = 'China'
SELECT "Fname", "Major" FROM Student WHERE city_code = 'Baltimore'
SELECT Fname, Major FROM Student WHERE city_code = ( SELECT city_code FROM City WHERE city_name = "Baltimore" )
SELECT country, COUNT(StuID) FROM Student WHERE country IN (SELECT country FROM City) GROUP BY country
SELECT T1.country, COUNT(T1.StuID) FROM Student AS T1 JOIN City AS T2 ON T1.city_code = T2.city_code GROUP BY T1.country
SELECT city_code, COUNT(StuID) FROM Student WHERE city_code IS NOT NULL GROUP BY city_code
SELECT "city_code", COUNT(StuID) FROM Student GROUP BY "city_code"
SELECT T1.state FROM City AS T1 JOIN Student AS T2 ON T1.city_code = T2.city_code GROUP BY T1.state ORDER BY COUNT(T2.StuID) DESC LIMIT 1
SELECT state FROM City JOIN Student ON City.city_code = Student.city_code GROUP BY state ORDER BY COUNT(Student.StuID) DESC LIMIT 1
SELECT T1.country FROM City AS T1 JOIN Student AS T2 ON T1.city_code = T2.city_code GROUP BY T1.country ORDER BY COUNT(T2.StuID) ASC LIMIT 1
SELECT max(country) FROM Student
SELECT T1.city_name FROM City AS T1 JOIN Student AS T2 ON T1.city_code = T2.city_code GROUP BY T1.city_name HAVING count(T2.StuID) >= 3
SELECT T1.city_name FROM City AS T1 JOIN Student AS T2 ON T1.city_code = T2.city_code GROUP BY T1.city_code HAVING count(T2.StuID) >= 3
SELECT DISTINCT state FROM City JOIN Student ON City.city_code = Student.city_code GROUP BY state HAVING count(Student.StuID) > 5
SELECT state FROM City GROUP BY state HAVING count(StuID) > 5
SELECT StuID FROM Student WHERE country != 'USA'
SELECT DISTINCT StuID FROM Student WHERE country <> 'USA'
SELECT StuID FROM Student WHERE Sex = 'F' AND city_code LIKE 'PA%'
SELECT StuID FROM Student WHERE Sex = 'Female' AND state = 'PA'
SELECT StuID FROM Student WHERE Sex = 'Male' AND country != 'USA'
SELECT StuID FROM Student WHERE Sex = 'Male' AND country != 'USA'
SELECT T1.distance FROM Direct_distance AS T1 JOIN City AS T2 ON T1.city1_code = T2.city_code WHERE T2.city_name = 'BAL' AND T1.city2_code = 'CHI'
SELECT T1.distance FROM Direct_distance AS T1 JOIN City AS T2 ON T1.city1_code = T2.city_code JOIN City AS T3 ON T1.city2_code = T3.city_code WHERE T2.city_name = 'BAL' AND T3.city_name = 'CHI'
SELECT T1.distance FROM Direct_distance AS T1 JOIN City AS T2 ON T1.city1_code = T2.city_code WHERE T2.city_name = "Boston" AND T1.city2_code = "Newark"
SELECT T1.distance FROM Direct_distance AS T1 JOIN City AS T2 ON T1.city1_code = T2.city_code JOIN City AS T3 ON T1.city2_code = T3.city_code WHERE T2.city_name = 'Boston' AND T3.city_name = 'Newark'
SELECT AVG(distance) FROM Direct_distance
SELECT AVG(distance) FROM Direct_distance AS d1 JOIN Direct_distance AS d2 ON d1.city1_code = d2.city2_code WHERE d1.city1_code != d2.city2_code
SELECT city1_code FROM Direct_distance ORDER BY distance DESC LIMIT 2
SELECT city1_code FROM Direct_distance ORDER BY distance DESC LIMIT 1
SELECT T1.city1_code FROM Direct_distance AS T1 JOIN City AS T2 ON T1.city1_code = T2.city_code JOIN Direct_distance AS T3 ON T1.city2_code = T3.city2_code WHERE T1.distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT DISTINCT city1_code FROM Direct_distance WHERE distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT T1.city1_code, T2.city2_code FROM Direct_distance AS T1 JOIN Direct_distance AS T2 ON T1.city2_code = T2.city1_code WHERE T1.distance < 1000
SELECT DISTINCT city1_code FROM Direct_distance WHERE distance < 1000
SELECT SUM(distance) FROM Direct_distance WHERE city1_code = 'BAL' OR city2_code = 'BAL'
SELECT SUM(dd.distance) FROM Direct_distance AS dd JOIN City AS c1 ON dd.city1_code = c1.city_code WHERE c1.city_code = 'BAL'
SELECT avg(DD.distance) FROM Direct_distance AS DD JOIN City AS C1 ON DD.city1_code = C1.city_code WHERE C1.city_name = 'Boston' AND DD.city2_code NOT IN (SELECT city_code FROM City WHERE city_name = 'Boston')
SELECT avg(DD.distance) FROM Direct_distance AS DD JOIN City AS C1 ON DD.city1_code = C1.city_code WHERE C1.city_name = 'Boston' JOIN City AS C2 ON DD.city2_code = C2.city_code
SELECT T1.city_name FROM City AS T1 JOIN Direct_distance AS T2 ON T1.city_code = T2.city1_code WHERE T1.city_name = 'Chicago' ORDER BY T2.distance ASC LIMIT 1
SELECT city_name FROM City WHERE city_code = (SELECT city_code FROM City WHERE city_name = 'Chicago') LIMIT 1
SELECT T1.city_name FROM City AS T1 JOIN Direct_distance AS T2 ON T1.city_code = T2.city1_code WHERE T1.city_name = 'Boston' ORDER BY T2.distance DESC LIMIT 1
SELECT T1.city_name FROM City AS T1 JOIN Direct_distance AS T2 ON T1.city_code = T2.city1_code WHERE T1.city_name = 'Boston' ORDER BY T2.distance DESC LIMIT 1
SELECT T1.city_code, SUM(T2.distance) AS total_distance FROM City AS T1 JOIN Direct_distance AS T2 ON T1.city_code = T2.city1_code WHERE T1.city_code != T2.city2_code GROUP BY T1.city_code
SELECT "city_code", SUM(distance) FROM Direct_distance GROUP BY "city_code"
SELECT T1.city_name, AVG(T2.distance) FROM City AS T1 JOIN Direct_distance AS T2 ON T1.city_code = T2.city1_code GROUP BY T1.city_name
SELECT T1.city_name, AVG(T2.distance) FROM City AS T1 JOIN Direct_distance AS T2 ON T1.city_code = T2.city1_code GROUP BY T1.city_name
SELECT T1.distance FROM Direct_distance AS T1 JOIN City AS T2 ON T1.city1_code = T2.city_code JOIN Student AS T3 ON T2.city_code = T3.city_code WHERE T3.Fname = 'Linda' AND T3.LName = 'Smith' INTERSECT SELECT T1.distance FROM Direct_distance AS T1 JOIN City AS T2 ON T1.city2_code = T2.city_code JOIN Student AS T3 ON T2.city_code = T3.city_code WHERE T3.Fname = 'Tracy' AND T3.LName = 'Kim'
SELECT T1.distance FROM Direct_distance AS T1 JOIN City AS T2 ON T1.city1_code = T2.city_code WHERE T2.LName = 'Linda' AND T2.Fname = 'Smith' OR T2.LName = 'Tracy' AND T2.Fname = 'Kim'
SELECT Fname, Lname FROM Student ORDER BY StuID LIMIT 1
SELECT T1.Fname, T1.LName FROM Student AS T1 JOIN City AS T2 ON T1.city_code = T2.city_code JOIN City AS T3 ON T1.Advisor = T3.city_code ORDER BY STCUBE( T2.latitude, T2.longitude, T3.latitude, T3.longitude ) DESC LIMIT 1
SELECT T1.state FROM City AS T1 JOIN Student AS T2 ON T1.city_code = T2.city_code WHERE T2.Fname = 'Linda'
SELECT T1.state FROM City AS T1 JOIN Student AS T2 ON T1.city_code = T2.city_code WHERE T2.Fname = "Linda"
SELECT * FROM Sailors WHERE age > 30
SELECT * FROM Sailors WHERE age > 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT T1.name FROM Boats AS T1 JOIN Reserves AS T2 ON T1.bid = T2.bid WHERE T2.sid = 1
SELECT T1.bid FROM Reserves AS T1 JOIN Sailors AS T2 ON T1.sid = T2.sid WHERE T2.sid = 1
SELECT S.name FROM Sailors AS S JOIN Reserves AS R ON S.sid = R.sid WHERE R.bid = 102
SELECT T1.name FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid = 102
SELECT DISTINCT bid FROM Reserves
SELECT bid FROM Reserves
SELECT name FROM Sailors WHERE name LIKE '%e%'
SELECT name FROM Sailors WHERE name LIKE '%e%'
SELECT DISTINCT sid FROM Sailors WHERE age > (SELECT MAX(age) FROM Sailors)
SELECT sid FROM Sailors WHERE age != (SELECT min(age) FROM Sailors)
SELECT DISTINCT name FROM Sailors WHERE age > (SELECT MAX(age) FROM Sailors WHERE rating > 7)
SELECT DISTINCT name FROM Sailors WHERE age > (SELECT min(age) FROM Sailors WHERE rating > 7)
SELECT T1.name, T1.sid FROM Sailors AS T1 INNER JOIN Reserves AS T2 ON T1.sid = T2.sid
SELECT T1.name, T1.sid FROM Sailors AS T1 INNER JOIN Reserves AS T2 ON T1.sid = T2.sid
SELECT T1.sid, T1.name FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid GROUP BY T1.sid HAVING COUNT(T2.bid) > 1
SELECT DISTINCT name FROM Sailors WHERE sid IN (SELECT sid FROM Reserves GROUP BY sid HAVING COUNT(bid) >= 2)
SELECT DISTINCT T1.sid FROM Reserves AS T1 JOIN Boats AS T2 ON T1.bid = T2.bid WHERE T2.color = 'red' OR T2.color = 'blue'
SELECT T1.sid FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid IN (SELECT bid FROM Boats WHERE color IN ("red", "blue"))
SELECT T1.name, T1.sid FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid IN (SELECT bid FROM Boats WHERE color = "red" OR color = "blue")
SELECT T1.name, T1.sid FROM Sailors AS T1 INNER JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid IN (SELECT bid FROM Boats WHERE color IN ('red', 'blue'))
SELECT T1.sid FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid IN (SELECT bid FROM Boats WHERE color = "red") AND T2.bid IN (SELECT bid FROM Boats WHERE color = "blue")
SELECT T1.sid FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid JOIN Boats AS T3 ON T2.bid = T3.bid WHERE T3.color = "red" OR T3.color = "blue"
SELECT T1.name, T1.sid FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid IN (SELECT bid FROM Boats WHERE color = 'red') AND T2.bid IN (SELECT bid FROM Boats WHERE color = 'blue')
SELECT T1.name, T1.sid FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid JOIN Boats AS T3 ON T2.bid = T3.bid WHERE T3.color = 'red' OR T3.color = 'blue'
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT name, sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT name, sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT T1.name FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid = 103
SELECT T1.name FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid = 103
SELECT name FROM Sailors WHERE rating > (SELECT max(rating) FROM Sailors WHERE name = 'Luis')
SELECT name FROM Sailors WHERE rating > (SELECT max(rating) FROM Sailors WHERE name = 'Luis')
SELECT name FROM Sailors WHERE rating > (SELECT max(rating) FROM Sailors WHERE name = 'Luis')
SELECT name FROM Sailors WHERE rating > (SELECT max(rating) FROM Sailors WHERE name = 'Luis')
SELECT Sailors.name, Sailors.sid FROM Sailors WHERE Sailors.rating > 2 AND Sailors.sid IN (SELECT sid FROM Reserves)
SELECT Sailors.name, Sailors.sid FROM Sailors WHERE Sailors.rating >= 3 AND Sailors.sid IN (SELECT sid FROM Reserves)
SELECT name, age FROM Sailors ORDER BY age DESC LIMIT 1
SELECT name, age FROM Sailors ORDER BY age DESC LIMIT 1
SELECT count(*) FROM Sailors
SELECT COUNT(*) FROM Sailors
SELECT avg(age) FROM Sailors WHERE rating = 7
SELECT avg(age) FROM Sailors WHERE rating = 7
SELECT COUNT(sid) FROM Sailors WHERE name LIKE 'D%'
SELECT count(*) FROM Sailors WHERE name LIKE 'D%'
SELECT avg(rating), max(age) FROM Sailors
SELECT avg(rating), max(age) FROM Sailors
SELECT count(Reserves.bid), Boats.name FROM Reserves INNER JOIN Boats ON Reserves.bid = Boats.bid GROUP BY Boats.name
SELECT B.name, COUNT(R.bid) AS reservation_count FROM Boats AS B JOIN Reserves AS R ON B.bid = R.bid GROUP BY B.name
SELECT bid, COUNT(*) FROM Reserves WHERE bid > 50 GROUP BY bid
SELECT B.name, COUNT(R.bid) AS reservation_count FROM Boats AS B JOIN Reserves AS R ON B.bid = R.bid WHERE B.bid > 50 GROUP BY B.bid
SELECT b.name, COUNT(r.bid) AS num_reservations FROM Boats AS b JOIN Reserves AS r ON b.bid = r.bid GROUP BY b.bid HAVING COUNT(r.bid) > 1
SELECT B.name, COUNT(R.bid) AS reservation_count FROM Boats AS B JOIN Reserves AS R ON B.bid = R.bid GROUP BY B.bid HAVING COUNT(R.bid) > 1
SELECT c.name, COUNT(r.sid) FROM Boats AS c JOIN Reserves AS r ON c.bid = r.bid WHERE r.sid > 1 GROUP BY c.name
SELECT B.name, COUNT(R.bid) AS num_reservations FROM Reserves R JOIN Boats B ON R.bid = B.bid WHERE R.sid > 1 GROUP BY B.name
SELECT rating, avg(age) FROM Sailors WHERE sid IN (SELECT sid FROM Reserves WHERE bid IN (SELECT bid FROM Boats WHERE color = 'red')) GROUP BY rating
SELECT s.rating, AVG(s.age) FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid IN (SELECT bid FROM Boats WHERE color = 'red') GROUP BY s.rating
SELECT name, rating, age FROM Sailors ORDER BY rating, age
SELECT name, rating, age FROM Sailors ORDER BY rating, age
SELECT count(*) FROM Boats
SELECT count(*) FROM Boats
SELECT count(*) FROM Boats WHERE color = 'red'
SELECT count(*) FROM Boats WHERE color = 'red'
SELECT T1.name FROM Boats AS T1 JOIN Reserves AS T2 ON T1.bid = T2.bid WHERE T2.sid IN (SELECT sid FROM Sailors WHERE age BETWEEN 20 AND 30)
SELECT T1.name FROM Boats AS T1 JOIN Reserves AS T2 ON T1.bid = T2.bid WHERE T2.sid IN (SELECT sid FROM Sailors WHERE age BETWEEN 20 AND 30)
SELECT name FROM Sailors WHERE rating > (SELECT MAX(rating) FROM Sailors WHERE sid IN (SELECT sid FROM Reserves WHERE bid IN (SELECT bid FROM Boats WHERE color = 'red')))
SELECT name FROM Sailors WHERE rating > (SELECT MAX(rating) FROM Sailors WHERE sid IN (SELECT sid FROM Reserves WHERE bid IN (SELECT bid FROM Boats WHERE color = 'red')))
SELECT max(rating) FROM Sailors
SELECT MAX(rating) FROM Sailors
SELECT T1.name FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid = (SELECT bid FROM Boats WHERE name = 'Melon')
SELECT T1.name FROM Sailors AS T1 JOIN Reserves AS T2 ON T1.sid = T2.sid WHERE T2.bid = (SELECT bid FROM Boats WHERE name = 'Melon')
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT T1.Model FROM headphone AS T1 JOIN stock AS T2 ON T1.Headphone_ID = T2.Headphone_ID ORDER BY T1.Price DESC LIMIT 1
SELECT T1.Model FROM headphone AS T1 JOIN stock AS T2 ON T1.Headphone_ID = T2.Headphone_ID ORDER BY T1.Price DESC LIMIT 1
SELECT DISTINCT Model FROM headphone ORDER BY Model
SELECT DISTINCT Model FROM headphone ORDER BY Model
SELECT Class FROM headphone GROUP BY Class ORDER BY COUNT(*) DESC LIMIT 1
SELECT Class FROM headphone GROUP BY Class ORDER BY COUNT(*) DESC LIMIT 1
SELECT Class FROM headphone GROUP BY Class HAVING COUNT(*) > 2
SELECT Class FROM headphone GROUP BY Class HAVING COUNT(*) <= 2
SELECT "Class", count(*) FROM headphone WHERE "Price" > 200 GROUP BY "Class"
SELECT Class, COUNT(DISTINCT Headphone_ID) FROM headphone WHERE Price > 200 GROUP BY Class
SELECT DISTINCT Earpads FROM headphone
SELECT DISTINCT Earpads FROM headphone
SELECT Earpads FROM headphone GROUP BY Earpads ORDER BY COUNT(*) DESC LIMIT 2
SELECT Earpads FROM headphone GROUP BY Earpads ORDER BY COUNT(*) DESC LIMIT 2
SELECT Model, Class, Construction FROM headphone ORDER BY Price LIMIT 1
SELECT Model, Class, Construction FROM headphone ORDER BY Price ASC LIMIT 1
SELECT Construction, AVG(Price) FROM headphone GROUP BY Construction
SELECT Construction, AVG(Price) FROM headphone GROUP BY Construction
SELECT distinct Class FROM headphone WHERE Earpads LIKE '%Bowls%'INTERSECT SELECT distinct Class FROM headphone WHERE Earpads LIKE '%Comfort Pads%'
SELECT DISTINCT Class FROM headphone WHERE Earpads = 'Bowls' INTERSECT SELECT DISTINCT Class FROM headphone WHERE Earpads = 'Comfort Pads'
SELECT Earpads FROM headphone WHERE Construction != 'plastic'
SELECT Earpads FROM headphone WHERE Construction != 'plastic'
SELECT Model FROM headphone WHERE Price < (SELECT AVG(Price) FROM headphone)
SELECT Model FROM headphone WHERE Price < (SELECT AVG(Price) FROM headphone)
SELECT Name FROM store ORDER BY Date_Opened
SELECT Name FROM store ORDER BY Date_Opened
SELECT Name, Parking FROM store WHERE Neighborhood = 'Tarzana'
SELECT Name, Parking FROM store WHERE Neighborhood = "Tarzana"
SELECT DISTINCT Neighborhood FROM store
SELECT COUNT(DISTINCT Neighborhood) FROM store
SELECT Neighborhood, COUNT(Store_ID) FROM store GROUP BY Neighborhood
SELECT Neighborhood, COUNT(Store_ID) FROM store GROUP BY Neighborhood
SELECT T1.Name FROM store AS T1 JOIN stock AS T2 ON T1.Store_ID = T2.Store_ID GROUP BY T1.Name ORDER BY SUM(T2.Quantity) DESC LIMIT 1
SELECT T1.Name, SUM(T2.Quantity) FROM store AS T1 JOIN stock AS T2 ON T1.Store_ID = T2.Store_ID GROUP BY T1.Name
SELECT Name FROM store WHERE Store_ID NOT IN (SELECT Store_ID FROM stock)
SELECT Name FROM store WHERE Quantity = 0
SELECT T1.Model FROM headphone AS T1 JOIN stock AS T2 ON T1.Headphone_ID = T2.Headphone_ID WHERE T2.Quantity = 0
SELECT T1.Model FROM headphone AS T1 WHERE NOT EXISTS (SELECT 1 FROM stock AS T2 WHERE T1.Headphone_ID = T2.Headphone_ID)
SELECT T1.Model FROM headphone AS T1 JOIN stock AS T2 ON T1.Headphone_ID = T2.Headphone_ID GROUP BY T1.Model ORDER BY SUM(T2.Quantity) DESC LIMIT 1
SELECT T1.Model FROM headphone AS T1 JOIN stock AS T2 ON T1.Headphone_ID = T2.Headphone_ID GROUP BY T1.Model ORDER BY SUM(T2.Quantity) DESC LIMIT 1
SELECT Quantity FROM stock WHERE Store_ID = (SELECT Store_ID FROM store WHERE Neighborhood = 'Woodman')
SELECT SUM(stock.Quantity) FROM stock JOIN store ON stock.Store_ID = store.Store_ID WHERE store.Neighborhood = 'Woodman'
SELECT Neighborhood FROM store WHERE Store_ID NOT IN (SELECT Store_ID FROM stock)
SELECT T1.Neighborhood FROM store AS T1 WHERE T1.Store_ID NOT IN (SELECT Store_ID FROM stock)
SELECT count(*) FROM conference
SELECT count(*) FROM conference
SELECT DISTINCT Conference_Name FROM conference
SELECT DISTINCT Conference_Name FROM conference
SELECT "Conference_Name", "Year", "Location" FROM "conference"
SELECT "Conference_Name", "Year", "Location" FROM conference
SELECT "Conference_Name", COUNT(*) FROM conference GROUP BY "Conference_Name"
SELECT "Conference_Name", COUNT(Conference_ID) AS "Number of Occurrences" FROM conference GROUP BY "Conference_Name"
SELECT Year, COUNT(Conference_ID) AS Number_of_conferences FROM conference GROUP BY Year
SELECT count(*) FROM conference
SELECT max(Year) FROM conference
SELECT Year FROM conference GROUP BY Year ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT Location FROM conference
SELECT DISTINCT Location FROM conference
SELECT "Institution_Name", "Location", "Founded" FROM institution
SELECT "Institution_Name", "Location", "Founded" FROM institution
SELECT COUNT(*) FROM institution WHERE Founded BETWEEN 1850 AND 1900
SELECT COUNT(DISTINCT Institution_ID) FROM institution WHERE Founded BETWEEN 1850 AND 1900
SELECT "Institution_Name", "Location" FROM institution ORDER BY "Founded" DESC LIMIT 1
SELECT Institution_Name, Location FROM institution WHERE Founded = (SELECT MAX(Founded) FROM institution)
SELECT T1.Institution_Name, COUNT(T2.staff_ID) FROM institution AS T1 JOIN staff AS T2 ON T1.Institution_ID = T2.Institution_ID WHERE T1.Founded > 1800 GROUP BY T1.Institution_Name
SELECT T1.Institution_Name FROM institution AS T1 JOIN staff AS T2 ON T1.Institution_ID = T2.Institution_ID WHERE T1.Founded > 1800
SELECT "Institution_Name" FROM institution WHERE "Institution_ID" NOT IN (SELECT "Institution_ID" FROM staff)
SELECT Institution_Name FROM institution WHERE Institution_ID NOT IN (SELECT Institution_ID FROM staff)
SELECT name FROM staff WHERE Age > (SELECT AVG(Age) FROM staff)
SELECT name FROM staff WHERE Age > (SELECT AVG(Age) FROM staff)
SELECT max(Age), min(Age) FROM staff WHERE Nationality = 'United States'
SELECT max(Age), min(Age) FROM staff
SELECT T1.Conference_Name FROM conference AS T1 JOIN conference_participation AS T2 ON T1.Conference_ID = T2.Conference_ID JOIN staff AS T3 ON T2.staff_ID = T3.staff_ID WHERE T3.Nationality = 'Canada'
SELECT "Conference_Name" FROM conference WHERE CONFERENCE_ID IN (SELECT Conference_ID FROM conference_participation WHERE staff_ID IN (SELECT staff_ID FROM staff WHERE Nationality = 'Canada'))
SELECT T1.name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.role = 'speaker' INTERSECT SELECT name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.role = 'sponsor'
SELECT T1.name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.role = 'speaker' INTERSECT SELECT T1.name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.role = 'sponsor'
SELECT T1.name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.role = 'ACL' UNION ALL SELECT T1.name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.role = 'Naccl'
SELECT T1.name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.Conference_ID IN (SELECT Conference_ID FROM conference WHERE Conference_Name = 'ACL') AND EXISTS (SELECT Conference_ID FROM conference WHERE Conference_Name = 'NACCL') AND T2.Conference_ID IN (SELECT Conference_ID FROM conference WHERE Conference_Name = 'NACCL')
SELECT T1.name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.Conference_ID IN (SELECT Conference_ID FROM conference WHERE Year = 2003 OR Year = 2004)
SELECT T1.name FROM staff AS T1 JOIN conference_participation AS T2 ON T1.staff_ID = T2.staff_ID WHERE T2.Conference_ID IN (SELECT Conference_ID FROM conference WHERE Year BETWEEN 2003 AND 2004)
SELECT c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS num_participants FROM conference AS c JOIN conference_participation AS cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name, c.Year
SELECT c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS Number_of_Participants FROM conference AS c JOIN conference_participation AS cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID
SELECT Conference_Name FROM conference WHERE Conference_ID IN (SELECT Conference_ID FROM conference_participation GROUP BY Conference_ID ORDER BY COUNT(*) DESC LIMIT 2)
SELECT Conference_Name FROM conference WHERE Conference_ID IN (SELECT Conference_ID FROM conference_participation GROUP BY Conference_ID ORDER BY COUNT(*) DESC LIMIT 2)
SELECT name, nationality FROM staff WHERE staff_ID NOT IN (SELECT staff_ID FROM conference_participation WHERE Conference_ID IN (SELECT Conference_ID FROM conference WHERE Conference_Name LIKE '%ACL%'))
SELECT name, nationality FROM staff WHERE staff_ID NOT IN (SELECT staff_ID FROM conference_participation WHERE Conference_ID IN (SELECT Conference_ID FROM conference WHERE Conference_Name LIKE '%ACL%'))
SELECT T1.Institution_Name, T1.Location FROM institution AS T1 WHERE T1.Institution_ID NOT IN (SELECT Conference_ID FROM conference_participation WHERE Year = 2004)
SELECT T1.Institution_Name, T1.Location FROM institution AS T1 WHERE T1.Institution_ID NOT IN (SELECT Conference_ID FROM conference_participation WHERE Year = 2004 AND staff_ID IS NULL)
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT pilot_name FROM PilotSkills ORDER BY age
SELECT pilot_name FROM PilotSkills ORDER BY age
SELECT * FROM PilotSkills WHERE age < 30
SELECT * FROM PilotSkills WHERE age < 30
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND age < 35
SELECT pilot_name FROM PilotSkills WHERE age < 35 AND plane_name = "Piper Cub"
SELECT Hangar.location FROM Hangar JOIN PilotSkills ON Hangar.plane_name = PilotSkills.plane_name WHERE Hangar.plane_name = 'F-14 Fighter'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT count(distinct location) FROM Hangar
SELECT count(distinct location) FROM Hangar
SELECT Hangar.plane_name FROM PilotSkills WHERE pilot_name = 'Jones' AND age = 32
SELECT T1.plane_name FROM PilotSkills AS T1 JOIN Hangar AS T2 ON T1.plane_name = T2.plane_name WHERE T1.pilot_name = 'Jones' AND T1.age = 32
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT count(*) FROM PilotSkills WHERE age > 40
SELECT COUNT(pilot_name) FROM PilotSkills WHERE age < 35 AND plane_name = "B-52 Bomber"
SELECT COUNT(*) FROM PilotSkills WHERE age < 35 AND plane_name = "B-52 Bomber"
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' ORDER BY age ASC LIMIT 1
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' ORDER BY age ASC LIMIT 1
SELECT T1.plane_name FROM Hangar AS T1 JOIN PilotSkills AS T2 ON T1.plane_name = T2.plane_name GROUP BY T1.plane_name ORDER BY COUNT(T2.pilot_name) DESC LIMIT 1
SELECT T1.plane_name FROM Hangar AS T1 INNER JOIN PilotSkills AS T2 ON T1.plane_name = T2.plane_name GROUP BY T1.plane_name ORDER BY COUNT(T2.plane_name) DESC LIMIT 1
SELECT plane_name FROM Hangar ORDER BY COUNT(pilot_name) ASC LIMIT 1
SELECT T1.plane_name FROM Hangar AS T1 INNER JOIN PilotSkills AS T2 ON T1.plane_name = T2.plane_name GROUP BY T1.plane_name ORDER BY COUNT(T2.plane_name) ASC LIMIT 1
SELECT COUNT(pilot_name) FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE location = 'Chicago')
SELECT COUNT(pilot_name) FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE location = 'Chicago')
SELECT "plane_name" FROM PilotSkills WHERE pilot_name = 'Smith' AND age = 41
SELECT T1.plane_name FROM PilotSkills AS T1 JOIN Hangar AS T2 ON T1.plane_name = T2.plane_name WHERE T1.pilot_name = 'Smith' AND T1.age = 41
SELECT COUNT(DISTINCT plane_name) FROM Hangar
SELECT count(DISTINCT plane_name) FROM PilotSkills
SELECT COUNT(plane_name) FROM PilotSkills WHERE pilot_name = 'Smith'
SELECT count(*) FROM Hangar WHERE location = 'Smith'
SELECT count(plane_name) FROM PilotSkills WHERE age > 40
SELECT count(*) FROM PilotSkills WHERE age > 40
SELECT pilot_name FROM PilotSkills WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM PilotSkills WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM PilotSkills ORDER BY age DESC
SELECT pilot_name FROM PilotSkills ORDER BY age DESC
SELECT location FROM Hangar ORDER BY plane_name
SELECT location FROM Hangar ORDER BY plane_name
SELECT DISTINCT plane_name FROM Hangar WHERE plane_name IN (SELECT plane_name FROM PilotSkills)
SELECT DISTINCT plane_name FROM Hangar ORDER BY plane_name
SELECT COUNT(pilot_name) FROM PilotSkills WHERE age < 30 OR age > 40
SELECT count(*) FROM PilotSkills WHERE age > 40 OR age < 30
SELECT T1.pilot_name, T1.age FROM PilotSkills AS T1 JOIN Hangar AS T2 ON T1.plane_name = T2.plane_name WHERE (T1.plane_name = 'Piper Cub' AND T1.age > 35) OR (T1.plane_name = 'F-14 Fighter' AND T1.age < 30)
SELECT T1.pilot_name, T1.age FROM PilotSkills AS T1 JOIN Hangar AS T2 ON T1.plane_name = T2.plane_name WHERE (T1.plane_name = 'Piper Cub' AND T1.age > 35) OR (T1.plane_name = 'F-14 Fighter' AND T1.age < 30)
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND pilot_name NOT IN (SELECT pilot_name FROM PilotSkills WHERE plane_name = 'B-52 Bomber')
SELECT pilot_name FROM PilotSkills WHERE plane_name != 'B-52 Bomber'
SELECT pilot_name FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE plane_name IN ('Piper Cub', 'B-52 Bomber'))
SELECT pilot_name FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE plane_name = 'Piper Cub') AND plane_name IN (SELECT plane_name FROM Hangar WHERE plane_name = 'B-52 Bomber')
SELECT AVG(age), MIN(age) FROM PilotSkills GROUP BY pilot_name
SELECT avg(age), min(age) FROM PilotSkills GROUP BY pilot_name
SELECT pilot_name FROM PilotSkills GROUP BY pilot_name HAVING COUNT(DISTINCT location) = 2
SELECT pilot_name FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE location IN ('Austin', 'Boston'))
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'F-14 Fighter')
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'F-14 Fighter')
SELECT AVG(PilotSkills.age) FROM PilotSkills JOIN Hangar ON PilotSkills.plane_name = Hangar.plane_name
SELECT plane_name, AVG(age) FROM PilotSkills GROUP BY plane_name
SELECT plane_name, COUNT(*) FROM Hangar GROUP BY plane_name
SELECT plane_name, COUNT(*) FROM Hangar GROUP BY plane_name
SELECT pilot_name FROM PilotSkills ORDER BY age DESC, plane_name
SELECT Hangar.plane_name, MAX(PilotSkills.age) AS oldest_pilot_age FROM PilotSkills JOIN Hangar ON PilotSkills.plane_name = Hangar.plane_name GROUP BY Hangar.plane_name
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT T1.plane_name, MAX(PilotSkills.pilot_name) AS oldest_pilot FROM Hangar AS T1 INNER JOIN PilotSkills AS T2 ON T1.plane_name = T2.plane_name GROUP BY T1.plane_name
SELECT pilot_name, MAX(age) FROM PilotSkills GROUP BY pilot_name
SELECT pilot_name, MAX(age) AS max_age FROM PilotSkills GROUP BY pilot_name
SELECT location, COUNT(pilot_name), AVG(age) FROM PilotSkills GROUP BY location
SELECT H.location, COUNT(PS.pilot_name) AS num_pilots, AVG(PS.age) AS average_age FROM PilotSkills AS PS JOIN Hangar AS H ON PS.plane_name = H.plane_name GROUP BY H.location
SELECT COUNT(pilot_name) FROM PilotSkills WHERE age < 35
SELECT T1.plane_name, COUNT(T1.pilot_name) FROM PilotSkills AS T1 JOIN Hangar AS T2 ON T1.plane_name = T2.plane_name GROUP BY T1.plane_name HAVING AVG(T1.age) < 35
SELECT Hangar.location FROM Hangar JOIN PilotSkills ON Hangar.plane_name = PilotSkills.plane_name WHERE PilotSkills.age = (SELECT MIN(age) FROM PilotSkills)
SELECT Hangar.location FROM Hangar JOIN PilotSkills ON Hangar.plane_name = PilotSkills.plane_name ORDER BY PilotSkills.age LIMIT 1
SELECT T1.pilot_name, T1.age FROM PilotSkills AS T1 JOIN Hangar AS T2 ON T1.plane_name = T2.plane_name WHERE T2.location = 'Austin'
SELECT T1.pilot_name, T1.age FROM PilotSkills AS T1 JOIN Hangar AS T2 ON T1.plane_name = T2.plane_name WHERE T2.location = 'Austin'
SELECT pilot_name FROM PilotSkills WHERE age > (SELECT age FROM PilotSkills WHERE plane_name = 'Piper Cub') ORDER BY pilot_name
SELECT pilot_name FROM PilotSkills WHERE age > (SELECT MAX(age) FROM PilotSkills WHERE plane_name = 'Piper Cub') ORDER BY pilot_name
SELECT COUNT(pilot_name) FROM PilotSkills WHERE age < (SELECT MAX(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT COUNT(*) FROM PilotSkills WHERE age < (SELECT MAX(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT DISTINCT plane_name FROM Hangar WHERE plane_name LIKE '%Bomber%'
SELECT plane_name FROM Hangar WHERE location LIKE '%Bomber%'
SELECT COUNT(pilot_name) FROM PilotSkills WHERE age > (SELECT age FROM PilotSkills WHERE plane_name = 'Piper Cub')
SELECT COUNT(pilot_name) FROM PilotSkills WHERE age > ( SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub' )
SELECT Name FROM district ORDER BY Area_km DESC LIMIT 1
SELECT Area_km, Government_website FROM district ORDER BY Population ASC LIMIT 1
SELECT T1.Name, T1.Population FROM district AS T1 JOIN spokesman_district AS T2 ON T1.District_ID = T2.District_ID WHERE T1.Area_km > (SELECT AVG(Area_km) FROM district)
SELECT max(Area_km) FROM district
SELECT SUM(T1.Population) FROM district AS T1 WHERE T1.Area_km IN ( SELECT Area_km FROM district ORDER BY Area_km DESC LIMIT 3 )
SELECT District_ID, Name, Government_website FROM district ORDER BY Population
SELECT T1.Name FROM district AS T1 JOIN spokesman_district AS T2 ON T1.District_ID = T2.District_ID WHERE T1.Government_website LIKE '%gov%'
SELECT "District_ID", "Name" FROM district WHERE "Population" > 4000 OR "Area_km" > 3000
SELECT T1.Name, T2.Speach_title FROM spokesman AS T1 JOIN spokesman_district AS T3 ON T1.Spokesman_ID = T3.Spokesman_ID JOIN district AS T4 ON T3.District_ID = T4.District_ID JOIN spokesmancity AS T2 ON T1.Spokesman_ID = T2.Spokesman_ID
SELECT avg(Points), avg(Age) FROM spokesman WHERE Rank_position = 1
SELECT T1.Name, T1.Points FROM spokesman AS T1 JOIN spokesman_district AS T2 ON T1.Spokesman_ID = T2.Spokesman_ID WHERE T1.Age < 40
SELECT Name FROM spokesman ORDER BY Age DESC LIMIT 1
SELECT Name FROM spokesman WHERE Points < (SELECT AVG(Points) FROM spokesman)
SELECT T1.Name FROM district AS T1 JOIN spokesman_district AS T2 ON T1.District_ID = T2.District_ID GROUP BY T1.District_ID ORDER BY COUNT(T2.Spokesman_ID) DESC LIMIT 1
SELECT T1.Name FROM spokesman AS T1 JOIN spokesman_district AS T2 ON T1.Spokesman_ID = T2.Spokesman_ID WHERE T2.Start_year < '2004'
SELECT district.Name, COUNT(spokesman.Spokesman_ID) AS Number_of_Spokesmen FROM district JOIN spokesman_district ON district.District_ID = spokesman_district.District_ID GROUP BY district.District_ID
SELECT T1.Name FROM district AS T1 JOIN spokesman_district AS T2 ON T1.District_ID = T2.District_ID JOIN spokesman AS T3 ON T2.Spokesman_ID = T3.Spokesman_ID WHERE T3.Rank_position = 1 OR T3.Rank_position = 2
SELECT T1.Name FROM district AS T1 JOIN spokesmandidistrict AS T2 ON T1.District_ID = T2.District_ID GROUP BY T1.District_ID HAVING count(T2.Spokesman_ID) > 1
SELECT count(*) FROM district WHERE District_ID NOT IN (SELECT District_ID FROM spokesman_district)
SELECT T1.Name FROM spokesman AS T1 WHERE T1.Spokesman_ID NOT IN (SELECT Spokesman_ID FROM spokesman_district)
SELECT AVG(Population) FROM district WHERE District_ID IN (SELECT District_ID FROM spokesman_district)
SELECT title FROM Sculptures ORDER BY year DESC LIMIT 1
SELECT title FROM Sculptures ORDER BY year DESC LIMIT 1
SELECT title, location FROM Paintings ORDER BY year ASC LIMIT 1
SELECT title, location FROM Paintings ORDER BY year ASC LIMIT 1
SELECT title FROM Sculptures WHERE location = '226'
SELECT title FROM Sculptures WHERE location = '226'
SELECT "title", "location" FROM Paintings
SELECT title, location FROM Paintings
SELECT "title", "location" FROM "Sculptures"
SELECT "title", "location" FROM "Sculptures"
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT fname, lname FROM Artists WHERE birthYear > 1850
SELECT fname, lname FROM Artists WHERE birthYear > 1850
SELECT title, year FROM Sculptures WHERE location != "gallery 226"
SELECT "title", "year" FROM "Sculptures" WHERE "location" != "gallery 226"
SELECT DISTINCT T1.fname, T1.lname FROM Artists AS T1 INNER JOIN Sculptures AS T2 ON T1.artistID = T2.sculptorID WHERE T2.year < 1900
SELECT DISTINCT T1.fname, T1.lname FROM Artists AS T1 INNER JOIN Sculptures AS T2 ON T1.artistID = T2.sculptorID WHERE T2.year < 1900
SELECT DISTINCT T1.birthYear FROM Artists AS T1 INNER JOIN Sculptures AS T2 ON T1.artistID = T2.sculptorID WHERE T2.year > 1920
SELECT T1.birthYear FROM Artists AS T1 INNER JOIN Sculptures AS T2 ON T1.artistID = T2.sculptorID WHERE T2.year > 1920
SELECT T1.fname, T1.lname FROM Artists AS T1 WHERE T1.deathYear = (SELECT MAX(deathYear) FROM Artists)
SELECT T1.fname, T1.lname FROM Artists AS T1 WHERE T1.deathYear = (SELECT MAX(deathYear) FROM Artists)
SELECT MAX(deathYear - birthYear) FROM Artists
SELECT MAX(deathYear - birthYear) FROM Artists
SELECT fname, (strftime('%Y', 'now') - birthYear) AS age FROM Artists ORDER BY deathYear DESC LIMIT 1
SELECT fname, (strftime('%Y', 'now') - birthYear) AS age FROM Artists ORDER BY deathYear DESC LIMIT 1
SELECT COUNT(*) FROM Paintings WHERE location = '240'
SELECT COUNT(p.paintingID) FROM Paintings AS p WHERE p.location = "240"
SELECT COUNT(p.paintingID) FROM Paintings AS p JOIN Artists AS a ON p.painterID = a.artistID ORDER BY ( a.deathYear - a.birthYear ) DESC LIMIT 1
SELECT COUNT(paintingID) FROM Paintings WHERE painterID = (SELECT artistID FROM Artists ORDER BY (deathYear - birthYear) DESC LIMIT 1)
SELECT T1.title, T1.year FROM Paintings AS T1 JOIN Artists AS T2 ON T1.painterID = T2.artistID WHERE T2.fname = 'Mary'
SELECT Paintings.title, Paintings.year FROM Paintings INNER JOIN Artists ON Paintings.painterID = Artists.artistID WHERE Artists.fname = 'Mary'
SELECT T1.width_mm FROM Paintings AS T1 JOIN Artists AS T2 ON T1.painterID = T2.artistID WHERE T2.birthYear < 1850
SELECT width_mm FROM Paintings WHERE painterID IN ( SELECT artistID FROM Artists WHERE birthYear < 1850 )
SELECT location, medium FROM Paintings WHERE painterID IN (SELECT artistID FROM Artists WHERE fname = 'Pablo')
SELECT DISTINCT location, medium FROM Paintings WHERE painterID IN ( SELECT artistID FROM Artists WHERE fname = 'Pablo' )
SELECT DISTINCT T1.fname, T1.lname FROM Artists AS T1 INNER JOIN Paintings AS T2 ON T1.artistID = T2.painterID INNER JOIN Sculptures AS T3 ON T1.artistID = T3.sculptorID
SELECT DISTINCT T1.fname, T1.lname FROM Artists AS T1 INNER JOIN Paintings AS T2 ON T1.artistID = T2.painterID INNER JOIN Sculptures AS T3 ON T1.artistID = T3.sculptorID
SELECT DISTINCT T1.fname, T1.lname FROM Artists AS T1 INNER JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.medium = 'oil' AND T2.mediumOn = 'oil' AND T2.medium = 'lithograph'
SELECT DISTINCT T1.fname, T1.lname FROM Artists AS T1 INNER JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.medium = 'oil' AND T2.mediumOn = 'lithographic'
SELECT T1.birthYear FROM Artists AS T1 INNER JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.year = 1884 AND T2.medium = 'canvas'
SELECT A.birthYear FROM Artists AS A JOIN Paintings AS P ON A.artistID = P.painterID WHERE P.year = 1884
SELECT DISTINCT T1.fname FROM Artists AS T1 JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.medium = 'oil' AND T2.location = '241'
SELECT T1.fname FROM Artists AS T1 INNER JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.location = '241'
SELECT medium, count(*) FROM Paintings WHERE medium != 'Unknown' GROUP BY medium
SELECT medium, COUNT(*) FROM Paintings WHERE medium != 'Unknown' GROUP BY medium
SELECT medium, AVG(height_mm) FROM Paintings GROUP BY medium
SELECT medium, AVG(height_mm) FROM Paintings GROUP BY medium
SELECT location, COUNT(paintingID) FROM Paintings WHERE year < 1900 GROUP BY location
SELECT COUNT(title) FROM Paintings WHERE year < 1900 GROUP BY location
SELECT title FROM Paintings WHERE year > 1910 AND medium = "oil"
SELECT title FROM Paintings WHERE medium = "oil" AND year > 1910
SELECT DISTINCT painterID FROM Paintings WHERE medium = "oil" AND location = "240"
SELECT DISTINCT T1.artistID FROM Artists AS T1 JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.medium = "oil" AND T2.location = "240"
SELECT DISTINCT title FROM Paintings WHERE height_mm > (SELECT max(height_mm) FROM Paintings WHERE mediumOn = 'canvas')
SELECT DISTINCT title FROM Paintings WHERE height_mm > (SELECT max(height_mm) FROM Paintings WHERE mediumOn = 'canvas')
SELECT DISTINCT paintingID FROM Paintings WHERE year < (SELECT year FROM Paintings WHERE location = 'gallery 240')
SELECT DISTINCT paintingID FROM Paintings WHERE year < (SELECT MAX(year) FROM Paintings WHERE location = 'gallery 240')
SELECT paintingID FROM Paintings ORDER BY year DESC LIMIT 1
SELECT paintingID FROM Paintings ORDER BY year DESC LIMIT 1
SELECT T1.fname, T1.lname FROM Artists AS T1 JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.title LIKE '%female%'
SELECT A.fname, A.lname FROM Artists AS A JOIN Sculptures AS S ON A.artistID = S.sculptorID WHERE S.title LIKE '%female%'
SELECT DISTINCT title FROM Paintings
SELECT DISTINCT title FROM Paintings ORDER BY title
SELECT DISTINCT T1.title FROM Paintings AS T1 ORDER BY T1.height_mm DESC, T1.width_mm DESC
SELECT DISTINCT title FROM Paintings ORDER BY height_mm ASC LIMIT 1 OFFSET 0
SELECT T1.title FROM Paintings AS T1 JOIN Artists AS T2 ON T1.painterID = T2.artistID WHERE T1.year BETWEEN 1900 AND 1950 UNION ALL SELECT T2.title FROM Sculptures AS T2 JOIN Artists AS T1 ON T2.sculptorID = T1.artistID WHERE T2.year BETWEEN 1900 AND 1950
SELECT T1.title FROM Paintings AS T1 JOIN Paintings AS T2 ON T1.paintingID = T2.paintingID WHERE T2.year BETWEEN 1900 AND 1950 UNION ALL SELECT T1.title FROM Sculptures AS T1 JOIN Sculptures AS T2 ON T1.sculptureID = T2.sculptureID WHERE T2.year BETWEEN 1900 AND 1950
SELECT "title" FROM Paintings WHERE "painterID" = 222 OR "sculptorID" = 222
SELECT T1.title FROM Paintings AS T1 JOIN Artists AS T2 ON T1.painterID = T2.artistID WHERE T2.artistID = 222 UNION ALL SELECT T2.title FROM Sculptures AS T2 JOIN Artists AS T1 ON T2.sculptorID = T1.artistID WHERE T1.artistID = 222
SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID ORDER BY COUNT(*) DESC LIMIT 1
SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.fname FROM Artists AS T1 INNER JOIN Sculptures AS T2 ON T1.artistID = T2.sculptorID GROUP BY T1.artistID ORDER BY COUNT(T2.sculptureID) DESC LIMIT 1
SELECT T1.fname FROM Artists AS T1 INNER JOIN Sculptures AS T2 ON T1.artistID = T2.sculptorID GROUP BY T1.fname ORDER BY COUNT(T2.sculptureID) DESC LIMIT 1
SELECT title FROM Paintings WHERE width_mm < 600 OR height_mm > 800
SELECT title FROM Paintings WHERE width_mm < 600 OR height_mm > 800
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT DISTINCT location FROM Paintings WHERE mediumOn = 'on panel' OR medium = 'on canvas'
SELECT DISTINCT location FROM Paintings WHERE mediumOn = 'on panels' OR medium = 'on canvas'
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT avg(height_mm), avg(width_mm) FROM Paintings WHERE medium = "oil" AND location = "gallery 241"
SELECT avg(height_mm), avg(width_mm) FROM Paintings WHERE medium = "oil" AND location = "gallery 241"
SELECT MAX(height_mm) AS max_height, MAX(paintingID) AS max_id FROM Paintings WHERE year < 1900
SELECT height_mm, paintingID FROM Paintings WHERE year < 1900 ORDER BY height_mm DESC LIMIT 1
SELECT year, MAX(height_mm) AS max_height, MAX(width_mm) AS max_width FROM Paintings GROUP BY year
SELECT year, MAX(height_mm) AS largest_height, MAX(width_mm) AS largest_width FROM Paintings GROUP BY year
SELECT height_mm, width_mm, COUNT(title) AS num_paintings FROM Paintings GROUP BY painterID ORDER BY fname, lname
SELECT title, AVG(height_mm) AS avg_height, AVG(width_mm) AS avg_width FROM Paintings GROUP BY title ORDER BY title
SELECT T1.fname FROM Artists AS T1 INNER JOIN Paintings AS T2 ON T1.artistID = T2.painterID GROUP BY T1.fname HAVING COUNT(T2.paintingID) >= 2
SELECT T1.fname FROM Artists AS T1 JOIN Paintings AS T2 ON T1.artistID = T2.painterID GROUP BY T1.fname HAVING COUNT(T2.paintingID) >= 2
SELECT T1.deathYear FROM Artists AS T1 JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.paintingID IN (SELECT paintingID FROM Paintings GROUP BY painterID HAVING COUNT(*) <= 3)
SELECT A.fname, A.lname FROM Artists A JOIN Paintings P ON A.artistID = P.painterID GROUP BY A.artistID HAVING COUNT(P.paintingID) < 4 ORDER BY A.fname, A.lname
SELECT T1.deathYear FROM Artists AS T1 INNER JOIN Sculptures AS T2 ON T1.artistID = T2.sculptorID GROUP BY T1.artistID ORDER BY COUNT(T2.sculptureID) ASC LIMIT 1
SELECT T1.deathYear FROM Artists AS T1 JOIN Paintings AS T2 ON T1.artistID = T2.painterID GROUP BY T1.artistID HAVING COUNT(T2.paintingID) = (SELECT MIN(count) FROM (SELECT COUNT(paintingID) AS count FROM Paintings GROUP BY painterID) AS subquery)
SELECT paintingID, height_mm FROM Paintings WHERE location = "240" ORDER BY width_mm DESC LIMIT 1
SELECT height_mm, paintingID FROM Paintings WHERE location = "240" ORDER BY height_mm DESC LIMIT 1
SELECT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = '240')
SELECT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = 'gallery 240')
SELECT paintingID FROM Paintings WHERE height_mm > (SELECT MAX(height_mm) FROM Paintings WHERE year > 1900)
SELECT paintingID FROM Paintings WHERE height_mm > (SELECT max(height_mm) FROM Paintings WHERE year > 1900)
SELECT A.lname, A.fname FROM Artists AS A JOIN Paintings AS P ON A.artistID = P.painterID WHERE P.medium = "oil" GROUP BY A.artistID ORDER BY COUNT(P.paintingID) DESC LIMIT 3
SELECT A.lname, A.fname FROM Artists A JOIN Paintings P ON A.artistID = P.painterID WHERE P.medium = 'oil' GROUP BY A.artistID ORDER BY COUNT(P.paintingID) DESC LIMIT 1
SELECT "paintingID", "location", "title" FROM Paintings WHERE "medium" = "oil" ORDER BY "year"
SELECT paintingID, location, title FROM Paintings WHERE medium = "oil" ORDER BY year
SELECT "year", "location", "title" FROM Paintings WHERE "height_mm" > 1000 ORDER BY "title"
SELECT T1.year, T1.location, T2.fname, T2.lname FROM Paintings AS T1 JOIN Artists AS T2 ON T1.painterID = T2.artistID WHERE T1.height_mm > 1000 ORDER BY T1.year, T2.fname, T2.lname
SELECT T1.fname, T1.lname FROM Artists AS T1 JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T2.painterID IS NOT IN (SELECT artistID FROM Sculptures)
SELECT DISTINCT T1.fname, T1.lname FROM Artists AS T1 INNER JOIN Paintings AS T2 ON T1.artistID = T2.painterID WHERE T1.artistID NOT IN (SELECT sculptorID FROM Sculptures)
SELECT DISTINCT location FROM Paintings WHERE year < 1885 AND mediumOn != 'canvas'
SELECT title FROM Paintings WHERE year < 1885 AND mediumOn != "canvas"
SELECT count(*) FROM race
SELECT count(*) FROM race
SELECT "Winning_team" FROM "race" ORDER BY "Winning_team" ASC
SELECT "Winning_driver", "Winning_team" FROM "race" ORDER BY "Winning_team"
SELECT T1.Driver_Name FROM driver AS T1 JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID WHERE T2.Pole_Position != "Junior Strous"
SELECT T1.Driver_Name FROM driver AS T1 JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID WHERE T2.Pole_Position != "Junior Strous" AND T2.Winning_driver = T1.Driver_Name
SELECT DISTINCT Constructor FROM driver ORDER BY Age
SELECT DISTINCT Constructor FROM driver ORDER BY Age
SELECT DISTINCT Entrant FROM driver WHERE Age >= 20
SELECT DISTINCT Entrant FROM driver WHERE Age >= 20
SELECT MAX(Age), MIN(Age) FROM driver
SELECT max(Age), min(Age) FROM driver
SELECT DISTINCT Engine FROM driver WHERE Age > 30 OR Age < 20
SELECT COUNT(DISTINCT Engine) FROM driver WHERE Age > 30 OR Age < 20
SELECT Driver_Name FROM driver ORDER BY Driver_Name DESC
SELECT Driver_Name FROM driver ORDER BY Driver_Name DESC
SELECT T1.Driver_Name, T2.Race_Name FROM driver AS T1 JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID
SELECT T1.Driver_Name, T2.Race_Name FROM driver AS T1 JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID
SELECT T1.Driver_Name, COUNT(T2.Road) FROM driver AS T1 INNER JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID GROUP BY T1.Driver_Name
SELECT Driver_Name, COUNT(*) FROM race GROUP BY Driver_Name
SELECT T1.Age FROM driver AS T1 INNER JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID GROUP BY T1.Driver_ID ORDER BY COUNT(T2.Road) DESC LIMIT 1
SELECT T1.Age FROM driver AS T1 INNER JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID GROUP BY T1.Driver_ID ORDER BY COUNT(T2.Road) DESC LIMIT 1
SELECT T1.Driver_Name, T1.Age FROM driver AS T1 JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID GROUP BY T1.Driver_ID HAVING COUNT(T2.Road) >= 2
SELECT T1.Driver_Name, T1.Age FROM driver AS T1 JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID GROUP BY T1.Driver_ID HAVING COUNT(T2.Road) >= 2
SELECT "Race_Name" FROM "race" WHERE "Driver_ID" IN (SELECT "Driver_ID" FROM "driver" WHERE "Age" >= 26)
SELECT "Race_Name" FROM "race" WHERE "Driver_ID" IN (SELECT "Driver_ID" FROM "driver" WHERE "Age" >= 26)
SELECT Driver_Name FROM driver WHERE Constructor != "Bugatti"
SELECT Driver_Name FROM driver WHERE Constructor != 'Bugatti'
SELECT Constructor, COUNT(Driver_ID) AS Number_of_Drivers FROM driver GROUP BY Constructor
SELECT "Constructor", count(*) FROM driver GROUP BY "Constructor"
SELECT Engine FROM driver GROUP BY Engine ORDER BY COUNT(*) DESC LIMIT 1
SELECT Engine FROM driver GROUP BY Engine ORDER BY COUNT(*) DESC LIMIT 1
SELECT Engine FROM driver GROUP BY Engine HAVING COUNT(Driver_ID) >= 2
SELECT Engine FROM driver GROUP BY Engine HAVING COUNT(*) >= 2
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race)
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race)
SELECT DISTINCT Constructor FROM driver WHERE Age < 20 UNION SELECT DISTINCT Constructor FROM driver WHERE Age > 30
SELECT DISTINCT Constructor FROM driver WHERE Age < 20 INTERSECT SELECT DISTINCT Constructor FROM driver WHERE Age > 30
SELECT DISTINCT Entrant FROM driver
SELECT Winning_team FROM race GROUP BY Winning_team HAVING COUNT(*) > 1
SELECT T1.Driver_Name FROM driver AS T1 JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID WHERE T1.Driver_Name = "James Hinchcliffe" INTERSECT SELECT Driver_Name FROM driver WHERE Driver_Name = "Carl Skerlong"
SELECT DISTINCT T1.Driver_Name FROM driver AS T1 JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID WHERE T2.Pole_Position = 'James Hinchcliffe' AND T2.Pole_Position = 'Carl Skerlong'
SELECT T1.Driver_Name FROM driver AS T1 INNER JOIN race AS T2 ON T1.Driver_ID = T2.Driver_ID WHERE T1.Driver_Name != "James Hinchcliffe" AND T2.Pole_Position != "James Hinchcliffe"
SELECT Driver_Name FROM driver WHERE Driver_Name != 'James Hinchcliffe'
SELECT COUNT(*) FROM languages
SELECT COUNT(*) FROM languages
SELECT name FROM languages ORDER BY name ASC
SELECT name FROM languages ORDER BY name
SELECT name FROM languages WHERE name LIKE '%ish%'
SELECT name FROM languages WHERE name LIKE '%ish%'
SELECT name FROM countries ORDER BY overall_score DESC
SELECT name FROM countries ORDER BY overall_score DESC
SELECT avg(overall_score) FROM countries
SELECT avg(justice_score) FROM countries
SELECT max(health_score), min(health_score) FROM countries WHERE name != "Norway"
SELECT max(health_score), min(health_score) FROM countries WHERE name != "Norway"
SELECT COUNT(DISTINCT language_id) FROM official_languages
SELECT count(*) FROM languages
SELECT name FROM countries ORDER BY education_score DESC
SELECT "name" FROM countries ORDER BY "education_score" DESC
SELECT T1.name FROM countries AS T1 JOIN official_languages AS T2 ON T1.id = T2.country_id ORDER BY T1.politics_score DESC LIMIT 1
SELECT T1.name FROM countries AS T1 JOIN official_languages AS T2 ON T1.id = T2.country_id ORDER BY T1.politics_score DESC LIMIT 1
SELECT c.name, l.name FROM countries AS c JOIN official_languages AS o ON c.id = o.country_id JOIN languages AS l ON o.language_id = l.id
SELECT c.name, l.name FROM countries AS c JOIN official_languages AS o ON c.id = o.country_id JOIN languages AS l ON o.language_id = l.id
SELECT languages.name, COUNT(official_languages.country_id) AS num_countries FROM languages JOIN official_languages ON languages.id = official_languages.language_id GROUP BY languages.name
SELECT l.name, COUNT(o.country_id) AS num_countries FROM languages AS l JOIN official_languages AS o ON l.id = o.language_id GROUP BY l.name
SELECT T1.name FROM languages AS T1 JOIN official_languages AS T2 ON T1.id = T2.language_id GROUP BY T1.id ORDER BY COUNT(T2.country_id) DESC LIMIT 1
SELECT T1.name FROM languages AS T1 JOIN official_languages AS T2 ON T1.id = T2.language_id GROUP BY T1.name ORDER BY COUNT(T2.country_id) DESC LIMIT 1
SELECT l.name FROM languages AS l JOIN official_languages AS ol ON l.id = ol.language_id GROUP BY l.id HAVING COUNT(ol.country_id) >= 2
SELECT l.name FROM languages AS l JOIN official_languages AS ol ON l.id = ol.language_id GROUP BY l.name HAVING COUNT(ol.country_id) >= 2
SELECT AVG(T1.overall_score) FROM countries AS T1 INNER JOIN official_languages AS T2 ON T1.id = T2.country_id INNER JOIN languages AS T3 ON T2.language_id = T3.id WHERE T3.name = 'English'
SELECT AVG(T1.overall_score) FROM countries AS T1 INNER JOIN official_languages AS T2 ON T1.id = T2.country_id INNER JOIN languages AS T3 ON T2.language_id = T3.id WHERE T3.name = 'English'
SELECT T1.name FROM languages AS T1 JOIN official_languages AS T2 ON T1.id = T2.language_id GROUP BY T1.id ORDER BY COUNT(T2.country_id) DESC LIMIT 3
SELECT T1.name FROM languages AS T1 INNER JOIN official_languages AS T2 ON T1.id = T2.language_id GROUP BY T1.id ORDER BY COUNT(T2.country_id) DESC LIMIT 3
SELECT T1.name FROM languages AS T1 JOIN official_languages AS T2 ON T1.id = T2.language_id GROUP BY T1.id ORDER BY AVG(T2.country_id) DESC
SELECT T1.name FROM languages AS T1 JOIN official_languages AS T2 ON T1.id = T2.language_id GROUP BY T1.name ORDER BY (SELECT AVG(countries.overall_score) FROM countries INNER JOIN official_languages ON countries.id = official_languages.country_id WHERE official_languages.language_id = T1.id) DESC
SELECT c.name FROM countries AS c JOIN official_languages AS ol ON c.id = ol.country_id GROUP BY c.id ORDER BY COUNT(ol.language_id) DESC LIMIT 1
SELECT c.name FROM countries AS c JOIN official_languages AS ol ON c.id = ol.country_id GROUP BY c.id ORDER BY COUNT(ol.language_id) DESC LIMIT 1
SELECT name FROM languages WHERE id NOT IN (SELECT language_id FROM official_languages)
SELECT name FROM languages WHERE id NOT IN (SELECT language_id FROM official_languages)
SELECT c.name FROM countries AS c WHERE c.id NOT IN (SELECT country_id FROM official_languages)
SELECT c.name FROM countries AS c WHERE c.id NOT IN (SELECT country_id FROM official_languages)
SELECT T1.name FROM languages AS T1 JOIN official_languages AS T2 ON T1.id = T2.language_id JOIN countries AS T3 ON T2.country_id = T3.id WHERE T3.overall_score > 95 OR T3.overall_score < 90
SELECT T1.name FROM languages AS T1 JOIN official_languages AS T2 ON T1.id = T2.language_id JOIN countries AS T3 ON T2.country_id = T3.id WHERE T3.overall_score > 95 AND T3.overall_score < 90
SELECT DISTINCT country, town_city FROM Addresses
SELECT Addresses.country, Addresses.town_city FROM Addresses
SELECT DISTINCT Addresses.county_state_province FROM Addresses
SELECT DISTINCT T1.county_state_province FROM Addresses AS T1 JOIN Properties AS T2 ON T1.address_id = T2.property_address_id
SELECT Features.feature_description FROM Features JOIN Property_Features ON Features.feature_id = Property_Features.feature_id WHERE Features.feature_name = 'rooftop'
SELECT Features.feature_description FROM Features WHERE Features.feature_name = 'rooftop'
SELECT T1.feature_name, T1.feature_description FROM Features AS T1 JOIN Property_Features AS T2 ON T1.feature_id = T2.feature_id GROUP BY T1.feature_name ORDER BY COUNT(T2.feature_id) DESC LIMIT 1
SELECT Features.feature_name, Features.feature_description FROM Features INNER JOIN Property_Features ON Features.feature_id = Property_Features.feature_id GROUP BY Features.feature_name ORDER BY COUNT(Property_Features.feature_id) DESC LIMIT 1
SELECT MAX(CAST(SUBSTR(room_count, 1, LENGTH(room_count)) AS REAL)) FROM Properties
SELECT MIN(room_count) FROM Properties
SELECT count(*) FROM Properties WHERE parking_lots = '1' OR garage_yn = 'y'
SELECT count(*) FROM Properties WHERE parking_lots = '1' OR garage_yn = '1'
SELECT DISTINCT Ref_Age_Categories.age_category_description FROM Ref_Age_Categories JOIN Users ON Ref_Age_Categories.age_category_code = Users.age_category_code WHERE Users.other_user_details LIKE '%Mother%'
SELECT DISTINCT T1.age_category_code FROM Ref_Age_Categories AS T1 JOIN Users AS T2 ON T1.age_category_code = T2.age_category_code WHERE T2.other_user_details LIKE '%Mother%'
SELECT T1.first_name FROM Users AS T1 INNER JOIN Properties AS T2 ON T1.user_id = T2.owner_user_id GROUP BY T1.first_name ORDER BY COUNT(T2.property_id) DESC LIMIT 1
SELECT T1.first_name FROM Users AS T1 INNER JOIN Properties AS T2 ON T1.user_id = T2.owner_user_id GROUP BY T1.first_name ORDER BY COUNT(T2.property_id) DESC LIMIT 1
SELECT avg(room_count) FROM Properties WHERE garage_yn = 'y'
SELECT AVG(Rooms.room_count) FROM Properties AS P JOIN Property_Features AS PF ON P.property_id = PF.property_id JOIN Features AS F ON PF.feature_id = F.feature_id JOIN Rooms AS R ON P.property_id = R.property_id WHERE F.feature_name = 'garden'
SELECT DISTINCT Addresses.town_city FROM Addresses JOIN Properties ON Addresses.address_id = Properties.property_address_id WHERE Properties.other_property_details LIKE '%swimming pool%'
SELECT A.town_city FROM Addresses AS A JOIN Properties AS P ON A.address_id = P.property_address_id JOIN Features AS F ON P.property_id = F.property_id WHERE F.feature_name = 'swimming pool'
SELECT "property_id", "vendor_requested_price" FROM Properties ORDER BY "vendor_requested_price" LIMIT 1
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price LIMIT 1
SELECT avg(CAST(REPLACE(room_count, ',', '') AS REAL)) FROM Properties
SELECT AVG(CAST(REPLACE(room_count, ',', '.') AS REAL)) FROM Properties
SELECT COUNT(DISTINCT room_size) FROM Rooms
SELECT COUNT(DISTINCT room_size) FROM Rooms
SELECT T1.user_id FROM Users AS T1 INNER JOIN User_Searches AS T2 ON T1.user_id = T2.user_id GROUP BY T1.user_id HAVING COUNT(T2.search_seq) >= 2
SELECT T1.user_id, T1.search_seq FROM User_Searches AS T1 WHERE T1.user_id IN (SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) >= 2)
SELECT MAX(search_datetime) FROM User_Searches
SELECT MAX(search_datetime) FROM User_Searches
SELECT search_datetime, search_string FROM User_Searches ORDER BY search_string DESC
SELECT "search_string", "search_datetime" FROM "User_Searches" ORDER BY "search_string" DESC
SELECT DISTINCT Addresses.zip_postcode FROM Addresses JOIN Properties ON Addresses.address_id = Properties.property_address_id JOIN Users ON Properties.owner_user_id = Users.user_id WHERE Users.user_id IN ( SELECT user_id FROM Properties GROUP BY user_id HAVING COUNT(*) <= 2 )
SELECT DISTINCT Addresses.zip_postcode FROM Addresses JOIN Properties ON Addresses.address_id = Properties.property_address_id WHERE Users.user_id NOT IN (SELECT user_id FROM User_Property_History GROUP BY user_id HAVING COUNT(property_id) < 2) GROUP BY Addresses.zip_postcode
SELECT T1.user_category_description, T1.user_id FROM Ref_User_Categories AS T1 INNER JOIN Users AS T2 ON T1.user_category_code = T2.user_category_code INNER JOIN User_Searches AS T3 ON T2.user_id = T3.user_id WHERE T3.search_seq = ( SELECT COUNT(*) FROM User_Searches WHERE user_id = T2.user_id GROUP BY user_id HAVING COUNT(*) = 1 )
SELECT T1.user_id FROM Users AS T1 INNER JOIN User_Searches AS T2 ON T1.user_id = T2.user_id GROUP BY T1.user_id HAVING COUNT(T2.search_seq) = 1
SELECT T1.age_category_description FROM Ref_User_Categories AS T1 INNER JOIN Users AS T2 ON T1.age_category_code = T2.age_category_code INNER JOIN User_Searches AS T3 ON T2.user_id = T3.user_id ORDER BY T3.search_seq LIMIT 1
SELECT T1.age_category_description FROM Ref_User_Categories AS T1 INNER JOIN Users AS T2 ON T1.age_category_code = T2.age_category_code INNER JOIN User_Searches AS T3 ON T2.user_id = T3.user_id ORDER BY T3.search_datetime LIMIT 1
SELECT T1.login_name FROM Users AS T1 INNER JOIN Ref_Age_Categories AS T2 ON T1.age_category_code = T2.age_category_code WHERE T2.age_category_description = 'Senior' ORDER BY T1.first_name
SELECT T1.login_name FROM Users AS T1 INNER JOIN Ref_Age_Categories AS T2 ON T1.age_category_code = T2.age_category_code WHERE T2.age_category_description = 'Senior' ORDER BY T1.first_name
SELECT COUNT(search_seq) FROM User_Searches WHERE user_id IN (SELECT user_id FROM Users WHERE is_buyer = 'TRUE')
SELECT count(*) FROM User_Searches WHERE is_buyer = 'TRUE'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT "first_name", "middle_name", "last_name", "login_name" FROM "Users" WHERE "is_seller" = '1'
SELECT first_name, middle_name, last_name, login_name FROM "Users" WHERE is_seller = 'TRUE'
SELECT A.line_1_number_building, A.line_2_number_street, A.town_city FROM Addresses AS A JOIN Users AS U ON A.address_id = U.user_address_id JOIN Ref_User_Categories AS R ON U.user_category_code = R.user_category_code WHERE R.user_category_description = 'Senior Citizens'
SELECT Addresses.line_1_number_building, Addresses.line_2_number_street, Addresses.line_3_area_locality, Addresses.town_city, Addresses.zip_postcode FROM Addresses JOIN Users ON Addresses.address_id = Users.user_address_id WHERE Users.age_category_code = ( SELECT age_category_code FROM Ref_Age_Categories WHERE age_category_description = 'Senior' )
SELECT COUNT(property_id) FROM Properties AS P JOIN Property_Features AS PF ON P.property_id = PF.property_id GROUP BY P.property_id HAVING COUNT(PF.feature_id) >= 2
SELECT COUNT(property_id) FROM Properties WHERE Properties.property_id IN ( SELECT property_id FROM Property_Features GROUP BY property_id HAVING COUNT(feature_id) >= 2 )
SELECT property_id, COUNT(photo_seq) AS num_photos FROM Property_Photos GROUP BY property_id
SELECT photo_seq, COUNT(*) FROM Property_Photos GROUP BY property_id
SELECT u.user_id, COUNT(p.property_id) AS number_of_photos FROM Users AS u JOIN Properties AS p ON u.user_id = p.owner_user_id JOIN Property_Photos AS pp ON p.property_id = pp.property_id GROUP BY u.user_id
SELECT u.user_id, COUNT(p.property_id) AS num_photos FROM Users AS u JOIN Properties AS p ON u.user_id = p.owner_user_id JOIN Property_Photos AS pp ON p.property_id = pp.property_id GROUP BY u.user_id
SELECT MAX(price_max) FROM Properties AS P JOIN Users AS U ON P.owner_user_id = U.user_id WHERE U.user_category_code = 'single_mother' OR U.user_category_code = 'student'
SELECT MAX(price_max) FROM Properties AS P JOIN Users AS U ON P.owner_user_id = U.user_id WHERE U.user_category_code = 'single_mother' OR U.user_category_code = 'student'
SELECT User_Property_History.datestamp, Properties.property_name FROM User_Property_History JOIN Properties ON User_Property_History.property_id = Properties.property_id ORDER BY User_Property_History.datestamp
SELECT datestamp, property_name FROM User_Property_History JOIN Properties ON User_Property_History.property_id = Properties.property_id ORDER BY datestamp
SELECT Ref_Property_Types.property_type_description, Ref_Property_Types.property_type_code FROM Ref_Property_Types GROUP BY Ref_Property_Types.property_type_code ORDER BY COUNT(Properties.property_type_code) DESC LIMIT 1
SELECT Ref_Property_Types.property_type_description FROM Ref_Property_Types JOIN Properties ON Ref_Property_Types.property_type_code = Properties.property_type_code GROUP BY Ref_Property_Types.property_type_code ORDER BY COUNT(Properties.property_id) DESC LIMIT 1
SELECT "age_category_description" FROM Ref_Age_Categories WHERE "age_category_code" = 'Over 60'
SELECT "age_category_description" FROM "Ref_Age_Categories" WHERE "age_category_code" = 'Over 60'
SELECT room_size, COUNT(*) FROM Rooms GROUP BY room_size
SELECT room_size, count(*) FROM Rooms GROUP BY room_size
SELECT T1.country FROM Addresses AS T1 INNER JOIN Users AS T2 ON T1.address_id = T2.user_address_id WHERE T2.first_name = 'Robbie'
SELECT T1.country FROM Addresses AS T1 INNER JOIN Users AS T2 ON T1.address_id = T2.user_address_id WHERE T2.first_name = 'Robbie'
SELECT U.first_name, U.middle_name, U.last_name FROM Users AS U JOIN Addresses AS A ON U.user_address_id = A.address_id JOIN Properties AS P ON A.address_id = P.property_address_id WHERE U.user_id = P.owner_user_id
SELECT T1.first_name, T1.middle_name, T1.last_name FROM Users AS T1 INNER JOIN Properties AS T2 ON T1.user_id = T2.owner_user_id
SELECT search_string FROM User_Searches WHERE user_id NOT IN (SELECT user_id FROM Users WHERE owner_user_id > 0)
SELECT search_string FROM User_Searches WHERE user_id IN (SELECT user_id FROM Users WHERE is_seller = 'TRUE' AND property_id IS NULL)
SELECT U.last_name, U.user_id FROM Users AS U JOIN User_Property_History AS UPH ON U.user_id = UPH.user_id GROUP BY U.user_id HAVING COUNT(UPH.property_id) >= 2 GROUP BY U.last_name, U.user_id LIMIT 1
SELECT U.last_name, U.user_id FROM Users AS U JOIN User_Property_History AS UPH ON U.user_id = UPH.user_id GROUP BY U.user_id HAVING COUNT(UPH.property_id) >= 2 GROUP BY U.last_name, U.user_id HAVING COUNT(US.search_seq) <= 2
SELECT count(*) FROM bike WHERE weight > 780
SELECT product_name, weight FROM bike ORDER BY price ASC
SELECT name, heat, nation FROM cyclist
SELECT max(weight), min(weight) FROM bike
SELECT AVG(T1.price) FROM bike AS T1 INNER JOIN cyclists_own_bikes AS T2 ON T1.id = T2.bike_id WHERE T1.material = 'Carbon CC'
SELECT c.name, c.result FROM cyclist AS c WHERE c.nation != 'Russia'
SELECT DISTINCT bike.id, bike.product_name FROM bike JOIN cyclists_own_bikes ON bike.id = cyclists_own_bikes.bike_id WHERE cyclists_own_bikes.purchase_year > 2015
SELECT b.id, b.product_name FROM bike AS b JOIN cyclists_own_bikes AS cob ON b.id = cob.bike_id GROUP BY b.id, b.product_name HAVING COUNT(cob.cyclist_id) >= 4
SELECT cyclist.name FROM cyclist JOIN cyclists_own_bikes ON cyclist.id = cyclists_own_bikes.cyclist_id GROUP BY cyclist.id ORDER BY COUNT(cyclists_own_bikes.bike_id) DESC LIMIT 1
SELECT DISTINCT T1.product_name FROM bike AS T1 JOIN cyclists_own_bikes AS T2 ON T1.id = T2.bike_id JOIN cyclist AS T3 ON T2.cyclist_id = T3.id WHERE T3.nation = 'Russia' OR T3.nation = 'Great Britain'
SELECT COUNT(DISTINCT heat) FROM cyclist
SELECT COUNT(DISTINCT cyclist_id) FROM cyclist WHERE cyclist_id NOT IN (SELECT cyclist_id FROM cyclists_own_bikes WHERE purchase_year > 2015)
SELECT T1.product_name FROM bike AS T1 JOIN cyclists_own_bikes AS T2 ON T1.id = T2.bike_id JOIN cyclist AS T3 ON T2.cyclist_id = T3.id WHERE T3.result > '4:21.558' AND T1.material = 'metal'
SELECT T1.product_name, T1.price FROM bike AS T1 JOIN cyclists_own_bikes AS T2 ON T1.id = T2.bike_id JOIN cyclist AS T3 ON T2.cyclist_id = T3.id WHERE T3.name = 'Bradley Wiggins' AND T3.name = 'Antonio Tauler'
SELECT T1.name, T1.nation, T1.result FROM cyclist AS T1 JOIN cyclists_own_bikes AS T2 ON T1.id = T2.cyclist_id WHERE T2.bike_id NOT IN (SELECT id FROM bike WHERE product_name LIKE '%racing%')
SELECT product_name FROM bike WHERE material LIKE '%fiber%'
SELECT cyclist_id, COUNT(*) FROM cyclists_own_bikes GROUP BY cyclist_id ORDER BY cyclist_id
SELECT goods.Flavor FROM goods JOIN items ON goods.Id = items.Item WHERE goods.Food = 'cake' ORDER BY goods.Price DESC LIMIT 1
SELECT Id, Flavor FROM goods ORDER BY Price DESC LIMIT 1
SELECT goods.Flavor FROM goods JOIN items ON goods.Id = items.Item WHERE goods.Food = 'cookie' ORDER BY goods.Price LIMIT 1
SELECT goods.Id, goods.Flavor FROM goods WHERE goods.Food = 'cookie' ORDER BY goods.Price ASC LIMIT 1
SELECT Id FROM goods WHERE Flavor = 'apple'
SELECT Id FROM goods WHERE Flavor = 'apple'
SELECT goods.Id FROM goods WHERE goods.Price < 3
SELECT Id FROM goods WHERE Price < 3
SELECT DISTINCT c.Id FROM customers AS c JOIN receipts AS r ON c.Id = r.CustomerId JOIN items AS i ON r.ReceiptNumber = i.Receipt JOIN goods AS g ON i.Item = g.Id WHERE g.Flavor = 'lemon'
SELECT DISTINCT c.Id FROM customers AS c JOIN receipts AS r ON c.Id = r.CustomerId WHERE r.ReceiptNumber IN (SELECT Receipt FROM items WHERE Item = 'lemon cake')
SELECT goods.Food, COUNT(DISTINCT receipts.CustomerId) FROM goods JOIN items ON goods.Id = items.Item JOIN receipts ON items.Receipt = receipts.Receipt GROUP BY goods.Food
SELECT goods.Food, COUNT(items.Receipt) AS customer_count FROM goods JOIN items ON goods.Id = items.Item GROUP BY goods.Food
SELECT C.Id FROM customers AS C JOIN receipts AS R ON C.Id = R.CustomerId GROUP BY C.Id HAVING COUNT(R.ReceiptNumber) >= 15
SELECT CustomerId FROM receipts GROUP BY CustomerId HAVING COUNT(*) >= 15
SELECT T1.LastName FROM customers AS T1 INNER JOIN receipts AS T2 ON T1.Id = T2.CustomerId WHERE T2.ReceiptNumber IN (SELECT ReceiptNumber FROM items GROUP BY ReceiptNumber HAVING COUNT(Ordinal) > 10)
SELECT T1.LastName FROM customers AS T1 INNER JOIN receipts AS T2 ON T1.Id = T2.CustomerId GROUP BY T1.LastName HAVING COUNT(T2.ReceiptNumber) > 10
SELECT COUNT(DISTINCT Flavor) FROM goods WHERE Food = 'Cake'
SELECT COUNT(DISTINCT Flavor) FROM goods WHERE Food = 'cake'
SELECT T1.Flavor FROM goods AS T1 JOIN items AS T2 ON T1.Id = T2.Item WHERE T1.Food = 'Croissant'
SELECT T1.Flavor FROM goods AS T1 JOIN items AS T2 ON T1.Id = T2.Item WHERE T1.Food = 'croissant'
SELECT DISTINCT T1.Item FROM items AS T1 JOIN receipts AS T2 ON T1.Receipt = T2.ReceiptNumber WHERE T2.CustomerId = 15
SELECT DISTINCT T1.Item FROM items AS T1 JOIN receipts AS T2 ON T1.Receipt = T2.ReceiptNumber WHERE T2.CustomerId = 15
SELECT goods.Food, AVG(goods.Price) AS AveragePrice, MAX(goods.Price) AS MaxPrice, MIN(goods.Price) AS MinPrice FROM goods GROUP BY goods.Food
SELECT goods.Food, AVG(goods.Price) AS average_price, MIN(goods.Price) AS minimum_price, MAX(goods.Price) AS maximum_price FROM goods GROUP BY goods.Food
SELECT ReceiptNumber FROM receipts WHERE ReceiptNumber IN (SELECT ReceiptNumber FROM items WHERE Item = 'Cake') AND ReceiptNumber IN (SELECT ReceiptNumber FROM items WHERE Item = 'Cookie')
SELECT ReceiptNumber FROM receipts WHERE ReceiptId IN ( SELECT Ordinal FROM items WHERE Item IN ( SELECT Id FROM goods WHERE Food = "cake" ) ) AND ReceiptId IN ( SELECT Ordinal FROM items WHERE Item IN ( SELECT Id FROM goods WHERE Food = "cookie" ) )
SELECT receiptnumber FROM receipts JOIN customers ON receipts.CustomerId = customers.Id JOIN items ON receipts.ReceiptNumber = items.Receipt JOIN goods ON items.Item = goods.Id WHERE customers.LastName = 'LOGAN' AND goods.Flavor = 'Croissant'
SELECT ReceiptNumber FROM receipts JOIN customers ON receipts.CustomerId = customers.Id JOIN items ON receipts.ReceiptNumber = items.Receipt WHERE customers.LastName = 'Logan' AND items.Item = 'croissant'
SELECT T1.ReceiptNumber, T1.Date FROM receipts AS T1 JOIN items AS T2 ON T1.ReceiptNumber = T2.Receipt FROM goods AS T3 WHERE T3.Price = (SELECT MAX(Price) FROM goods)
SELECT Receipts.ReceiptNumber, Receipts.Date FROM Receipts JOIN Items ON Receipts.ReceiptNumber = Items.Receipt JOIN Goods ON Items.Item = Goods.Id ORDER BY Goods.Price DESC LIMIT 1
SELECT goods.Food FROM goods JOIN items ON goods.Id = items.Item GROUP BY goods.Food ORDER BY COUNT(*) ASC LIMIT 1
SELECT T1.Item FROM items AS T1 INNER JOIN goods AS T2 ON T1.Item = T2.Id GROUP BY T1.Item ORDER BY COUNT(T1.Ordinal) LIMIT 1
SELECT goods.Flavor, COUNT(goods.Id) FROM goods GROUP BY goods.Flavor
SELECT goods.Flavor, COUNT(items.Item) FROM goods JOIN items ON goods.Id = items.Item GROUP BY goods.Flavor
SELECT goods.Flavor, AVG(goods.Price) FROM goods JOIN items ON goods.Id = items.Item GROUP BY goods.Flavor
SELECT goods.Flavor, AVG(goods.Price) FROM goods JOIN items ON goods.Id = items.Item GROUP BY goods.Flavor
SELECT goods.Id FROM goods WHERE goods.Flavor = 'Apricot' AND goods.Price < 5
SELECT Id FROM goods WHERE Flavor = 'Apricot' AND Price < 5
SELECT goods.Flavor FROM goods WHERE goods.Food = 'cake' AND goods.Price > 10
SELECT T1.Flavor FROM goods AS T1 JOIN items AS T2 ON T1.Id = T2.Item WHERE T1.Food = 'cake' AND T1.Price > 10
SELECT Id, Price FROM goods WHERE Price < (SELECT AVG(Price) FROM goods)
SELECT distinct goods.Id, goods.Price FROM goods WHERE goods.Price < (SELECT avg(Price) FROM goods)
SELECT DISTINCT Item FROM goods WHERE Price < (SELECT Price FROM goods WHERE Flavor = 'Tart')
SELECT DISTINCT Id FROM goods WHERE Price < (SELECT MIN(Price) FROM goods WHERE Flavor = 'Tart')
SELECT DISTINCT ReceiptNumber FROM receipts INNER JOIN items ON receipts.CustomerId = items.Receipt AND items.Item IN (SELECT Id FROM goods WHERE Price > 13)
SELECT DISTINCT ReceiptNumber FROM receipts JOIN items WHERE items.Item IN (SELECT Id FROM goods WHERE Price > 13)
SELECT Receipts.Date FROM Receipts JOIN items ON Receipts.ReceiptNumber = items.Receipt JOIN goods ON items.Item = goods.Id WHERE goods.Price > 15
SELECT T1.Date FROM receipts AS T1 INNER JOIN customers AS T2 ON T1.CustomerId = T2.Id INNER JOIN items AS T3 ON T1.ReceiptNumber = T3.Receipt INNER JOIN goods AS T4 ON T3.Item = T4.Id WHERE T4.Price > 15.00
SELECT Id FROM goods WHERE Id LIKE '%APP%'
SELECT Item FROM goods WHERE Id LIKE '%APP%'
SELECT Id, Price FROM goods WHERE Id LIKE '%70%'
SELECT Id, Price FROM goods WHERE Id LIKE '%70%'
SELECT DISTINCT T1.LastName FROM customers AS T1 ORDER BY T1.LastName
SELECT DISTINCT T1.LastName FROM customers AS T1 ORDER BY T1.LastName
SELECT Item FROM items
SELECT distinct goods.Id FROM goods LIMIT 10
SELECT DISTINCT ReceiptsNumber FROM receipts WHERE Receipt = (SELECT Item FROM goods WHERE Flavor = 'apple flavor pie') OR CustomerId = 12
SELECT T1.ReceiptNumber FROM receipts AS T1 JOIN items AS T2 ON T1.ReceiptNumber = T2.Receipt FROM goods AS T3 WHERE T2.Item = 'apple flavor pie' OR T1.CustomerId = 12
SELECT ReceiptNumber, Date FROM receipts ORDER BY Date DESC LIMIT 1
SELECT ReceiptNumber, Date FROM receipts ORDER BY Date DESC LIMIT 1
SELECT Receipts.ReceiptNumber FROM Receipts JOIN goods ON Receipts.CustomerId = customers.Id WHERE Receipts.Date = (SELECT MIN(Date) FROM Receipts) OR EXISTS (SELECT 1 FROM goods WHERE goods.Price > 10)
SELECT ReceiptNumber FROM receipts ORDER BY Date ASC LIMIT 1
SELECT goods.Id FROM goods WHERE goods.Food = "Cookie" OR goods.Food = "Cake" AND goods.Price BETWEEN 3 AND 7
SELECT goods.Id FROM goods WHERE goods.Food = 'Cookies' OR goods.Food = 'Cakes' AND goods.Price BETWEEN 3 AND 7
SELECT c.FirstName, c.LastName FROM customers AS c JOIN receipts AS r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT T1.FirstName, T1.LastName FROM customers AS T1 INNER JOIN receipts AS T2 ON T1.Id = T2.CustomerId ORDER BY T2.Date ASC LIMIT 1
SELECT avg(Price) FROM goods WHERE Flavor LIKE '%blackberry%' OR Flavor LIKE '%blueberry%'
SELECT avg(Price) FROM goods WHERE Flavor LIKE "%blackberry%" OR Flavor LIKE "%blueberry%"
SELECT Price FROM goods WHERE Flavor = 'cheese' ORDER BY Price LIMIT 1
SELECT "Id", "Price" FROM goods WHERE "Flavor" = 'cheese' ORDER BY "Price" LIMIT 1
SELECT goods.Flavor, AVG(goods.Price) AS average_price, MAX(goods.Price) AS highest_price, MIN(goods.Price) AS lowest_price FROM goods GROUP BY goods.Flavor ORDER BY goods.Flavor
SELECT Flavor, MAX(Price), MIN(Price), AVG(Price) FROM goods GROUP BY Flavor ORDER BY Flavor
SELECT goods.Food, MIN(goods.Price) AS lowest_price, MAX(goods.Price) AS highest_price FROM goods JOIN items ON goods.Id = items.Item WHERE goods.Id IN (SELECT Item FROM items) GROUP BY goods.Food
SELECT MIN(Price), MAX(Price) FROM goods ORDER BY Food
SELECT Date FROM receipts GROUP BY Date ORDER BY COUNT(*) DESC LIMIT 3
SELECT Date FROM receipts GROUP BY Date ORDER BY COUNT(*) DESC LIMIT 3
SELECT c.FirstName, c.LastName, COUNT(r.ReceiptNumber) AS NumberOfReceipts FROM customers AS c JOIN receipts AS r ON c.Id = r.CustomerId GROUP BY c.Id ORDER BY NumberOfReceipts DESC LIMIT 1
SELECT ( SELECT CustomerId FROM receipts ) AS CustomerId, COUNT(ReceiptNumber) AS NumberOfPurchases FROM receipts GROUP BY CustomerId ORDER BY NumberOfPurchases DESC LIMIT 1
SELECT Date, COUNT(DISTINCT CustomerId) FROM receipts GROUP BY Date
SELECT Date, COUNT(DISTINCT CustomerId) FROM receipts GROUP BY Date
SELECT T1.FirstName, T1.LastName FROM customers AS T1 INNER JOIN items AS T2 ON T1.Id = T2.CustomerId WHERE T2.Item = 'goods1'
SELECT T1.FirstName, T1.LastName FROM customers AS T1 JOIN receipts AS T2 ON T1.Id = T2.CustomerId JOIN items AS T3 ON T2.ReceiptNumber = T3.Receipt JOIN goods AS T4 ON T3.Item = T4.Id WHERE T4.Flavor = 'apple' AND T4.Food = 'Tarts'
SELECT Id FROM goods WHERE Food = "Cookie" AND Price < (SELECT MIN(Price) FROM goods WHERE Food = "Croissant")
SELECT Id FROM goods WHERE Food = 'cookie' AND Price < (SELECT MIN(Price) FROM goods WHERE Food = 'croissant')
SELECT T1.Id FROM goods AS T1 JOIN items AS T2 ON T1.Id = T2.Item JOIN receipts AS T3 ON T2.Receipt = T3.ReceiptNumber WHERE T1.Flavor = 'Cake' AND T1.Price >= ( SELECT AVG(Price) FROM goods WHERE Flavor = 'Tart' )
SELECT T1.Id FROM goods AS T1 JOIN goods AS T2 ON T1.Id = T2.Id WHERE T1.Food = "cake" AND T1.Price >= (SELECT AVG(Price) FROM goods WHERE Food = "tart")
SELECT Id FROM goods WHERE Price > (SELECT AVG(Price) FROM goods) * 2
SELECT Id FROM goods WHERE Price > (SELECT AVG(Price) FROM goods) * 2
SELECT goods.Id, goods.Flavor, goods.Food FROM goods JOIN items ON goods.Id = items.Item ORDER BY goods.Price
SELECT goods.Id, goods.Flavor, goods.Food FROM goods ORDER BY goods.Price
SELECT goods.Id, goods.Flavor FROM goods JOIN items ON goods.Id = items.Item WHERE goods.Food = "Cake"
SELECT goods.Id, goods.Flavor FROM goods WHERE goods.Food = 'cake'
SELECT T1.Item FROM goods AS T1 JOIN items AS T2 ON T1.Id = T2.Item WHERE T1.Flavor = "chocolate" AND T2.Ordinal > 10
SELECT T1.Item FROM goods AS T1 JOIN items AS T2 ON T1.Id = T2.Item WHERE T1.Flavor = "chocolate" AND T2.Ordinal <= 10
SELECT T1.Flavor FROM goods AS T1 JOIN items AS T2 ON T1.Id = T2.Item WHERE T1.Food = 'Cake' AND T2.Item NOT IN (SELECT Item FROM goods AS T3 JOIN items AS T4 ON T3.Id = T4.Item WHERE T3.Food = 'Tart')
SELECT T1.Flavor FROM goods AS T1 INNER JOIN items AS T2 ON T1.Id = T2.Item WHERE T1.Food = 'Cake' AND T2.Item NOT IN (SELECT Id FROM goods WHERE Food = 'Tart')
SELECT Goods.Flavor FROM Goods INNER JOIN Items ON Goods.Id = Items.Item WHERE Items.Ordinal = (SELECT max(Ordinal) FROM Items) GROUP BY Goods.Flavor ORDER BY COUNT(Items.Ordinal) DESC LIMIT 3
SELECT T1.Item FROM items AS T1 JOIN goods AS T2 ON T1.Item = T2.Id GROUP BY T1.Item ORDER BY COUNT(T1.Item) DESC LIMIT 3
SELECT c.Id FROM customers AS c JOIN receipts AS r ON c.Id = r.CustomerId JOIN items AS i ON r.ReceiptNumber = i.Receipt JOIN goods AS g ON i.Item = g.Id GROUP BY c.Id HAVING SUM(g.Price) > 150
SELECT c.Id FROM customers AS c JOIN receipts AS r ON c.Id = r.CustomerId JOIN items AS i ON r.ReceiptNumber = i.Receipt JOIN goods AS g ON i.Item = g.Id GROUP BY c.Id HAVING SUM(g.Price) > 150
SELECT c.Id FROM customers AS c JOIN receipts AS r ON c.Id = r.CustomerId JOIN items AS i ON r.ReceiptNumber = i.Receipt JOIN goods AS g ON i.Item = g.Id GROUP BY c.Id HAVING AVG(g.Price) > 5
SELECT c.Id FROM customers AS c JOIN receipts AS r ON c.Id = r.CustomerId JOIN items AS i ON r.ReceiptNumber = i.Receipt JOIN goods AS g ON i.Item = g.Id GROUP BY c.Id HAVING AVG(g.Price) > 5
SELECT Receipts.Date FROM Receipts JOIN Items ON Receipts.ReceiptNumber = Items.Receipt JOIN Goods ON Items.Item = Goods.Id GROUP BY Receipts.Date HAVING SUM(Goods.Price * Items.Ordinal) > 100
SELECT distinct Date FROM receipts WHERE ReceiptNumber IN (SELECT Receipt FROM items GROUP BY Receipt HAVING sum(Price) > 100)
SELECT COUNT(Driver_ID) FROM driver
SELECT COUNT(*) FROM driver
SELECT make, COUNT(*) FROM driver GROUP BY make WHERE points > 150
SELECT "Make", count(*) FROM driver GROUP BY "Make" HAVING "Points" > 150
SELECT Make, AVG(Age) FROM driver GROUP BY Make
SELECT Make, AVG(Age) AS Average_Age FROM driver GROUP BY Make
SELECT avg(Laps) FROM driver WHERE Age < 20
SELECT avg(Laps) FROM driver WHERE Age < 20
SELECT T.Manager, T.Sponsor FROM team AS T ORDER BY T.Car_Owner
SELECT T.Manager, T.Sponsor FROM team AS T ORDER BY T.Car_Owner
SELECT Make FROM team GROUP BY Make HAVING count(*) > 1
SELECT Make FROM team GROUP BY Make HAVING count(*) > 1
SELECT T.Make FROM team AS T JOIN team_driver AS TD ON T.Team_ID = TD.Team_ID JOIN driver AS D ON TD.Driver_ID = D.Driver_ID WHERE D.Car_Owner = "Buddy Arrington"
SELECT T.Make FROM team AS T JOIN team_driver AS TD ON T.Team_ID = TD.Team_ID JOIN driver AS D ON TD.Driver_ID = D.Driver_ID WHERE D.Car_Owner = "Buddy Arrington"
SELECT MAX(Points) FROM driver AS d LIMIT 1 UNION SELECT MIN(Points) FROM driver AS d LIMIT 1
SELECT max(Points) FROM driver
SELECT count(*) FROM driver WHERE CAST(Points AS REAL) < 150
SELECT count(*) FROM driver WHERE CAST(Points AS REAL) < 150
SELECT "Driver" FROM "driver" ORDER BY "Age" ASC
SELECT "Driver" FROM "driver" ORDER BY "Age" ASC
SELECT Driver FROM driver ORDER BY Points DESC
SELECT Driver FROM driver ORDER BY Points DESC
SELECT driver.Driver, country.Country FROM driver JOIN country ON driver.Country = country.Country_Id
SELECT driver.Driver, country.Country FROM driver JOIN country ON driver.Country = country.Country_Id
SELECT MAX(Points) FROM driver WHERE Country IN (SELECT Country_Id FROM country WHERE Capital = "Dublin")
SELECT MAX(Points) FROM driver WHERE Country = (SELECT Country_Id FROM country WHERE Capital = 'Dublin')
SELECT AVG(T1.Age) FROM driver AS T1 INNER JOIN country AS T2 ON T1.Country = T2.Country_Id WHERE T2.Official_native_language = "English"
SELECT AVG(T1.Age) FROM driver AS T1 JOIN country AS T2 ON T1.Country = T2.Country_Id WHERE T2.Official_native_language = 'English'
SELECT DISTINCT T1.Country FROM country AS T1 INNER JOIN driver AS T2 ON T1.Country_Id = T2.Country WHERE T2.Points > 150
SELECT DISTINCT country FROM driver WHERE points > '150'
SELECT T1.Capital FROM country AS T1 JOIN driver AS T2 ON T1.Country_Id = T2.Country WHERE T2.Points = (SELECT MAX(Points) FROM driver)
SELECT T1.Country, T2.Capital FROM country AS T1 JOIN driver AS T2 ON T1.Country_Id = T2.Country
SELECT Make, COUNT(Driver_ID) AS Number_of_Drivers FROM driver GROUP BY Make
SELECT "Make", count(*) FROM driver GROUP BY "Make"
SELECT Make FROM team WHERE Team_ID IN (SELECT Team_ID FROM team_driver GROUP BY Team_ID ORDER BY COUNT(*) DESC LIMIT 1)
SELECT Make FROM team JOIN team_driver JOIN driver GROUP BY Make ORDER BY COUNT(Driver_ID) DESC LIMIT 1
SELECT Make FROM team JOIN team_driver JOIN driver GROUP BY Make HAVING COUNT(Driver_ID) >= 3
SELECT Make FROM team JOIN team_driver JOIN driver GROUP BY Make HAVING COUNT(Driver_ID) >= 3
SELECT T.Team FROM team AS T JOIN team_driver AS TD ON T.Team_ID = TD.Team_ID WHERE TD.Driver_ID IS NULL
SELECT Team FROM team WHERE Team_ID NOT IN (SELECT Team_ID FROM team_driver)
SELECT Country FROM country WHERE Country IN (SELECT Country FROM driver WHERE Make IN ('Dodge', 'Chevrolet'))
SELECT DISTINCT country FROM driver WHERE make = 'Dodge' INTERSECT SELECT DISTINCT country FROM driver WHERE make = 'Chevrolet'
SELECT SUM(Points) AS Total_Points, AVG(Points) AS Average_Points FROM driver
SELECT SUM(Points), AVG(Points) FROM driver
SELECT DISTINCT Country FROM country WHERE Country_Id NOT IN (SELECT Country FROM driver)
SELECT Country FROM country WHERE Country_Id NOT IN (SELECT Country FROM driver)
SELECT T.Manager, T.Sponsor FROM team AS T JOIN team_driver AS TD ON T.Team_ID = TD.Team_ID GROUP BY T.Team_ID ORDER BY COUNT(TD.Driver_ID) DESC LIMIT 1
SELECT T.Manager, T.Sponsor FROM team AS T JOIN team_driver AS TD ON T.Team_ID = TD.Team_ID GROUP BY T.Team_ID ORDER BY COUNT(TD.Driver_ID) DESC LIMIT 1
SELECT T.Manager, T.Car_Owner FROM team AS T JOIN team_driver AS TD ON T.Team_ID = TD.Team_ID JOIN driver AS D ON TD.Driver_ID = D.Driver_ID GROUP BY T.Team_ID HAVING COUNT(D.Driver_ID) >= 2
SELECT T.Manager, T.Car_Owner FROM team AS T JOIN team_driver AS TD ON T.Team_ID = TD.Team_ID GROUP BY T.Team_ID HAVING COUNT(TD.Driver_ID) >= 2
SELECT count(*) FROM institution
SELECT count(*) FROM institution
SELECT Name FROM institution ORDER BY Name ASC
SELECT Name FROM institution ORDER BY Name
SELECT Name FROM institution ORDER BY Founded
SELECT "Name" FROM institution ORDER BY "Founded"
SELECT "City", "Province" FROM institution
SELECT "City", "Province" FROM institution
SELECT MAX(Enrollment) FROM institution
SELECT max(Enrollment) FROM institution
SELECT Affiliation FROM institution WHERE City != "Vancouver"
SELECT Affiliation FROM institution WHERE City != "Vancouver"
SELECT "Stadium" FROM institution ORDER BY "Capacity" DESC
SELECT "Stadium" FROM institution ORDER BY "Capacity" DESC
SELECT Stadium FROM institution WHERE Enrollment = (SELECT MAX(Enrollment) FROM institution)
SELECT "Stadium" FROM institution ORDER BY "Enrollment" DESC LIMIT 1
SELECT "Name", "Nickname" FROM institution
SELECT "Name" FROM institution
SELECT Nickname FROM Championship ORDER BY Enrollment LIMIT 1
SELECT T1.Nickname FROM Championship AS T1 JOIN institution AS T2 ON T1.Institution_ID = T2.Institution_ID ORDER BY T2.Enrollment ASC LIMIT 1
SELECT T1."Name" FROM institution INNER JOIN championship ON institution."Institution_ID" = championship."Institution_ID" ORDER BY championship."Number_of_Championships" DESC
SELECT T1."Name" FROM institution AS T1 JOIN championship AS T2 ON T1."Institution_ID" = T2."Institution_ID" ORDER BY T2."Number_of_Championships" DESC
SELECT T1.Name FROM institution AS T1 JOIN Championship AS T2 ON T1.Institution_ID = T2.Institution_ID
SELECT T1.Name FROM institution AS T1 JOIN Championship AS T2 ON T1.Institution_ID = T2.Institution_ID GROUP BY T1.Institution_ID HAVING T2.Number_of_Championships > 0
SELECT sum(Number_of_Championships) FROM Championship AS c JOIN institution AS i ON c.Institution_ID = i.Institution_ID WHERE i.Affiliation = 'Public'
SELECT sum(Number_of_Championships) FROM Championship AS c JOIN institution AS i ON c.Institution_ID = i.Institution_ID WHERE i.Affiliation = 'Public'
SELECT Affiliation, COUNT(*) FROM institution GROUP BY Affiliation
SELECT Affiliation, COUNT(*) FROM institution GROUP BY Affiliation
SELECT Affiliation FROM institution GROUP BY Affiliation ORDER BY COUNT(*) DESC LIMIT 1
SELECT max(affiliation) FROM institution
SELECT strftime('%Y', Founded) FROM institution GROUP BY strftime('%Y', Founded) HAVING COUNT(*) > 1
SELECT Joined, COUNT(Institution_ID) AS Number_of_Institutions FROM institution GROUP BY Joined HAVING COUNT(DISTINCT Institution_ID) > 1
SELECT T1.Nickname FROM Championship AS T1 JOIN institution AS T2 ON T1.Institution_ID = T2.Institution_ID ORDER BY T2.Capacity DESC
SELECT T1.Nickname FROM Championship AS T1 JOIN institution AS T2 ON T1.Institution_ID = T2.Institution_ID ORDER BY T2.Capacity DESC
SELECT sum(Enrollment) FROM institution WHERE City = 'Vancouver' OR City = 'Calgary'
SELECT Enrollment FROM institution WHERE City = 'Vancouver' OR City = 'Calgary'
SELECT DISTINCT Province FROM institution WHERE Founded < 1920 OR Founded > 1950
SELECT DISTINCT Province FROM institution WHERE Founded < 1920 AND EXISTS (SELECT 1 FROM institution WHERE Institution_ID = institution.Institution_ID AND Founded > 1950)
SELECT DISTINCT T1.Province FROM institution AS T1
SELECT count(distinct Province) FROM institution
SELECT * FROM Warehouses
SELECT * FROM Warehouses
SELECT DISTINCT Contents FROM Boxes WHERE Location = 'New York'
SELECT DISTINCT Contents FROM Boxes WHERE Warehouse IN (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT "Contents" FROM Boxes WHERE "Value" > 150
SELECT "Contents" FROM Boxes WHERE "Value" > 150
SELECT Warehouses.Code, AVG(Boxes.Value) FROM Warehouses, Boxes WHERE Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT Location, AVG(Value) FROM Boxes GROUP BY Warehouse
SELECT avg(Value), sum(Value) FROM Boxes
SELECT avg(Value), sum(Value) FROM Boxes
SELECT avg(Capacity) FROM Warehouses
SELECT avg(Capacity) FROM Warehouses
SELECT Contents, AVG(Value), MAX(Value) FROM Boxes GROUP BY Contents
SELECT Contents, AVG(Value), MAX(Value) FROM Boxes GROUP BY Contents
SELECT contents FROM Boxes GROUP BY contents ORDER BY SUM(Value) DESC LIMIT 1
SELECT max(Boxes.Contents) FROM Boxes
SELECT avg(Value) FROM Boxes
SELECT avg(Value) FROM Boxes
SELECT DISTINCT "Contents" FROM Boxes
SELECT DISTINCT Contents FROM Boxes
SELECT COUNT(DISTINCT Contents) FROM Boxes
SELECT DISTINCT CAST(Contents AS TEXT) FROM Boxes
SELECT DISTINCT Location FROM Warehouses
SELECT DISTINCT Location FROM Warehouses
SELECT T1.Code FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T2.Location = 'Chicago' OR T2.Location = 'New York'
SELECT T1.Code FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T2.Location IN ('Chicago', 'New York')
SELECT SUM(Boxes.Value) FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code WHERE Warehouses.Location = 'Chicago' OR Warehouses.Location = 'New York'
SELECT SUM(Value) FROM Boxes WHERE Location IN ('Chicago', 'New York')
SELECT T1.Contents FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T2.Location = 'Chicago' OR T2.Location = 'New York'
SELECT T1.Contents FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T2.Location = 'Chicago' INTERSECT SELECT T1.Contents FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T2.Location = 'New York'
SELECT DISTINCT Contents FROM Boxes WHERE Warehouse IN (SELECT Code FROM Warehouses WHERE Location = 'New York') EXCEPT SELECT DISTINCT Contents FROM Boxes WHERE Warehouse NOT IN (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT DISTINCT Contents FROM Boxes WHERE Location = 'New York'
SELECT T1.Location FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse WHERE T2.Contents = 'Rocks' AND T2.Contents != 'Scissors'
SELECT DISTINCT W.Location FROM Warehouses AS W JOIN Boxes AS B ON W.Code = B.Warehouse WHERE B.Contents = 'Rocks' AND B.Contents != 'Scissors'
SELECT T1.Location FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse WHERE T2.Contents IN ('Rocks', 'Scissors')
SELECT DISTINCT T1.Location FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse WHERE T2.Contents IN ('Rocks', 'Scissors')
SELECT T1.Location FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse WHERE T2.Contents IN ('Rocks', 'Scissors')
SELECT T1.Location FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse WHERE T2.Contents LIKE '%Rocks%' AND T2.Contents LIKE '%Scissors%'
SELECT "Code", "Contents" FROM Boxes ORDER BY "Value"
SELECT "Code", "Contents" FROM Boxes ORDER BY "Value"
SELECT Code, Contents FROM Boxes ORDER BY Value ASC LIMIT 1
SELECT Code, Contents FROM Boxes ORDER BY Value ASC LIMIT 1
SELECT DISTINCT Boxes.Contents FROM Boxes WHERE Boxes.Value > (SELECT AVG(Value) FROM Boxes)
SELECT Contents FROM Boxes WHERE Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT Contents FROM Boxes ORDER BY Contents
SELECT DISTINCT Contents FROM Boxes ORDER BY Contents
SELECT Boxes.Code FROM Boxes WHERE Boxes.Value > ( SELECT MAX(Boxes.Value) FROM Boxes WHERE Boxes.Contents = 'Rocks' )
SELECT T1.Code FROM Boxes AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Code WHERE T1.Value > (SELECT MAX(Value) FROM Boxes WHERE Contents LIKE '%Rocks%')
SELECT T1.Code, T1.Contents FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T1.Value > (SELECT MAX(Value) FROM Boxes WHERE Contents = 'Scissors')
SELECT T1."Code", T1."Contents" FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1."Warehouse" = T2."Code" WHERE T1."Value" > (SELECT MAX("Value") FROM Boxes WHERE "Contents" = "Scissors")
SELECT sum(Value) FROM Boxes WHERE Warehouse = (SELECT Code FROM Warehouses ORDER BY Capacity DESC LIMIT 1)
SELECT SUM(Value) FROM Boxes WHERE Warehouse = (SELECT Code FROM Warehouses ORDER BY Capacity DESC LIMIT 1)
SELECT T1.Code, AVG(T2.Value) FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse GROUP BY T1.Code HAVING AVG(T2.Value) > 150
SELECT AVG(Boxes.Value) FROM Boxes WHERE Boxes.Warehouse IN (SELECT Warehouse FROM Boxes GROUP BY Warehouse HAVING AVG(Value) > 150)
SELECT Contents, sum(Value) AS TotalValue, count(Code) AS NumberOfBoxes FROM Boxes GROUP BY Contents
SELECT Contents, SUM(Value) AS TotalValue, COUNT(*) AS NumberOfBoxes FROM Boxes GROUP BY Contents
SELECT Location, sum(Capacity) AS total_capacity, avg(Capacity) AS average_capacity, max(Capacity) AS max_capacity FROM Warehouses GROUP BY Location
SELECT Location, sum(Capacity) AS total_capacity, avg(Capacity) AS average_capacity, max(Capacity) AS max_capacity FROM Warehouses GROUP BY Location
SELECT sum(Capacity) FROM Warehouses
SELECT sum(Capacity) FROM Warehouses
SELECT T1.Contents, T1.Value FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T1.Value = (SELECT MAX(Value) FROM Boxes WHERE Warehouse = T2.Code)
SELECT T1.Location FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse WHERE T2.Value = (SELECT MAX(Value) FROM Boxes)
SELECT T1.Code, COUNT(T2.Code) FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse GROUP BY T1.Code
SELECT "Warehouse", COUNT(Boxes.Code) FROM Boxes GROUP BY "Warehouse"
SELECT DISTINCT Location FROM Boxes WHERE Contents = 'Rocks'
SELECT COUNT(DISTINCT Warehouse) FROM Boxes WHERE Contents = 'Rocks'
SELECT T1."Code", W."Location" FROM "Boxes" AS T1 JOIN "Warehouses" AS W ON T1."Warehouse" = W."Code"
SELECT Boxes.Code, Warehouses.Location FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code
SELECT T1.Code FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T2.Location = 'Chicago'
SELECT T1.Code FROM Boxes AS T1 JOIN Warehouses AS T2 ON T1.Warehouse = T2.Code WHERE T2.Location = 'Chicago'
SELECT COUNT(Boxes.Code) FROM Boxes GROUP BY Boxes.Warehouse
SELECT "Warehouse", COUNT(Code) FROM Boxes GROUP BY "Warehouse"
SELECT Location, count(DISTINCT Contents) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code GROUP BY Location
SELECT Warehouse, COUNT(DISTINCT Contents) FROM Boxes GROUP BY Warehouse
SELECT Warehouse FROM Warehouses WHERE Capacity < (SELECT Capacity FROM Warehouses)
SELECT T1.Code FROM Warehouses AS T1 JOIN Boxes AS T2 ON T1.Code = T2.Warehouse WHERE T1.Capacity < (SELECT COUNT(Code) FROM Boxes WHERE Warehouse = T1.Code)
SELECT sum(Boxes.Value) FROM Boxes WHERE Boxes.Warehouse NOT IN ( SELECT Code FROM Warehouses WHERE Location = 'Chicago' )
SELECT SUM(Value) FROM Boxes WHERE Warehouse NOT IN (SELECT Code FROM Warehouses WHERE Location = 'Chicago')
SELECT "University_Name", "City", "State" FROM university ORDER BY "University_Name"
SELECT "University_Name", "City", "State" FROM university ORDER BY "University_Name"
SELECT count(University_ID) FROM university WHERE State IN ('Illinois', 'Ohio')
SELECT count(University_ID) FROM university WHERE State = 'Illinois' OR State = 'Ohio'
SELECT max(Enrollment), avg(Enrollment), min(Enrollment) FROM university
SELECT max(Enrollment), avg(Enrollment), min(Enrollment) FROM university
SELECT "Team_Name" FROM university WHERE "Enrollment" > (SELECT AVG("Enrollment") FROM university)
SELECT T1.Team_Name FROM university AS T1 JOIN overall_ranking AS T2 ON T1.University_ID = T2.University_ID WHERE T1.Enrollment > (SELECT AVG(Enrollment) FROM university)
SELECT Home_Conference FROM university
SELECT DISTINCT Home_Conference FROM university
SELECT Home_Conference, COUNT(University_ID) FROM university GROUP BY Home_Conference
SELECT count(University_ID) FROM university WHERE Home_Conference != ''
SELECT State FROM university GROUP BY State ORDER BY COUNT(*) DESC LIMIT 1
SELECT State FROM university GROUP BY State ORDER BY COUNT(*) DESC LIMIT 1
SELECT Home_Conference FROM university WHERE Enrollment > 2000
SELECT DISTINCT Home_Conference FROM university WHERE Enrollment > 2000
SELECT Home_Conference FROM university ORDER BY Enrollment ASC LIMIT 1
SELECT Home_Conference FROM university ORDER BY Enrollment ASC LIMIT 1
SELECT "Major_Name", "Major_Code" FROM major ORDER BY "Major_Code"
SELECT "Major_Name", "Major_Code" FROM major ORDER BY "Major_Code"
SELECT "Major_Name", "Rank" FROM major_ranking JOIN university ON major_ranking."University_ID" = university.University_ID WHERE university."University_Name" = "Augustana College"
SELECT Major_Name FROM major_ranking JOIN major ON major.Major_ID = major_ranking.Major_ID WHERE University_ID = (SELECT University_ID FROM university WHERE University_Name = "Augustana College")
SELECT T1.University_Name, T1.City, T1.State FROM university AS T1 JOIN major_ranking AS T2 ON T1.University_ID = T2.University_ID JOIN major AS T3 ON T2.Major_ID = T3.Major_ID WHERE T2.Rank = 1 AND T3.Major_Name = 'Accounting'
SELECT T1.University_Name, T1.City, T1.State FROM university AS T1 JOIN major_ranking AS T2 ON T1.University_ID = T2.University_ID JOIN major AS T3 ON T2.Major_ID = T3.Major_ID WHERE T2.Rank = 1 AND T3.Major_Name = 'Accounting'
SELECT university.University_Name FROM university INNER JOIN major_ranking ON university.University_ID = major_ranking.University_ID WHERE major_ranking.Rank = 1 GROUP BY university.University_Name ORDER BY COUNT(major_ranking.Major_ID) DESC LIMIT 1
SELECT T1.University_Name FROM university AS T1 INNER JOIN major_ranking AS T2 ON T1.University_ID = T2.University_ID WHERE T2.Rank = 1 LIMIT 1
SELECT "University_Name" FROM university WHERE "Major_ID" IS NULL
SELECT University_Name FROM university WHERE University_ID NOT IN (SELECT University_ID FROM major_ranking WHERE Rank = 1)
SELECT "University_Name" FROM university WHERE "Team_Name" LIKE '%Accounting%' AND "Team_Name" LIKE '%Urban Education%'
SELECT T1.University_Name FROM university AS T1 INNER JOIN major_ranking AS T2 ON T1.University_ID = T2.University_ID INNER JOIN major AS T3 ON T2.Major_ID = T3.Major_ID WHERE T3.Major_Name = 'Accounting' INTERSECT SELECT T1.University_Name FROM university AS T1 INNER JOIN major_ranking AS T2 ON T1.University_ID = T2.University_ID INNER JOIN major AS T3 ON T2.Major_ID = T3.Major_ID WHERE T3.Major_Name = 'Urban Education'
SELECT T1.University_Name, T2.Rank FROM university AS T1 JOIN overall_ranking AS T2 ON T1.University_ID = T2.University_ID WHERE T1.State = 'Wisconsin'
SELECT "University_Name", "Rank" FROM university WHERE "State" = 'Wisconsin'
SELECT "University_Name" FROM university WHERE "Reputation_point" + "Research_point" + "Citation_point" ORDER BY "Reputation_point" + "Research_point" DESC LIMIT 1
SELECT University_Name FROM university WHERE (SELECT MAX(Research_point) FROM overall_ranking WHERE University_ID = university.University_ID) = (SELECT Research_point FROM overall_ranking WHERE University_ID = university.University_ID)
SELECT "University_Name" FROM university ORDER BY "Reputation_point"
SELECT University_Name FROM university ORDER BY Reputation_point
SELECT T1.University_Name FROM university AS T1 JOIN major_ranking AS T2 ON T1.University_ID = T2.University_ID JOIN major AS T3 ON T2.Major_ID = T3.Major_ID WHERE T2.Rank >= 3
SELECT T1.University_Name FROM university AS T1 INNER JOIN major_ranking AS T2 ON T1.University_ID = T2.University_ID INNER JOIN major AS T3 ON T2.Major_ID = T3.Major_ID WHERE T3.Major_Name = 'Accounting' AND T2.Rank >= 3
SELECT Enrollment FROM university WHERE University_ID IN ( SELECT University_ID FROM overall_ranking WHERE Rank <= 5 )
SELECT COUNT(Enrollment) FROM university WHERE Rank <= 5
SELECT T1.University_Name, T2.Citation_point FROM university AS T1 JOIN overall_ranking AS T2 ON T1.University_ID = T2.University_ID WHERE T2.Reputation_point >= 3
SELECT university.University_Name, overall_ranking.Citation_point FROM university JOIN overall_ranking ON university.University_ID = overall_ranking.University_ID ORDER BY overall_ranking.Reputation_point DESC LIMIT 3
SELECT State FROM university WHERE Enrollment < 3000 GROUP BY State HAVING COUNT(*) > 2
SELECT DISTINCT State FROM university WHERE Enrollment < 3000 GROUP BY State HAVING COUNT(*) > 2
SELECT Title FROM Movies WHERE Rating IS NULL
SELECT Title FROM Movies WHERE Rating IS NULL
SELECT Title FROM Movies WHERE Rating = 'G'
SELECT Title FROM Movies WHERE Rating = 'G'
SELECT T1.Title FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie JOIN Theaters AS T3 ON T2.Code = T3.Movie WHERE T3.Name = "Odeon"
SELECT T1.Title FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie WHERE T2.Name = "Odeon"
SELECT T1.Title, T2.Name FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie
SELECT T1.Title, T2.Name FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie
SELECT count(*) FROM Movies WHERE Rating = 'G'
SELECT count(*) FROM Movies WHERE Rating = 'G'
SELECT COUNT(MovieTheaters.Movie) FROM MovieTheaters
SELECT count(*) FROM MovieTheaters
SELECT COUNT(DISTINCT Movie) FROM MovieTheaters
SELECT COUNT(DISTINCT Movie) FROM MovieTheaters
SELECT COUNT(DISTINCT Code) FROM MovieTheaters
SELECT count(*) FROM MovieTheaters
SELECT T1.Rating FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie WHERE T1.Title LIKE '%Citizen%'
SELECT T1.Rating FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie WHERE T2.Name LIKE '%Citizen%'
SELECT T1.Name FROM MovieTheaters AS T1 JOIN Movies AS T2 ON T1.Movie = T2.Code WHERE T2.Rating IN ('G', 'PG')
SELECT T1.Name FROM MovieTheaters AS T1 JOIN Movies AS T2 ON T1.Movie = T2.Code WHERE T2.Rating IN ('G', 'PG')
SELECT T1.Title FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie WHERE T2.Name = "Odeon" OR T2.Name = "Imperial"
SELECT T1.Title FROM Movies AS T1 INNER JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie INNER JOIN Theaters AS T3 ON T2.Code = T3.Code WHERE T3.Name = 'Odeon' OR T3.Name = 'Imperial'
SELECT T1.Title FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie WHERE T2.Name = 'Odeon' AND T2.Name = 'Imperial'
SELECT T1.Title FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie WHERE T2.Name = "Odeon" AND T2.Name = "Imperial"
SELECT T1.Title FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie WHERE T2.Name != "Odeon"
SELECT T1.Title FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie WHERE T2.Name != "Odeon"
SELECT Title FROM Movies ORDER BY Title
SELECT Title FROM Movies ORDER BY Title
SELECT "Title" FROM Movies ORDER BY "Rating"
SELECT "Title" FROM Movies ORDER BY "Rating"
SELECT T1.Name FROM MovieTheaters AS T1 JOIN Movies AS T2 ON T1.Movie = T2.Code GROUP BY T1.Name ORDER BY COUNT(T2.Code) DESC LIMIT 1
SELECT Name FROM MovieTheaters GROUP BY Name ORDER BY COUNT(Movie) DESC LIMIT 1
SELECT T1.Title FROM Movies AS T1 JOIN MovieTheaters AS T2 ON T1.Code = T2.Movie GROUP BY T1.Code ORDER BY COUNT(T2.Code) DESC LIMIT 1
SELECT MovieTheaters.Name FROM MovieTheaters INNER JOIN Movies ON MovieTheaters.Movie = Movies.Code GROUP BY MovieTheaters.Movie ORDER BY COUNT(MovieTheaters.Code) DESC LIMIT 1
SELECT Rating, COUNT(Code) FROM Movies GROUP BY Rating
SELECT Rating, COUNT(Code) FROM Movies GROUP BY Rating
SELECT count(*) FROM Movies
SELECT count(*) FROM Movies WHERE Rating IS NOT NULL
SELECT Name FROM MovieTheaters
SELECT T.Name FROM MovieTheaters AS T JOIN Movies AS M ON T.Movie = M.Code
SELECT Name FROM MovieTheaters WHERE Movie IS NULL
SELECT Name FROM MovieTheaters WHERE Movie IS NULL
SELECT T2.Name FROM MovieTheaters AS T1 JOIN Movies AS T2 ON T1.Movie = T2.Code WHERE T2.Rating = 'G'
SELECT MovieTheaters.Name FROM MovieTheaters JOIN Movies ON MovieTheaters.Movie = Movies.Code WHERE Movies.Rating = 'G'
SELECT "Title" FROM Movies
SELECT Title FROM Movies
SELECT DISTINCT Rating FROM Movies
SELECT DISTINCT Rating FROM Movies
SELECT * FROM Movies WHERE Rating IS NULL
SELECT * FROM Movies WHERE Rating = 'Unknown'
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters)
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters)
SELECT C.Name FROM Client AS C JOIN Package AS P ON C.AccountNumber = P.Recipient WHERE P.Weight = (SELECT MAX(Weight) FROM Package)
SELECT T1.Name FROM Client AS T1 JOIN Package AS T2 ON T1.AccountNumber = T2.Recipient WHERE T2.Weight = (SELECT MAX(Weight) FROM Package)
SELECT SUM(Weight) FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT SUM(Weight) FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT Name FROM Employee WHERE Name = 'Amy Wong'
SELECT Name FROM Employee WHERE Name = 'Amy Wong'
SELECT "Name", "Position", "Salary" FROM Employee WHERE "Name" = "Turanga Leela"
SELECT "Salary", "Position" FROM Employee WHERE "Name" == "Turanga Leela"
SELECT avg(Salary) FROM Employee WHERE Position = 'Intern'
SELECT avg(Salary) FROM Employee WHERE Position = 'intern'
SELECT L.Level FROM Has_Clearance AS L JOIN Employee AS E ON L.Employee = E.EmployeeID WHERE E.Position = 'Physician'
SELECT DISTINCT Level FROM Has_Clearance WHERE Employee = (SELECT EmployeeID FROM Employee WHERE Position = 'Physician')
SELECT T1.PackageNumber FROM Package AS T1 JOIN Client AS T2 ON T1.Sender = T2.AccountNumber WHERE T2.Name = 'Leo Wong'
SELECT COUNT(PackageNumber) FROM "Package" WHERE Sender = ( SELECT EmployeeID FROM Employee WHERE Name = "Leo Wong" )
SELECT T1.PackageNumber FROM Package AS T1 JOIN Client AS T2 ON T1.Recipient = T2.AccountNumber WHERE T2.Name = "Leo Wong"
SELECT T1.PackageNumber FROM Package AS T1 JOIN Client AS T2 ON T1.Recipient = T2.AccountNumber WHERE T2.Name = 'Leo Wong'
SELECT T1.* FROM Package AS T1 JOIN Client AS T2 ON T1.Sender = T2.AccountNumber WHERE T2.Name = 'Leo Wong' OR T1.Recipient = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT T1.PackageNumber FROM Package AS T1 JOIN Client AS T2 ON T1.Sender = T2.AccountNumber WHERE T2.Name = "Leo Wong" OR T1.Recipient = (SELECT EmployeeID FROM Employee WHERE Name = "Leo Wong")
SELECT COUNT(Package) FROM Package AS p JOIN Client AS sender ON p.Sender = sender.AccountNumber JOIN Client AS recipient ON p.Recipient = recipient.AccountNumber WHERE sender.Name = 'Ogden Wernstrom' AND recipient.Name = 'Leo Wong'
SELECT COUNT(PackageNumber) FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Ogden Wernstrom') AND Recipient = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT T1.Contents FROM Package AS T1 JOIN Client AS T2 ON T1.Sender = T2.AccountNumber WHERE T2.Name = 'John Zoidfarb'
SELECT T1.Contents FROM Package AS T1 JOIN Client AS T2 ON T1.Sender = T2.AccountNumber WHERE T2.Name = 'John Zoidfarb'
SELECT T1.PackageNumber, T1.Weight FROM Package AS T1 JOIN Client AS T2 ON T1.Recipient = T2.AccountNumber WHERE T2.Name LIKE '%John%' ORDER BY T1.Weight DESC LIMIT 1
SELECT T1.PackageNumber, T1.Weight FROM Package AS T1 JOIN Client AS T2 ON T1.Sender = T2.AccountNumber WHERE T2.Name LIKE '%John%' ORDER BY T1.Weight DESC LIMIT 1
SELECT "PackageNumber", "Weight" FROM Package ORDER BY "Weight" ASC LIMIT 3
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT c.Name, count(p.Shipment) FROM Client AS c JOIN Package AS p ON c.AccountNumber = p.Sender GROUP BY c.Name ORDER BY count(p.Shipment) DESC LIMIT 1
SELECT c.Name FROM Client AS c JOIN Package AS p ON c.AccountNumber = p.Sender GROUP BY c.Name ORDER BY COUNT(p.Shipment) DESC LIMIT 1
SELECT C.Name, COUNT(P.PackageNumber) AS NumberOfPackagesReceived FROM Client AS C JOIN Package AS P ON C.AccountNumber = P.Recipient GROUP BY C.Name ORDER BY NumberOfPackagesReceived ASC LIMIT 1
SELECT COUNT(DISTINCT Package.Shipment) AS num_packages_received, Client.Name AS recipient_name FROM Package JOIN Client ON Package.Recipient = Client.AccountNumber GROUP BY Package.Shipment ORDER BY num_packages_received ASC LIMIT 1
SELECT T1.Name FROM Client AS T1 JOIN Package AS T2 ON T1.AccountNumber = T2.Sender GROUP BY T1.AccountNumber HAVING COUNT(T2.PackageNumber) > 1
SELECT T1.Name FROM Client AS T1 JOIN Package AS T2 ON T1.AccountNumber = T2.Sender GROUP BY T1.AccountNumber HAVING COUNT(T2.Shipment) > 1
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT "Name", "Coordinates" FROM Planet ORDER BY "Name"
SELECT "Name", "Coordinates" FROM Planet ORDER BY "Name"
SELECT T1.ShipmentID FROM Shipment AS T1 JOIN Employee AS T2 ON T1.Manager = T2.EmployeeID WHERE T2.Name = "Phillip J. Fry"
SELECT T1.ShipmentID FROM Shipment AS T1 JOIN Employee AS T2 ON T1.Manager = T2.EmployeeID WHERE T2.Name = 'Phillip J Fry'
SELECT Date FROM Shipment
SELECT Date FROM Shipment
SELECT T1.ShipmentID FROM Shipment AS T1 JOIN Planet AS T2 ON T1.Planet = T2.PlanetID WHERE T2.Name = 'Mars'
SELECT ShipmentID FROM "Shipment" WHERE Planet = ( SELECT PlanetID FROM "Planet" WHERE Name = 'Mars' )
SELECT T1.ShipmentID FROM Shipment AS T1 JOIN Has_Clearance AS T2 ON T1.ShipmentID = T2.Shipment WHERE T2.Planet = 1 AND T1.Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT ShipmentID FROM Shipment JOIN Planet WHERE Planet.Name = 'Mars' AND Shipment.Manager = ( SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela' )
SELECT T1.ShipmentID FROM Shipment AS T1 JOIN Planet AS T2 ON T1.Planet = T2.PlanetID JOIN Employee AS T3 ON T1.Manager = T3.EmployeeID WHERE T2.Name = 'Mars' OR T3.Name = 'Turanga Leela'
SELECT ShipmentID FROM Shipment JOIN Planet WHERE Planet.Name = 'Mars' AND Shipment.Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT t1.Name, COUNT(t2.ShipmentID) FROM Planet AS t1 JOIN Shipment AS t2 ON t1.PlanetID = t2.Planet GROUP BY t1.Name
SELECT "Planet".Name, COUNT(Shipment.*) FROM Shipment JOIN Planet ON Shipment."Planet" = Planet."PlanetID" GROUP BY "Planet".Name
SELECT T1.Name FROM Planet AS T1 JOIN Shipment AS T2 ON T1.PlanetID = T2.Planet GROUP BY T1.PlanetID ORDER BY COUNT(T2.ShipmentID) DESC LIMIT 1
SELECT T1.Name FROM Planet AS T1 JOIN Shipment AS T2 ON T1.PlanetID = T2.Planet WHERE PlanetID IN (SELECT Planet FROM Shipment GROUP BY Planet ORDER BY COUNT(*) DESC LIMIT 1)
SELECT E.Name, COUNT(S.ShipmentID) AS NumberOfShipments FROM Employee AS E JOIN Shipment AS S ON E.EmployeeID = S.Manager GROUP BY E.EmployeeID
SELECT COUNT(Shipment), Employee.Name FROM Employee, Shipment WHERE Employee.EmployeeID = Shipment.Manager GROUP BY Employee.EmployeeID
SELECT SUM(Weight) FROM Package WHERE Sender IN (SELECT EmployeeID FROM Employee WHERE Position = 'Manager') AND Recipient IN (SELECT EmployeeID FROM Employee) AND Shipment IN (SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars'))
SELECT SUM(Weight) FROM Package WHERE Sender IN (SELECT EmployeeID FROM Employee WHERE Position = 'Manager') AND Recipient IN (SELECT EmployeeID FROM Employee WHERE Position = 'Manager')
SELECT p.Name, SUM(pkg.Weight) AS TotalWeight FROM Planet AS p JOIN Has_Clearance AS hc ON p.PlanetID = hc.Planet JOIN Shipment AS shipment ON hc.Planet = shipment.Planet JOIN Package AS pkg ON shipment.ShipmentID = pkg.Shipment GROUP BY p.Name
SELECT p.Name, SUM(pkg.Weight) AS TotalWeight FROM Planet AS p JOIN Has_Clearance AS hc ON p.PlanetID = hc.Planet JOIN Shipment AS shipment ON hc.Planet = shipment.Planet JOIN Package AS pkg ON shipment.ShipmentID = pkg.Shipment GROUP BY p.Name
SELECT T1.Name FROM Planet AS T1 JOIN Shipment AS T2 ON T1.PlanetID = T2.Planet WHERE (SELECT SUM(Weight) FROM Package WHERE Package.Shipment = T2.ShipmentID) > 30
SELECT T1.Name FROM Planet AS T1 JOIN Shipment AS T2 JOIN Package AS T3 ON T1.PlanetID = T2.Planet AND T2.ShipmentID = T3.Shipment GROUP BY T1.PlanetID HAVING SUM(T3.Weight) > 30
SELECT T1.PackageNumber FROM Package AS T1 JOIN Shipment AS T2 ON T1.Shipment = T2.ShipmentID JOIN Planet AS T3 ON T2.Planet = T3.PlanetID JOIN Employee AS T4 ON T2.Manager = T4.EmployeeID WHERE T3.Name = 'Omicron Persei 8' AND T4.Name = 'Zapp Brannigan'
SELECT COUNT(p.PackageNumber) FROM Package AS p JOIN Shipment AS s ON p.Shipment = s.ShipmentID WHERE s.Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Zapp Brannigan') AND p.Recipient IN (SELECT AccountNumber FROM Client) AND s.Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Omicron Persei 8')
SELECT T1.PackageNumber FROM Package AS T1 JOIN Shipment AS T2 ON T1.Shipment = T2.ShipmentID JOIN Planet AS T3 ON T2.Planet = T3.PlanetID JOIN Client AS T4 ON T1.Sender = T4.AccountNumber WHERE T3.Name = 'Omicron Persei 8' OR T4.Name = 'Zapp Brannigan'
SELECT COUNT(PackageNumber) FROM Package WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = "Omicron Persei 8") OR Sender = (SELECT EmployeeID FROM Employee WHERE Name = "Zapp Brannigan")
SELECT "PackageNumber", "Weight" FROM Package WHERE "Weight" BETWEEN 10 AND 30
SELECT "PackageNumber", "Weight" FROM Package WHERE "Weight" BETWEEN 10 AND 30
SELECT T1.Name FROM Employee AS T1 JOIN Has_Clearance AS T2 ON T1.EmployeeID = T2.Employee WHERE T2.Planet = 666666666
SELECT T1.Name FROM Employee AS T1 JOIN Has_Clearance AS T2 ON T1.EmployeeID = T2.Employee WHERE T2.Planet = 2
SELECT T1.Name FROM Employee AS T1 JOIN Has_Clearance AS T2 ON T1.EmployeeID = T2.Employee AND T2.Planet = 3
SELECT Employee.Name FROM Employee JOIN Has_Clearance ON Employee.EmployeeID = Has_Clearance.Employee WHERE Has_Clearance.Planet = 3
SELECT T1.Name FROM Planet AS T1 JOIN Has_Clearance AS T2 ON T1.PlanetID = T2.Planet WHERE T2.Level = 1 GROUP BY T1.PlanetID HAVING count(*) = 1
SELECT T1.Name FROM Planet AS T1 JOIN Has_Clearance AS T2 ON T1.PlanetID = T2.Planet WHERE T2.Employee IN (SELECT Employee FROM Employee)
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT COUNT(DISTINCT EmployeeID) FROM Employee WHERE EmployeeID NOT IN ( SELECT Employee FROM Has_Clearance WHERE Planet = ( SELECT PlanetID FROM Planet WHERE Name = 'Mars' ) )
SELECT COUNT(DISTINCT EmployeeID) FROM Employee WHERE EmployeeID NOT IN ( SELECT Employee FROM Has_Clearance WHERE Planet = ( SELECT PlanetID FROM Planet WHERE Name = 'Mars' ) )
SELECT count(*) FROM game
SELECT count(*) FROM game
SELECT "Title", "Developers" FROM game ORDER BY "Units_sold_Millions" DESC
SELECT Title, Developers FROM game ORDER BY Units_sold_Millions DESC
SELECT AVG(Units_sold_Millions) FROM game WHERE Developers NOT LIKE '%Nintendo%'
SELECT AVG(Units_sold_Millions) FROM game WHERE Developers NOT LIKE '%Nintendo%'
SELECT "Platform_name", "Market_district" FROM platform
SELECT "Platform_name", "Market_district" FROM platform
SELECT "Platform_name", "Platform_ID" FROM platform WHERE "Download_rank" = 1
SELECT "Platform_name", "Platform_ID" FROM platform WHERE "Download_rank" = 1
SELECT MAX(Rank_of_the_year), MIN(Rank_of_the_year) FROM player
SELECT max(Rank_of_the_year), min(Rank_of_the_year) FROM player
SELECT count(*) FROM player WHERE Rank_of_the_year < 3
SELECT count(*) FROM player WHERE Rank_of_the_year <= 3
SELECT Player_name FROM player ORDER BY Player_name ASC
SELECT Player_name FROM player ORDER BY Player_name
SELECT "Player_name", "College" FROM "player" ORDER BY "Rank_of_the_year" DESC
SELECT "Player_name", "College" FROM "player" ORDER BY "Rank_of_the_year" DESC
SELECT T1.Player_name, T1.Rank_of_the_year FROM player AS T1 JOIN game_player AS T2 ON T1.Player_ID = T2.Player_ID JOIN game AS T3 ON T2.Game_ID = T3.Game_ID WHERE T3.Title = "Super Mario World"
SELECT T1.Player_name, T1.Rank_of_the_year FROM player AS T1 JOIN game_player AS T2 ON T1.Player_ID = T2.Player_ID JOIN game AS T3 ON T2.Game_ID = T3.Game_ID WHERE T3.Title = "Super Mario World"
SELECT DISTINCT Developers FROM game WHERE Game_ID IN ( SELECT Game_ID FROM game_player WHERE Player_ID IN ( SELECT Player_ID FROM player WHERE College = "Auburn" ) )
SELECT DISTINCT Developers FROM game WHERE Developers LIKE "%Auburn%"
SELECT AVG(T1.Units_sold_Millions) FROM game AS T1 INNER JOIN game_player AS T2 ON T1.Game_ID = T2.Game_ID INNER JOIN player AS T3 ON T2.Player_ID = T3.Player_ID WHERE T3.Position = "Guard"
SELECT AVG(T1.Units_sold_Millions) FROM game AS T1 INNER JOIN game_player AS T2 ON T1.Game_ID = T2.Game_ID INNER JOIN player AS T3 ON T2.Player_ID = T3.Player_ID WHERE T3.Position = 'Guard'
SELECT "Title", "Platform_name" FROM game JOIN platform ON game."Platform_ID" = platform."Platform_ID"
SELECT "Title", "Platform_name" FROM game JOIN platform ON game."Platform_ID" = platform."Platform_ID"
SELECT T1.Title FROM game AS T1 JOIN platform AS T2 ON T1.Platform_ID = T2.Platform_ID WHERE T2.Market_district IN ('Asia', 'USA')
SELECT T1.Title FROM game AS T1 JOIN platform AS T2 ON T1.Platform_ID = T2.Platform_ID WHERE T2.Market_district = 'Asia' OR T2.Market_district = 'USA'
SELECT Franchise, COUNT(Game_ID) FROM game GROUP BY Franchise
SELECT Franchise, COUNT(*) FROM game GROUP BY Franchise
SELECT Franchise FROM game GROUP BY Franchise ORDER BY COUNT(*) DESC LIMIT 1
SELECT Franchise FROM game GROUP BY Franchise ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT Franchise FROM game GROUP BY Franchise HAVING COUNT(*) >= 2
SELECT Franchise FROM game GROUP BY Franchise HAVING COUNT(*) >= 2
SELECT Player_name FROM player WHERE Player_ID NOT IN (SELECT Player_ID FROM game_player)
SELECT Player_name FROM player WHERE Player_ID NOT IN (SELECT Player_ID FROM game_player)
SELECT T1.Title FROM game AS T1 JOIN game_player AS T2 ON T1.Game_ID = T2.Game_ID JOIN player AS T3 ON T2.Player_ID = T3.Player_ID WHERE T3.College = "Oklahoma" INTERSECT SELECT Title FROM game AS T1 JOIN game_player AS T2 ON T1.Game_ID = T2.Game_ID JOIN player AS T3 ON T2.Player_ID = T3.Player_ID WHERE T3.College = "Auburn"
SELECT T1.Title FROM game AS T1 JOIN game_player AS T2 ON T1.Game_ID = T2.Game_ID JOIN player AS T3 ON T2.Player_ID = T3.Player_ID WHERE T3.College = 'Oklahoma' OR T3.College = 'Auburn'
SELECT DISTINCT Franchise FROM game
SELECT DISTINCT Franchise FROM game
SELECT Title FROM game WHERE Game_ID NOT IN (SELECT Game_ID FROM game_player WHERE Player_ID IN (SELECT Player_ID FROM player WHERE Position = 'Guard'))
SELECT Title FROM game WHERE Game_ID NOT IN (SELECT Game_ID FROM game_player WHERE Player_ID IN (SELECT Player_ID FROM player WHERE Position = 'Guard'))
SELECT Name FROM press ORDER BY Year_Profits_billion DESC
SELECT T1.Name FROM press AS T1 ORDER BY T1.Year_Profits_billion DESC
SELECT Name FROM press WHERE "Month_Profits_billion" > 1 OR "Year_Profits_billion" > 15
SELECT Name FROM press WHERE Year_Profits_billion > 15 OR Month_Profits_billion > 1
SELECT strftime('%Y', Release_date) AS Year, AVG(Month_Profits_billion) AS Average_Profit, MAX(Year_Profits_billion) AS Max_Profit FROM press GROUP BY Year
SELECT Name, AVG(Year_Profits_billion) AS Average_Yearly_Profit, MAX(Year_Profits_billion) AS Maximum_Yearly_Profit FROM press GROUP BY Name
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT COUNT(Author_ID) FROM author WHERE Age < 30
SELECT count(*) FROM author WHERE Age < 30
SELECT Gender, AVG(Age) FROM author GROUP BY Gender
SELECT Gender, AVG(Age) FROM author GROUP BY Gender
SELECT Gender, COUNT(Author_ID) FROM author WHERE Age > 30 GROUP BY Gender
SELECT Gender, COUNT(*) FROM author WHERE Age > 30 GROUP BY Gender
SELECT "Title" FROM "book" ORDER BY "Release_date" DESC
SELECT "Title" FROM "book" ORDER BY "Release_date" DESC
SELECT Book_Series, COUNT(*) FROM book GROUP BY Book_Series
SELECT "Book_Series", COUNT(*) FROM book GROUP BY "Book_Series"
SELECT "Title", "Release_date" FROM "book" ORDER BY CAST(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE("Sale_Amount"), ',', ''), '$', ''), ' ', ''), 'million', ''), 'billion', ''), '0'), '1'), '2'), '3'), '4'), '5'), '6'), '7'), '8'), '9') DESC LIMIT 5
SELECT "Title", "Release_date" FROM "book" ORDER BY CAST(REPLACE(SUBSTR(Sale_Amount, 2, 5), ',', '') AS REAL) DESC LIMIT 5
SELECT DISTINCT Book_Series FROM book WHERE CAST(Sale_Amount AS REAL) > 1000 OR CAST(Sale_Amount AS REAL) < 500
SELECT Book_Series FROM book WHERE Sale_Amount > '1000' AND Sale_Amount < '500' GROUP BY Book_Series
SELECT T1.Name FROM author AS T1 INNER JOIN book AS T2 ON T1.Author_ID = T2.Author_ID WHERE T2.Book_Series = "MM" UNION ALL SELECT T1.Name FROM author AS T1 INNER JOIN book AS T2 ON T1.Author_ID = T2.Author_ID WHERE T2.Book_Series = "LT"
SELECT T1.Name FROM author AS T1 INNER JOIN book AS T2 ON T1.Author_ID = T2.Author_ID WHERE T2.Book_Series = "MM" UNION ALL SELECT T1.Name FROM author AS T1 INNER JOIN book AS T2 ON T1.Author_ID = T2.Author_ID WHERE T2.Book_Series = "LT"
SELECT Name, Age FROM author WHERE Author_ID NOT IN (SELECT Author_ID FROM book)
SELECT Name FROM author WHERE Author_ID NOT IN (SELECT Author_ID FROM book)
SELECT T1.Name FROM author AS T1 JOIN book AS T2 ON T1.Author_ID = T2.Author_ID GROUP BY T1.Author_ID HAVING COUNT(T2.Book_ID) > 1
SELECT T1.Name FROM author AS T1 JOIN book AS T2 ON T1.Author_ID = T2.Author_ID GROUP BY T1.Author_ID HAVING COUNT(T2.Book_ID) > 1
SELECT T1.Title, T2.Name, T3.Name FROM book AS T1 JOIN author AS T2 ON T1.Author_ID = T2.Author_ID JOIN press AS T3 ON T1.Press_ID = T3.Press_ID ORDER BY CAST(T1.Sale_Amount AS REAL) DESC LIMIT 3
SELECT T1.Title, T2.Name AS Author_Name, T3.Name AS Press_Name FROM book AS T1 JOIN author AS T2 ON T1.Author_ID = T2.Author_ID JOIN press AS T3 ON T1.Press_ID = T3.Press_ID ORDER BY CAST(T1.Sale_Amount AS REAL) DESC LIMIT 3
SELECT T1.Name, SUM(CAST(T3.Sale_Amount AS REAL)) FROM press AS T1 JOIN book AS T3 ON T1.Press_ID = T3.Press_ID GROUP BY T1.Name
SELECT T1.Name, SUM(CAST(T3.Sale_Amount AS REAL)) FROM press AS T1 JOIN book AS T3 ON T1.Press_ID = T3.Press_ID GROUP BY T1.Name
SELECT p.Name, COUNT(b.Book_ID) FROM press AS p JOIN book AS b ON p.Press_ID = b.Press_ID WHERE CAST(b.Sale_Amount AS REAL) > 1000 GROUP BY p.Name
SELECT T1.Name, COUNT(T2.Book_ID) FROM press AS T1 INNER JOIN book AS T2 ON T1.Press_ID = T2.Press_ID WHERE CAST(T2.Sale_Amount AS REAL) > 1000 GROUP BY T1.Name
SELECT T1.Name FROM author AS T1 JOIN book AS T2 ON T1.Author_ID = T2.Author_ID ORDER BY T2.Sale_Amount DESC LIMIT 1
SELECT T1.Name FROM author AS T1 JOIN book AS T2 ON T1.Author_ID = T2.Author_ID ORDER BY CAST(T2.Sale_Amount AS REAL) DESC LIMIT 1
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID ORDER BY COUNT(b.Book_ID) DESC LIMIT 1
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID ORDER BY COUNT(b.Book_ID) DESC LIMIT 1
SELECT author.Name FROM author WHERE author.Author_ID NOT IN ( SELECT author.Author_ID FROM book JOIN press ON book.Press_ID = press.Press_ID WHERE press.Name = 'Accor' )
SELECT author.Name FROM author JOIN book ON author.Author_ID = book.Author_ID WHERE book.Press_ID != (SELECT Press_ID FROM press WHERE Name = "Accor")
SELECT T1.Name, T1.Year_Profits_billion FROM press AS T1 JOIN book AS T2 ON T1.Press_ID = T2.Press_ID GROUP BY T1.Press_ID HAVING count(T2.Book_ID) > 2
SELECT T1.Name, T1.Year_Profits_billion FROM press AS T1 JOIN book AS T2 ON T1.Press_ID = T2.Press_ID GROUP BY T1.Press_ID HAVING COUNT(T2.Book_ID) > 2
SELECT COUNT(*) FROM Authors
SELECT "author_name" FROM Authors
SELECT "author_name", "other_details" FROM Authors
SELECT "other_details" FROM Authors WHERE "author_name" = "Addison Denesik"
SELECT COUNT(*) FROM Documents
SELECT Authors.author_name FROM Authors JOIN Documents ON Authors.author_name = Documents.author_name WHERE Documents.document_id = 4
SELECT Authors.author_name FROM Authors JOIN Documents ON Authors.author_name = Documents.author_name WHERE Documents.document_name = 'Travel to Brazil'
SELECT COUNT(DISTINCT document_id) FROM Documents WHERE author_name = 'Era Kerluke'
SELECT Documents."document_name", Documents."document_description" FROM Documents
SELECT document_id, document_name FROM Documents WHERE author_name = 'Bianka Cummings'
SELECT Authors.author_name, Authors.other_details FROM Authors JOIN Documents ON Authors.author_name = Documents.author_name WHERE Documents.document_name = "Travel to China"
SELECT "Authors".author_name, COUNT(Documents.document_id) AS num_documents FROM "Authors" INNER JOIN "Documents" ON "Authors".author_name = "Documents".author_name GROUP BY "Authors".author_name
SELECT Authors.author_name FROM Authors INNER JOIN Documents ON Authors.author_name = Documents.author_name GROUP BY Authors.author_name ORDER BY COUNT(Documents.document_id) DESC LIMIT 1
SELECT A.author_name FROM Authors A JOIN Documents D ON A.author_name = D.author_name GROUP BY A.author_name HAVING COUNT(D.document_id) >= 2
SELECT COUNT(*) FROM Business_Processes
SELECT "process_name", "process_description" FROM "Business_Processes" WHERE "next_process_id" = 9
SELECT process_name FROM Business_Processes WHERE next_process_id = 9
SELECT COUNT(*) FROM Process_Outcomes
SELECT * FROM Process_Outcomes
SELECT "process_outcome_description" FROM Process_Outcomes WHERE "process_outcome_code" = "working"
SELECT COUNT(*) FROM Process_Status
SELECT * FROM Process_Status
SELECT "process_status_description" FROM "Process_Status" WHERE "process_status_code" = 'ct'
SELECT COUNT(staff_id) FROM Staff
SELECT staff_id, staff_details FROM Staff
SELECT staff_details FROM Staff WHERE staff_id = 100
SELECT COUNT(staff_role_code) FROM Ref_Staff_Roles
SELECT staff_role_code, staff_role_description FROM Ref_Staff_Roles
SELECT T1.process_status_description FROM Ref_Staff_Roles AS T1 INNER JOIN Staff_in_Processes AS T2 ON T1.staff_role_code = T2.staff_role_code WHERE T1.staff_role_code = 'HR'
SELECT COUNT(T1.document_id) FROM Documents AS T1 JOIN Documents_Processes AS T2 ON T1.document_id = T2.document_id
SELECT T1.process_id FROM Business_Processes AS T1 JOIN Documents_Processes AS T2 ON T1.process_id = T2.process_id
SELECT T1.document_id FROM Documents_Processes AS T1 WHERE T1.process_id IS NULL
SELECT "process_id" FROM "Business_Processes" WHERE "document_id" IS NULL
SELECT Process_Outcomes.process_outcome_description, Process_Status.process_status_description FROM Documents_Processes AS dp JOIN Process_Outcomes AS po ON dp.process_outcome_code = po.process_outcome_code JOIN Process_Status AS ps ON dp.process_status_code = ps.process_status_code JOIN Documents AS d ON dp.document_id = d.document_id WHERE dp.document_id = 0
SELECT T1.process_name FROM Business_Processes AS T1 INNER JOIN Documents_Processes AS T2 ON T1.process_id = T2.process_id INNER JOIN Documents AS T3 ON T2.document_id = T3.document_id WHERE T3.document_name = "Travel to Brazil"
SELECT "process_id", COUNT(document_id) FROM Documents_Processes GROUP BY "process_id"
SELECT COUNT(DISTINCT staff_id) FROM Staff_in_Processes WHERE document_id = 0 AND process_id = 9
SELECT Staff.staff_id, COUNT(Staff_in_Processes.document_id) AS num_document_processes FROM Staff JOIN Staff_in_Processes ON Staff.staff_id = Staff_in_Processes.staff_id GROUP BY Staff.staff_id
SELECT Ref_Staff_Roles.staff_role_code, COUNT(Documents_Processes.document_id) AS num_document_processes FROM Ref_Staff_Roles JOIN Staff_in_Processes ON Ref_Staff_Roles.staff_role_code = Staff_in_Processes.staff_role_code GROUP BY Ref_Staff_Roles.staff_role_code
SELECT COUNT(DISTINCT staff_role_code) FROM Staff_in_Processes JOIN Staff ON Staff_in_Processes.staff_id = Staff.staff_id WHERE Staff.staff_id = 3
SELECT count(*) FROM Agencies
SELECT count(*) FROM Agencies
SELECT "agency_id", "agency_details" FROM Agencies
SELECT "agency_id", "agency_details" FROM Agencies
SELECT count(*) FROM Clients
SELECT count(*) FROM Clients
SELECT "client_id", "client_details" FROM Clients
SELECT client_id, client_details FROM Clients
SELECT "Agencies".agency_id, COUNT(Clients.client_id) AS num_clients FROM Agencies JOIN Clients ON Agencies.agency_id = Clients.agency_id GROUP BY "Agencies".agency_id
SELECT "agency_id", COUNT(client_id) AS num_clients FROM Clients GROUP BY "agency_id"
SELECT Agencies.agency_id, Agencies.agency_details FROM Agencies JOIN Clients ON Agencies.agency_id = Clients.agency_id GROUP BY Agencies.agency_id ORDER BY COUNT(Clients.client_id) DESC LIMIT 1
SELECT Agencies.agency_details FROM Agencies JOIN Clients ON Agencies.agency_id = Clients.agency_id GROUP BY Agencies.agency_id ORDER BY COUNT(Clients.client_id) DESC LIMIT 1
SELECT T1.agency_id, T1.agency_details FROM Agencies AS T1 JOIN Clients AS T2 ON T1.agency_id = T2.agency_id GROUP BY T1.agency_id HAVING count(T2.client_id) >= 2
SELECT Agencies.agency_id, Agencies.agency_details FROM Agencies JOIN Clients ON Agencies.agency_id = Clients.agency_id GROUP BY Agencies.agency_id HAVING count(Clients.client_id) >= 2
SELECT agency_details FROM Agencies WHERE agency_details LIKE '%Mac%'
SELECT agency_details FROM Agencies WHERE agency_details LIKE '%Mac%'
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT sic_code, COUNT(*) FROM Clients GROUP BY sic_code
SELECT sic_code, COUNT(client_id) AS num_clients FROM Clients GROUP BY sic_code
SELECT client_id, client_details, sic_code FROM Clients WHERE sic_code = 'Bad'
SELECT client_details FROM Clients WHERE sic_code = 'Bad'
SELECT DISTINCT Agencies.agency_id, Agencies.agency_details FROM Agencies JOIN Clients ON Agencies.agency_id = Clients.agency_id
SELECT Agencies.agency_id, Agencies.agency_details FROM Agencies JOIN Clients ON Agencies.agency_id = Clients.agency_id
SELECT T1.agency_id FROM Agencies AS T1 WHERE T1.agency_id NOT IN (SELECT agency_id FROM Clients)
SELECT agency_id FROM Agencies WHERE agency_id NOT IN ( SELECT agency_id FROM Clients )
SELECT count(*) FROM Invoices
SELECT count(*) FROM Invoices
SELECT Invoices.invoice_id, Invoices.invoice_status, Invoices.invoice_details FROM Invoices
SELECT invoice_id, invoice_status, invoice_details FROM Invoices
SELECT c.client_id, COUNT(i.invoice_id) AS number_of_invoices FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id
SELECT "client_id", COUNT("invoice_id") FROM "Invoices" GROUP BY "client_id"
SELECT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id ORDER BY COUNT(i.invoice_id) DESC LIMIT 1
SELECT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id ORDER BY COUNT(i.invoice_id) DESC LIMIT 1
SELECT C.client_id FROM Clients AS C JOIN Invoices AS I ON C.client_id = I.client_id GROUP BY C.client_id HAVING COUNT(I.invoice_id) >= 2
SELECT c.client_id FROM Clients AS c JOIN Invoices AS i ON c.client_id = i.client_id GROUP BY c.client_id HAVING COUNT(i.invoice_id) >= 2
SELECT invoice_status, count(*) FROM Invoices GROUP BY invoice_status
SELECT invoice_status, count(*) FROM Invoices GROUP BY invoice_status
SELECT invoice_status FROM Invoices GROUP BY invoice_status ORDER BY COUNT(*) DESC LIMIT 1
SELECT invoice_status FROM Invoices GROUP BY invoice_status ORDER BY COUNT(*) DESC LIMIT 1
SELECT Invoices."invoice_status", Invoices."invoice_details", Clients."client_id", Clients."client_details", Agencies."agency_id", Agencies."agency_details" FROM Invoices JOIN Clients ON Invoices."client_id" = Clients."client_id" JOIN Agencies ON Invoices."agency_id" = Agencies."agency_id"
SELECT Invoices."invoice_status", Invoices."invoice_details", Clients."client_id", Clients."client_details", Agencies."agency_id", Agencies."agency_details" FROM Invoices JOIN Clients ON Invoices."client_id" = Clients."client_id" JOIN Agencies ON Invoices."agency_id" = Agencies."agency_id"
SELECT meeting_type, purpose_of_meeting FROM Meetings
SELECT meeting_type, other_details FROM Meetings
SELECT meeting_outcome, purpose_of_meeting FROM Meetings
SELECT meeting_outcome, purpose_of_meeting FROM Meetings
SELECT Payments.payment_id, Payments.payment_details FROM Payments JOIN Invoices ON Payments.invoice_id = Invoices.invoice_id WHERE Invoices.invoice_status = 'Working'
SELECT T1.payment_id, T1.payment_details FROM Payments AS T1 JOIN Invoices AS T2 ON T1.invoice_id = T2.invoice_id WHERE T2.invoice_status = 'Working'
SELECT T1."invoice_id", T1."invoice_status" FROM Invoices T1 WHERE T1."invoice_id" NOT IN (SELECT "invoice_id" FROM Payments)
SELECT "invoice_id", "invoice_status" FROM Invoices WHERE "invoice_id" NOT IN ( SELECT "invoice_id" FROM Payments )
SELECT COUNT(*) FROM Payments
SELECT COUNT(*) FROM Payments
SELECT Payments.payment_id, Invoices.invoice_details FROM Payments JOIN Invoices ON Payments.invoice_id = Invoices.invoice_id
SELECT payment_id, invoice_id, payment_details FROM Payments
SELECT T1.invoice_id, T1.invoice_status FROM Invoices AS T1 JOIN Payments AS T2 ON T1.invoice_id = T2.invoice_id
SELECT DISTINCT Payments.invoice_id, Invoices.invoice_status FROM Payments INNER JOIN Invoices ON Payments.invoice_id = Invoices.invoice_id
SELECT Invoices.invoice_id, COUNT(Payments.payment_id) AS NumberOfPayments FROM Invoices JOIN Payments ON Invoices.invoice_id = Payments.invoice_id GROUP BY Invoices.invoice_id
SELECT invoice_id, COUNT(*) FROM Payments GROUP BY invoice_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices AS i JOIN Payments AS p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices AS i JOIN Payments AS p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT COUNT(staff_id) FROM Staff
SELECT count(*) FROM Staff
SELECT Agencies.agency_id, COUNT(Staff.staff_id) AS num_staff FROM Agencies JOIN Staff ON Agencies.agency_id = Staff.agency_id GROUP BY Agencies.agency_id
SELECT Agencies.agency_id, COUNT(Staff.staff_id) AS num_staff FROM Agencies JOIN Staff ON Agencies.agency_id = Staff.agency_id GROUP BY Agencies.agency_id
SELECT Agencies.agency_id, Agencies.agency_details FROM Agencies JOIN Staff ON Agencies.agency_id = Staff.agency_id GROUP BY Agencies.agency_id ORDER BY COUNT(Staff.staff_id) DESC LIMIT 1
SELECT agency_details FROM Agencies ORDER BY (SELECT COUNT(*) FROM Staff WHERE Staff.agency_id = Agencies.agency_id) DESC LIMIT 1
SELECT meeting_outcome, COUNT(*) FROM Meetings GROUP BY meeting_outcome
SELECT meeting_outcome, count(*) FROM Meetings GROUP BY meeting_outcome
SELECT c.client_id, COUNT(m.client_id) AS num_meetings FROM Clients c JOIN Meetings m ON c.client_id = m.client_id GROUP BY c.client_id
SELECT client_id, COUNT(*) FROM Meetings GROUP BY client_id
SELECT meeting_type, COUNT(client_id) FROM Meetings GROUP BY meeting_type
SELECT meeting_type, COUNT(*) FROM Meetings GROUP BY meeting_type
SELECT Meetings.meeting_id, Meetings.meeting_outcome, Meetings.meeting_type, Clients.client_details FROM Meetings JOIN Clients ON Meetings.client_id = Clients.client_id
SELECT Meetings.*, Clients.client_details FROM Meetings INNER JOIN Clients ON Meetings.client_id = Clients.client_id
SELECT meeting_id, COUNT(staff_id) FROM Staff_in_Meetings GROUP BY meeting_id
SELECT meeting_id, COUNT(staff_id) AS num_staff FROM Staff_in_Meetings GROUP BY meeting_id
SELECT Staff.staff_id, COUNT(Meetings.meeting_id) AS num_meetings_attended FROM Staff_in_Meetings JOIN Staff ON Staff.staff_id = Staff_in_Meetings.staff_id JOIN Meetings ON Staff_in_Meetings.meeting_id = Meetings.meeting_id GROUP BY Staff.staff_id ORDER BY num_meetings_attended ASC LIMIT 1
SELECT T1.staff_id FROM Staff AS T1 INNER JOIN Staff_in_Meetings AS T2 ON T1.staff_id = T2.staff_id GROUP BY T1.staff_id ORDER BY COUNT(T2.meeting_id) LIMIT 1
SELECT COUNT(DISTINCT staff_id) FROM Staff_in_Meetings
SELECT COUNT(DISTINCT staff_id) FROM Staff_in_Meetings
SELECT COUNT(staff_id) FROM Staff WHERE staff_id NOT IN ( SELECT staff_id FROM Staff_in_Meetings )
SELECT COUNT(DISTINCT staff_id) FROM Staff WHERE staff_id NOT IN (SELECT staff_id FROM Staff_in_Meetings)
SELECT C.client_id, C.client_details FROM Clients AS C JOIN Meetings AS M ON C.client_id = M.client_id UNION ALL SELECT C.client_id, C.client_details FROM Clients AS C JOIN Invoices AS I ON C.client_id = I.client_id
SELECT DISTINCT C.client_id, C.client_details FROM Clients AS C JOIN Meetings AS M ON C.client_id = M.client_id UNION ALL SELECT DISTINCT C.client_id, C.client_details FROM Clients AS C JOIN Invoices AS I ON C.client_id = I.client_id
SELECT Staff.staff_id, Staff.staff_details FROM Staff JOIN Staff_in_Meetings ON Staff.staff_id = Staff_in_Meetings.staff_id JOIN Meetings ON Staff_in_Meetings.meeting_id = Meetings.meeting_id WHERE Staff.staff_details LIKE '%s%'
SELECT Staff.staff_id, Staff.staff_details FROM Staff JOIN Staff_in_Meetings ON Staff.staff_id = Staff_in_Meetings.staff_id WHERE Staff.staff_details LIKE '%s%'
SELECT C.client_id, C.sic_code, C.agency_id FROM Clients AS C JOIN Meetings AS M ON C.client_id = M.client_id GROUP BY C.client_id HAVING COUNT(M.meeting_id) = 1 INTERSECT SELECT C.client_id, C.sic_code, C.agency_id FROM Clients AS C JOIN Invoices AS I ON C.client_id = I.client_id
SELECT C.client_id, C.sic_code, C.agency_id FROM Clients AS C JOIN Meetings AS M ON C.client_id = M.client_id JOIN Invoices AS I ON C.client_id = I.client_id GROUP BY C.client_id HAVING COUNT(M.meeting_id) = 1
SELECT Meetings."start_date_time", Meetings."end_date_time", Clients."client_details", Staff."staff_details" FROM Meetings INNER JOIN Clients ON Meetings."client_id" = Clients."client_id" INNER JOIN Staff_in_Meetings ON Meetings."meeting_id" = Staff_in_Meetings."meeting_id" INNER JOIN Staff ON Staff."staff_id" = Staff_in_Meetings."staff_id"
SELECT Meetings.start_date_time, Meetings.end_date_time, Clients.client_details, Staff.staff_details FROM Meetings JOIN Clients ON Meetings.client_id = Clients.client_id JOIN Staff_in_Meetings ON Meetings.meeting_id = Staff_in_Meetings.meeting_id JOIN Staff ON Staff_in_Meetings.staff_id = Staff.staff_id JOIN Clients ON Clients.client_id = Meetings.client_id
