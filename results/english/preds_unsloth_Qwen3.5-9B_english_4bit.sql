SELECT COUNT(*) FROM club
SELECT COUNT(*) FROM club
SELECT Name FROM club ORDER BY Name ASC
SELECT Name FROM club ORDER BY Name
SELECT Manager, Captain FROM club
SELECT Manager, Captain FROM club
SELECT Name FROM club WHERE Manufacturer != 'Nike'
SELECT Name FROM club WHERE Manufacturer != 'Nike'
SELECT p.Name FROM player p ORDER BY p.Wins_count ASC
SELECT p.Name FROM player p ORDER BY p.Wins_count ASC
SELECT p.Name FROM player p ORDER BY p.Earnings DESC LIMIT 1
SELECT p.Name FROM player p ORDER BY p.Earnings DESC LIMIT 1
SELECT DISTINCT p.Country FROM player p WHERE p.Earnings > 1200000
SELECT DISTINCT p.Country FROM player p WHERE p.Earnings > 1200000
SELECT p.Country FROM player p WHERE p.Wins_count > 2 ORDER BY p.Earnings DESC LIMIT 1
SELECT Country FROM player WHERE Wins_count > 2 ORDER BY Earnings DESC LIMIT 1
SELECT p.Name AS Player_Name, c.Name AS Club_Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT p.Name AS Player_Name, c.Name AS Club_Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT DISTINCT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID WHERE p.Wins_count > 2
SELECT DISTINCT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID WHERE p.Wins_count > 2
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID ORDER BY AVG(p.Earnings) DESC
SELECT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID ORDER BY AVG(p.Earnings) DESC
SELECT Manufacturer, COUNT(*) AS club_count FROM club GROUP BY Manufacturer
SELECT Manufacturer, COUNT(*) AS club_count FROM club GROUP BY Manufacturer
SELECT Manufacturer FROM club GROUP BY Manufacturer ORDER BY COUNT(*) DESC LIMIT 1
SELECT Manufacturer, COUNT(*) AS count FROM club GROUP BY Manufacturer ORDER BY count DESC LIMIT 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(*) > 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(*) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(*) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(*) > 1
SELECT Name FROM club WHERE Club_ID NOT IN (SELECT Club_ID FROM player)
SELECT Name FROM club WHERE Club_ID NOT IN (SELECT Club_ID FROM player)
SELECT Country FROM player WHERE Earnings > 1400000 OR Earnings < 1100000
SELECT Country FROM player WHERE Earnings > 1400000 INTERSECT SELECT Country FROM player WHERE Earnings < 1100000
SELECT COUNT(DISTINCT Country) FROM player
SELECT COUNT(DISTINCT "Country") FROM "player"
SELECT Earnings FROM player WHERE Country IN ('Australia', 'Zimbabwe')
SELECT Earnings FROM player WHERE Country IN ('Australia', 'Zimbabwe')
SELECT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c INNER JOIN Orders o ON c.customer_id = o.customer_id INNER JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.customer_id HAVING COUNT(DISTINCT o.order_id) > 2 AND COUNT(oi.order_item_id) >= 3
SELECT DISTINCT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id WHERE o.order_status_code = 'COMPLETED' GROUP BY c.customer_id HAVING COUNT(DISTINCT o.order_id) > 2 AND COUNT(oi.order_item_id) >= 3
SELECT o.order_id, o.order_status_code, COUNT(oi.product_id) AS product_count FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code
SELECT o.order_id, o.order_status_code, COUNT(oi.product_id) AS product_count FROM Orders o LEFT JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code
SELECT DISTINCT date_order_placed FROM Orders WHERE date_order_placed = (SELECT MIN(date_order_placed) FROM Orders) OR order_id IN ( SELECT order_id FROM Order_Items GROUP BY order_id HAVING COUNT(*) > 1 )
SELECT MIN(date_order_placed) AS earliest_order_date, (SELECT GROUP_CONCAT(DISTINCT date_order_placed) FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id HAVING COUNT(*) > 1) AS orders_with_more_than_one_item FROM Orders
SELECT customer_first_name, customer_middle_initial, customer_last_name FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Orders)
SELECT customer_first_name, customer_last_name, customer_middle_initial FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Orders)
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p WHERE p.product_id NOT IN ( SELECT oi.product_id FROM Order_Items oi GROUP BY oi.product_id HAVING COUNT(*) >= 2 )
SELECT product_id, product_name, product_price, product_color FROM Products WHERE product_id IN ( SELECT product_id FROM Order_Items GROUP BY product_id HAVING COUNT(*) < 2 )
SELECT o.order_id, o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id HAVING COUNT(*) >= 2
SELECT o.order_id, o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id HAVING COUNT(*) >= 2
SELECT product_id, product_name, product_price FROM Products WHERE product_id IN ( SELECT product_id FROM Order_Items GROUP BY product_id ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT product_id, product_name, product_price FROM Products WHERE product_id IN ( SELECT product_id FROM Order_Items GROUP BY product_id ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT o.order_id, SUM(p.product_price) AS total_price FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id ORDER BY total_price ASC LIMIT 1
SELECT o.order_id, SUM(oi.quantity * p.product_price) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id ORDER BY total_cost ASC LIMIT 1
SELECT payment_method_code, COUNT(*) AS count FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY count DESC LIMIT 1
SELECT payment_method_code FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.gender_code, COUNT(DISTINCT p.product_id) AS product_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(DISTINCT p.product_id) AS product_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS order_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS order_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, cpm.payment_method_code FROM Customers c JOIN Customer_Payment_Methods cpm ON c.customer_id = cpm.customer_id
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, cpm.payment_method_code FROM Customers c LEFT JOIN Customer_Payment_Methods cpm ON c.customer_id = cpm.customer_id
SELECT i.invoice_status_code, i.invoice_date, s.shipment_date FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number
SELECT invoice_status_code, invoice_date, s.shipment_date FROM Invoices i LEFT JOIN Shipments s ON i.invoice_number = s.invoice_number
SELECT p.product_name, s.shipment_date FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Shipments s ON si.shipment_id = s.shipment_id
SELECT p.product_name, s.shipment_date FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Shipments s ON si.shipment_id = s.shipment_id
SELECT oi.order_item_status_code, st.shipment_tracking_number FROM Order_Items oi JOIN Shipment_Items st ON oi.order_item_id = st.order_item_id
SELECT oi.order_item_status_code, st.shipment_tracking_number FROM Order_Items oi JOIN Shipment_Items st ON oi.order_item_id = st.order_item_id
SELECT p.product_name, p.product_color FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id WHERE si.shipment_id IS NOT NULL
SELECT DISTINCT p.product_name, p.product_color FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Shipments s ON si.shipment_id = s.shipment_id
SELECT DISTINCT p.product_name, p.product_price, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id JOIN Customers c ON o.customer_id = c.customer_id WHERE c.gender_code = 'F'
SELECT DISTINCT p.product_name, p.product_price, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id JOIN Customers c ON o.customer_id = c.customer_id WHERE c.gender_code = 'F'
SELECT DISTINCT i.invoice_status_code FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number WHERE s.order_id NOT IN (SELECT DISTINCT order_id FROM Shipments)
SELECT DISTINCT i.invoice_status_code FROM Invoices i JOIN Orders o ON i.invoice_number = o.order_id WHERE o.order_status_code = 'Not Shipped'
SELECT o.order_id, o.date_order_placed, SUM(oi.quantity * p.product_price) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id, o.date_order_placed
SELECT o.order_id, o.date_order_placed, SUM(oi.quantity * p.product_price) AS total_amount_paid FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id, o.date_order_placed
SELECT COUNT(DISTINCT c.customer_id) FROM Customers c INNER JOIN Orders o ON c.customer_id = o.customer_id
SELECT COUNT(DISTINCT o.customer_id) FROM Orders o
SELECT COUNT(DISTINCT order_item_status_code) FROM Order_Items
SELECT COUNT(DISTINCT order_item_status_code) FROM Order_Items
SELECT COUNT(DISTINCT "payment_method_code") FROM "Customer_Payment_Methods"
SELECT COUNT(DISTINCT "payment_method_code") FROM "Customer_Payment_Methods"
SELECT customer_login_name, customer_login_password FROM Customers WHERE customer_phone_number LIKE '+12%'
SELECT login_name, login_password FROM Customers WHERE phone_number LIKE '+12%'
SELECT product_size FROM Products WHERE product_name LIKE '%Dell%'
SELECT product_size FROM Products WHERE product_name LIKE '%Dell%'
SELECT product_price, product_size FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT product_price, product_size FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT COUNT(DISTINCT p.product_id) FROM Products p WHERE p.product_id NOT IN (SELECT DISTINCT oi.product_id FROM Order_Items oi)
SELECT COUNT(*) FROM Products WHERE product_id NOT IN (SELECT DISTINCT product_id FROM Order_Items)
SELECT COUNT(*) FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Payment_Methods)
SELECT COUNT(*) FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Payment_Methods)
SELECT order_status_code, date_order_placed FROM Orders
SELECT order_status_code, date_order_placed FROM Orders
SELECT address_line_1, town_city, county FROM Customers WHERE country = 'USA'
SELECT address_line_1, town_city, county FROM Customers WHERE country = 'United States'
SELECT c.customer_first_name, p.product_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
SELECT c.customer_first_name, p.product_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
SELECT COUNT(*) FROM Shipment_Items
SELECT COUNT(DISTINCT oi.product_id) FROM Order_Items oi JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id
SELECT AVG(product_price) AS average_price FROM Products
SELECT AVG(product_price) FROM Products
SELECT AVG(p.product_price) AS average_price FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id
SELECT AVG(oi.unit_price) AS average_price FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id
SELECT email_address, town_city, county FROM Customers WHERE gender_code = ( SELECT mode_gender FROM ( SELECT gender_code, COUNT(*) AS cnt FROM Customers GROUP BY gender_code ORDER BY cnt ASC LIMIT 1 ) )
SELECT c.email_address, c.town_city, c.county FROM Customers c WHERE c.gender_code = ( SELECT gender_code FROM Customers GROUP BY gender_code ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT o.date_order_placed FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id JOIN Customer_Payment_Methods cm ON c.customer_id = cm.customer_id GROUP BY o.customer_id, o.date_order_placed HAVING COUNT(cm.payment_method_code) >= 2
SELECT DISTINCT o.date_order_placed FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id JOIN Customer_Payment_Methods cm ON c.customer_id = cm.customer_id GROUP BY o.customer_id HAVING COUNT(cm.payment_method_code) >= 2
SELECT order_status_code, COUNT(*) as count FROM Orders GROUP BY order_status_code ORDER BY count ASC LIMIT 1
SELECT order_status_code, COUNT(*) AS count FROM Orders GROUP BY order_status_code ORDER BY count ASC LIMIT 1
SELECT product_id, product_description FROM Products WHERE product_id IN ( SELECT product_id FROM Order_Items GROUP BY product_id HAVING COUNT(*) > 3 )
SELECT product_id, product_description FROM Products WHERE product_id IN ( SELECT product_id FROM Order_Items GROUP BY product_id HAVING COUNT(*) > 3 )
SELECT invoice_date, invoice_number FROM Invoices WHERE invoice_number IN ( SELECT invoice_number FROM Shipments GROUP BY invoice_number HAVING COUNT(*) >= 2 )
SELECT DISTINCT s.invoice_number, s.shipment_date FROM Shipments s GROUP BY s.invoice_number, s.shipment_date HAVING COUNT(*) >= 2
SELECT shipment_tracking_number, shipment_date FROM Shipments
SELECT "shipment_tracking_number", "shipment_date" FROM "Shipments"
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT d.Name FROM director d WHERE d.Age > (SELECT AVG(Age) FROM director)
SELECT d.Name FROM director d ORDER BY d.Age DESC LIMIT 1
SELECT COUNT(*) FROM channel WHERE Internet LIKE '%bbc%'
SELECT COUNT(DISTINCT "Digital_terrestrial_channel") FROM "channel"
SELECT Title FROM program ORDER BY Start_Year DESC
SELECT d.Name FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.Name, d.Age FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT Title FROM program ORDER BY Start_Year DESC LIMIT 1
SELECT c.Name, c.Internet FROM channel c INNER JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID HAVING COUNT(*) > 1
SELECT c.Name, COUNT(p.Program_ID) AS program_count FROM channel c LEFT JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID, c.Name
SELECT COUNT(*) FROM channel WHERE Channel_ID NOT IN (SELECT DISTINCT Channel_ID FROM program)
SELECT d.Name FROM program p JOIN director d ON p.Director_ID = d.Director_ID WHERE p.Title = 'Dracula'
SELECT c.Name, c.Internet FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID JOIN director d ON p.Director_ID = d.Director_ID JOIN director_admin da ON p.Director_ID = da.Director_ID AND da.Channel_ID = c.Channel_ID GROUP BY c.Channel_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT Name FROM director WHERE Age BETWEEN 30 AND 60
SELECT DISTINCT c.Name FROM channel c JOIN program p1 ON c.Channel_ID = p1.Channel_ID JOIN program p2 ON c.Channel_ID = p2.Channel_ID JOIN director d1 ON p1.Director_ID = d1.Director_ID JOIN director d2 ON p2.Director_ID = d2.Director_ID WHERE d1.Age < 40 AND d2.Age > 60
SELECT Channel_ID, Name FROM channel WHERE Channel_ID NOT IN (SELECT DISTINCT Channel_ID FROM director_admin WHERE Director_ID = (SELECT Director_ID FROM director WHERE Name = 'Hank Baskett'))
SELECT COUNT(*) FROM radio
SELECT Transmitter FROM radio ORDER BY ERP_kW ASC
SELECT tv_show_name, Original_Airdate FROM tv_show
SELECT Station_name FROM city_channel WHERE Affiliation != 'ABC'
SELECT Transmitter FROM radio WHERE ERP_kW > 150 OR ERP_kW < 30
SELECT Transmitter FROM radio ORDER BY CAST(ERP_kW AS REAL) DESC LIMIT 1
SELECT AVG(CAST(ERP_kW AS REAL)) FROM radio
SELECT Affiliation, COUNT(*) AS channel_count FROM city_channel GROUP BY Affiliation
SELECT Affiliation, COUNT(*) AS count FROM city_channel GROUP BY Affiliation ORDER BY count DESC LIMIT 1
SELECT Affiliation FROM city_channel GROUP BY Affiliation HAVING COUNT(*) > 3
SELECT City, Station_name FROM city_channel ORDER BY Station_name ASC
SELECT r.Transmitter, cc.City FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID
SELECT r.Transmitter, cc.Station_name FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID ORDER BY r.ERP_kW DESC
SELECT r.Transmitter, COUNT(cc.ID) AS channel_count FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID GROUP BY r.Transmitter
SELECT DISTINCT r.Transmitter FROM radio r WHERE r.Radio_ID NOT IN (SELECT Radio_ID FROM city_channel_radio)
SELECT Model FROM vehicle WHERE Power > 6000 ORDER BY Top_Speed DESC LIMIT 1
SELECT Model FROM vehicle WHERE Power > 6000 ORDER BY Top_Speed DESC LIMIT 1
SELECT d.Name FROM driver d WHERE d.Citizenship = 'United States'
SELECT d.Name FROM driver d WHERE d.Citizenship = 'United States'
SELECT MAX(driver_vehicle_count) AS max_vehicles, driver_id FROM ( SELECT d.Driver_ID, COUNT(vd.Vehicle_ID) AS driver_vehicle_count FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID GROUP BY d.Driver_ID )
SELECT d.Driver_ID, COUNT(vd.Vehicle_ID) AS vehicle_count FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID GROUP BY d.Driver_ID ORDER BY vehicle_count DESC LIMIT 1
SELECT MAX("Power") AS max_power, AVG("Power") AS avg_power FROM "vehicle" WHERE "Builder" = 'Zhuzhou'
SELECT MAX("Power") AS max_power, AVG("Power") AS avg_power FROM "vehicle" WHERE "Builder" = 'Zhuzhou'
SELECT v.Vehicle_ID FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT v.Vehicle_ID FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT Top_Speed, Power FROM vehicle WHERE Build_Year = '1996'
SELECT Top_Speed, Power FROM vehicle WHERE Build_Year = '1996'
SELECT Build_Year, Model, Builder FROM vehicle
SELECT Build_Year, Model, Builder FROM vehicle
SELECT COUNT(*) FROM vehicle_driver JOIN vehicle ON vehicle_driver.Vehicle_ID = vehicle.Vehicle_ID WHERE vehicle.Build_Year = '2012'
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Build_Year = '2012'
SELECT COUNT(*) FROM driver WHERE Racing_Series = 'NASCAR'
SELECT COUNT(*) FROM driver WHERE Racing_Series = 'NASCAR'
SELECT AVG(CAST("Top_Speed" AS REAL)) FROM "vehicle"
SELECT AVG(CAST(Top_Speed AS REAL)) FROM vehicle
SELECT DISTINCT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE CAST(v.Power AS REAL) > 5000
SELECT Model FROM vehicle WHERE CAST(Total_Production AS INTEGER) > 100 OR Top_Speed > 150
SELECT Model FROM vehicle WHERE Total_Production > 100 OR Top_Speed > 150
SELECT Model, Build_Year FROM vehicle WHERE Model LIKE '%DJ%'
SELECT Model, Build_Year FROM vehicle WHERE Model LIKE '%DJ%'
SELECT Model FROM vehicle WHERE Vehicle_ID NOT IN (SELECT DISTINCT Vehicle_ID FROM vehicle_driver)
SELECT Model FROM vehicle WHERE Vehicle_ID NOT IN (SELECT DISTINCT Vehicle_ID FROM vehicle_driver)
SELECT DISTINCT v."Vehicle_ID", v."Model" FROM "vehicle" v JOIN "vehicle_driver" vd ON v."Vehicle_ID" = vd."Vehicle_ID" JOIN "driver" d ON vd."Driver_ID" = d."Driver_ID" GROUP BY v."Vehicle_ID" HAVING COUNT(DISTINCT d."Driver_ID") >= 2 UNION SELECT v."Vehicle_ID", v."Model" FROM "vehicle" v WHERE v."Builder" = 'Ziyang'
SELECT v.Vehicle_ID, v.Model FROM vehicle v WHERE v.Vehicle_ID IN ( SELECT vd.Vehicle_ID FROM vehicle_driver vd GROUP BY vd.Vehicle_ID HAVING COUNT(*) = 2 ) OR v.Builder = 'Ziyang'
SELECT DISTINCT v."Vehicle_ID", v."Model" FROM "vehicle" v JOIN "vehicle_driver" vd ON v."Vehicle_ID" = vd."Vehicle_ID" JOIN "driver" d ON vd."Driver_ID" = d."Driver_ID" WHERE d."Name" = 'Jeff Gordon' OR ( SELECT COUNT(*) FROM "vehicle_driver" vd2 JOIN "driver" d2 ON vd2."Driver_ID" = d2."Driver_ID" WHERE vd2."Vehicle_ID" = v."Vehicle_ID" ) > 2
SELECT v.Vehicle_ID, v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID JOIN driver d ON vd.Driver_ID = d.Driver_ID WHERE d.Name = 'Jeff Gordon' OR (SELECT COUNT(*) FROM vehicle_driver vd2 JOIN driver d2 ON vd2.Driver_ID = d2.Driver_ID WHERE vd2.Vehicle_ID = v.Vehicle_ID) > 2 GROUP BY v.Vehicle_ID, v.Model HAVING COUNT(DISTINCT d.Name) > 2 OR d.Name = 'Jeff Gordon'
SELECT COUNT(*) FROM vehicle
SELECT COUNT(*) FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT Name FROM driver ORDER BY Name
SELECT d.Name FROM driver d ORDER BY d.Name ASC
SELECT "Racing_Series", COUNT(*) AS "Driver_Count" FROM "driver" GROUP BY "Racing_Series"
SELECT "Racing_Series", COUNT(*) AS "Driver_Count" FROM "driver" GROUP BY "Racing_Series"
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Model = 'DJ1'
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Model = 'DJ1'
SELECT COUNT(*) FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM vehicle_driver)
SELECT COUNT(*) FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM vehicle_driver)
SELECT COUNT(*) FROM Exams
SELECT COUNT(*) FROM Exams
SELECT DISTINCT "Subject_Code" FROM "Exams" ORDER BY "Subject_Code" ASC
SELECT DISTINCT Subject_Code FROM Exams ORDER BY Subject_Code
SELECT Exam_Name, Exam_Date FROM Exams WHERE Subject_Code != 'Database'
SELECT Exam_Date, Exam_Name FROM Exams WHERE Subject_Code != 'Database'
SELECT Exam_Date FROM Exams WHERE Subject_Code LIKE '%data%' ORDER BY Exam_Date DESC
SELECT Exam_Date FROM Exams WHERE Subject_Code LIKE '%data%' ORDER BY Exam_Date DESC
SELECT "Type_of_Question_Code", COUNT(*) AS count FROM "Questions" GROUP BY "Type_of_Question_Code"
SELECT Type_of_Question_Code, COUNT(*) AS occurrence_count FROM Questions GROUP BY Type_of_Question_Code
SELECT DISTINCT sa."Student_Answer_Text" FROM "Student_Answers" sa WHERE sa."Comments" = 'Normal'
SELECT DISTINCT "Student_Answer_Text" FROM "Student_Answers" WHERE "Comments" = 'Normal'
SELECT COUNT(DISTINCT Comments) FROM Student_Answers
SELECT COUNT(DISTINCT Comments) FROM Student_Answers
SELECT Student_Answer_Text, COUNT(*) AS cnt FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY cnt DESC
SELECT sa."Student_Answer_Text" FROM "Student_Answers" sa GROUP BY sa."Student_Answer_Text" ORDER BY COUNT(*) DESC
SELECT s.First_Name, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID
SELECT s.First_Name, sa.Date_of_Answer FROM Student_Answers sa JOIN Students s ON sa.Student_ID = s.Student_ID
SELECT s."Email_Adress", sa."Date_of_Answer" FROM "Students" s JOIN "Student_Answers" sa ON s."Student_ID" = sa."Student_ID" ORDER BY sa."Date_of_Answer" DESC
SELECT s.Email_Adress, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID ORDER BY sa.Date_of_Answer DESC
SELECT Assessment, COUNT(*) AS Count FROM Student_Assessments GROUP BY Assessment ORDER BY Count ASC LIMIT 1
SELECT Assessment, COUNT(*) AS FrequencyCount FROM Student_Assessments GROUP BY Assessment ORDER BY FrequencyCount ASC LIMIT 1
SELECT First_Name FROM Students WHERE Student_ID IN ( SELECT Student_ID FROM Student_Answers GROUP BY Student_ID HAVING COUNT(*) >= 2 )
SELECT s.First_Name FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID GROUP BY s.Student_ID, s.First_Name HAVING COUNT(*) >= 2
SELECT Valid_Answer_Text, COUNT(*) AS Count FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY Count DESC LIMIT 1
SELECT Valid_Answer_Text FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY COUNT(*) DESC LIMIT 1
SELECT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT Gender_MFU, COUNT(*) AS student_count FROM Students GROUP BY Gender_MFU
SELECT Gender_MFU, COUNT(*) AS student_count FROM Students GROUP BY Gender_MFU
SELECT Last_Name FROM Students WHERE Gender_MFU IN ('F', 'M')
SELECT Last_Name FROM Students WHERE Gender_MFU IN ('F', 'M')
SELECT First_Name FROM Students WHERE Student_ID NOT IN (SELECT DISTINCT Student_ID FROM Student_Answers)
SELECT s.First_Name FROM Students s WHERE s.Student_ID NOT IN ( SELECT DISTINCT sa.Student_ID FROM Student_Answers sa )
SELECT DISTINCT sa.Student_Answer_Text FROM Student_Answers sa WHERE sa.Comments IN ('Normal', 'Absent')
SELECT DISTINCT sa.Student_Answer_Text FROM Student_Answers sa WHERE sa.Comments IN ('Normal', 'Absent')
SELECT Type_of_Question_Code FROM Questions GROUP BY Type_of_Question_Code HAVING COUNT(*) >= 3
SELECT Type_of_Question_Code FROM Questions GROUP BY Type_of_Question_Code HAVING COUNT(*) >= 3
SELECT * FROM "Students"
SELECT * FROM Students
SELECT COUNT(*) FROM Addresses
SELECT COUNT(*) FROM Addresses
SELECT address_id, address_details FROM Addresses
SELECT address_id, address_details FROM Addresses
SELECT COUNT(*) FROM Products
SELECT COUNT(*) FROM Products
SELECT product_id, product_type_code, product_name FROM Products
SELECT product_id, product_type_code, product_name FROM Products
SELECT product_price FROM Products WHERE product_name = 'Monitor'
SELECT product_price FROM Products WHERE product_name = 'Monitor'
SELECT MIN(product_price) AS min_price, AVG(product_price) AS avg_price, MAX(product_price) AS max_price FROM Products
SELECT MIN(product_price) AS min_price, AVG(product_price) AS avg_price, MAX(product_price) AS max_price FROM Products
SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Clothes'
SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Clothes'
SELECT COUNT(*) FROM Products WHERE product_type_code = 'hardware'
SELECT COUNT(*) FROM Products WHERE product_type_code = 'Hardware'
SELECT p.product_name FROM Products p WHERE p.product_price > (SELECT AVG(product_price) FROM Products)
SELECT p.product_name FROM Products p WHERE p.product_price > (SELECT AVG(product_price) FROM Products)
SELECT p.product_name FROM Products p WHERE p.product_type_code = 'hardware' AND p.product_price > ( SELECT AVG(p2.product_price) FROM Products p2 WHERE p2.product_type_code = 'hardware' )
SELECT p.product_name FROM Products p WHERE p.product_type_code = 'Hardware' AND p.product_price > ( SELECT AVG(p2.product_price) FROM Products p2 WHERE p2.product_type_code = 'Hardware' )
SELECT product_name FROM Products WHERE product_type_code = 'Clothes' ORDER BY product_price DESC LIMIT 1
SELECT product_name FROM Products WHERE product_type_code = 'Clothes' ORDER BY product_price DESC LIMIT 1
SELECT product_id, product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC LIMIT 1
SELECT product_id, product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC LIMIT 1
SELECT product_name FROM Products ORDER BY product_price DESC
SELECT product_name FROM Products ORDER BY product_price DESC
SELECT * FROM Products WHERE product_type_code = 'hardware' ORDER BY product_price ASC
SELECT product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC
SELECT product_type_code, COUNT(*) AS product_count FROM Products GROUP BY product_type_code
SELECT product_type_code, COUNT(*) AS product_count FROM Products GROUP BY product_type_code
SELECT product_type_code, AVG(product_price) AS avg_price FROM Products GROUP BY product_type_code
SELECT product_type_code, AVG(CAST(product_price AS REAL)) AS average_price FROM Products GROUP BY product_type_code
SELECT product_type_code FROM Products GROUP BY product_type_code HAVING COUNT(*) >= 2
SELECT product_type_code FROM Products GROUP BY product_type_code HAVING COUNT(*) >= 2
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM Customers
SELECT COUNT(*) FROM Customers
SELECT customer_id, customer_name FROM Customers
SELECT customer_id, customer_name FROM Customers
SELECT customer_address, customer_phone, customer_email FROM Customers WHERE customer_name = 'Jeromy'
SELECT customer_address, customer_phone, customer_email FROM Customers WHERE customer_name = 'Jeromy'
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customers GROUP BY payment_method_code
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customers GROUP BY payment_method_code
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customers GROUP BY payment_method_code ORDER BY customer_count DESC LIMIT 1
SELECT payment_method_code FROM Customers GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.customer_name FROM Customers c JOIN ( SELECT payment_method_code, COUNT(*) AS cnt FROM Customers GROUP BY payment_method_code ORDER BY cnt ASC LIMIT 1 ) sub ON c.payment_method_code = sub.payment_method_code
SELECT c.customer_name FROM Customers c JOIN ( SELECT payment_method_code FROM Customers GROUP BY payment_method_code ORDER BY COUNT(*) ASC LIMIT 1 ) pm ON c.payment_method_code = pm.payment_method_code
SELECT payment_method_code, customer_number FROM Customers WHERE customer_name = 'Jeromy'
SELECT payment_method_code, customer_number FROM Customers WHERE customer_name = 'Jeromy'
SELECT DISTINCT "payment_method_code" FROM "Customers"
SELECT DISTINCT payment_method_code FROM Customers
SELECT product_id, product_type_code FROM Products ORDER BY product_name
SELECT product_id, product_type_code FROM Products ORDER BY product_name
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM "Customer_Orders"
SELECT COUNT(*) FROM "Customer_Orders"
SELECT co.order_id, co.order_date, co.order_status_code FROM Customer_Orders co JOIN Customers c ON co.customer_id = c.customer_id WHERE c.customer_name = 'Jeromy'
SELECT co.order_id, co.order_date, co.order_status_code FROM Customer_Orders co JOIN Customers c ON co.customer_id = c.customer_id WHERE c.customer_name = 'Jeromy'
SELECT c.customer_name, c.customer_id, COUNT(co.order_id) AS order_count FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name
SELECT c.customer_name, c.customer_id, COUNT(co.order_id) AS number_of_orders FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT order_status_code, COUNT(*) AS order_count FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code, COUNT(*) AS order_count FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code FROM Customer_Orders GROUP BY order_status_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT order_status_code FROM Customer_Orders GROUP BY order_status_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Orders)
SELECT COUNT(*) FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Orders)
SELECT p.product_name FROM Products p WHERE p.product_id NOT IN (SELECT DISTINCT oi.product_id FROM Order_Items oi)
SELECT p.product_name FROM Products p WHERE p.product_id NOT IN (SELECT DISTINCT oi.product_id FROM Order_Items oi)
SELECT COUNT(*) FROM Order_Items JOIN Products ON Order_Items.product_id = Products.product_id WHERE Products.product_name = 'Monitor'
SELECT SUM(oi.order_quantity) AS total_monitors FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id WHERE p.product_type_code = 'Monitor'
SELECT COUNT(DISTINCT c.customer_id) FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id JOIN Order_Items oi ON co.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT co.customer_id) FROM Customer_Orders co JOIN Order_Items oi ON co.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE p.product_type_code = 'Monitor'
SELECT COUNT(DISTINCT co.customer_id) FROM Customer_Orders co
SELECT COUNT(DISTINCT co.customer_id) FROM Customer_Orders co
SELECT customer_id FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Orders)
SELECT customer_id FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Customer_Orders)
SELECT DISTINCT co.order_date, co.order_id FROM Customer_Orders co JOIN Order_Items oi ON co.order_id = oi.order_id WHERE oi.order_quantity > 6 OR COUNT(*) > 3
SELECT co.order_id, co.order_date FROM Customer_Orders co JOIN Order_Items oi ON co.order_id = oi.order_id GROUP BY co.order_id HAVING SUM(CAST(oi.order_quantity AS INTEGER)) > 6 OR COUNT(DISTINCT oi.product_id) > 3
SELECT COUNT(*) FROM building
SELECT COUNT(*) FROM building
SELECT Name FROM building ORDER BY Number_of_Stories ASC
SELECT b.Name FROM building b ORDER BY b.Number_of_Stories ASC
SELECT b.Address FROM building b ORDER BY b.Completed_Year DESC
SELECT b.Address FROM building b ORDER BY b.Completed_Year DESC
SELECT MAX(Number_of_Stories) FROM building WHERE Completed_Year != 1980
SELECT MAX(Number_of_Stories) FROM building WHERE Completed_Year != 1980
SELECT AVG(Population) FROM region
SELECT AVG(Population) FROM region
SELECT Name FROM region ORDER BY Name ASC
SELECT Name FROM region ORDER BY Name
SELECT r.Capital FROM region r WHERE r.Area > 10000
SELECT Capital FROM region WHERE Area > 10000
SELECT r.Capital FROM region r ORDER BY r.Population DESC LIMIT 1
SELECT Capital FROM region ORDER BY Population DESC LIMIT 1
SELECT r.Name FROM region r ORDER BY r.Area DESC LIMIT 5
SELECT Name FROM region ORDER BY Area DESC LIMIT 5
SELECT b.Name AS Building_Name, r.Name AS Region_Name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT b.Name AS Building_Name, r.Name AS Region_Name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT r.Name FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID HAVING COUNT(b.Building_ID) > 1
SELECT r.Name FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID HAVING COUNT(b.Building_ID) > 1
SELECT r.Capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT r.Capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT b."Address", r."Capital" FROM "building" b JOIN "region" r ON b."Region_ID" = r."Region_ID"
SELECT b."Address", r."Name" FROM "building" b JOIN "region" r ON b."Region_ID" = r."Region_ID"
SELECT COUNT(*) AS number_of_stories FROM building JOIN region ON building.Region_ID = region.Region_ID WHERE region.Name = 'Abruzzo'
SELECT b."Number_of_Stories" FROM "building" b JOIN "region" r ON b."Region_ID" = r."Region_ID" WHERE r."Name" = 'Abruzzo'
SELECT Completed_Year, COUNT(*) AS num_buildings FROM building GROUP BY Completed_Year
SELECT Completed_Year, COUNT(*) AS num_buildings FROM building GROUP BY Completed_Year
SELECT Completed_Year FROM building GROUP BY Completed_Year ORDER BY COUNT(*) DESC LIMIT 1
SELECT Completed_Year FROM building GROUP BY Completed_Year ORDER BY COUNT(*) DESC LIMIT 1
SELECT r.Name FROM region r WHERE NOT EXISTS ( SELECT 1 FROM building b WHERE b.Region_ID = r.Region_ID )
SELECT r.Name FROM region r WHERE r.Region_ID NOT IN (SELECT DISTINCT b.Region_ID FROM building b)
SELECT DISTINCT b1."Completed_Year" FROM "building" b1 JOIN "building" b2 ON b1."Completed_Year" = b2."Completed_Year" WHERE b1."Number_of_Stories" > 20 AND b2."Number_of_Stories" < 15
SELECT DISTINCT b1."Completed_Year" FROM "building" b1 JOIN "building" b2 ON b1."Completed_Year" = b2."Completed_Year" WHERE b1."Number_of_Stories" > 20 AND b2."Number_of_Stories" < 15
SELECT DISTINCT Address FROM building
SELECT DISTINCT Address FROM building
SELECT Completed_Year FROM building ORDER BY Number_of_Stories DESC
SELECT Completed_Year FROM building ORDER BY Number_of_Stories DESC
SELECT Channel_Details FROM Channels ORDER BY Channel_Details
SELECT Channel_Details FROM Channels ORDER BY Channel_Details
SELECT COUNT(*) FROM Services
SELECT COUNT(*) FROM Services
SELECT Analytical_Layer_Type_Code, COUNT(*) AS Count FROM "Analytical_Layer" GROUP BY Analytical_Layer_Type_Code ORDER BY Count DESC LIMIT 1
SELECT Analytical_Layer_Type_Code FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT s.Service_Details FROM Services s JOIN Customers_and_Services cs ON s.Service_ID = cs.Service_ID JOIN Customers c ON cs.Customer_ID = c.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch'
SELECT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cs ON s."Service_ID" = cs."Service_ID" JOIN "Customers" c ON cs."Customer_ID" = c."Customer_ID" WHERE c."Customer_Details" = 'Hardy Kutch'
SELECT DISTINCT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cs ON s."Service_ID" = cs."Service_ID" GROUP BY s."Service_ID" HAVING COUNT(*) > 3
SELECT DISTINCT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cs ON s."Service_ID" = cs."Service_ID" GROUP BY s."Service_ID" HAVING COUNT(*) > 3
SELECT c."Customer_Details" FROM "Customers" c JOIN "Customers_and_Services" cs ON c."Customer_ID" = cs."Customer_ID" GROUP BY c."Customer_ID" ORDER BY COUNT(*) DESC LIMIT 1
SELECT c."Customer_Details" FROM "Customers" c JOIN "Customers_and_Services" cs ON c."Customer_ID" = cs."Customer_ID" GROUP BY c."Customer_ID" ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID GROUP BY c.Customer_ID ORDER BY COUNT(DISTINCT cas.Service_ID) DESC LIMIT 1
SELECT c."Customer_Details" FROM "Customers" c JOIN "Customers_and_Services" cs ON c."Customer_ID" = cs."Customer_ID" GROUP BY c."Customer_ID" ORDER BY COUNT(DISTINCT cs."Service_ID") DESC LIMIT 1
SELECT c."Customer_Details" FROM "Customers" c WHERE c."Customer_ID" NOT IN (SELECT DISTINCT "Customer_ID" FROM "Customers_and_Services")
SELECT "Customer_Details" FROM "Customers" WHERE "Customer_ID" NOT IN (SELECT DISTINCT "Customer_ID" FROM "Customers_and_Services")
SELECT DISTINCT c."Customer_Details" FROM "Customers" c JOIN "Customers_and_Services" cs ON c."Customer_ID" = cs."Customer_ID" JOIN "Services" s ON cs."Service_ID" = s."Service_ID" WHERE s."Service_Details" = ( SELECT "Service_Details" FROM "Services" GROUP BY "Service_Details" ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT DISTINCT c."Customer_Details" FROM "Customers" c JOIN "Customers_and_Services" cs ON c."Customer_ID" = cs."Customer_ID" JOIN "Services" s ON cs."Service_ID" = s."Service_ID" WHERE s."Service_ID" = ( SELECT "Service_ID" FROM "Services" GROUP BY "Service_ID" ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT COUNT(DISTINCT "Customers_and_Services_Details") FROM "Customers_and_Services"
SELECT COUNT(*) AS total_count FROM (SELECT DISTINCT Customer_Details FROM Customers UNION SELECT DISTINCT Service_Details FROM Services)
SELECT Customer_Details FROM Customers WHERE Customer_Details LIKE '%Kutch%'
SELECT Customer_Details FROM Customers WHERE Customer_Details LIKE '%Kutch%'
SELECT DISTINCT s.Service_Details FROM Services s WHERE s.Service_ID IN ( SELECT cs.Service_ID FROM Customers_and_Services cs JOIN Customers c ON cs.Customer_ID = c.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch' ) OR s.Service_ID IN ( SELECT ci.Service_ID FROM Customer_Interactions ci WHERE ci.Status_Code = 'good' )
SELECT DISTINCT s."Service_Details" FROM "Services" s WHERE s."Service_ID" IN ( SELECT cs."Service_ID" FROM "Customers_and_Services" cs WHERE cs."Customer_ID" = ( SELECT c."Customer_ID" FROM "Customers" c WHERE c."Customer_Details" = 'Hardy Kutch' ) ) OR s."Service_ID" IN ( SELECT ci."Service_ID" FROM "Customer_Interactions" ci WHERE ci."Status_Code" = 'good' )
SELECT DISTINCT s.Service_Details FROM Services s JOIN Customers c ON s.Service_ID = c.Customer_ID JOIN Customers_and_Services cs ON s.Service_ID = cs.Service_ID AND c.Customer_ID = cs.Customer_ID JOIN Customer_Interactions ci ON cs.Customers_and_Services_ID = ci.Customer_Interaction_ID WHERE c.Customer_Details = 'Hardy Kutch' AND ci.Status_Code = 'bad'
SELECT DISTINCT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cs ON s."Service_ID" = cs."Service_ID" JOIN "Customers" c ON cs."Customer_ID" = c."Customer_ID" JOIN "Customer_Interactions" ci ON cs."Customers_and_Services_ID" = ci."Customer_Interaction_ID" WHERE c."Customer_Details" = 'Hardy Kutch' AND ci."Status_Code" = 'bad'
SELECT DISTINCT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cs ON s."Service_ID" = cs."Service_ID" JOIN "Customer_Interactions" ci ON cs."Customers_and_Services_ID" = ci."Customer_Interaction_ID" JOIN "Channels" ch ON ci."Channel_ID" = ch."Channel_ID" JOIN "Customers" c ON cs."Customer_ID" = c."Customer_ID" WHERE c."Customer_Details" = '15 ij'
SELECT DISTINCT s."Service_Details" FROM "Services" s JOIN "Customer_Interactions" ci ON s."Service_ID" = ci."Service_ID" JOIN "Channels" c ON ci."Channel_ID" = c."Channel_ID" WHERE c."Channel_Details" = '15 ij'
SELECT DISTINCT c."Customer_Details" FROM "Customers" c JOIN "Customers_and_Services" cs ON c."Customer_ID" = cs."Customer_ID" JOIN "Customer_Interactions" ci ON cs."Customers_and_Services_ID" = ci."Customer_Interaction_ID" WHERE ci."Status_Code" = 'Stuck' AND cs."Service_Details" = 'bad' AND ci."Services_and_Channels_Details" = 'bad'
SELECT DISTINCT c."Customer_Details" FROM "Customers" c JOIN "Customer_Interactions" ci ON c."Customer_ID" = ci."Customer_ID" WHERE ci."Status_Code" = 'Stuck' AND ci."Services_and_Channels_Details" = 'bad'
SELECT COUNT(*) FROM Integration_Platform WHERE Customer_Interaction_ID IN (SELECT Customer_Interaction_ID FROM Customer_Interactions WHERE Status_Code = 'SUCCESS')
SELECT COUNT(*) FROM "Integration_Platform" WHERE "Integration_Platform_Details" LIKE '%Success%'
SELECT DISTINCT c."Customer_Details" FROM "Customers" c JOIN "Customers_and_Services" cs ON c."Customer_ID" = cs."Customer_ID" JOIN "Customer_Interactions" ci ON cs."Customers_and_Services_ID" = ci."Customer_Interaction_ID" JOIN "Integration_Platform" ip ON ci."Customer_Interaction_ID" = ip."Customer_Interaction_ID" WHERE ip."Integration_Platform_Details" LIKE '%failed%'
SELECT DISTINCT c."Customer_Details" FROM "Customers" c JOIN "Customers_and_Services" cs ON c."Customer_ID" = cs."Customer_ID" JOIN "Customer_Interactions" ci ON cs."Customers_and_Services_ID" = ci."Customer_Interaction_ID" JOIN "Integration_Platform" ip ON ci."Customer_Interaction_ID" = ip."Customer_Interaction_ID" WHERE ip."Integration_Platform_Details" = 'Fail'
SELECT s."Service_Details" FROM "Services" s WHERE s."Service_ID" NOT IN (SELECT DISTINCT cs."Service_ID" FROM "Customers_and_Services" cs)
SELECT "Service_Details" FROM "Services" WHERE "Service_ID" NOT IN (SELECT DISTINCT "Service_ID" FROM "Customers_and_Services")
SELECT "Analytical_Layer_Type_Code", COUNT(*) AS usage_count FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code"
SELECT "Analytical_Layer_Type_Code", COUNT(*) AS usage_count FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code"
SELECT s.Service_Details FROM Services s JOIN Customers_and_Services cs ON s.Service_ID = cs.Service_ID WHERE cs.Customers_and_Services_Details LIKE '%unsatisfied%'
SELECT s.Service_Details FROM Services s JOIN Customers_and_Services cs ON s.Service_ID = cs.Service_ID WHERE cs.Customers_and_Services_Details LIKE '%unsatisfied%'
SELECT COUNT(*) FROM Vehicles
SELECT COUNT(*) FROM Vehicles
SELECT name FROM Vehicles ORDER BY Model_year DESC
SELECT name FROM Vehicles ORDER BY Model_year DESC
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles"
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles"
SELECT name, Type_of_powertrain, Annual_fuel_cost FROM Vehicles WHERE Model_year IN (2013, 2014)
SELECT name, Type_of_powertrain, Annual_fuel_cost FROM Vehicles WHERE Model_year IN (2013, 2014)
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles" WHERE "Model_year" IN (2014, 2013)
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles" WHERE "Model_year" IN (2013, 2014)
SELECT "Type_of_powertrain", COUNT(*) AS "number_of_vehicles" FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT "Type_of_powertrain", COUNT(*) AS count FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT "Type_of_powertrain" FROM "Vehicles" GROUP BY "Type_of_powertrain" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "Type_of_powertrain", COUNT(*) AS "count" FROM "Vehicles" GROUP BY "Type_of_powertrain" ORDER BY "count" DESC LIMIT 1
SELECT MIN(Annual_fuel_cost) AS min_cost, MAX(Annual_fuel_cost) AS max_cost, AVG(Annual_fuel_cost) AS avg_cost FROM Vehicles
SELECT MIN(Annual_fuel_cost) AS min_cost, MAX(Annual_fuel_cost) AS max_cost, AVG(Annual_fuel_cost) AS avg_cost FROM Vehicles
SELECT name, Model_year FROM Vehicles WHERE City_fuel_economy_rate <= Highway_fuel_economy_rate
SELECT name, Model_year FROM Vehicles WHERE City_fuel_economy_rate <= Highway_fuel_economy_rate
SELECT Type_of_powertrain, AVG(Annual_fuel_cost) AS avg_annual_fuel_cost FROM Vehicles GROUP BY Type_of_powertrain HAVING COUNT(*) >= 2
SELECT "Type_of_powertrain", AVG("Annual_fuel_cost") AS average_annual_fuel_cost FROM "Vehicles" GROUP BY "Type_of_powertrain" HAVING COUNT(*) >= 2
SELECT name, age, membership_credit FROM Customers
SELECT name, age, membership_credit FROM Customers
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT AVG(age) FROM Customers WHERE membership_credit > (SELECT AVG(membership_credit) FROM Customers)
SELECT AVG(age) FROM Customers WHERE membership_credit > (SELECT AVG(membership_credit) FROM Customers)
SELECT * FROM "Discount"
SELECT * FROM "Discount"
SELECT v.name, rh.total_hours FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id
SELECT v.name, rh.total_hours FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id
SELECT v.name FROM Vehicles v WHERE v.id NOT IN (SELECT DISTINCT vehicles_id FROM Renting_history)
SELECT name FROM Vehicles WHERE id NOT IN (SELECT vehicles_id FROM Renting_history)
SELECT c.name FROM Customers c JOIN Renting_history rh ON c.id = rh.customer_id GROUP BY c.id HAVING COUNT(*) >= 2
SELECT c.name FROM Customers c INNER JOIN Renting_history rh ON c.id = rh.customer_id GROUP BY c.id HAVING COUNT(*) >= 2
SELECT v.name, v.Model_year FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.name, v.Model_year FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id JOIN Customers c ON rh.customer_id = c.id GROUP BY v.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT v.name FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id ORDER BY rh.total_hours DESC
SELECT v.name FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id ORDER BY rh.total_hours DESC
SELECT d.name FROM Discount d JOIN Renting_history rh ON d.id = rh.discount_id GROUP BY d.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.name FROM Discount d JOIN Renting_history rh ON d.id = rh.discount_id GROUP BY d.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.name, v.Type_of_powertrain FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id JOIN Customers c ON rh.customer_id = c.id WHERE rh.total_hours > 30
SELECT c.name, v.Type_of_powertrain FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id JOIN Customers c ON rh.customer_id = c.id WHERE rh.total_hours > 30
SELECT "Type_of_powertrain", AVG("City_fuel_economy_rate") AS avg_city_rate, AVG("Highway_fuel_economy_rate") AS avg_highway_rate FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT Type_of_powertrain, AVG(City_fuel_economy_rate) AS avg_city_fuel_economy, AVG(Highway_fuel_economy_rate) AS avg_highway_fuel_economy FROM Vehicles GROUP BY Type_of_powertrain
SELECT AVG(amount_of_loan) FROM Student_Loans
SELECT AVG(amount_of_loan) FROM Student_Loans
SELECT s.bio_data, s.student_id FROM Students s WHERE s.student_id IN ( SELECT student_id FROM Classes GROUP BY student_id HAVING COUNT(*) >= 2 ) AND s.student_id NOT IN ( SELECT student_id FROM Detention GROUP BY student_id HAVING COUNT(*) >= 2 )
SELECT s.bio_data, s.student_id FROM Students s WHERE ( (SELECT COUNT(*) FROM Classes c WHERE c.student_id = s.student_id) >= 2 OR (SELECT COUNT(*) FROM Detention d WHERE d.student_id = s.student_id) < 2 )
SELECT DISTINCT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id WHERE c.class_details LIKE '%data%' AND c.class_details NOT LIKE 'net%'
SELECT DISTINCT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id WHERE c.class_details LIKE '%data%' AND c.class_details NOT LIKE 'net%'
SELECT bio_data FROM Students WHERE student_id NOT IN (SELECT student_id FROM Detention) AND student_id NOT IN (SELECT student_id FROM Student_Loans)
SELECT bio_data FROM Students WHERE student_id NOT IN (SELECT DISTINCT student_id FROM Detention) AND student_id NOT IN (SELECT DISTINCT student_id FROM Student_Loans)
SELECT sl.amount_of_loan, sl.date_of_loan FROM Student_Loans sl JOIN Achievements a ON sl.student_id = a.student_id GROUP BY sl.student_id, sl.amount_of_loan, sl.date_of_loan HAVING COUNT(*) >= 2
SELECT sl.amount_of_loan, sl.date_of_loan FROM Student_Loans sl JOIN Achievements a ON sl.student_id = a.student_id GROUP BY sl.student_id, sl.amount_of_loan, sl.date_of_loan HAVING COUNT(*) >= 2
SELECT teacher_details, teacher_id FROM Teachers GROUP BY teacher_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT t.teacher_details, t.teacher_id FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id GROUP BY t.teacher_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT dt.detention_type_description FROM Detention dt JOIN Ref_Detention_Type rdt ON dt.detention_type_code = rdt.detention_type_code
SELECT DISTINCT dt.detention_type_description FROM Detention dt JOIN Ref_Detention_Type rdt ON dt.detention_type_code = rdt.detention_type_code
SELECT s.student_details, at.address_type_description FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Ref_Address_Types at ON sa.address_type_code = at.address_type_code
SELECT s.student_details, a.address_type_description FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Ref_Address_Types a ON sa.address_type_code = a.address_type_code
SELECT a.address_details, s.bio_data FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Addresses a ON sa.address_id = a.address_id
SELECT a.address_details, s.bio_data FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Addresses a ON sa.address_id = a.address_id
SELECT s.bio_data, t.date_of_transcript FROM Students s JOIN Transcripts t ON s.student_id = t.student_id
SELECT s.bio_data, t.date_of_transcript FROM Students s JOIN Transcripts t ON s.student_id = t.student_id
SELECT COUNT(*) AS student_count, behaviour_monitoring_details FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY COUNT(*) DESC LIMIT 1
SELECT behaviour_monitoring_details, COUNT(*) AS count FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY count DESC LIMIT 1
SELECT s.bio_data, s.student_details FROM Students s JOIN Behaviour_Monitoring bm ON s.student_id = bm.student_id WHERE bm.behaviour_monitoring_details IN ( SELECT behaviour_monitoring_details FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details HAVING COUNT(*) = ( SELECT COUNT(*) FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY COUNT(*) DESC LIMIT 1 ) ) GROUP BY s.student_id HAVING COUNT(*) = 3
SELECT s.bio_data, s.student_details FROM Students s JOIN Behaviour_Monitoring bm ON s.student_id = bm.student_id WHERE bm.behaviour_monitoring_details IN ( SELECT behaviour_monitoring_details FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details HAVING COUNT(*) = 3 ) AND bm.behaviour_monitoring_details = ( SELECT behaviour_monitoring_details FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT s.bio_data FROM Students s JOIN Behaviour_Monitoring bm ON s.student_id = bm.student_id WHERE bm.behaviour_monitoring_details = ( SELECT MODE(bm2.behaviour_monitoring_details) FROM Behaviour_Monitoring bm2 GROUP BY bm2.behaviour_monitoring_details ) GROUP BY s.student_id HAVING COUNT(*) = 1
SELECT bio_data FROM Students WHERE student_id IN (SELECT student_id FROM Behaviour_Monitoring GROUP BY student_id ORDER BY COUNT(*) DESC LIMIT 1)
SELECT s.bio_data, se.event_date FROM Students s JOIN Student_Events se ON s.student_id = se.student_id WHERE se.event_type_code IS NOT NULL
SELECT s.bio_data, se.event_date FROM Students s JOIN Student_Events se ON s.student_id = se.student_id
SELECT COUNT(*) AS student_count, event_type_description, event_type_code FROM Student_Events JOIN Ref_Event_Types ON Student_Events.event_type_code = Ref_Event_Types.event_type_code GROUP BY event_type_code, event_type_description ORDER BY student_count DESC LIMIT 1
SELECT event_type_code, event_type_description, COUNT(*) AS number_of_students FROM Student_Events JOIN Ref_Event_Types ON Student_Events.event_type_code = Ref_Event_Types.event_type_code GROUP BY event_type_code, event_type_description ORDER BY number_of_students DESC LIMIT 1
SELECT a.achievement_details, at.achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type at ON a.achievement_type_code = at.achievement_type_code
SELECT a.achievement_details, at.achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type at ON a.achievement_type_code = at.achievement_type_code
SELECT COUNT(DISTINCT t.teacher_id) AS teacher_count FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id WHERE c.student_id NOT IN ( SELECT student_id FROM Achievements GROUP BY student_id )
SELECT COUNT(DISTINCT t.teacher_id) FROM Teachers t WHERE t.teacher_id NOT IN ( SELECT DISTINCT c.teacher_id FROM Classes c JOIN Achievements a ON c.student_id = a.student_id )
SELECT date_of_transcript, transcript_details FROM Transcripts
SELECT date_of_transcript, transcript_details FROM Transcripts
SELECT achievement_type_code, achievement_details, date_achievement FROM Achievements
SELECT achievement_type_code, achievement_details, date_achievement FROM Achievements
SELECT datetime_detention_start, datetime_detention_end FROM Detention
SELECT datetime_detention_start, datetime_detention_end FROM Detention
SELECT bio_data FROM Students WHERE student_details LIKE '%Suite%'
SELECT bio_data FROM Students WHERE student_details LIKE '%Suite%'
SELECT t.teacher_details, s.student_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Students s ON c.student_id = s.student_id
SELECT t.teacher_details, s.student_details FROM Classes c JOIN Teachers t ON c.teacher_id = t.teacher_id JOIN Students s ON c.student_id = s.student_id
SELECT COUNT(*) AS max_courses, teacher_id FROM Classes GROUP BY teacher_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT teacher_id, COUNT(*) AS num_courses FROM Classes GROUP BY teacher_id ORDER BY num_courses DESC LIMIT 1
SELECT MAX(course_count) AS max_courses, student_id FROM ( SELECT student_id, COUNT(*) AS course_count FROM Classes GROUP BY student_id )
SELECT student_id, COUNT(*) AS num_courses FROM Classes GROUP BY student_id ORDER BY num_courses DESC LIMIT 1
SELECT s.student_id, s.student_details FROM Students s INNER JOIN ( SELECT student_id, COUNT(*) AS course_count FROM Classes GROUP BY student_id HAVING COUNT(*) = 2 ) c ON s.student_id = c.student_id
SELECT s.student_id, s.student_details FROM Students s INNER JOIN ( SELECT student_id, COUNT(*) AS course_count FROM Classes GROUP BY student_id HAVING COUNT(*) = 2 ) c ON s.student_id = c.student_id
SELECT detention_type_code, detention_type_description FROM Ref_Detention_Type GROUP BY detention_type_code, detention_type_description HAVING COUNT(*) = ( SELECT MIN(cnt) FROM ( SELECT COUNT(*) AS cnt FROM Detention GROUP BY detention_type_code ) )
SELECT detention_type_code, detention_type_description FROM Ref_Detention_Type WHERE detention_type_code NOT IN ( SELECT detention_type_code FROM Detention GROUP BY detention_type_code HAVING COUNT(*) > ( SELECT COUNT(*) FROM Detention GROUP BY detention_type_code ORDER BY COUNT(*) ASC LIMIT 1 ) )
SELECT s.bio_data, sl.other_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan > (SELECT AVG(amount_of_loan) FROM Student_Loans)
SELECT s.bio_data, s.student_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan > (SELECT AVG(amount_of_loan) FROM Student_Loans)
SELECT MIN(date_of_loan) AS earliest_loan_date FROM Student_Loans
SELECT MIN(date_of_loan) AS earliest_loan_date FROM Student_Loans
SELECT s.bio_data FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id ORDER BY sl.amount_of_loan ASC LIMIT 1
SELECT bio_data FROM Students WHERE student_id = (SELECT student_id FROM Student_Loans ORDER BY amount_of_loan ASC LIMIT 1)
SELECT t.date_of_transcript FROM Transcripts t JOIN Student_Loans sl ON t.student_id = sl.student_id WHERE sl.amount_of_loan = (SELECT MAX(amount_of_loan) FROM Student_Loans)
SELECT t.date_of_transcript FROM Transcripts t JOIN Student_Loans sl ON t.student_id = sl.student_id WHERE sl.amount_of_loan = (SELECT MAX(amount_of_loan) FROM Student_Loans)
SELECT t.teacher_details FROM Transcripts tr JOIN Students s ON tr.student_id = s.student_id JOIN Classes c ON s.student_id = c.student_id JOIN Teachers t ON c.teacher_id = t.teacher_id WHERE tr.date_of_transcript = (SELECT MIN(date_of_transcript) FROM Transcripts)
SELECT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Transcripts tr ON c.student_id = tr.student_id ORDER BY tr.date_of_transcript ASC LIMIT 1
SELECT student_id, SUM(amount_of_loan) AS total_loan FROM Student_Loans GROUP BY student_id
SELECT s.student_id, SUM(sl.amount_of_loan) AS total_loan_amount FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id GROUP BY s.student_id
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS course_count FROM Students s LEFT JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS num_courses FROM Students s LEFT JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data
SELECT COUNT(DISTINCT s.student_id) FROM Students s INNER JOIN Detention d ON s.student_id = d.student_id
SELECT COUNT(*) FROM Detention
SELECT address_type_code, address_type_description FROM Ref_Address_Types WHERE address_type_code = ( SELECT address_type_code FROM Students_Addresses GROUP BY address_type_code ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT address_type_code, address_type_description FROM Ref_Address_Types WHERE address_type_code IN ( SELECT address_type_code FROM Students_Addresses GROUP BY address_type_code ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT s.bio_data FROM Students s WHERE s.student_id IN (SELECT DISTINCT student_id FROM Student_Events) AND s.student_id NOT IN (SELECT DISTINCT student_id FROM Student_Loans)
SELECT s.bio_data FROM Students s WHERE s.student_id IN (SELECT DISTINCT student_id FROM Student_Events) AND s.student_id NOT IN (SELECT DISTINCT student_id FROM Student_Loans)
SELECT sa.date_from, sa.date_to FROM Students_Addresses sa JOIN Students s ON sa.student_id = s.student_id JOIN ( SELECT student_id FROM Transcripts GROUP BY student_id HAVING COUNT(*) = 2 ) t ON sa.student_id = t.student_id
SELECT s.date_from, s.date_to FROM Students_Addresses s INNER JOIN ( SELECT student_id FROM Transcripts GROUP BY student_id HAVING COUNT(*) = 2 ) t ON s.student_id = t.student_id
SELECT datetime_detention_start FROM Detention
SELECT datetime_detention_start FROM Detention
SELECT Name FROM Author
SELECT Name FROM Author
SELECT Name, Address FROM Client
SELECT Name, Address FROM Client
SELECT Title, ISBN, SalePrice FROM Book
SELECT Title, ISBN, SalePrice FROM Book
SELECT COUNT(*) FROM "Book"
SELECT COUNT(*) FROM "Book"
SELECT COUNT(*) FROM "Author"
SELECT COUNT(*) FROM "Author"
SELECT COUNT(*) FROM Client
SELECT COUNT(*) FROM Client
SELECT Name, Address FROM Client ORDER BY Name
SELECT Name, Address FROM Client ORDER BY Name
SELECT b.Title, a.Name FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor
SELECT b.Title, a.Name FROM Book b JOIN Author a ON b.Author = a.idAuthor
SELECT o.IdOrder, c.Name FROM Orders o JOIN Client c ON o.IdClient = c.IdClient
SELECT o.IdOrder, c.Name FROM Orders o JOIN Client c ON o.IdClient = c.IdClient
SELECT a.Name, COUNT(AB.ISBN) AS num_books FROM Author a JOIN Author_Book AB ON a.idAuthor = AB.Author GROUP BY a.idAuthor, a.Name
SELECT a.Name, COUNT(ab.ISBN) AS num_books FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author GROUP BY a.idAuthor, a.Name
SELECT b.ISBN, COUNT(bo.IdOrder) AS num_orders FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN
SELECT b.ISBN, b.Title, COALESCE(SUM(bo.amount), 0) AS total_ordered FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN, b.Title
SELECT b.ISBN, SUM(bo.amount) AS total_amount FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN
SELECT b.ISBN, SUM(bo.amount) AS total_ordered FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY COUNT(*) DESC LIMIT 1
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT DISTINCT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN WHERE bo.IdOrder IS NOT NULL
SELECT DISTINCT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdOrder WHERE o.DateOrder IS NOT NULL
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient
SELECT c.Name, COUNT(o.IdOrder) AS num_orders FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient
SELECT c.Name, COUNT(o.IdOrder) AS OrderCount FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.Name, SUM(bo.amount) AS total_amount FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.IdClient, c.Name
SELECT c.Name, SUM(bo.amount) AS total_amount FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.IdClient, c.Name
SELECT c.Name FROM Client c JOIN Books_Order bo ON c.IdClient = bo.IdOrder GROUP BY c.IdClient ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.IdClient ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT Title FROM Book WHERE ISBN NOT IN (SELECT ISBN FROM Books_Order)
SELECT Title FROM Book WHERE ISBN NOT IN (SELECT ISBN FROM Books_Order)
SELECT Name FROM Client WHERE IdClient NOT IN (SELECT DISTINCT IdClient FROM Orders)
SELECT Name FROM Client WHERE IdClient NOT IN (SELECT DISTINCT IdClient FROM Orders)
SELECT MAX(SalePrice) AS max_sale_price, MIN(SalePrice) AS min_sale_price FROM Book
SELECT MAX(SalePrice) AS max_sale_price, MIN(SalePrice) AS min_sale_price FROM Book
SELECT AVG(PurchasePrice) AS avg_purchase_price, AVG(SalePrice) AS avg_sale_price FROM Book
SELECT AVG(PurchasePrice) AS avg_purchase_price, AVG(SalePrice) AS avg_sale_price FROM Book
SELECT MAX(SalePrice - PurchasePrice) AS max_difference FROM Book
SELECT MAX(SalePrice - PurchasePrice) AS largest_difference FROM Book
SELECT Title FROM Book WHERE SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT b.Title FROM Book b WHERE b.SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book ORDER BY SalePrice ASC LIMIT 1
SELECT Title FROM Book WHERE SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book WHERE PurchasePrice = (SELECT MAX(PurchasePrice) FROM Book)
SELECT Title FROM Book WHERE PurchasePrice = (SELECT MAX(PurchasePrice) FROM Book)
SELECT AVG(b.SalePrice) FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN WHERE ab.Author = (SELECT idAuthor FROM Author WHERE Name = 'George Orwell')
SELECT AVG(b.SalePrice) FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'George Orwell'
SELECT SalePrice FROM Book WHERE Author = (SELECT Name FROM Author WHERE Name = 'Plato')
SELECT b.SalePrice FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN WHERE ab.Author = (SELECT idAuthor FROM Author WHERE Name = 'Plato')
SELECT Title FROM Book WHERE Author = 'George Orwell' ORDER BY SalePrice ASC LIMIT 1
SELECT Title FROM Book WHERE Author = 'George Orwell' ORDER BY SalePrice ASC LIMIT 1
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato' AND b.SalePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato' AND b.SalePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT Author FROM Book WHERE Title = 'Pride and Prejudice'
SELECT a.Name FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author JOIN Book b ON ab.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name LIKE '%Plato%'
SELECT B.Title FROM Book B JOIN Author_Book AB ON B.ISBN = AB.ISBN JOIN Author A ON AB.Author = A.idAuthor WHERE A.Name LIKE '%Plato%'
SELECT COUNT(*) FROM "Books_Order" JOIN "Orders" ON "Books_Order"."IdOrder" = "Orders"."IdOrder" JOIN "Book" ON "Books_Order"."ISBN" = "Book"."ISBN" WHERE "Book"."Title" = 'Pride and Prejudice'
SELECT COUNT(*) FROM "Books_Order" JOIN "Book" ON "Books_Order"."ISBN" = "Book"."ISBN" WHERE "Book"."Title" = 'Pride and Prejudice'
SELECT DISTINCT bo.IdOrder FROM Books_Order bo JOIN Book b ON bo.ISBN = b.ISBN WHERE b.Title IN ('Pride and Prejudice', 'The Little Prince')
SELECT DISTINCT bo1.IdOrder FROM Books_Order bo1 JOIN Books_Order bo2 ON bo1.IdOrder = bo2.IdOrder WHERE bo1.ISBN IN (SELECT ISBN FROM Book WHERE Title = 'Pride and Prejudice') AND bo2.ISBN IN (SELECT ISBN FROM Book WHERE Title = 'The Little Prince')
SELECT DISTINCT b.ISBN FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name IN ('Peter Doe', 'James Smith') GROUP BY b.ISBN HAVING COUNT(DISTINCT c.Name) = 2
SELECT DISTINCT b.ISBN FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name IN ('Peter Doe', 'James Smith') AND b.ISBN IN ( SELECT bo2.ISBN FROM Books_Order bo2 JOIN Orders o2 ON bo2.IdOrder = o2.IdOrder JOIN Client c2 ON o2.IdClient = c2.IdClient WHERE c2.Name IN ('Peter Doe', 'James Smith') GROUP BY bo2.ISBN HAVING COUNT(DISTINCT c2.Name) = 2 )
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name = 'Peter Doe' AND b.ISBN NOT IN ( SELECT ISBN FROM Books_Order bo2 JOIN Orders o2 ON bo2.IdOrder = o2.IdOrder JOIN Client c2 ON o2.IdClient = c2.IdClient WHERE c2.Name = 'James Smith' )
SELECT DISTINCT b.Title FROM Client c1 JOIN Books_Order bo1 ON c1.IdClient = bo1.IdOrder JOIN Book b ON bo1.ISBN = b.ISBN WHERE c1.Name = 'Peter Doe' AND b.ISBN NOT IN ( SELECT ISBN FROM Client c2 JOIN Books_Order bo2 ON c2.IdClient = bo2.IdOrder WHERE c2.Name = 'James Smith' )
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN JOIN Author_Book ab ON b.ISBN = ab.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN JOIN Author_Book ab ON b.ISBN = ab.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT COUNT(*) FROM book
SELECT Title FROM book ORDER BY Title ASC
SELECT Title FROM book ORDER BY Pages DESC
SELECT Type, Release FROM book
SELECT Book_ID, MAX(Chapters) AS Max_Chapters, MIN(Chapters) AS Min_Chapters FROM book GROUP BY Book_ID
SELECT Title FROM book WHERE Type != 'Poet'
SELECT AVG(Rating) FROM review
SELECT b.Title, r.Rating FROM book b JOIN review r ON b.Book_ID = r.Book_ID
SELECT r.Rating FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Chapters = (SELECT MAX(Chapters) FROM book)
SELECT r.Rank FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Pages = (SELECT MIN(Pages) FROM book)
SELECT b.Title FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Rank ASC LIMIT 1
SELECT AVG(r.Readers_in_Million) AS average_readers FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Type = 'Novel'
SELECT Type, COUNT(*) AS num_books FROM book GROUP BY Type
SELECT Type, COUNT(*) AS Count FROM book GROUP BY Type ORDER BY Count DESC LIMIT 1
SELECT DISTINCT b.Type FROM book b JOIN review r ON b.Book_ID = r.Book_ID GROUP BY b.Type HAVING COUNT(*) >= 3
SELECT b.Title FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Rating ASC
SELECT b.Title, b.Audio FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Readers_in_Million DESC
SELECT COUNT(*) FROM book WHERE Book_ID NOT IN (SELECT Book_ID FROM review)
SELECT DISTINCT b.Type FROM book b WHERE b.Chapters > 75 OR b.Chapters < 50
SELECT COUNT(DISTINCT Type) FROM book
SELECT b.Type, b.Title FROM book b LEFT JOIN review r ON b.Book_ID = r.Book_ID WHERE r.Rating IS NULL
SELECT COUNT(*) FROM customer
SELECT COUNT(*) FROM customer
SELECT Name FROM customer ORDER BY Level_of_Membership ASC
SELECT Name FROM customer ORDER BY Level_of_Membership ASC
SELECT Nationality, Card_Credit FROM customer
SELECT Nationality, Card_Credit FROM customer
SELECT Name FROM customer WHERE Nationality IN ('England', 'Australia')
SELECT Name FROM customer WHERE Nationality IN ('England', 'Australia')
SELECT AVG(Card_Credit) FROM customer WHERE Level_of_Membership > 1
SELECT AVG(Card_Credit) FROM customer WHERE Level_of_Membership > 1
SELECT Card_Credit FROM customer ORDER BY Level_of_Membership DESC LIMIT 1
SELECT Card_Credit FROM customer ORDER BY Level_of_Membership DESC LIMIT 1
SELECT Nationality, COUNT(*) AS customer_count FROM customer GROUP BY Nationality
SELECT Nationality, COUNT(*) AS customer_count FROM customer GROUP BY Nationality
SELECT Nationality FROM customer GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT Nationality FROM customer GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT c1.Nationality FROM customer c1 JOIN customer c2 ON c1.Nationality = c2.Nationality WHERE c1.Card_Credit < 50 AND c2.Card_Credit > 75
SELECT DISTINCT c.Nationality FROM customer c WHERE c.Card_Credit > 50 AND EXISTS ( SELECT 1 FROM customer c2 WHERE c2.Nationality = c.Nationality AND c2.Card_Credit < 75 )
SELECT c.Name, co.Dish_Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID
SELECT c.Name, co.Dish_Name FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID
SELECT c.Name, co.Dish_Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name, co.Dish_Name FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name, SUM(co.Quantity) AS Total_Quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name
SELECT c.Name, SUM(co.Quantity) AS Total_Quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name
SELECT c.Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID HAVING SUM(co.Quantity) > 1
SELECT c.Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID HAVING SUM(co.Quantity) > 1
SELECT DISTINCT Manager FROM branch
SELECT DISTINCT Manager FROM branch
SELECT Name FROM customer WHERE Customer_ID NOT IN (SELECT Customer_ID FROM customer_order)
SELECT c.Name FROM customer c WHERE c.Customer_ID NOT IN (SELECT Customer_ID FROM customer_order)
SELECT COUNT(*) FROM member
SELECT Name FROM member ORDER BY Age ASC
SELECT Name, Nationality FROM member
SELECT Name FROM member WHERE Nationality != 'England'
SELECT Name FROM member WHERE Age IN (19, 20)
SELECT m.Name FROM member m ORDER BY m.Age DESC LIMIT 1
SELECT Nationality, COUNT(*) AS member_count FROM member GROUP BY Nationality
SELECT Nationality FROM member GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT Nationality FROM member GROUP BY Nationality HAVING COUNT(*) >= 2
SELECT m.Name AS Leader_Name, c.Club_Name FROM club_leader cl JOIN member m ON cl.Member_ID = m.Member_ID JOIN club c ON cl.Club_ID = c.Club_ID
SELECT m.Name FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID JOIN club c ON cl.Club_ID = c.Club_ID WHERE c.Overall_Ranking > 100
SELECT m.Name FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID WHERE cl.Year_Join < '2018'
SELECT m.Name FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID JOIN club c ON cl.Club_ID = c.Club_ID WHERE c.Club_Name = 'Houston'
SELECT m.Name FROM member m WHERE m.Member_ID NOT IN (SELECT DISTINCT cl.Member_ID FROM club_leader cl)
SELECT DISTINCT m1.Nationality FROM member m1 JOIN member m2 ON m1.Nationality = m2.Nationality WHERE m1.Age > 22 AND m2.Age < 19
SELECT AVG(m.Age) FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID
SELECT Club_Name FROM club WHERE Club_Name LIKE '%state%'
SELECT DISTINCT cs.Collection_Subset_Name FROM Collection_Subsets cs JOIN Collection_Subset_Members csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID
SELECT "Collection_Subset_Name" FROM "Collection_Subsets"
SELECT "Collection_Subset_Details" FROM "Collection_Subsets" WHERE "Collection_Subset_Name" = 'Top collection'
SELECT c.Collection_Description FROM "Collection_Subsets" cs JOIN "Collections" c ON c.Collection_ID = cs.Collection_ID WHERE cs.Collection_Subset_Name = 'Top collection'
SELECT DISTINCT ds."Document_Subset_Name" FROM "Document_Subsets" ds JOIN "Document_Subset_Members" dsm ON ds."Document_Subset_ID" = dsm."Document_Subset_ID"
SELECT "Document_Subset_Name" FROM "Document_Subsets"
SELECT "Document_Subset_Details" FROM "Document_Subsets" WHERE "Document_Subset_Name" = 'Best for 2000'
SELECT "Document_Subset_Details" FROM "Document_Subsets" WHERE "Document_Subset_Name" = 'Best for 2000'
SELECT Document_Object_ID FROM Document_Objects
SELECT "Document_Object_ID" FROM "Document_Objects"
SELECT DISTINCT Parent_Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin'
SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Owner" = 'Marlin'
SELECT Owner FROM Document_Objects WHERE Description = 'Braeden Collection'
SELECT DISTINCT do.Owner FROM Document_Objects do JOIN Documents_in_Collections dic ON do.Document_Object_ID = dic.Document_Object_ID JOIN Collections c ON dic.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Braeden Collection'
SELECT DISTINCT DO.Owner FROM Document_Objects DO JOIN Document_Objects PO ON DO.Parent_Document_Object_ID = PO.Document_Object_ID JOIN Document_Subset_Members DSM ON DO.Document_Object_ID = DSM.Document_Object_ID JOIN Document_Subsets DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID WHERE DO.Owner = 'Marlin'
SELECT DISTINCT p.Owner FROM Document_Objects p JOIN Document_Objects c ON p.Document_Object_ID = c.Parent_Document_Object_ID JOIN Document_Subset_Members ds ON c.Document_Object_ID = ds.Document_Object_ID WHERE ds.Owner = 'Marlin'
SELECT DISTINCT do.Description FROM Document_Objects do WHERE do.Parent_Document_Object_ID IS NOT NULL
SELECT DISTINCT DO.Description FROM Document_Objects DO WHERE DO.Parent_Document_Object_ID IS NOT NULL
SELECT COUNT(*) FROM "Document_Objects" WHERE "Owner" = 'Marlin'
SELECT COUNT(*) FROM "Document_Objects" WHERE "Owner" = 'Marlin'
SELECT DISTINCT do.Document_Object_ID FROM Document_Objects do WHERE do.Parent_Document_Object_ID IS NULL
SELECT Document_Object_ID FROM Document_Objects WHERE Parent_Document_Object_ID IS NULL
SELECT Parent_Document_Object_ID AS Document_ID, COUNT(Document_Object_ID) AS Number_Of_Children FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL GROUP BY Parent_Document_Object_ID
SELECT Parent_Document_Object_ID, COUNT(*) AS Child_Document_Count FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL GROUP BY Parent_Document_Object_ID
SELECT Collection_Name FROM Collections
SELECT Collection_Name FROM Collections
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Parent_Collection_ID FROM Collections WHERE Collection_Name = 'Nice'
SELECT P.Collection_Name FROM Collections P JOIN Collections C ON P.Collection_ID = C.Parent_Collection_ID WHERE C.Collection_Name = 'Nice'
SELECT c.Collection_Name FROM Collections c WHERE c.Parent_Collection_ID IS NULL
SELECT c.Collection_Name FROM Collections c WHERE c.Parent_Collection_ID IS NULL
SELECT DISTINCT do.Document_Object_ID FROM Document_Objects do JOIN Document_Subset_Members dsm ON do.Document_Object_ID = dsm.Related_Document_Object_ID GROUP BY do.Document_Object_ID HAVING COUNT(*) > 1
SELECT DISTINCT do.ID FROM Document_Objects do JOIN Document_Subset_Members dsm ON do.ID = dsm.Document_Object_ID GROUP BY do.ID HAVING COUNT(*) > 1
SELECT COUNT(*) FROM "Collections" WHERE "Parent_Collection_ID" = (SELECT "Collection_ID" FROM "Collections" WHERE "Collection_Name" = 'Best')
SELECT COUNT(*) FROM "Collections" WHERE "Parent_Collection_ID" = (SELECT "Collection_ID" FROM "Collections" WHERE "Collection_Name" = 'Best')
SELECT DISTINCT dmo.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Objects dmo ON dsm.Document_Object_ID = dmo.Document_Object_ID JOIN Document_Objects dmo_owner ON dsm.Related_Document_Object_ID = dmo_owner.Document_Object_ID WHERE dmo_owner.Owner = 'Ransom'
SELECT DISTINCT doc.Related_Document_Object_ID FROM Document_Subset_Members doc JOIN Document_Objects owner ON doc.Document_Object_ID = owner.Document_Object_ID WHERE owner.Owner = 'Ransom'
SELECT cs.Collection_Subset_ID, cs.Collection_Subset_Name, COUNT(DISTINCT csm.Collection_ID) AS num_collections FROM Collection_Subsets cs JOIN Collection_Subset_Members csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID GROUP BY cs.Collection_Subset_ID, cs.Collection_Subset_Name
SELECT cs.Collection_Subset_ID, cs.Collection_Subset_Name, COUNT(c.Collection_ID) AS num_collections FROM Collection_Subsets cs JOIN Collection_Subset_Members csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID GROUP BY cs.Collection_Subset_ID, cs.Collection_Subset_Name
SELECT doc.Document_Object_ID, COUNT(m.Related_Document_Object_ID) AS child_count FROM Document_Objects doc JOIN Document_Subset_Members m ON doc.Document_Object_ID = m.Parent_Document_Object_ID GROUP BY doc.Document_Object_ID ORDER BY child_count DESC LIMIT 1
SELECT Document_Object_ID, COUNT(Parent_Document_Object_ID) AS child_count FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL GROUP BY Document_Object_ID
SELECT doc.Document_Object_ID, COUNT(DISTINCT m.Related_Document_Object_ID) AS related_count FROM Document_Objects doc LEFT JOIN Document_Subset_Members m ON doc.Document_Object_ID = m.Document_Object_ID GROUP BY doc.Document_Object_ID ORDER BY related_count ASC LIMIT 1
SELECT Document_Object_ID FROM Document_Objects GROUP BY Document_Object_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT doc_id, COUNT(*) AS num_related FROM Document_Subset_Members WHERE Document_Subset_ID IN ( SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name BETWEEN 2 AND 4 ) GROUP BY Document_Object_ID HAVING COUNT(*) BETWEEN 2 AND 4
SELECT doc_id, COUNT(*) AS related_count FROM Document_Subset_Members WHERE Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Subset_Members GROUP BY Document_Object_ID HAVING COUNT(*) BETWEEN 2 AND 4 ) GROUP BY Document_Object_ID
SELECT DISTINCT d1.Owner FROM Document_Objects d1 JOIN Document_Subset_Members dsm ON d1.Document_Object_ID = dsm.Document_Object_ID JOIN Document_Objects d2 ON dsm.Related_Document_Object_ID = d2.Document_Object_ID WHERE d2.Owner = 'Braeden'
SELECT DISTINCT d2.Owner FROM Document_Objects d1 JOIN Document_Subset_Members ds ON d1.Document_Object_ID = ds.Document_Object_ID JOIN Document_Objects d2 ON ds.Related_Document_Object_ID = d2.Document_Object_ID WHERE d1.Owner = 'Braeden'
SELECT DISTINCT ds."Document_Subset_Name" FROM "Document_Subsets" ds JOIN "Document_Subset_Members" dsm ON ds."Document_Subset_ID" = dsm."Document_Subset_ID" JOIN "Document_Objects" do ON dsm."Document_Object_ID" = do."Document_Object_ID" WHERE do."Owner" = 'Braeden'
SELECT DISTINCT ds."Document_Subset_Name" FROM "Document_Subsets" ds JOIN "Document_Subset_Members" dsm ON ds."Document_Subset_ID" = dsm."Document_Subset_ID" JOIN "Document_Objects" do ON dsm."Document_Object_ID" = do."Document_Object_ID" WHERE do."Owner" = 'Braeden'
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DOM.Document_Object_ID) AS num_documents FROM Document_Subsets ds JOIN Document_Subset_Members DOM ON ds.Document_Subset_ID = DOM.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DOM.Document_Object_ID) AS num_documents FROM Document_Subsets ds JOIN Document_Subset_Members DOM ON ds.Document_Subset_ID = DOM.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT dsm.Document_Object_ID) AS number_of_documents FROM Document_Subsets ds JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY number_of_documents DESC LIMIT 1
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DOM.Document_Object_ID) AS document_count FROM Document_Subsets ds JOIN Document_Subset_Members dom ON ds.Document_Subset_ID = dom.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY document_count DESC LIMIT 1
SELECT DISTINCT doc.Document_Object_ID FROM Document_Subset_Members ds JOIN Document_Objects doc ON ds.Document_Object_ID = doc.Document_Object_ID JOIN Document_Subsets dsb ON ds.Document_Subset_ID = dsb.Document_Subset_ID WHERE dsb.Document_Subset_Name = 'Best for 2000'
SELECT DISTINCT doc.Document_Object_ID FROM Document_Subset_Members ds JOIN Document_Objects doc ON ds.Document_Object_ID = doc.Document_Object_ID JOIN Document_Subsets dsb ON ds.Document_Subset_ID = dsb.Document_Subset_ID WHERE dsb.Document_Subset_Name = 'Best for 2000'
SELECT ds.Document_Subset_Name, doc.Document_Object_ID FROM Document_Subsets ds JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID WHERE dsm.Document_Object_ID IS NOT NULL
SELECT DISTINCT ds.Document_Subset_Name, do.Document_Object_ID FROM Document_Subset_Members ds JOIN Document_Objects do ON ds.Document_Object_ID = do.Document_Object_ID
SELECT c.Collection_Name FROM Documents_in_Collections dic JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID JOIN Collections c ON dic.Collection_ID = c.Collection_ID WHERE do.Owner = 'Ransom '
SELECT c.Collection_Name FROM Documents_in_Collections dic JOIN Collections c ON dic.Collection_ID = c.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Ransom'
SELECT doc.Document_Object_ID, COUNT(DOC_IN_COL.Collection_ID) AS collection_count FROM Document_Objects doc JOIN Documents_in_Collections DOC_IN_COL ON doc.Document_Object_ID = DOC_IN_COL.Document_Object_ID GROUP BY doc.Document_Object_ID
SELECT doc_obj.Document_Object_ID, COUNT(DOC_IN_COL.Collection_ID) AS collection_count FROM Document_Objects doc_obj JOIN Documents_in_Collections DOC_IN_COL ON doc_obj.Document_Object_ID = DOC_IN_COL.Document_Object_ID GROUP BY doc_obj.Document_Object_ID
SELECT COUNT(*) FROM Documents_in_Collections dc JOIN Collections c ON dc.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT COUNT(*) FROM "Documents_in_Collections" JOIN "Collections" ON "Documents_in_Collections"."Collection_ID" = "Collections"."Collection_ID" WHERE "Collections"."Collection_Name" = 'Best'
SELECT doc.Document_Object_ID FROM Documents_in_Collections doc JOIN Collections col ON doc.Collection_ID = col.Collection_ID WHERE col.Collection_Name = 'Best'
SELECT COUNT(*) FROM "Documents_in_Collections" JOIN "Collections" ON "Documents_in_Collections"."Collection_ID" = "Collections"."Collection_ID" WHERE "Collections"."Collection_Name" = 'Best'
SELECT c.Collection_Name, c.Collection_ID, COUNT(doc.Document_Object_ID) AS document_count FROM Collections c LEFT JOIN Documents_in_Collections doc ON c.Collection_ID = doc.Collection_ID GROUP BY c.Collection_ID, c.Collection_Name ORDER BY document_count DESC LIMIT 1
SELECT c.Collection_Name, c.Collection_ID, COUNT(doc.Document_Object_ID) AS document_count FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID WHERE c.Collection_Name = 'Best' GROUP BY c.Collection_ID, c.Collection_Name ORDER BY document_count DESC LIMIT 1
SELECT DISTINCT doc.Document_Object_ID FROM Document_Subset_Members ds JOIN Document_Subsets ds2 ON ds.Document_Subset_ID = ds2.Document_Subset_ID JOIN Documents_in_Collections dic ON ds.Document_Object_ID = dic.Document_Object_ID JOIN Collections c ON dic.Collection_ID = c.Collection_ID WHERE ds2.Document_Subset_Name = 'Best for 2000' AND c.Collection_Name = 'Best'
SELECT DISTINCT doc_obj.Document_Object_ID FROM Document_Subset_Members ds JOIN Document_Subsets ds_name ON ds.Document_Subset_ID = ds_name.Document_Subset_ID JOIN Documents_in_Collections dic ON ds.Document_Object_ID = dic.Document_Object_ID JOIN Collections c ON dic.Collection_ID = c.Collection_ID WHERE ds_name.Document_Subset_Name = 'Best for 2000' AND c.Collection_Name = 'Best'
SELECT DISTINCT doc.id FROM Documents_in_Collections doc JOIN Collections c ON doc.collection_id = c.collection_id LEFT JOIN Document_Subset_Members dsm ON doc.document_object_id = dsm.document_object_id LEFT JOIN Document_Subsets ds ON dsm.document_subset_id = ds.document_subset_id WHERE c.collection_name = 'Best' AND (ds.document_subset_name IS NULL OR ds.document_subset_name != 'Best') AND ds.document_subset_details = '2000'
SELECT DISTINCT doc_in_col.Document_Object_ID FROM Documents_in_Collections doc_in_col JOIN Document_Objects doc ON doc_in_col.Document_Object_ID = doc.Document_Object_ID JOIN Document_Subset_Members ds_mem ON doc_in_col.Document_Object_ID = ds_mem.Document_Object_ID JOIN Document_Subsets ds ON ds_mem.Document_Subset_ID = ds.Document_Subset_ID JOIN Collections col ON doc_in_col.Collection_ID = col.Collection_ID WHERE col.Collection_Name = 'Best' AND ds.Document_Subset_Name != 'Best for 2000'
SELECT DISTINCT do.Document_Object_ID FROM Document_Objects do WHERE do.Document_Object_ID IN ( SELECT dsm.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID WHERE ds.Document_Subset_Name = 'Best for 2000' ) OR do.Document_Object_ID IN ( SELECT dic.Document_Object_ID FROM Documents_in_Collections dic JOIN Collections c ON dic.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best' )
SELECT DISTINCT doc_id FROM Document_Subset_Members ds JOIN Document_Subsets ds2 ON ds.Document_Subset_ID = ds2.Document_Subset_ID WHERE ds2.Document_Subset_Name = 'Best for 2000' UNION SELECT doc_id FROM Documents_in_Collections dic JOIN Collections c ON dic.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT c.Collection_Name FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID JOIN Collections c2 ON csm.Related_Collection_ID = c2.Collection_ID WHERE c2.Collection_Name = 'Best'
SELECT c.Collection_Name FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID JOIN Collections c2 ON csm.Related_Collection_ID = c2.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT COUNT(*) FROM Collection_Subset_Members cs JOIN Collection_Subsets cs2 ON cs.Collection_Subset_ID = cs2.Collection_Subset_ID JOIN Collections c ON cs.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT COUNT(DISTINCT c2.Collection_ID) FROM Collections c1 JOIN Collection_Subset_Members cs ON c1.Collection_ID = cs.Collection_ID JOIN Collection_Subsets cs2 ON cs.Collection_Subset_ID = cs2.Collection_Subset_ID JOIN Collections c2 ON cs2.Related_Collection_ID = c2.Collection_ID WHERE c1.Collection_Name = 'Best'
SELECT cs.Collection_Subset_Name FROM Collection_Subsets cs JOIN Collection_Subset_Members csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID JOIN Collections c ON csm.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT DISTINCT cs.Collection_Subset_Name FROM "Collection_Subsets" cs JOIN "Collection_Subset_Members" csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID JOIN "Collections" c ON csm.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT COUNT(*) FROM songs WHERE name LIKE '%Love%'
SELECT s.name FROM songs s ORDER BY s.name ASC
SELECT name, language FROM songs
SELECT MAX(voice_sound_quality) AS max_score, MIN(voice_sound_quality) AS min_score FROM performance_score
SELECT ps.voice_sound_quality, ps.rhythm_tempo, ps.stage_presence FROM performance_score ps JOIN participants p ON ps.participant_id = p.id WHERE p.name = 'Freeway'
SELECT p.id, s.language, s.original_artist FROM participants p JOIN performance_score ps ON p.id = ps.participant_id JOIN songs s ON ps.songs_id = s.id WHERE s.name != 'Love'
SELECT name, original_artist FROM songs WHERE english_translation = 'All the streets of love'
SELECT DISTINCT p.stage_presence FROM performance_score p JOIN songs s ON p.songs_id = s.id WHERE s.language = 'English'
SELECT p.id, p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id HAVING COUNT(*) >= 2
SELECT p.id, p.name, p.popularity FROM participants p JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id ORDER BY COUNT(*) DESC
SELECT p.id, p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id WHERE ps.voice_sound_quality = 5 OR ps.rhythm_tempo = 5
SELECT ps.voice_sound_quality FROM performance_score ps JOIN songs s ON ps.songs_id = s.id WHERE s.name = ' The Balkan Girls ' AND s.language = 'English'
SELECT s.id, s.name FROM songs s JOIN performance_score ps ON s.id = ps.songs_id GROUP BY s.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM performance_score WHERE stage_presence < 7 OR stage_presence > 9
SELECT COUNT(*) FROM songs WHERE id NOT IN (SELECT songs_id FROM performance_score)
SELECT s.language, AVG(ps.rhythm_tempo) AS avg_rhythm_score FROM songs s JOIN performance_score ps ON s.id = ps.songs_id GROUP BY s.language
SELECT DISTINCT p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id JOIN songs s ON ps.songs_id = s.id WHERE s.language = 'English'
SELECT p.name, p.popularity FROM participants p JOIN performance_score ps1 ON p.id = ps1.participant_id JOIN songs s1 ON ps1.songs_id = s1.id JOIN performance_score ps2 ON p.id = ps2.participant_id JOIN songs s2 ON ps2.songs_id = s2.id WHERE s1.language = 'Croatian' AND s2.language = 'English'
SELECT name FROM songs WHERE name LIKE '%Is%'
SELECT DISTINCT s.original_artist FROM performance_score ps JOIN songs s ON ps.songs_id = s.id WHERE ps.rhythm_tempo > 5 ORDER BY ps.voice_sound_quality DESC
SELECT COUNT(*) FROM City
SELECT COUNT(*) FROM City
SELECT DISTINCT state FROM City
SELECT DISTINCT state FROM City
SELECT COUNT(DISTINCT country) FROM City
SELECT COUNT(*) FROM City
SELECT city_name, city_code, state, country FROM City
SELECT city_name, city_code, state, country FROM City
SELECT latitude, longitude FROM City WHERE city_name = 'Baltimore'
SELECT latitude, longitude FROM City WHERE city_name = 'Baltimore'
SELECT c.city_name FROM City c WHERE c.state = 'PA'
SELECT c.city_name FROM City c WHERE c.state = 'PA'
SELECT COUNT(*) FROM City WHERE country = 'Canada'
SELECT COUNT(*) FROM City WHERE country = 'Canada'
SELECT city_name FROM City WHERE country = 'USA' ORDER BY latitude
SELECT city_name FROM City WHERE country = 'USA' ORDER BY latitude
SELECT state, COUNT(*) AS num_cities FROM City GROUP BY state
SELECT state, COUNT(*) AS city_count FROM City GROUP BY state
SELECT country, COUNT(*) AS num_cities FROM City GROUP BY country
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country
SELECT DISTINCT state FROM City GROUP BY state HAVING COUNT(*) >= 2
SELECT state FROM City GROUP BY state HAVING COUNT(*) >= 2
SELECT state, COUNT(*) AS city_count FROM City GROUP BY state ORDER BY city_count DESC LIMIT 1
SELECT state FROM City GROUP BY state ORDER BY COUNT(*) DESC LIMIT 1
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country ORDER BY city_count ASC LIMIT 1
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country ORDER BY city_count ASC LIMIT 1
SELECT Fname, LName FROM Student WHERE city_code IN (SELECT city_code FROM City WHERE state = 'MD')
SELECT Fname || ' ' || LName AS Full_Name FROM Student WHERE city_code IN (SELECT city_code FROM City WHERE state = 'MD')
SELECT COUNT(*) FROM Student WHERE city_code IN (SELECT city_code FROM City WHERE country = 'China')
SELECT COUNT(*) FROM Student WHERE city_code IN (SELECT city_code FROM City WHERE country = 'China')
SELECT Fname, Major FROM Student WHERE city_code = (SELECT city_code FROM City WHERE city_name = 'Baltimore')
SELECT Fname, Major FROM Student WHERE city_code = (SELECT city_code FROM City WHERE city_name = 'Baltimore')
SELECT c.country, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country
SELECT c.country, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country
SELECT c.city_name, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.city_code, c.city_name
SELECT c.city_name, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.city_code, c.city_name
SELECT state, COUNT(*) AS student_count FROM Student JOIN City ON Student.city_code = City.city_code GROUP BY state ORDER BY student_count DESC LIMIT 1
SELECT state FROM City WHERE city_code IN ( SELECT city_code FROM Student GROUP BY city_code ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT c.country, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country ORDER BY student_count ASC LIMIT 1
SELECT c.country FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.country ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT c.city_name FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.city_code HAVING COUNT(*) >= 3
SELECT DISTINCT c.city_name FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.city_code HAVING COUNT(*) >= 3
SELECT s.state FROM ( SELECT c.state, COUNT(*) AS cnt FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.state HAVING COUNT(*) > 5 ) AS s
SELECT s.state FROM ( SELECT c.state, COUNT(*) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.state HAVING COUNT(*) > 5 ) AS s
SELECT StuID FROM Student WHERE city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE Sex = 'F' AND city_code IN (SELECT city_code FROM City WHERE state = 'PA')
SELECT StuID FROM Student WHERE Sex = 'F' AND city_code IN (SELECT city_code FROM City WHERE state = 'PA')
SELECT StuID FROM Student WHERE Sex = 'M' AND city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE Sex = 'M' AND city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT distance FROM Direct_distance WHERE city1_code = 'BAL' AND city2_code = 'CHI'
SELECT distance FROM Direct_distance WHERE city1_code = 'BAL' AND city2_code = 'CHI'
SELECT d.distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_name = 'Boston' AND c2.city_name = 'Newark'
SELECT distance FROM Direct_distance WHERE (city1_code = 'Boston' AND city2_code = 'Newark') OR (city1_code = 'Newark' AND city2_code = 'Boston')
SELECT AVG(distance) AS avg_distance, MIN(distance) AS min_distance, MAX(distance) AS max_distance FROM Direct_distance
SELECT AVG(distance) AS avg_distance, MIN(distance) AS min_distance, MAX(distance) AS max_distance FROM Direct_distance
SELECT city1_code, city2_code FROM Direct_distance ORDER BY distance DESC LIMIT 1
SELECT DISTINCT city1_code FROM Direct_distance WHERE distance = (SELECT MAX(distance) FROM Direct_distance)
SELECT city1_code, city2_code FROM Direct_distance WHERE distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT DISTINCT c1.city_code FROM Direct_distance dd JOIN City c1 ON dd.city1_code = c1.city_code JOIN City c2 ON dd.city2_code = c2.city_code WHERE dd.distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT city1_code, city2_code FROM Direct_distance WHERE distance < 1000
SELECT DISTINCT city1_code FROM Direct_distance WHERE distance < 1000 UNION SELECT DISTINCT city2_code FROM Direct_distance WHERE distance < 1000
SELECT SUM(d.distance) AS total_distance FROM Direct_distance d JOIN City c ON d.city1_code = 'BAL' OR d.city2_code = 'BAL' WHERE c.city_name = 'BAL'
SELECT SUM(d.distance) FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_name = 'BAL'
SELECT AVG(d.distance) FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_name = 'Boston'
SELECT AVG(d.distance) FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_name = 'Boston'
SELECT c1.city_name FROM City c1 JOIN Direct_distance dd ON c1.city_code = dd.city1_code WHERE c1.city_name = 'Chicago' ORDER BY dd.distance LIMIT 1
SELECT c1.city_name FROM City c1 JOIN Direct_distance dd ON c1.city_code = dd.city1_code WHERE c1.city_name = 'Chicago' ORDER BY dd.distance LIMIT 1
SELECT c1.city_name FROM City c1 JOIN Direct_distance dd ON c1.city_code = dd.city1_code WHERE dd.city2_code = ( SELECT city_code FROM City WHERE city_name = 'Boston' ) ORDER BY dd.distance DESC LIMIT 1
SELECT c.city_name FROM City c JOIN Direct_distance dd ON c.city_code = dd.city1_code WHERE dd.city2_code = ( SELECT city_code FROM City WHERE city_name = 'Boston' ) ORDER BY dd.distance DESC LIMIT 1
SELECT c1.city_code, SUM(d.distance) AS total_distance FROM City c1 JOIN Direct_distance d ON c1.city_code = d.city1_code GROUP BY c1.city_code
SELECT c.city_code, SUM(d.distance) AS total_distance FROM City c JOIN Direct_distance d ON c.city_code = d.city1_code GROUP BY c.city_code
SELECT c1.city_name, AVG(d.distance) AS avg_distance FROM City c1 JOIN Direct_distance d ON c1.city_code = d.city1_code GROUP BY c1.city_code, c1.city_name
SELECT c1.city_name, AVG(d.distance) AS avg_distance FROM City c1 JOIN Direct_distance d ON c1.city_code = d.city1_code GROUP BY c1.city_name
SELECT ABS(s1.distance - s2.distance) AS distance_difference FROM ( SELECT s.StuID, s.city_code, d.distance FROM Student s JOIN Direct_distance d ON s.city_code = d.city1_code WHERE s.Fname = 'Linda' AND s.LName = 'Smith' ) s1 JOIN ( SELECT s.StuID, s.city_code, d.distance FROM Student s JOIN Direct_distance d ON s.city_code = d.city1_code WHERE s.Fname = 'Tracy' AND s.LName = 'Kim' ) s2 ON s1.city_code = s2.city_code
SELECT d.distance FROM Student s1 JOIN Student s2 ON d.city1_code = s1.city_code AND d.city2_code = s2.city_code JOIN City c1 ON s1.city_code = c1.city_code JOIN City c2 ON s2.city_code = c2.city_code WHERE c1.city_name = 'Linda Smith' AND c2.city_name = 'Tracy Kim' UNION SELECT d.distance FROM Student s1 JOIN Student s2 ON d.city1_code = s1.city_code AND d.city2_code = s2.city_code JOIN City c1 ON s1.city_code = c1.city_code JOIN City c2 ON s2.city_code = c2.city_code WHERE c1.city_name = 'Tracy Kim' AND c2.city_name = 'Linda Smith'
SELECT s.Fname, s.LName FROM Student s JOIN Direct_distance dd ON s.city_code = dd.city1_code WHERE dd.city2_code = ( SELECT c.city_code FROM City c JOIN Student ls ON c.city_code = ls.city_code WHERE ls.Fname = 'Linda' AND ls.LName = 'Smith' ) ORDER BY dd.distance DESC LIMIT 1
SELECT s.Fname || ' ' || s.LName AS full_name FROM Student s JOIN Direct_distance dd ON s.city_code = dd.city1_code JOIN Student ls ON dd.city2_code = ls.city_code WHERE ls.Fname = 'Linda' AND ls.LName = 'Smith' ORDER BY dd.distance DESC LIMIT 1
SELECT s.State FROM Student s JOIN City c ON s.city_code = c.city_code WHERE s.Fname = 'Linda'
SELECT s.city_code.c_state FROM Student s JOIN City c ON s.city_code = c.city_code WHERE s.Fname = 'Linda'
SELECT * FROM Sailors WHERE age > 30
SELECT * FROM Sailors WHERE age > 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT B.name FROM Boats B JOIN Reserves R ON B.bid = R.bid WHERE R.sid = 1
SELECT bid FROM Reserves WHERE sid = 1
SELECT S.name FROM Sailors S JOIN Reserves R ON S.sid = R.sid WHERE R.bid = 102
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid = 102
SELECT DISTINCT bid FROM Reserves
SELECT DISTINCT b.bid FROM Boats b INNER JOIN Reserves r ON b.bid = r.bid
SELECT name FROM Sailors WHERE name LIKE '%e%'
SELECT name FROM Sailors WHERE name LIKE '%e%'
SELECT DISTINCT s1.sid FROM Sailors s1 WHERE s1.age > ALL (SELECT age FROM Sailors)
SELECT sid FROM Sailors WHERE age > (SELECT MIN(age) FROM Sailors)
SELECT DISTINCT s.name FROM Sailors s WHERE s.age > ( SELECT MIN(s2.age) FROM Sailors s2 WHERE s2.rating > 7 )
SELECT DISTINCT s1.name FROM Sailors s1 WHERE s1.age > (SELECT s2.age FROM Sailors s2 WHERE s2.rating > 7)
SELECT s.name, s.sid FROM Sailors s INNER JOIN Reserves r ON s.sid = r.sid
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid
SELECT s.sid, s.name FROM Sailors s INNER JOIN Reserves r ON s.sid = r.sid GROUP BY s.sid, s.name HAVING COUNT(*) > 1
SELECT DISTINCT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid GROUP BY s.sid HAVING COUNT(r.bid) >= 2
SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT DISTINCT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT DISTINCT sid FROM Reserves)
SELECT s.name, s.sid FROM Sailors s WHERE s.sid NOT IN (SELECT DISTINCT sid FROM Reserves)
SELECT name, sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT DISTINCT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid = 103
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid = 103
SELECT name FROM Sailors WHERE rating > (SELECT rating FROM Sailors WHERE name = 'Luis')
SELECT s.name FROM Sailors s WHERE s.rating > (SELECT s2.rating FROM Sailors s2 WHERE s2.name = 'Luis')
SELECT name FROM Sailors WHERE rating > ALL (SELECT rating FROM Sailors WHERE name = 'Luis')
SELECT name FROM Sailors WHERE rating > ALL (SELECT rating FROM Sailors WHERE name = 'Luis')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE s.rating > 2
SELECT s.name, s.sid FROM Sailors s WHERE s.rating >= 3 AND s.sid IN (SELECT sid FROM Reserves)
SELECT name, age FROM Sailors ORDER BY age DESC LIMIT 1
SELECT name, age FROM Sailors ORDER BY age DESC LIMIT 1
SELECT COUNT(*) FROM Sailors
SELECT COUNT(*) FROM Sailors
SELECT AVG(s.age) FROM Sailors s WHERE s.rating = 7
SELECT AVG(age) FROM Sailors WHERE rating = 7
SELECT COUNT(*) FROM Sailors WHERE name LIKE 'D%'
SELECT COUNT(*) FROM Sailors WHERE name LIKE 'D%'
SELECT AVG(rating) AS avg_rating, MAX(age) AS max_age FROM Sailors
SELECT AVG(rating) AS avg_rating, MAX(age) AS max_age FROM Sailors
SELECT b.bid, COUNT(r.bid) AS num_reservations FROM Boats b LEFT JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid
SELECT b.name, COUNT(r.bid) AS reservation_count FROM Boats b LEFT JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name
SELECT b.bid, COUNT(*) AS num_reservations FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE b.bid > 50 GROUP BY b.bid
SELECT b.bid, COUNT(*) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE b.bid > 50 GROUP BY b.bid
SELECT b.name, COUNT(*) AS num_reservations FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid HAVING COUNT(*) > 1
SELECT b.name, COUNT(r.bid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid HAVING COUNT(r.bid) > 1
SELECT b.bid, COUNT(*) AS num_reservations FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE r.sid > 1 GROUP BY b.bid
SELECT b.bid, COUNT(*) AS reservation_count FROM Reserves r JOIN Boats b ON r.bid = b.bid JOIN Sailors s ON r.sid = s.sid WHERE s.sid > 1 GROUP BY b.bid
SELECT s.rating, AVG(s.age) AS avg_age FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' GROUP BY s.rating
SELECT s.rating, AVG(s.age) AS avg_age FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' GROUP BY s.rating
SELECT name, rating, age FROM Sailors ORDER BY rating, age
SELECT name, rating, age FROM Sailors ORDER BY rating, age
SELECT COUNT(*) FROM Boats
SELECT COUNT(*) FROM Boats
SELECT COUNT(*) FROM Boats WHERE color = 'red'
SELECT COUNT(*) FROM Boats WHERE color = 'red'
SELECT b.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE s.age BETWEEN 20 AND 30
SELECT b.name FROM Boats b JOIN Reserves r ON b.bid = r.bid JOIN Sailors s ON r.sid = s.sid WHERE s.age BETWEEN 20 AND 30
SELECT name FROM Sailors WHERE rating > ALL (SELECT s2.rating FROM Sailors s2 JOIN Reserves r ON s2.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red')
SELECT name FROM Sailors WHERE rating > ALL (SELECT s2.rating FROM Sailors s2 JOIN Reserves r ON s2.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red')
SELECT MAX(rating) FROM Sailors
SELECT MAX(rating) FROM Sailors
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.name = 'Melon'
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.name = 'Melon'
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT Model FROM headphone ORDER BY Price DESC LIMIT 1
SELECT Model FROM headphone ORDER BY Price DESC LIMIT 1
SELECT DISTINCT Model FROM headphone ORDER BY Model
SELECT DISTINCT Model FROM headphone ORDER BY Model
SELECT Class FROM headphone GROUP BY Class ORDER BY COUNT(*) DESC LIMIT 1
SELECT Class, COUNT(*) AS count FROM headphone GROUP BY Class ORDER BY count DESC LIMIT 1
SELECT Class FROM headphone GROUP BY Class HAVING COUNT(*) > 2
SELECT DISTINCT h.Class FROM headphone h GROUP BY h.Class HAVING COUNT(*) <= 2
SELECT Class, COUNT(*) AS num_headphones FROM headphone WHERE Price > 200 GROUP BY Class
SELECT Class, COUNT(*) AS count FROM headphone WHERE Price > 200 GROUP BY Class
SELECT COUNT(DISTINCT "Earpads") FROM "headphone"
SELECT COUNT(DISTINCT "Earpads") FROM "headphone"
SELECT Earpads FROM headphone JOIN stock ON headphone.Headphone_ID = stock.Headphone_ID GROUP BY Earpads ORDER BY SUM(Quantity) DESC LIMIT 2
SELECT Earpads FROM headphone GROUP BY Earpads ORDER BY COUNT(*) DESC LIMIT 2
SELECT Model, Class, Construction FROM headphone ORDER BY Price ASC LIMIT 1
SELECT Model, Class, Construction FROM headphone ORDER BY Price ASC LIMIT 1
SELECT Construction, AVG(Price) AS Average_Price FROM headphone GROUP BY Construction
SELECT Construction, AVG(h.Price) AS Average_Price FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY Construction
SELECT DISTINCT h.Class FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID WHERE h.Earpads IN ('Bowls', 'Comfort Pads') GROUP BY h.Class HAVING COUNT(DISTINCT CASE WHEN h.Earpads = 'Bowls' THEN 1 END) > 0 AND COUNT(DISTINCT CASE WHEN h.Earpads = 'Comfort Pads' THEN 1 END) > 0
SELECT DISTINCT h1."Class" FROM "headphone" h1 JOIN "headphone" h2 ON h1."Class" = h2."Class" WHERE h1."Earpads" = 'Bowls' AND h2."Earpads" = 'Comfort Pads'
SELECT Earpads FROM headphone WHERE Earpads NOT LIKE '%plastic%'
SELECT DISTINCT "Earpads" FROM "headphone" WHERE "Construction" != 'Plastic'
SELECT h.Model FROM headphone h WHERE h.Price < (SELECT AVG(Price) FROM headphone)
SELECT h.Model FROM headphone h WHERE h.Price < (SELECT AVG(Price) FROM headphone)
SELECT Name FROM store ORDER BY Date_Opened
SELECT s.Name FROM store s ORDER BY s.Date_Opened
SELECT Name, Parking FROM store WHERE Neighborhood = 'Tarzana'
SELECT Name, Parking FROM store WHERE Neighborhood = 'Tarzana'
SELECT COUNT(DISTINCT Neighborhood) FROM store
SELECT COUNT(DISTINCT Neighborhood) FROM store
SELECT Neighborhood, COUNT(*) AS store_count FROM store GROUP BY Neighborhood
SELECT Neighborhood, COUNT(*) AS store_count FROM store GROUP BY Neighborhood
SELECT s.Name, SUM(st.Quantity) AS total_headphones FROM store s JOIN stock st ON s.Store_ID = st.Store_ID GROUP BY s.Store_ID ORDER BY total_headphones DESC LIMIT 1
SELECT s.Name, SUM(st.Quantity) AS Total_Quantity FROM store s JOIN stock st ON s.Store_ID = st.Store_ID GROUP BY s.Store_ID, s.Name
SELECT s.Name FROM store s WHERE s.Store_ID NOT IN (SELECT DISTINCT Store_ID FROM stock)
SELECT s.Name FROM store s WHERE s.Store_ID NOT IN (SELECT DISTINCT Store_ID FROM stock)
SELECT h.Model FROM headphone h WHERE h.Headphone_ID NOT IN (SELECT DISTINCT Headphone_ID FROM stock)
SELECT h.Model FROM headphone h WHERE h.Headphone_ID NOT IN (SELECT DISTINCT Headphone_ID FROM stock)
SELECT h.Model FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Headphone_ID, h.Model ORDER BY SUM(s.Quantity) DESC LIMIT 1
SELECT h.Model FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Headphone_ID, h.Model ORDER BY SUM(s.Quantity) DESC LIMIT 1
SELECT COUNT(*) FROM stock WHERE stock.Store_ID = (SELECT Store_ID FROM store WHERE Name = 'Woodman')
SELECT SUM(s.Quantity) FROM stock s JOIN store st ON s.Store_ID = st.Store_ID WHERE st.Name = 'Woodman'
SELECT s.Neighborhood FROM store s WHERE s.Store_ID NOT IN (SELECT DISTINCT Store_ID FROM stock)
SELECT s.Neighborhood FROM store s WHERE NOT EXISTS ( SELECT 1 FROM stock st WHERE st.Store_ID = s.Store_ID )
SELECT COUNT(*) FROM conference
SELECT COUNT(*) FROM conference
SELECT DISTINCT "Conference_Name" FROM "conference"
SELECT DISTINCT "Conference_Name" FROM "conference"
SELECT Conference_Name, Year, Location FROM conference
SELECT Conference_Name, Year, Location FROM conference
SELECT c.Conference_Name, COUNT(cp.Conference_ID) AS num_times FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_Name
SELECT Conference_Name, COUNT(*) AS occurrence_count FROM conference GROUP BY Conference_Name
SELECT Year, COUNT(*) AS num_conferences FROM conference GROUP BY Year
SELECT COUNT(*) FROM conference GROUP BY Year
SELECT Year, COUNT(*) AS num_conferences FROM conference GROUP BY Year ORDER BY num_conferences ASC LIMIT 1
SELECT Year FROM conference GROUP BY Year ORDER BY COUNT(*) ASC LIMIT 1
SELECT Location FROM conference GROUP BY Location HAVING COUNT(*) >= 2
SELECT DISTINCT c.Location FROM conference c GROUP BY c.Location HAVING COUNT(*) >= 2
SELECT Institution_Name, Location, Founded FROM institution
SELECT Institution_Name, Location, Founded FROM institution
SELECT COUNT(*) FROM institution WHERE Founded BETWEEN 1850 AND 1900
SELECT COUNT(*) FROM institution WHERE Founded BETWEEN 1850 AND 1900
SELECT Institution_Name, Location FROM institution ORDER BY Founded DESC LIMIT 1
SELECT Institution_Name, Location FROM institution ORDER BY Founded DESC LIMIT 1
SELECT i.Institution_Name, COUNT(s.staff_ID) AS staff_count FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800 GROUP BY i.Institution_ID, i.Institution_Name
SELECT i.Institution_ID, s.name FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800
SELECT i.Institution_Name FROM institution i WHERE i.Institution_ID NOT IN (SELECT DISTINCT staff.Institution_ID FROM staff)
SELECT i.Institution_Name FROM institution i WHERE i.Institution_ID NOT IN (SELECT DISTINCT staff.Institution_ID FROM staff)
SELECT s.name FROM staff s WHERE s.Age > (SELECT AVG(Age) FROM staff)
SELECT s.name FROM staff s WHERE s.Age > (SELECT AVG(Age) FROM staff)
SELECT MIN(Age) AS min_age, MAX(Age) AS max_age FROM staff WHERE Nationality = 'United States'
SELECT MAX(Age) AS max_age, MIN(Age) AS min_age FROM staff
SELECT DISTINCT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID WHERE s.Nationality = 'Canada'
SELECT DISTINCT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID WHERE s.Nationality = 'Canada'
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID AND cp1.role = 'speaker' JOIN conference_participation cp2 ON s.staff_ID = cp2.staff_ID AND cp2.role = 'sponsor' WHERE cp1.Conference_ID = cp2.Conference_ID
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID AND cp1.role = 'speaker' JOIN conference_participation cp2 ON s.staff_ID = cp2.staff_ID AND cp2.role = 'sponsor'
SELECT DISTINCT s1.name FROM conference_participation cp1 JOIN conference c1 ON cp1.Conference_ID = c1.Conference_ID JOIN staff s1 ON cp1.staff_ID = s1.staff_ID JOIN conference_participation cp2 ON cp1.staff_ID = cp2.staff_ID JOIN conference c2 ON cp2.Conference_ID = c2.Conference_ID WHERE c1.Conference_Name = 'ACL' AND c2.Conference_Name = 'Naccl'
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Conference_Name IN ('ACL', 'NACCL') GROUP BY s.staff_ID HAVING COUNT(DISTINCT c.Conference_Name) = 2
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS participant_count FROM conference c LEFT JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name, c.Year
SELECT c.Conference_ID, c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS number_of_participants FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID ORDER BY COUNT(*) DESC LIMIT 2
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID ORDER BY COUNT(*) DESC LIMIT 2
SELECT s.name, s.Nationality FROM staff s WHERE s.staff_ID NOT IN ( SELECT cp.staff_ID FROM conference_participation cp JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Conference_Name = 'ACL' )
SELECT s.name, s.Nationality FROM staff s LEFT JOIN conference_participation cp ON s.staff_ID = cp.staff_ID LEFT JOIN conference c ON cp.Conference_ID = c.Conference_ID AND c.Conference_Name = 'ACL' WHERE cp.Conference_ID IS NULL
SELECT i.Institution_Name, i.Location FROM institution i WHERE i.Institution_ID NOT IN ( SELECT sp.Institution_ID FROM conference_participation sp JOIN conference c ON sp.Conference_ID = c.Conference_ID WHERE c.Year = 2004 )
SELECT i.Institution_Name, i.Location FROM institution i WHERE i.Institution_ID NOT IN ( SELECT sp.Institution_ID FROM conference_participation sp JOIN conference c ON sp.Conference_ID = c.Conference_ID WHERE c.Year = 2004 )
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT p.pilot_name FROM PilotSkills p WHERE p.age < (SELECT AVG(age) FROM PilotSkills) ORDER BY p.age
SELECT p.pilot_name FROM PilotSkills p WHERE p.age < (SELECT AVG(age) FROM PilotSkills) ORDER BY p.age ASC
SELECT * FROM PilotSkills WHERE age < 30
SELECT * FROM PilotSkills WHERE age < 30
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND age < 35
SELECT pilot_name FROM PilotSkills WHERE age < 35 AND plane_name = 'Piper Cub'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT COUNT(DISTINCT location) FROM Hangar
SELECT COUNT(DISTINCT location) FROM Hangar
SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Jones' AND age = 32
SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Jones' AND age = 32
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT COUNT(*) FROM PilotSkills WHERE plane_name = 'B-52 Bomber' AND age < 35
SELECT COUNT(*) FROM PilotSkills JOIN Hangar ON PilotSkills.plane_name = Hangar.plane_name WHERE PilotSkills.plane_name = 'B-52 Bomber' AND PilotSkills.age < 35
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' ORDER BY age ASC LIMIT 1
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' ORDER BY age ASC LIMIT 1
SELECT plane_name FROM Hangar GROUP BY plane_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.plane_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name GROUP BY p.plane_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT plane_name FROM Hangar ORDER BY COUNT(*) ASC LIMIT 1
SELECT p.plane_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name GROUP BY p.plane_name ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM PilotSkills JOIN Hangar ON PilotSkills.plane_name = Hangar.plane_name WHERE Hangar.location = 'Chicago'
SELECT COUNT(*) FROM PilotSkills JOIN Hangar ON PilotSkills.plane_name = Hangar.plane_name WHERE Hangar.location = 'Chicago'
SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Smith' AND age = 41
SELECT p.plane_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.pilot_name = 'Smith' AND p.age = 41
SELECT COUNT(DISTINCT p.plane_name) FROM PilotSkills p
SELECT COUNT(DISTINCT plane_name) FROM PilotSkills
SELECT COUNT(*) FROM Hangar WHERE plane_name IN (SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Smith')
SELECT COUNT(*) FROM PilotSkills WHERE pilot_name = 'Smith'
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT pilot_name FROM PilotSkills WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM PilotSkills WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM PilotSkills ORDER BY age DESC
SELECT pilot_name FROM PilotSkills ORDER BY age DESC
SELECT h.location FROM Hangar h ORDER BY h.plane_name
SELECT location FROM Hangar ORDER BY plane_name
SELECT DISTINCT plane_name FROM PilotSkills ORDER BY plane_name
SELECT DISTINCT p.plane_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name ORDER BY p.plane_name
SELECT COUNT(*) FROM PilotSkills WHERE age > 40 OR age < 30
SELECT COUNT(*) FROM PilotSkills WHERE age > 40 OR age < 30
SELECT pilot_name, age FROM PilotSkills WHERE (plane_name = 'Piper Cub' AND age > 35) OR (plane_name = 'F-14 Fighter' AND age < 30)
SELECT pilot_name, age FROM PilotSkills WHERE (plane_name = 'Piper Cub' AND age > 35) OR (plane_name = 'F-14 Fighter' AND age < 30)
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND plane_name != 'B-52 Bomber'
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND pilot_name NOT IN (SELECT pilot_name FROM PilotSkills WHERE plane_name = 'B-52 Bomber')
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'B-52 Bomber') GROUP BY pilot_name HAVING COUNT(DISTINCT plane_name) = 2
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'B-52 Bomber') GROUP BY pilot_name HAVING COUNT(DISTINCT plane_name) = 2
SELECT AVG(age) AS average_age, MIN(age) AS smallest_age FROM PilotSkills
SELECT AVG(age) AS average_age, MIN(age) AS minimum_age FROM PilotSkills
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location IN ('Austin', 'Boston') AND p.pilot_name IN ( SELECT p2.pilot_name FROM PilotSkills p2 JOIN Hangar h2 ON p2.plane_name = h2.plane_name WHERE h2.location = 'Austin' INTERSECT SELECT p3.pilot_name FROM PilotSkills p3 JOIN Hangar h3 ON p3.plane_name = h3.plane_name WHERE h3.location = 'Boston' )
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location IN ('Austin', 'Boston')
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'F-14 Fighter')
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.plane_name IN ('Piper Cub', 'F-14 Fighter')
SELECT plane_name, AVG(age) AS average_age FROM PilotSkills GROUP BY plane_name
SELECT plane_name, AVG(age) AS average_age FROM PilotSkills GROUP BY plane_name
SELECT plane_name, COUNT(*) AS num_planes FROM Hangar GROUP BY plane_name
SELECT plane_name, COUNT(*) AS entry_count FROM PilotSkills GROUP BY plane_name
SELECT pilot_name, plane_name FROM PilotSkills ps INNER JOIN ( SELECT plane_name, MAX(age) as max_age FROM PilotSkills GROUP BY plane_name ) ranked ON ps.plane_name = ranked.plane_name AND ps.age = ranked.max_age ORDER BY plane_name
SELECT plane_name, pilot_name FROM PilotSkills ps JOIN ( SELECT plane_name, MAX(age) as max_age FROM PilotSkills GROUP BY plane_name ) oldest ON ps.plane_name = oldest.plane_name AND ps.age = oldest.max_age ORDER BY plane_name
SELECT pilot_name, plane_name FROM PilotSkills WHERE age = ( SELECT MAX(age) FROM PilotSkills WHERE plane_name = PilotSkills.plane_name ) GROUP BY plane_name
SELECT h.plane_name, p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age = ( SELECT MAX(age) FROM PilotSkills WHERE plane_name = p.plane_name )
SELECT pilot_name, MAX(age) AS max_age FROM PilotSkills GROUP BY pilot_name
SELECT pilot_name, MAX(age) AS max_age FROM PilotSkills GROUP BY pilot_name
SELECT location, COUNT(*) AS num_pilots, AVG(age) AS avg_age FROM PilotSkills JOIN Hangar ON PilotSkills.plane_name = Hangar.plane_name GROUP BY location
SELECT h.location, COUNT(ps.pilot_name) AS pilot_count, AVG(ps.age) AS average_age FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name GROUP BY h.location
SELECT COUNT(*) FROM ( SELECT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name GROUP BY p.plane_name HAVING AVG(p.age) < 35 )
SELECT plane_name, COUNT(*) AS pilot_count FROM PilotSkills GROUP BY plane_name HAVING AVG(age) < 35
SELECT h.location FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name WHERE ps.age = (SELECT MIN(age) FROM PilotSkills)
SELECT h.location FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name WHERE ps.age = (SELECT MIN(age) FROM PilotSkills)
SELECT p.pilot_name, p.age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location = 'Austin'
SELECT p.pilot_name, p.age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location = 'Austin'
SELECT DISTINCT p1.pilot_name FROM PilotSkills p1 WHERE p1.age > ( SELECT p2.age FROM PilotSkills p2 JOIN Hangar h ON p2.plane_name = h.plane_name WHERE h.plane_name = 'Piper Cub' ) ORDER BY p1.pilot_name
SELECT pilot_name FROM PilotSkills WHERE age > ( SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub' ) ORDER BY pilot_name
SELECT COUNT(*) FROM PilotSkills WHERE age < (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT COUNT(*) FROM PilotSkills WHERE age < (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT DISTINCT p.plane_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.plane_name LIKE '%Bomber%'
SELECT DISTINCT p.plane_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.plane_name LIKE '%Bomber%'
SELECT COUNT(*) FROM PilotSkills WHERE age > (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub')
SELECT COUNT(*) FROM PilotSkills WHERE age > (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub')
SELECT Name FROM district ORDER BY Area_km DESC LIMIT 1
SELECT Area_km, Government_website FROM district ORDER BY Population ASC LIMIT 1
SELECT d.Name, d.Population FROM district d WHERE d.Area_km > (SELECT AVG(Area_km) FROM district)
SELECT MAX(Area_km) AS biggest_area, AVG(Area_km) AS average_area FROM district
SELECT SUM(d.Population) AS total_population FROM district d JOIN ( SELECT Area_km, ROW_NUMBER() OVER (ORDER BY Area_km DESC) AS rn FROM district ) ranked ON d.Area_km = ranked.Area_km WHERE ranked.rn <= 3
SELECT d.District_ID, d.Name, d.Government_website FROM district d ORDER BY d.Population
SELECT d.Name FROM district d WHERE d.Government_website LIKE '%gov%'
SELECT d.District_ID, d.Name FROM district d WHERE d.Population > 4000 OR d.Area_km > 3000
SELECT s.Name, s.Speach_title FROM spokesman s
SELECT AVG(sp.Points) AS avg_points, AVG(sp.Age) AS avg_age FROM spokesman sp JOIN spokesman_district spd ON sp.Spokesman_ID = spd.Spokesman_ID WHERE spd.Rank_position = 1
SELECT s.Name, s.Points FROM spokesman s WHERE s.Age < 40
SELECT Name FROM spokesman ORDER BY Age DESC LIMIT 1
SELECT s.Name, s.Points FROM spokesman s WHERE s.Points < (SELECT AVG(Points) FROM spokesman)
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT s.Name FROM spokesman s JOIN spokesman_district sd ON s.Spokesman_ID = sd.Spokesman_ID WHERE sd.Start_year < '2004'
SELECT d.Name, COUNT(s.Spokesman_ID) AS num_spokesmen FROM district d LEFT JOIN spokesman_district sd ON d.District_ID = sd.District_ID LEFT JOIN spokesman s ON sd.Spokesman_ID = s.Spokesman_ID GROUP BY d.District_ID, d.Name
SELECT DISTINCT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID JOIN spokesman s ON sd.Spokesman_ID = s.Spokesman_ID WHERE s.Rank_position IN (1, 2) GROUP BY d.District_ID HAVING COUNT(DISTINCT s.Rank_position) = 2
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID HAVING COUNT(*) > 1
SELECT COUNT(*) FROM district WHERE District_ID NOT IN (SELECT DISTINCT Spokesman_ID FROM spokesman_district)
SELECT s.Name FROM spokesman s WHERE s.Spokesman_ID NOT IN (SELECT DISTINCT Spokesman_ID FROM spokesman_district)
SELECT SUM(d.Population) AS total_population, AVG(d.Population) AS average_population FROM district d INNER JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID
SELECT s.title FROM Sculptures s ORDER BY s.year DESC LIMIT 1
SELECT a.lname || ', ' || a.fname AS name FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID ORDER BY s.year DESC LIMIT 1
SELECT title, location FROM Paintings ORDER BY year ASC LIMIT 1
SELECT p.title, p.location FROM Paintings p ORDER BY p.year ASC LIMIT 1
SELECT a.lname, a.fname FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location = 'gallery 226'
SELECT a.lname || ', ' || a.fname AS name FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location = 'gallery 226'
SELECT title, location FROM Paintings
SELECT title, location FROM Paintings
SELECT title, location FROM Sculptures
SELECT title, location FROM Sculptures
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT fname, lname FROM Artists WHERE birthYear > 1850
SELECT fname, lname FROM Artists WHERE birthYear > 1850
SELECT a.fname, a.lname, s.year FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location != 'gallery 226'
SELECT a.fname, a.lname, s.year FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location != 'gallery 226'
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year < 1900
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year < 1900
SELECT DISTINCT a.birthYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year > 1920
SELECT DISTINCT a.birthYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year > 1920 ORDER BY a.birthYear
SELECT fname, lname FROM Artists ORDER BY deathYear - birthYear DESC LIMIT 1
SELECT a.fname || ' ' || a.lname AS full_name FROM Artists a ORDER BY COALESCE(a.deathYear, 9999) - COALESCE(a.birthYear, 0) DESC LIMIT 1
SELECT (deathYear - birthYear) AS age FROM Artists ORDER BY (deathYear - birthYear) ASC LIMIT 1
SELECT (deathYear - birthYear) AS age FROM Artists ORDER BY (deathYear - birthYear) ASC LIMIT 1
SELECT fname, birthYear, deathYear - birthYear AS age FROM Artists ORDER BY deathYear - birthYear DESC LIMIT 1
SELECT fname, birthYear + (COALESCE(deathYear, 2024) - birthYear) AS age FROM Artists ORDER BY (COALESCE(deathYear, 2024) - birthYear) DESC LIMIT 1
SELECT COUNT(*) FROM Paintings WHERE location = 'gallery 240'
SELECT COUNT(*) FROM Paintings WHERE location = 'gallery 240'
SELECT COUNT(*) FROM Paintings WHERE painterID = (SELECT artistID FROM Artists WHERE deathYear - birthYear = (SELECT MAX(deathYear - birthYear) FROM Artists))
SELECT COUNT(*) FROM Paintings WHERE painterID = (SELECT artistID FROM Artists WHERE deathYear - birthYear = (SELECT MAX(deathYear - birthYear) FROM Artists))
SELECT p.title, p.year FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.fname = 'Mary'
SELECT p.title, p.year FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.fname = 'Mary'
SELECT p.width_mm FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.birthYear < 1850
SELECT p.width_mm FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.birthYear < 1850
SELECT P.location, P.medium FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE A.fname = 'Pablo'
SELECT P.location, P.medium FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE A.fname = 'Pablo'
SELECT DISTINCT a.fname, a.lname FROM Artists a WHERE a.artistID IN ( SELECT painterID FROM Paintings ) AND a.artistID IN ( SELECT sculptorID FROM Sculptures )
SELECT DISTINCT a.fname || ' ' || a.lname AS full_name FROM Artists a WHERE a.artistID IN ( SELECT painterID FROM Paintings UNION SELECT sculptorID FROM Sculptures )
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.mediumOn = 'lithographic'
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium IN ('oil', 'lithographic') GROUP BY a.artistID HAVING COUNT(DISTINCT p.medium) = 2
SELECT a.birthYear FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.year = 1884 AND p.medium = 'canvas'
SELECT a.birthYear FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.year = 1884
SELECT DISTINCT a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.location = 'gallery 241'
SELECT a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.location = 'gallery 241'
SELECT medium, COUNT(*) AS work_count FROM Paintings GROUP BY medium UNION ALL SELECT medium, COUNT(*) AS work_count FROM Sculptures GROUP BY medium
SELECT medium, COUNT(*) AS work_count FROM ( SELECT medium, painterID FROM Paintings UNION ALL SELECT medium, sculptorID FROM Sculptures ) AS all_works GROUP BY medium
SELECT medium, AVG(height_mm) AS avg_height FROM Paintings GROUP BY medium
SELECT medium, AVG(height_mm) AS avg_height FROM Paintings GROUP BY medium
SELECT location, COUNT(*) AS num_paintings FROM Paintings WHERE year < 1900 GROUP BY location
SELECT COUNT(*) FROM Paintings WHERE year < 1900
SELECT P.title FROM Paintings P WHERE P.year > 1910 AND P.medium = 'oil'
SELECT a.fname, a.lname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.year > 1910
SELECT DISTINCT p.painterID FROM Paintings p WHERE p.medium = 'oil' AND p.location = 'gallery 240'
SELECT DISTINCT p.painterID FROM Paintings p WHERE p.medium = 'oil' AND p.location = 'gallery 240'
SELECT DISTINCT p1.title FROM Paintings p1 WHERE p1.height_mm > ( SELECT MIN(p2.height_mm) FROM Paintings p2 WHERE p2.medium = 'canvas' )
SELECT DISTINCT p1.title FROM Paintings p1 WHERE p1.height_mm > ( SELECT MIN(p2.height_mm) FROM Paintings p2 WHERE p2.medium = 'canvas' )
SELECT DISTINCT p1.paintingID FROM Paintings p1 WHERE p1.year < ( SELECT MIN(p2.year) FROM Paintings p2 WHERE p2.location = 'gallery 240' )
SELECT DISTINCT p1.paintingID FROM Paintings p1 WHERE p1.year < ( SELECT MIN(p2.year) FROM Paintings p2 WHERE p2.location = '240' )
SELECT paintingID FROM Paintings ORDER BY year ASC LIMIT 1
SELECT paintingID FROM Paintings ORDER BY year ASC LIMIT 1
SELECT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE LOWER(s.title) LIKE '%female%'
SELECT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE LOWER(s.title) LIKE '%female%'
SELECT DISTINCT P.title FROM Paintings P ORDER BY P.title ASC
SELECT DISTINCT title FROM Paintings ORDER BY title
SELECT DISTINCT p.title FROM Paintings p ORDER BY (p.height_mm + p.width_mm) ASC
SELECT DISTINCT p.title FROM Paintings p ORDER BY p.height_mm ASC
SELECT 'Painting' AS type, p.title FROM Paintings p WHERE p.year BETWEEN 1900 AND 1950 UNION SELECT 'Sculpture' AS type, s.title FROM Sculptures s WHERE s.year BETWEEN 1900 AND 1950
SELECT P.title AS painting_title, S.title AS sculpture_title FROM Paintings P FULL OUTER JOIN Sculptures S ON P.title = S.title WHERE (P.year BETWEEN 1900 AND 1950 OR S.year BETWEEN 1900 AND 1950) AND (P.title IS NOT NULL OR S.title IS NOT NULL)
SELECT P.title, S.title FROM Paintings P FULL OUTER JOIN Sculptures S ON P.painterID = S.sculptorID WHERE P.painterID = 222 OR S.sculptorID = 222
SELECT 'Painting' AS work_type, p.title FROM Paintings p WHERE p.painterID = 222 UNION ALL SELECT 'Sculpture' AS work_type, s.title FROM Sculptures s WHERE s.sculptorID = 222
SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID ORDER BY COUNT(*) DESC LIMIT 1
SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.fname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID GROUP BY a.artistID ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.fname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID GROUP BY a.artistID ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.title FROM Paintings p WHERE p.width_mm < 600 OR p.height_mm > 800
SELECT title FROM Paintings WHERE width_mm < 600 OR height_mm > 800
SELECT DISTINCT p.location FROM Paintings p WHERE p.year < 1885 OR p.year > 1930
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT DISTINCT location FROM Paintings WHERE mediumOn IN ('on panel', 'on canvas')
SELECT DISTINCT location FROM Paintings WHERE medium = 'on panels' OR medium = 'on canvas'
SELECT DISTINCT P.location FROM Paintings P WHERE P.year < 1885 OR P.year > 1930
SELECT DISTINCT P.location FROM Paintings P WHERE P.year < 1885 OR P.year > 1930
SELECT AVG(height_mm) AS avg_height, AVG(width_mm) AS avg_width FROM Paintings WHERE medium = 'oil' AND location = 'gallery 241'
SELECT AVG(height_mm) AS avg_height, AVG(width_mm) AS avg_width FROM Paintings WHERE medium = 'oil' AND location = 'gallery 241'
SELECT MAX(height_mm) AS max_height, paintingID FROM Paintings WHERE year < 1900
SELECT height_mm, paintingID FROM Paintings WHERE year < 1900 ORDER BY height_mm DESC LIMIT 1
SELECT year, MAX(height_mm) AS max_height, MAX(width_mm) AS max_width FROM Paintings GROUP BY year
SELECT year, MAX(height_mm) AS max_height, MAX(width_mm) AS max_width FROM Paintings GROUP BY year
SELECT a.lname, a.fname, AVG(p.height_mm) AS avg_height, AVG(p.width_mm) AS avg_width FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.lname, a.fname ORDER BY a.lname, a.fname
SELECT a.lname, a.fname, AVG(p.height_mm) AS avg_height, AVG(p.width_mm) AS avg_width FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.lname, a.fname ORDER BY a.lname, a.fname
SELECT a.fname, COUNT(p.paintingID) AS num_works FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID HAVING COUNT(p.paintingID) >= 2
SELECT a.fname, COUNT(p.paintingID) AS num_works FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.fname HAVING COUNT(p.paintingID) >= 2
SELECT a.deathYear FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID HAVING COUNT(*) <= 3
SELECT a.deathYear FROM Artists a WHERE a.artistID IN ( SELECT painterID FROM Paintings GROUP BY painterID HAVING COUNT(*) < 4 )
SELECT a.deathYear FROM Artists a WHERE a.artistID IN ( SELECT s.sculptorID FROM Sculptures s GROUP BY s.sculptorID ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT a.deathYear FROM Artists a WHERE a.artistID IN ( SELECT sc.sculptorID FROM Sculptures sc GROUP BY sc.sculptorID ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT paintingID, height_mm FROM Paintings WHERE location = 'gallery 240' ORDER BY width_mm DESC LIMIT 1
SELECT height_mm, paintingID FROM Paintings WHERE location = 'gallery 240' ORDER BY width_mm DESC LIMIT 1
SELECT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = 'gallery 240')
SELECT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = 'gallery 240')
SELECT p.paintingID FROM Paintings p WHERE p.height_mm > ALL ( SELECT p2.height_mm FROM Paintings p2 WHERE p2.year > 1900 )
SELECT p.paintingID FROM Paintings p WHERE p.height_mm > ( SELECT MAX(p2.height_mm) FROM Paintings p2 WHERE p2.year > 1900 )
SELECT artistID, lname, fname, COUNT(*) AS oil_count FROM Paintings WHERE medium = 'oil' GROUP BY painterID ORDER BY oil_count DESC LIMIT 3
SELECT a.lname, a.fname, COUNT(p.paintingID) AS oil_count FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' GROUP BY a.artistID ORDER BY oil_count DESC
SELECT paintingID, location, title FROM Paintings WHERE medium = 'oil' ORDER BY year
SELECT paintingID, location, title FROM Paintings WHERE medium = 'oil' ORDER BY year
SELECT year, location, title FROM Paintings WHERE height_mm > 1000 ORDER BY title
SELECT p.year, p.location, a.fname || ' ' || a.lname AS name FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.height_mm > 1000 ORDER BY name
SELECT a.fname, a.lname FROM Artists a WHERE a.artistID IN (SELECT painterID FROM Paintings) AND a.artistID NOT IN (SELECT sculptorID FROM Sculptures)
SELECT a.fname, a.lname FROM Artists a WHERE a.artistID IN (SELECT DISTINCT painterID FROM Paintings) AND a.artistID NOT IN (SELECT DISTINCT sculptorID FROM Sculptures)
SELECT DISTINCT p.location FROM Paintings p WHERE p.year < 1885 AND p.mediumOn IS NULL
SELECT P.location FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE P.year < 1885 AND P.medium != 'canvas'
SELECT COUNT(*) FROM race
SELECT COUNT(*) FROM "race"
SELECT Winning_driver, Winning_team FROM race ORDER BY Winning_team ASC
SELECT Winning_driver, Winning_team FROM race ORDER BY Winning_team
SELECT r."Winning_driver" FROM "race" r WHERE r."Pole_Position" != 'Junior Strous' AND r."Winning_driver" IS NOT NULL
SELECT r.Winning_driver FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE r.Winning_driver = d.Driver_Name AND r.Pole_Position != 'Junior Strous'
SELECT Constructor FROM driver ORDER BY Age ASC
SELECT DISTINCT Constructor, Age FROM driver ORDER BY Age ASC
SELECT DISTINCT Entrant FROM driver WHERE Age >= 20
SELECT DISTINCT Entrant FROM driver WHERE Age >= 20
SELECT MIN(Age) AS min_age, MAX(Age) AS max_age FROM driver
SELECT MAX(Age) AS max_age, MIN(Age) AS min_age FROM driver
SELECT COUNT(DISTINCT Engine) FROM driver WHERE Age > 30 OR Age < 20
SELECT COUNT(DISTINCT d.Engine) FROM driver d WHERE d.Age > 30 OR d.Age < 20
SELECT Driver_Name FROM driver ORDER BY Driver_Name DESC
SELECT Driver_Name FROM driver ORDER BY Driver_Name DESC
SELECT d."Driver_Name", r."Race_Name" FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID"
SELECT d."Driver_Name", r."Race_Name" FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID"
SELECT d."Driver_Name", COUNT(r."Road") AS "Number_of_Races" FROM "driver" d LEFT JOIN "race" r ON d."Driver_ID" = r."Driver_ID" GROUP BY d."Driver_Name"
SELECT Driver_Name, COUNT(*) AS race_count FROM driver GROUP BY Driver_Name
SELECT d.Age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(d.Age) AS average_age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT d."Driver_Name", d."Age" FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID" GROUP BY d."Driver_ID" HAVING COUNT(*) >= 2
SELECT Driver_Name, Age FROM driver WHERE Driver_ID IN (SELECT Driver_ID FROM race GROUP BY Driver_ID HAVING COUNT(*) >= 2)
SELECT DISTINCT r.Race_Name FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE d.Age >= 26
SELECT r.Race_Name FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE d.Age >= 26
SELECT Driver_Name FROM driver WHERE Constructor != 'Bugatti'
SELECT Driver_Name FROM driver WHERE Constructor != 'Bugatti'
SELECT Constructor, COUNT(DISTINCT Driver_ID) AS driver_count FROM driver GROUP BY Constructor
SELECT Constructor, COUNT(*) AS driver_count FROM driver GROUP BY Constructor
SELECT Engine, COUNT(*) AS count FROM driver GROUP BY Engine ORDER BY count DESC LIMIT 1
SELECT Engine, COUNT(*) AS count FROM driver GROUP BY Engine ORDER BY count DESC LIMIT 1
SELECT Engine FROM driver GROUP BY Engine HAVING COUNT(*) >= 2
SELECT Engine FROM driver GROUP BY Engine HAVING COUNT(*) >= 2
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT DISTINCT Driver_ID FROM race)
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race)
SELECT DISTINCT r.Constructor FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID WHERE d.Age < 20 OR d.Age > 30
SELECT DISTINCT r.Constructor FROM driver d1 JOIN driver d2 ON d1.Constructor = d2.Constructor JOIN race r1 ON d1.Driver_ID = r1.Driver_ID JOIN race r2 ON d2.Driver_ID = r2.Driver_ID WHERE d1.Age < 20 AND d2.Age > 30
SELECT Winning_team FROM race GROUP BY Winning_team HAVING COUNT(*) > 1
SELECT Winning_team, COUNT(*) AS wins FROM race GROUP BY Winning_team HAVING COUNT(*) > 1
SELECT DISTINCT d.Driver_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID WHERE r.Pole_Position IN ('James Hinchcliffe', 'Carl Skerlong')
SELECT DISTINCT d.Driver_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID WHERE r.Pole_Position = 'James Hinchcliffe' OR r.Pole_Position = 'Carl Skerlong'
SELECT DISTINCT d.Driver_Name FROM driver d WHERE d.Driver_Name != 'James Hinchcliffe' AND d.Driver_ID NOT IN ( SELECT r.Driver_ID FROM race r WHERE r.Pole_Position = 'James Hinchcliffe' )
SELECT DISTINCT d.Driver_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID WHERE r.Pole_Position != 'James Hinchcliffe'
SELECT COUNT(*) FROM languages
SELECT COUNT(*) FROM languages
SELECT l.name FROM languages l ORDER BY l.name ASC
SELECT l.name FROM languages l ORDER BY l.name
SELECT l.name FROM languages l WHERE l.name LIKE '%ish%'
SELECT l.name FROM languages l WHERE l.name LIKE '%ish%'
SELECT name FROM countries ORDER BY overall_score DESC
SELECT c.name FROM countries c ORDER BY c.overall_score DESC
SELECT AVG(overall_score) AS average_overall_score FROM countries
SELECT AVG(overall_score) FROM countries
SELECT MAX(health_score) AS max_health, MIN(health_score) AS min_health FROM countries WHERE name != 'Norway'
SELECT MAX(health_score) AS max_health, MIN(health_score) AS min_health FROM countries WHERE name != 'Norway'
SELECT COUNT(DISTINCT language_id) FROM official_languages
SELECT COUNT(DISTINCT language_id) FROM official_languages
SELECT name FROM countries ORDER BY education_score DESC
SELECT c.name FROM countries c ORDER BY c.education_score DESC
SELECT c.name FROM countries c ORDER BY c.politics_score DESC LIMIT 1
SELECT c.name FROM countries c ORDER BY c.politics_score DESC LIMIT 1
SELECT c.name AS country_name, l.name AS official_language FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id
SELECT c.name AS country_name, l.name AS language_name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id
SELECT l.name, COUNT(ol.country_id) AS num_countries FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name
SELECT l.name, COUNT(ol.country_id) AS country_count FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name HAVING COUNT(DISTINCT ol.country_id) >= 2
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name HAVING COUNT(DISTINCT ol.country_id) >= 2
SELECT AVG(c.overall_score) FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id WHERE l.name = 'English'
SELECT AVG(c.overall_score) FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id WHERE l.name = 'English'
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name ORDER BY COUNT(*) DESC LIMIT 3
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name ORDER BY COUNT(*) DESC LIMIT 3
SELECT l.name, AVG(c.overall_score) AS avg_score FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.name ORDER BY avg_score DESC
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.name ORDER BY AVG(c.overall_score) DESC
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id GROUP BY c.id, c.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id GROUP BY c.id, c.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT l.name FROM languages l WHERE l.id NOT IN (SELECT DISTINCT language_id FROM official_languages)
SELECT l.name FROM languages l WHERE l.id NOT IN (SELECT DISTINCT language_id FROM official_languages)
SELECT c.name FROM countries c WHERE c.id NOT IN (SELECT DISTINCT country_id FROM official_languages)
SELECT c.name FROM countries c WHERE c.id NOT IN (SELECT DISTINCT country_id FROM official_languages)
SELECT DISTINCT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c1 ON ol.country_id = c1.id JOIN official_languages ol2 ON l.id = ol2.language_id JOIN countries c2 ON ol2.country_id = c2.id WHERE c1.overall_score > 95 AND c2.overall_score < 90
SELECT DISTINCT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id WHERE c.overall_score > 95 AND c.overall_score < 90
SELECT DISTINCT country, town_city FROM Addresses
SELECT country, town_city FROM Addresses
SELECT DISTINCT p.property_name, a.county_state_province FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id
SELECT p.property_id, a.county_state_province FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id
SELECT feature_description FROM Features WHERE feature_name = 'rooftop'
SELECT feature_description FROM Features WHERE feature_name = 'rooftop'
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT MIN(CAST(room_count AS INTEGER)) AS min_rooms FROM Rooms
SELECT MIN(room_count) AS lowest_room_count FROM Rooms
SELECT COUNT(*) FROM Properties WHERE parking_lots = '1' OR garage_yn = '1'
SELECT COUNT(*) FROM Properties WHERE parking_lots = '1' OR garage_yn = '1'
SELECT DISTINCT u.age_category_code FROM Users u JOIN Ref_Age_Categories rac ON u.age_category_code = rac.age_category_code WHERE u.other_user_details LIKE '%Mother%'
SELECT DISTINCT age_category_description FROM Ref_Age_Categories WHERE age_category_code IN ( SELECT age_category_code FROM Users WHERE other_user_details LIKE '%Mother%' )
SELECT u.first_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id GROUP BY u.user_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT u.first_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id GROUP BY u.user_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(p.room_count) AS average_room_count FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'Garden'
SELECT AVG(p.room_count) AS average_rooms FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'Garden'
SELECT DISTINCT a.town_city FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'Swimming Pool'
SELECT DISTINCT a.town_city FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'Swimming Pool'
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price ASC LIMIT 1
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price ASC LIMIT 1
SELECT AVG(CAST(room_count AS REAL)) FROM Properties
SELECT AVG(CAST(room_count AS REAL)) AS average_rooms FROM Properties
SELECT COUNT(DISTINCT room_size) FROM Rooms
SELECT COUNT(DISTINCT room_size) FROM Rooms
SELECT user_id, search_string FROM User_Searches GROUP BY user_id HAVING COUNT(*) >= 2
SELECT user_id, search_seq FROM User_Searches GROUP BY user_id HAVING COUNT(*) >= 2
SELECT MAX(search_datetime) AS latest_search_time FROM User_Searches
SELECT MAX(search_datetime) AS most_recent_search_time FROM User_Searches
SELECT search_datetime, search_string FROM User_Searches ORDER BY search_string DESC
SELECT search_string, search_datetime FROM User_Searches ORDER BY search_string DESC
SELECT DISTINCT p.zip_postcode FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id WHERE u.user_id NOT IN ( SELECT user_id FROM Properties GROUP BY user_id HAVING COUNT(*) <= 2 )
SELECT DISTINCT p.zip_postcode FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id WHERE u.user_id NOT IN ( SELECT user_id FROM Properties GROUP BY user_id HAVING COUNT(*) > 2 )
SELECT u.user_category_code, u.user_id FROM Users u INNER JOIN User_Searches us ON u.user_id = us.user_id GROUP BY u.user_id HAVING COUNT(us.search_seq) = 1
SELECT user_id, user_category_code FROM Users WHERE user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) = 1 )
SELECT u.age_category_description FROM Users u JOIN Ref_Age_Categories rac ON u.age_category_code = rac.age_category_code JOIN User_Searches us ON u.user_id = us.user_id ORDER BY us.search_datetime ASC LIMIT 1
SELECT u.age_category_code FROM User_Searches us JOIN Users u ON us.user_id = u.user_id ORDER BY us.search_datetime ASC LIMIT 1
SELECT u.login_name FROM Users u JOIN Ref_Age_Categories rac ON u.age_category_code = rac.age_category_code WHERE rac.age_category_description = 'Senior Citizen' ORDER BY u.first_name
SELECT u.login_name FROM Users u JOIN Ref_Age_Categories rac ON u.age_category_code = rac.age_category_code WHERE rac.age_category_description = 'Senior Citizen' ORDER BY u.first_name
SELECT COUNT(*) FROM "User_Searches" JOIN "Users" ON "User_Searches"."user_id" = "Users"."user_id" WHERE "Users"."is_buyer" = 'true'
SELECT COUNT(*) FROM User_Searches JOIN Users ON User_Searches.user_id = Users.user_id WHERE Users.is_buyer = 'true'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT first_name, middle_name, last_name, login_name FROM Users WHERE is_seller = '1'
SELECT first_name, middle_name, last_name, login_name FROM Users WHERE is_seller = 'Y'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id JOIN Ref_Age_Categories ac ON u.age_category_code = ac.age_category_code WHERE ac.age_category_description = 'Senior Citizens'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Addresses a JOIN Users u ON a.address_id = u.user_address_id JOIN Ref_Age_Categories rac ON u.age_category_code = rac.age_category_code WHERE rac.age_category_description = 'Senior'
SELECT COUNT(*) FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id GROUP BY p.property_id HAVING COUNT(pf.feature_id) >= 2
SELECT COUNT(*) FROM (SELECT property_id FROM Property_Features GROUP BY property_id HAVING COUNT(feature_id) >= 2)
SELECT property_id, COUNT(*) AS photo_count FROM Property_Photos GROUP BY property_id
SELECT property_id, COUNT(*) AS photo_count FROM Property_Photos GROUP BY property_id
SELECT u.user_id, COUNT(pp.photo_seq) AS number_of_photos FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY u.user_id
SELECT u.user_id, COUNT(pp.photo_seq) AS photo_count FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY u.user_id
SELECT SUM(p.price_max) AS total_max_price FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id JOIN Ref_User_Categories ucat ON u.user_category_code = ucat.user_category_code WHERE ucat.user_category_description IN ('Single Mother', 'Student')
SELECT SUM(p.price_max) AS total_max_price FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id JOIN Ref_User_Categories ruc ON u.user_category_code = ruc.user_category_code WHERE ruc.user_category_description IN ('Single Mother', 'Student')
SELECT uph.datestamp, p.property_name FROM User_Property_History uph JOIN Properties p ON uph.property_id = p.property_id ORDER BY uph.datestamp
SELECT datestamp, property_name FROM User_Property_History JOIN Properties ON User_Property_History.property_id = Properties.property_id ORDER BY datestamp
SELECT property_type_code, property_type_description FROM Ref_Property_Types GROUP BY property_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT property_type_description, COUNT(*) AS count FROM Properties JOIN Ref_Property_Types ON Properties.property_type_code = Ref_Property_Types.property_type_code GROUP BY property_type_code, property_type_description ORDER BY count DESC LIMIT 1
SELECT age_category_description FROM Ref_Age_Categories WHERE age_category_code = 'Over 60'
SELECT age_category_description FROM Ref_Age_Categories WHERE age_category_description = 'Over 60'
SELECT room_size, COUNT(*) AS count FROM Rooms GROUP BY room_size
SELECT room_size, COUNT(*) AS room_count FROM Rooms GROUP BY room_size
SELECT a.country FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id WHERE u.first_name = 'Robbie'
SELECT a.country FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id WHERE u.first_name = 'Robbie'
SELECT u.first_name, u.middle_name, u.last_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Addresses a ON u.user_address_id = a.address_id WHERE p.property_address_id = a.address_id
SELECT u.first_name || ' ' || u.last_name AS full_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Addresses a ON p.property_address_id = a.address_id WHERE u.user_address_id = a.address_id
SELECT search_string FROM User_Searches WHERE user_id NOT IN (SELECT user_id FROM Properties)
SELECT DISTINCT us.search_string FROM User_Searches us JOIN Users u ON us.user_id = u.user_id LEFT JOIN Properties p ON u.user_id = p.owner_user_id WHERE p.property_id IS NULL
SELECT u.last_name, u.user_id FROM Users u WHERE u.user_id IN ( SELECT user_id FROM User_Property_History GROUP BY user_id HAVING COUNT(*) >= 2 ) AND u.user_id NOT IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) > 2 )
SELECT u.last_name, u.user_id FROM Users u INNER JOIN ( SELECT user_id, COUNT(*) AS search_count FROM User_Searches GROUP BY user_id HAVING COUNT(*) <= 2 ) s ON u.user_id = s.user_id INNER JOIN ( SELECT owner_user_id, COUNT(*) AS prop_count FROM Properties GROUP BY owner_user_id HAVING COUNT(*) >= 2 ) p ON u.user_id = p.owner_user_id
SELECT COUNT(*) FROM bike WHERE weight > 780
SELECT product_name, weight FROM bike ORDER BY price ASC
SELECT heat, name, nation FROM cyclist
SELECT MAX(weight) AS max_weight, MIN(weight) AS min_weight FROM bike
SELECT AVG(bike.price) FROM bike WHERE bike.material = 'Carbon CC'
SELECT name, result FROM cyclist WHERE nation != 'Russia'
SELECT DISTINCT c.id, b.product_name FROM bike b JOIN cyclists_own_bikes c ON b.id = c.bike_id WHERE c.purchase_year > 2015
SELECT b.id, b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id WHERE b.material = 'racing' GROUP BY b.id, b.product_name HAVING COUNT(cob.cyclist_id) >= 4
SELECT c.id, c.name FROM cyclist c JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id GROUP BY c.id, c.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id JOIN cyclist c ON cob.cyclist_id = c.id WHERE c.nation IN ('Russia', 'Great Britain')
SELECT COUNT(DISTINCT heat) FROM cyclist
SELECT COUNT(*) FROM cyclist WHERE id NOT IN (SELECT cyclist_id FROM cyclists_own_bikes WHERE purchase_year > 2015)
SELECT DISTINCT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id JOIN cyclist c ON cob.cyclist_id = c.id WHERE c.result < 421.558 AND b.product_name LIKE '%racing%'
SELECT b.product_name, b.price FROM bike b JOIN cyclists_own_bikes cob1 ON b.id = cob1.bike_id JOIN cyclist c1 ON cob1.cyclist_id = c1.id JOIN cyclists_own_bikes cob2 ON b.id = cob2.bike_id JOIN cyclist c2 ON cob2.cyclist_id = c2.id WHERE c1.name = 'Bradley Wiggins' AND c2.name = 'Antonio Tauler'
SELECT c.name, c.nation, c.result FROM cyclist c WHERE c.id NOT IN ( SELECT co.cyclist_id FROM cyclists_own_bikes co JOIN bike b ON co.bike_id = b.id WHERE b.material = 'racing' )
SELECT b.product_name FROM bike b WHERE b.material LIKE '%fiber%'
SELECT cyclist_id, COUNT(*) AS bike_count FROM cyclists_own_bikes GROUP BY cyclist_id ORDER BY cyclist_id
SELECT g.Food, g.Price FROM goods g WHERE g.Food = 'Cake' ORDER BY g.Price DESC LIMIT 1
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'cake' ORDER BY g.Price DESC LIMIT 1
SELECT g.Food, g.Flavor FROM goods g WHERE g.Food = 'Cookie' ORDER BY g.Price ASC LIMIT 1
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'Cookie' ORDER BY g.Price ASC LIMIT 1
SELECT Id FROM goods WHERE Flavor = 'apple'
SELECT Id FROM goods WHERE Flavor = 'apple'
SELECT Id FROM goods WHERE Price < 3
SELECT Id FROM goods WHERE Price < 3
SELECT DISTINCT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'cake' AND g.Flavor = 'lemon'
SELECT DISTINCT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'lemon' AND g.Food = 'cake'
SELECT g.Food, COUNT(DISTINCT c.Id) AS customer_count FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber JOIN customers c ON r.CustomerId = c.Id GROUP BY g.Food
SELECT g.Food, COUNT(DISTINCT c.Id) AS customer_count FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber JOIN customers c ON r.CustomerId = c.Id GROUP BY g.Food
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt WHERE i.Item IN ( SELECT g.Id FROM goods g WHERE g.Food = 'Bakery' ) GROUP BY c.Id HAVING COUNT(*) >= 15
SELECT CustomerId FROM receipts GROUP BY CustomerId HAVING COUNT(*) >= 15
SELECT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt WHERE i.Item = 'bakery' GROUP BY c.Id, c.LastName HAVING COUNT(*) > 10
SELECT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt WHERE i.Item = 'bakery' GROUP BY c.Id HAVING COUNT(*) > 10
SELECT COUNT(DISTINCT "Food") FROM "goods" WHERE "Food" = 'Cake'
SELECT COUNT(DISTINCT "Food") FROM "goods" WHERE "Food" LIKE '%cake%'
SELECT DISTINCT g.Flavor FROM goods g WHERE g.Food = 'Croissant'
SELECT Flavor FROM goods WHERE Food = 'croissant'
SELECT DISTINCT i.Item FROM items i JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId = 15
SELECT DISTINCT i.Item FROM items i JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId = 15
SELECT Food, AVG(Price) AS avg_price, MAX(Price) AS max_price, MIN(Price) AS min_price FROM goods GROUP BY Food
SELECT Food, AVG(CAST(Price AS REAL)) AS AvgPrice, MIN(Price) AS MinPrice, MAX(Price) AS MaxPrice FROM goods GROUP BY Food
SELECT r.ReceiptNumber FROM receipts r JOIN items i1 ON r.ReceiptNumber = i1.Receipt JOIN items i2 ON r.ReceiptNumber = i2.Receipt JOIN goods g1 ON i1.Item = g1.Id JOIN goods g2 ON i2.Item = g2.Id WHERE g1.Food = 'Cake' AND g2.Food = 'Cookie'
SELECT r.ReceiptNumber FROM receipts r JOIN items i1 ON r.ReceiptNumber = i1.Receipt JOIN items i2 ON r.ReceiptNumber = i2.Receipt JOIN goods g1 ON i1.Item = g1.Id JOIN goods g2 ON i2.Item = g2.Id WHERE g1.Food = 'Cake' AND g2.Food = 'Cookie'
SELECT r.ReceiptNumber FROM receipts r JOIN customers c ON r.CustomerId = c.Id JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE c.LastName = 'LOGAN' AND g.Food = 'Croissant'
SELECT r.ReceiptNumber FROM receipts r JOIN customers c ON r.CustomerId = c.Id JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE c.LastName = 'Logan' AND g.Food = 'Croissant'
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id ORDER BY g.Price DESC LIMIT 1
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id ORDER BY g.Price DESC LIMIT 1
SELECT g.Item FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id ORDER BY COUNT(*) ASC LIMIT 1
SELECT g.Item, COUNT(i.Receipt) AS PurchaseCount FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id ORDER BY PurchaseCount ASC LIMIT 1
SELECT Food, COUNT(*) AS count FROM goods GROUP BY Food
SELECT Food, COUNT(*) AS count FROM goods GROUP BY Food
SELECT g.Food, AVG(g.Price) AS AveragePrice FROM goods g GROUP BY g.Food
SELECT Food, AVG(CAST(Price AS REAL)) AS AveragePrice FROM goods GROUP BY Food
SELECT Id FROM goods WHERE Flavor = 'Apricot' AND Price < 5
SELECT Id FROM goods WHERE Flavor = 'Apricot' AND Price < 5
SELECT g.Flavor FROM goods g WHERE g.Food = 'Cake' AND g.Price > 10
SELECT g.Flavor FROM goods g WHERE g.Food = 'Cake' AND g.Price > 10
SELECT DISTINCT g.Id, g.Price FROM goods g WHERE g.Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT i.Item, g.Price FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT i.Item FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Price < (SELECT MIN(g2.Price) FROM goods g2 WHERE g2.Food = 'Tart')
SELECT DISTINCT g.Id FROM goods g WHERE g.Price < (SELECT MIN(g2.Price) FROM goods g2 WHERE g2.Flavor = 'Tart')
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT r.Date FROM receipts r JOIN customers c ON r.CustomerId = c.Id JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 15
SELECT r.Date FROM receipts r JOIN customers c ON r.CustomerId = c.Id JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 15
SELECT Id FROM goods WHERE Id LIKE '%APP%'
SELECT Id FROM goods WHERE Id LIKE '%APP%'
SELECT "Id", "Price" FROM "goods" WHERE "Id" = '70'
SELECT Id, Price FROM goods WHERE Id = '70'
SELECT LastName FROM customers ORDER BY LastName
SELECT LastName FROM customers ORDER BY LastName
SELECT DISTINCT "Id" FROM "goods" ORDER BY "Id"
SELECT DISTINCT "Id" FROM "goods" ORDER BY "Id"
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'pie' OR r.CustomerId = 12
SELECT r.ReceiptNumber FROM receipts r WHERE r.ReceiptNumber IN ( SELECT i.Receipt FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'pie' ) OR r.CustomerId = 12
SELECT r.ReceiptNumber, r.Date FROM receipts r WHERE r.Date = (SELECT MAX(Date) FROM receipts)
SELECT r.ReceiptNumber, r.Date FROM receipts r ORDER BY r.Date DESC LIMIT 1
SELECT r.* FROM receipts r WHERE r.Date = (SELECT MIN(Date) FROM receipts) OR EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE i.Receipt = r.ReceiptNumber AND g.Price > 10 )
SELECT DISTINCT r.ReceiptNumber FROM receipts r WHERE r.ReceiptNumber IN ( SELECT i.Receipt FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Price > 10 ) OR r.Date = ( SELECT MIN(Date) FROM receipts )
SELECT Id FROM goods WHERE Food IN ('Cookie', 'Cake') AND Price BETWEEN 3 AND 7
SELECT Id FROM goods WHERE Food IN ('Cookies', 'Cakes') AND Price BETWEEN 3 AND 7
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT AVG(g.Price) FROM goods g WHERE g.Flavor IN ('blackberry', 'blueberry')
SELECT AVG(g.Price) FROM goods g WHERE g.Flavor IN ('blackberry', 'blueberry')
SELECT MIN(g.Price) FROM goods g WHERE g.Flavor = 'cheese'
SELECT g.* FROM goods g WHERE g.Flavor = 'cheese' ORDER BY g.Price ASC LIMIT 1
SELECT Flavor, MAX(Price) AS HighestPrice, MIN(Price) AS LowestPrice, AVG(Price) AS AveragePrice FROM goods GROUP BY Flavor ORDER BY Flavor
SELECT Flavor, MAX(Price) AS MaxPrice, MIN(Price) AS MinPrice, AVG(Price) AS AvgPrice FROM goods GROUP BY Flavor ORDER BY Flavor
SELECT Food, MIN(Price) AS MinPrice, MAX(Price) AS MaxPrice FROM goods GROUP BY Food ORDER BY Food
SELECT MIN(g.Price) AS min_price, MAX(g.Price) AS max_price FROM goods g GROUP BY g.Food
SELECT Date, COUNT(*) AS receipt_count FROM receipts GROUP BY Date ORDER BY receipt_count DESC LIMIT 3
SELECT Date, COUNT(*) AS receipt_count FROM receipts GROUP BY Date ORDER BY receipt_count DESC LIMIT 3
SELECT c.LastName, c.FirstName, COUNT(r.ReceiptNumber) AS ShoppingFrequency FROM customers c JOIN receipts r ON c.Id = r.CustomerId GROUP BY c.Id ORDER BY ShoppingFrequency DESC LIMIT 1
SELECT r.CustomerId, COUNT(i.Receipt) AS num_purchases FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt GROUP BY r.CustomerId ORDER BY num_purchases DESC LIMIT 1
SELECT Date, COUNT(DISTINCT CustomerId) AS distinct_customers FROM receipts GROUP BY Date
SELECT Date, COUNT(*) AS customer_count FROM receipts GROUP BY Date
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'Tart'
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'Tart' AND g.Flavor = 'apple'
SELECT i.Item FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Food = 'Cookies' AND g.Price < (SELECT MIN(g2.Price) FROM goods g2 WHERE g2.Food = 'Croissant')
SELECT DISTINCT i.Item FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Food = 'cookies' AND g.Price < (SELECT MIN(g2.Price) FROM goods g2 WHERE g2.Food = 'croissant')
SELECT g.Id FROM goods g WHERE g.Food = 'Cake' AND g.Price >= (SELECT AVG(g2.Price) FROM goods g2 WHERE g2.Food = 'Tart')
SELECT DISTINCT i.Item FROM items i JOIN goods g ON i.Item = g.Id JOIN receipts r ON i.Receipt = r.ReceiptNumber JOIN customers c ON r.CustomerId = c.Id WHERE g.Food = 'Cake' AND g.Price >= (SELECT AVG(g2.Price) FROM goods g2 WHERE g2.Food = 'Tart')
SELECT g.Id FROM goods g WHERE g.Price > (SELECT AVG(Price) * 2 FROM goods)
SELECT g.Id FROM goods g WHERE g.Price > (SELECT AVG(g2.Price) * 2 FROM goods g2)
SELECT g.Id, g.Flavor, g.Food FROM goods g ORDER BY g.Price
SELECT g.Id, g.Flavor, g.Food FROM goods g ORDER BY g.Price
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'Cake' ORDER BY g.Flavor
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'Cake' ORDER BY g.Flavor
SELECT DISTINCT i.Item FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'chocolate' GROUP BY i.Item HAVING COUNT(*) <= 10
SELECT DISTINCT i.Item FROM items i JOIN goods g ON i.Item = g.Id JOIN receipts r ON i.Receipt = r.ReceiptNumber JOIN customers c ON r.CustomerId = c.Id WHERE g.Flavor = 'chocolate' GROUP BY i.Item HAVING COUNT(*) <= 10
SELECT DISTINCT g.Flavor FROM goods g WHERE g.Food = 'Cake' AND g.Flavor NOT IN (SELECT g2.Flavor FROM goods g2 WHERE g2.Food = 'Tart')
SELECT DISTINCT g.Flavor FROM goods g WHERE g.Food = 'Cake' AND g.Id NOT IN ( SELECT i.Item FROM items i JOIN receipts r ON i.Receipt = r.ReceiptNumber JOIN customers c ON r.CustomerId = c.Id WHERE i.Item IN ( SELECT g2.Id FROM goods g2 WHERE g2.Food = 'Tart' ) )
SELECT g.Food, COUNT(i.Ordinal) AS Popularity FROM goods g JOIN items i ON g.Id = i.Item WHERE g.Food IN ('Bread', 'Cake', 'Pastry') GROUP BY g.Food ORDER BY Popularity DESC LIMIT 3
SELECT g.Food, COUNT(i.Ordinal) AS PurchaseCount FROM items i JOIN goods g ON i.Item = g.Id GROUP BY g.Food ORDER BY PurchaseCount DESC LIMIT 3
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt GROUP BY c.Id HAVING SUM(i.Price) > 150
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt GROUP BY c.Id HAVING SUM(i.Price) > 150
SELECT c.Id FROM customers c JOIN ( SELECT g.Id, AVG(i.Price) AS avg_spending FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id HAVING AVG(i.Price) > 5 ) sub ON c.Id = ( SELECT r.CustomerId FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Id = sub.Id GROUP BY r.CustomerId HAVING COUNT(*) > 0 ) GROUP BY c.Id
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY c.Id, g.Id HAVING AVG(g.Price) > 5
SELECT r.Date FROM receipts r JOIN customers c ON r.CustomerId = c.Id WHERE c.LastName = 'Bakery' GROUP BY r.Date HAVING SUM(i.Price) > 100
SELECT r.Date FROM receipts r JOIN customers c ON r.CustomerId = c.Id JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'Bakery' GROUP BY r.Date HAVING SUM(g.Price) > 100
SELECT COUNT(*) FROM driver
SELECT COUNT(*) FROM driver
SELECT Make, COUNT(*) AS driver_count FROM driver WHERE Points > 150 GROUP BY Make
SELECT d.Make, COUNT(*) AS count FROM driver d WHERE d.Points > 150 GROUP BY d.Make
SELECT Make, AVG(Age) AS average_age FROM driver GROUP BY Make
SELECT d.Make, AVG(d.Age) AS average_age FROM driver d GROUP BY d.Make
SELECT AVG(Laps) FROM driver WHERE Age < 20
SELECT AVG(Laps) FROM driver WHERE Age < 20
SELECT Manager, Sponsor FROM team ORDER BY Car_Owner
SELECT Manager, Sponsor, Car_Owner FROM team ORDER BY Car_Owner
SELECT Make FROM team GROUP BY Make HAVING COUNT(*) > 1
SELECT Make FROM team GROUP BY Make HAVING COUNT(*) > 1
SELECT Make FROM team WHERE Car_Owner = 'Buddy Arrington'
SELECT Make FROM team WHERE Car_Owner = 'Buddy Arrington'
SELECT MAX(Points) AS max_points, MIN(Points) AS min_points FROM driver
SELECT MIN(Points) AS lowest_points, MAX(Points) AS highest_points FROM driver
SELECT COUNT(*) FROM driver WHERE CAST(Points AS REAL) < 150
SELECT COUNT(*) FROM driver WHERE CAST(Points AS INTEGER) < 150
SELECT Driver FROM driver ORDER BY Age ASC
SELECT Driver FROM driver ORDER BY Age ASC
SELECT d."Driver" FROM "driver" d ORDER BY d."Points" DESC
SELECT d.Driver, d.Points FROM driver d ORDER BY d.Points DESC
SELECT d."Driver", c."Country" FROM "driver" d JOIN "country" c ON d."Country" = c."Country_Id"
SELECT d."Driver", c."Country" FROM "driver" d JOIN "country" c ON d."Country" = c."Country_Id"
SELECT MAX(d.Points) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Capital = 'Dublin'
SELECT MAX(d.Points) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Capital = 'Dublin'
SELECT AVG(d.Age) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Official_native_language = 'English'
SELECT AVG(d.Age) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Official_native_language = 'English'
SELECT DISTINCT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country WHERE d.Points > 150
SELECT DISTINCT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country WHERE d.Points > 150
SELECT c.Capital FROM driver d JOIN country c ON d.Country = c.Country_Id ORDER BY d.Points DESC LIMIT 1
SELECT c.Capital FROM driver d JOIN country c ON d.Country = c.Country_Id ORDER BY d.Points DESC LIMIT 1
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make
SELECT Make FROM driver GROUP BY Make ORDER BY COUNT(*) DESC LIMIT 1
SELECT Make FROM driver GROUP BY Make ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.Make FROM driver d GROUP BY d.Make HAVING COUNT(*) >= 3
SELECT Make FROM driver GROUP BY Make HAVING COUNT(*) >= 3
SELECT Team FROM team WHERE Team_ID NOT IN (SELECT Team_ID FROM team_driver)
SELECT Team FROM team WHERE Team_ID NOT IN (SELECT DISTINCT Team_ID FROM team_driver)
SELECT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID WHERE t.Make IN ('Dodge', 'Chevrolet') GROUP BY c.Country HAVING COUNT(DISTINCT t.Make) = 2
SELECT DISTINCT c1.Country FROM country c1 JOIN driver d1 ON c1.Country_Id = d1.Country JOIN team_driver td1 ON d1.Driver_ID = td1.Driver_ID JOIN team t1 ON td1.Team_ID = t1.Team_ID JOIN driver d2 ON c1.Country_Id = d2.Country JOIN team_driver td2 ON d2.Driver_ID = td2.Driver_ID JOIN team t2 ON td2.Team_ID = t2.Team_ID WHERE t1.Make = 'Dodge' AND t2.Make = 'Chevrolet'
SELECT SUM(CAST(Points AS REAL)) AS total_points, AVG(CAST(Points AS REAL)) AS avg_points FROM driver
SELECT SUM(CAST(Points AS REAL)) AS total_points, AVG(CAST(Points AS REAL)) AS average_points FROM driver
SELECT c.Country FROM country c WHERE c.Country_Id NOT IN (SELECT DISTINCT d.Country FROM driver d)
SELECT c.Country FROM country c WHERE c.Country_Id NOT IN (SELECT DISTINCT d.Country FROM driver d)
SELECT T.Manager, T.Sponsor FROM team T JOIN team_driver TD ON T.Team_ID = TD.Team_ID GROUP BY T.Team_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT T.Manager, T.Sponsor FROM team T JOIN team_driver TD ON T.Team_ID = TD.Team_ID GROUP BY T.Team_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT T.Manager, T.Car_Owner FROM team T JOIN team_driver TD ON T.Team_ID = TD.Team_ID GROUP BY T.Team_ID HAVING COUNT(*) >= 2
SELECT t.Manager, t.Car_Owner FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID GROUP BY t.Team_ID HAVING COUNT(*) >= 2
SELECT COUNT(*) FROM institution
SELECT COUNT(*) FROM institution
SELECT Name FROM institution ORDER BY Name ASC
SELECT Name FROM institution ORDER BY Name
SELECT Name FROM institution ORDER BY Founded ASC
SELECT Name FROM institution ORDER BY Founded
SELECT City, Province FROM institution
SELECT City, Province FROM institution
SELECT MAX(Enrollment) AS max_enrollment, MIN(Enrollment) AS min_enrollment FROM institution
SELECT MAX(Enrollment) AS max_enrollment, MIN(Enrollment) AS min_enrollment FROM institution
SELECT Affiliation FROM institution WHERE City != 'Vancouver'
SELECT Affiliation FROM institution WHERE City != 'Vancouver'
SELECT i.Stadium FROM institution i ORDER BY i.Capacity DESC
SELECT i.Stadium FROM institution i ORDER BY i.Capacity DESC
SELECT i.Stadium FROM institution i JOIN ( SELECT Institution_ID, MAX(Enrollment) as max_enrollment FROM institution GROUP BY Institution_ID ) sub ON i.Institution_ID = sub.Institution_ID WHERE i.Enrollment = sub.max_enrollment
SELECT i.Stadium FROM institution i JOIN ( SELECT Institution_ID, Enrollment FROM institution ORDER BY Enrollment DESC LIMIT 1 ) sub ON i.Institution_ID = sub.Institution_ID
SELECT i.Name, c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT i.Name, c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY i.Enrollment ASC LIMIT 1
SELECT c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY i.Enrollment ASC LIMIT 1
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY c.Number_of_Championships DESC
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY c.Number_of_Championships DESC
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID GROUP BY i.Institution_ID HAVING COUNT(*) >= 1
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID GROUP BY i.Institution_ID HAVING COUNT(*) >= 1
SELECT SUM(c.Number_of_Championships) FROM Championship c JOIN institution i ON c.Institution_ID = i.Institution_ID WHERE i.Affiliation = 'public'
SELECT SUM(c.Number_of_Championships) FROM Championship c JOIN institution i ON c.Institution_ID = i.Institution_ID WHERE i.Affiliation = 'Public'
SELECT Affiliation, COUNT(*) AS Number_of_Institutions FROM institution GROUP BY Affiliation
SELECT Affiliation, COUNT(*) AS institution_count FROM institution GROUP BY Affiliation
SELECT Affiliation, COUNT(*) AS count FROM institution GROUP BY Affiliation ORDER BY count DESC LIMIT 1
SELECT Affiliation, COUNT(*) AS count FROM institution GROUP BY Affiliation ORDER BY count DESC LIMIT 1
SELECT YEAR FROM institution GROUP BY YEAR HAVING COUNT(*) > 1
SELECT Founded, COUNT(*) AS num_institutions FROM institution GROUP BY Founded HAVING COUNT(*) > 1
SELECT c.Nickname FROM Championship c JOIN institution i ON c.Institution_ID = i.Institution_ID ORDER BY i.Capacity DESC
SELECT c.Nickname FROM Championship c JOIN institution i ON c.Institution_ID = i.Institution_ID ORDER BY i.Capacity DESC
SELECT SUM(Enrollment) FROM institution WHERE City IN ('Vancouver', 'Calgary')
SELECT Enrollment FROM institution WHERE City IN ('Vancouver', 'Calgary')
SELECT DISTINCT p.Province FROM ( SELECT Province FROM institution WHERE Founded < 1920 ) AS p1 JOIN ( SELECT Province FROM institution WHERE Founded > 1950 ) AS p2 ON p1.Province = p2.Province
SELECT DISTINCT i.Province FROM institution i WHERE i.Founded < 1920 OR i.Founded > 1950
SELECT COUNT(DISTINCT Province) FROM institution
SELECT COUNT(DISTINCT Province) FROM institution
SELECT * FROM "Warehouses"
SELECT * FROM "Warehouses"
SELECT DISTINCT Contents FROM Boxes WHERE Warehouse IN (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT DISTINCT Contents FROM Boxes WHERE Warehouse IN (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT Contents FROM Boxes WHERE Value > 150
SELECT Contents FROM Boxes WHERE Value > 150
SELECT w.Code, AVG(b.Value) AS AverageValue FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, AVG(b.Value) AS AverageValue FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT AVG(Value) AS AverageValue, SUM(Value) AS TotalValue FROM Boxes
SELECT AVG(Value) AS AverageValue, SUM(Value) AS TotalValue FROM Boxes
SELECT AVG(Capacity) AS AverageCapacity, SUM(Capacity) AS TotalCapacity FROM Warehouses
SELECT AVG(Capacity) AS AverageCapacity, SUM(Capacity) AS TotalCapacity FROM Warehouses
SELECT Contents, AVG(Value) AS AvgValue, MAX(Value) AS MaxValue FROM Boxes GROUP BY Contents
SELECT Contents, AVG(Value) AS AverageValue, MAX(Value) AS MaxValue FROM Boxes GROUP BY Contents
SELECT Contents, SUM(Value) AS TotalValue FROM Boxes GROUP BY Contents ORDER BY TotalValue DESC LIMIT 1
SELECT Contents FROM Boxes ORDER BY Value DESC LIMIT 1
SELECT AVG("Value") FROM "Boxes"
SELECT AVG(B.Value) FROM Boxes B
SELECT DISTINCT Contents FROM Boxes
SELECT DISTINCT Contents FROM Boxes
SELECT COUNT(DISTINCT "Contents") FROM "Boxes"
SELECT COUNT(DISTINCT "Contents") FROM "Boxes"
SELECT DISTINCT Location FROM Warehouses
SELECT DISTINCT Location FROM Warehouses
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT SUM(b.Value) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT SUM(b.Value) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT DISTINCT b.Contents FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT DISTINCT b.Contents FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York') GROUP BY b.Contents HAVING COUNT(DISTINCT w.Location) = 2
SELECT DISTINCT Contents FROM Boxes WHERE Warehouse NOT IN (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT DISTINCT b.Contents FROM Boxes b WHERE b.Warehouse NOT IN ( SELECT Code FROM Warehouses WHERE Location = 'New York' )
SELECT Location FROM Warehouses WHERE Code IN (SELECT Warehouse FROM Boxes WHERE Contents = 'Rocks') AND Code NOT IN (SELECT Warehouse FROM Boxes WHERE Contents = 'Scissors')
SELECT w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents = 'Rocks' AND b.Code NOT IN (SELECT Code FROM Boxes WHERE Contents = 'Scissors')
SELECT DISTINCT w.Code, w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents IN ('Rocks', 'Scissors')
SELECT DISTINCT w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents IN ('Rocks', 'Scissors')
SELECT Location FROM Warehouses WHERE Code IN (SELECT Warehouse FROM Boxes WHERE Contents IN ('Rocks', 'Scissors'))
SELECT DISTINCT w.Location FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE b.Contents IN ('Rocks', 'Scissors')
SELECT Code, Contents FROM Boxes ORDER BY Value
SELECT b.Code, b.Contents FROM Boxes b ORDER BY b.Value
SELECT Code, Contents FROM Boxes ORDER BY Value ASC LIMIT 1
SELECT Code, Contents FROM Boxes ORDER BY Value ASC LIMIT 1
SELECT DISTINCT b.Contents FROM Boxes b WHERE b.Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT b.Contents FROM Boxes b WHERE b.Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT Contents FROM Boxes ORDER BY Contents
SELECT DISTINCT Contents FROM Boxes ORDER BY Contents
SELECT b.Code FROM Boxes b WHERE b.Value > ( SELECT MAX(b2.Value) FROM Boxes b2 WHERE b2.Contents = 'Rocks' )
SELECT b1.Code FROM Boxes b1 WHERE b1.Value > ( SELECT MAX(b2.Value) FROM Boxes b2 WHERE b2.Contents = 'Rocks' )
SELECT Code, Contents FROM Boxes WHERE Value > (SELECT MAX(Value) FROM Boxes WHERE Contents = 'Scissors')
SELECT b.Code, b.Contents FROM Boxes b WHERE b.Value > ( SELECT MIN(b2.Value) FROM Boxes b2 WHERE b2.Contents = 'Scissors' )
SELECT SUM(b.Value) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Capacity = (SELECT MAX(Capacity) FROM Warehouses)
SELECT SUM(b.Value) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Capacity = (SELECT MAX(Capacity) FROM Warehouses)
SELECT w.Code, AVG(b.Value) AS AverageValue FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code HAVING AVG(b.Value) > 150
SELECT w.Code, AVG(b.Value) AS avg_value FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code HAVING AVG(b.Value) > 150
SELECT Contents, SUM(Value) AS TotalValue, COUNT(*) AS NumberOfBoxes FROM Boxes GROUP BY Contents
SELECT Contents, SUM(Value) AS TotalValue, COUNT(*) AS NumberOfBoxes FROM Boxes GROUP BY Contents
SELECT Location, SUM(Capacity) AS TotalCapacity, AVG(Capacity) AS AvgCapacity, MAX(Capacity) AS MaxCapacity FROM Warehouses GROUP BY Location
SELECT Location, SUM(Capacity) AS Total_Capacity, AVG(Capacity) AS Avg_Capacity, MAX(Capacity) AS Max_Capacity FROM Warehouses GROUP BY Location
SELECT SUM(Capacity) FROM Warehouses
SELECT SUM(Capacity) FROM Warehouses
SELECT w.Location, MAX(b.Value) AS MaxValue FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code GROUP BY w.Location
SELECT w.Location, MAX(b.Value) AS MaxValue FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Location
SELECT w.Code, COUNT(b.Code) AS BoxCount FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, COUNT(b.Code) AS BoxCount FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT COUNT(DISTINCT w.Location) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE b.Contents = 'Rocks'
SELECT COUNT(DISTINCT b.Warehouse) FROM Boxes b WHERE b.Contents = 'Rocks'
SELECT b.Code, w.Location FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code
SELECT b.Code, w.Location FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'Chicago'
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'Chicago'
SELECT w.Code, COUNT(b.Code) AS BoxCount FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, COUNT(b.Code) AS BoxCount FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, COUNT(DISTINCT b.Contents) AS distinct_contents_count FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, COUNT(DISTINCT b.Contents) AS content_types FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT Code FROM Warehouses WHERE Capacity < (SELECT SUM(Value) FROM Boxes WHERE Boxes.Warehouse = Warehouses.Code)
SELECT w.Code FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code HAVING COUNT(b.Code) > w.Capacity
SELECT SUM(b.Value) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location != 'Chicago'
SELECT SUM(b.Value) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location != 'Chicago'
SELECT University_Name, City, State FROM university ORDER BY University_Name
SELECT University_Name, City, State FROM university ORDER BY University_Name
SELECT COUNT(*) FROM university WHERE State IN ('Illinois', 'Ohio')
SELECT COUNT(*) FROM university WHERE State IN ('Illinois', 'Ohio')
SELECT MAX(Enrollment) AS max_enrollment, AVG(Enrollment) AS avg_enrollment, MIN(Enrollment) AS min_enrollment FROM university
SELECT MAX(Enrollment) AS max_enrollment, AVG(Enrollment) AS avg_enrollment, MIN(Enrollment) AS min_enrollment FROM university
SELECT u.Team_Name FROM university u WHERE u.Enrollment > (SELECT AVG(Enrollment) FROM university)
SELECT u.Team_Name FROM university u JOIN ( SELECT AVG(Enrollment) AS avg_enrollment FROM university ) avg_stats ON u.Enrollment > avg_stats.avg_enrollment WHERE u.Team_Name IS NOT NULL
SELECT DISTINCT "Home_Conference" FROM "university"
SELECT DISTINCT "Home_Conference" FROM "university"
SELECT Home_Conference, COUNT(*) AS num_universities FROM university GROUP BY Home_Conference
SELECT Home_Conference, COUNT(*) AS university_count FROM university GROUP BY Home_Conference
SELECT State, COUNT(*) AS university_count FROM university GROUP BY State ORDER BY university_count DESC LIMIT 1
SELECT State, COUNT(*) AS university_count FROM university GROUP BY State ORDER BY university_count DESC LIMIT 1
SELECT DISTINCT Home_Conference FROM university WHERE Enrollment > 2000
SELECT Home_Conference FROM university GROUP BY Home_Conference HAVING AVG(Enrollment) > 2000
SELECT Home_Conference, SUM(Enrollment) AS Total_Enrollment FROM university GROUP BY Home_Conference ORDER BY Total_Enrollment ASC LIMIT 1
SELECT Home_Conference FROM university ORDER BY Enrollment ASC LIMIT 1
SELECT m.Major_Name, m.Major_Code FROM major m ORDER BY m.Major_Code
SELECT m.Major_Name, m.Major_Code FROM major m ORDER BY m.Major_Code
SELECT m.Major_Name, mr.Rank FROM major m JOIN major_ranking mr ON m.Major_ID = mr.Major_ID JOIN university u ON u.University_ID = mr.University_ID WHERE u.University_Name = 'Augustana College'
SELECT mr.Rank, m.Major_Name FROM major_ranking mr JOIN major m ON mr.Major_ID = m.Major_ID JOIN university u ON mr.University_ID = u.University_ID WHERE u.University_Name = 'Augustana College'
SELECT u."University_Name", u."City", u."State" FROM "university" u JOIN "major_ranking" mr ON u."University_ID" = mr."University_ID" JOIN "major" m ON mr."Major_ID" = m."Major_ID" WHERE m."Major_Name" = 'Accounting' AND mr."Rank" = 1
SELECT u."University_Name", u."City", u."State" FROM "university" u JOIN "major_ranking" mr ON u."University_ID" = mr."University_ID" JOIN "major" m ON mr."Major_ID" = m."Major_ID" WHERE m."Major_Name" = 'Accounting' AND mr."Rank" = 1
SELECT u."University_Name" FROM "university" u JOIN "major_ranking" mr ON u."University_ID" = mr."University_ID" WHERE mr."Rank" = 1 GROUP BY u."University_ID", u."University_Name" ORDER BY COUNT(*) DESC LIMIT 1
SELECT u."University_Name" FROM "university" u JOIN "major_ranking" mr ON u."University_ID" = mr."University_ID" WHERE mr."Rank" = 1 GROUP BY u."University_ID" ORDER BY COUNT(*) DESC LIMIT 1
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" LEFT JOIN "major_ranking" mr ON u."University_ID" = mr."University_ID" WHERE o."Rank" = 1 AND mr."Rank" IS NULL
SELECT u."University_Name" FROM "university" u WHERE u."University_ID" NOT IN ( SELECT mr."University_ID" FROM "major_ranking" mr WHERE mr."Rank" = 1 )
SELECT DISTINCT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name IN ('Accounting', 'Urban Education')
SELECT DISTINCT u.University_Name FROM university u JOIN major_ranking mr1 ON u.University_ID = mr1.University_ID JOIN major m1 ON mr1.Major_ID = m1.Major_ID JOIN major_ranking mr2 ON u.University_ID = mr2.University_ID JOIN major m2 ON mr2.Major_ID = m2.Major_ID WHERE m1.Major_Name = 'Accounting' AND m2.Major_Name = 'Urban Education'
SELECT u."University_Name", o."Rank" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" WHERE u."State" = 'Wisconsin'
SELECT u."University_Name", o."Rank" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" WHERE u."State" = 'Wisconsin'
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" ORDER BY o."Research_point" DESC LIMIT 1
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" ORDER BY o."Research_point" DESC LIMIT 1
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" ORDER BY o."Reputation_point" ASC
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" ORDER BY o."Reputation_point" ASC
SELECT u."University_Name" FROM "university" u JOIN "major_ranking" mr ON u."University_ID" = mr."University_ID" JOIN "major" m ON mr."Major_ID" = m."Major_ID" WHERE m."Major_Name" = 'Accounting' AND mr."Rank" <= 3
SELECT u."University_Name" FROM "university" u JOIN "major_ranking" mr ON u."University_ID" = mr."University_ID" JOIN "major" m ON mr."Major_ID" = m."Major_ID" WHERE m."Major_Name" = 'Accounting' AND mr."Rank" <= 3
SELECT SUM(u.Enrollment) FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Rank <= 5
SELECT SUM(u.Enrollment) FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Rank >= 5
SELECT u."University_Name", o."Citation_point" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" WHERE o."Reputation_point" >= 3 ORDER BY o."Reputation_point" DESC LIMIT 3
SELECT u."University_Name", o."Citation_point" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" ORDER BY o."Reputation_point" DESC LIMIT 3
SELECT State FROM university WHERE Enrollment < 3000 GROUP BY State HAVING COUNT(*) > 2
SELECT State FROM university WHERE Enrollment < 3000 GROUP BY State HAVING COUNT(*) > 2
SELECT Title FROM Movies WHERE Rating IS NULL
SELECT m.Title FROM Movies m WHERE m.Rating IS NULL
SELECT Title FROM Movies WHERE Rating = 'G'
SELECT m.Title FROM Movies m WHERE m.Rating = 'G'
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name = 'Odeon'
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name = 'Odeon'
SELECT m.Title, mt.Name FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT m.Title, mt.Name FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT COUNT(*) FROM Movies WHERE Rating = 'G'
SELECT COUNT(*) FROM Movies WHERE Rating = 'G'
SELECT COUNT(*) FROM MovieTheaters
SELECT COUNT(*) FROM MovieTheaters
SELECT COUNT(DISTINCT m.Code) FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT COUNT(DISTINCT m.Code) FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT COUNT(DISTINCT "MovieTheaters"."Code") FROM "MovieTheaters"
SELECT COUNT(DISTINCT "MovieTheaters"."Code") FROM "MovieTheaters"
SELECT Rating FROM Movies WHERE Title LIKE '%Citizen%'
SELECT Rating FROM Movies WHERE Title LIKE '%Citizen%'
SELECT DISTINCT mt.Name FROM MovieTheaters mt JOIN Movies m ON mt.Movie = m.Code WHERE m.Rating IN ('G', 'PG')
SELECT mt.Name FROM MovieTheaters mt JOIN Movies m ON mt.Movie = m.Code WHERE m.Rating IN ('G', 'PG')
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name IN ('Odeon', 'Imperial')
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name IN ('Odeon', 'Imperial')
SELECT m.Title FROM Movies m JOIN MovieTheaters mt1 ON m.Code = mt1.Movie JOIN MovieTheaters mt2 ON m.Code = mt2.Movie WHERE mt1.Name = 'Odeon' AND mt2.Name = 'Imperial'
SELECT m.Title FROM Movies m JOIN MovieTheaters mt1 ON m.Code = mt1.Movie JOIN MovieTheaters mt2 ON m.Code = mt2.Movie WHERE mt1.Name = 'Odeon' AND mt2.Name = 'Imperial'
SELECT m.Title FROM Movies m WHERE m.Code NOT IN ( SELECT mt.Movie FROM MovieTheaters mt WHERE mt.Name = 'Odeon' )
SELECT m.Title FROM Movies m WHERE m.Code NOT IN ( SELECT mt.Movie FROM MovieTheaters mt WHERE mt.Name = 'Odeon' )
SELECT Title FROM Movies ORDER BY Title
SELECT Title FROM Movies ORDER BY Title ASC
SELECT Title FROM Movies ORDER BY Rating
SELECT m.Title FROM Movies m ORDER BY m.Rating
SELECT mt.Name FROM MovieTheaters mt GROUP BY mt.Name ORDER BY COUNT(*) DESC LIMIT 1
SELECT mt.Name FROM MovieTheaters mt GROUP BY mt.Name ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie GROUP BY m.Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie GROUP BY m.Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT Rating, COUNT(*) AS Count FROM Movies GROUP BY Rating
SELECT Rating, COUNT(*) AS Count FROM Movies GROUP BY Rating
SELECT COUNT(*) FROM Movies WHERE Rating IS NOT NULL
SELECT COUNT(*) FROM Movies WHERE Rating IS NOT NULL
SELECT DISTINCT mt.Name FROM MovieTheaters mt WHERE mt.Movie IS NOT NULL
SELECT DISTINCT mt.Name FROM MovieTheaters mt WHERE mt.Movie IS NOT NULL
SELECT Name FROM MovieTheaters WHERE Movie IS NULL
SELECT Name FROM MovieTheaters WHERE Movie IS NULL
SELECT mt.Name FROM MovieTheaters mt JOIN Movies m ON mt.Movie = m.Code WHERE m.Rating = 'G'
SELECT mt.Name FROM MovieTheaters mt JOIN Movies m ON mt.Movie = m.Code WHERE m.Rating = 'G'
SELECT Title FROM Movies
SELECT Title FROM Movies
SELECT DISTINCT Rating FROM Movies
SELECT DISTINCT Rating FROM Movies
SELECT * FROM Movies WHERE Rating IS NULL
SELECT * FROM Movies WHERE Rating IS NULL
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters)
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters)
SELECT p.Recipient FROM Package p ORDER BY p.Weight DESC LIMIT 1
SELECT c.Name FROM Client c JOIN Package p ON c.AccountNumber = p.Recipient ORDER BY p.Weight DESC LIMIT 1
SELECT SUM(p.Weight) FROM Package p JOIN Client c ON p.Sender = c.AccountNumber WHERE c.Name = 'Leo Wong'
SELECT SUM(p.Weight) FROM Package p JOIN Client c ON p.Sender = c.AccountNumber WHERE c.Name = 'Leo Wong'
SELECT Position FROM Employee WHERE Name = 'Amy Wong'
SELECT Position FROM Employee WHERE Name = 'Amy Wong'
SELECT Salary, Position FROM Employee WHERE Name = 'Turanga Leela'
SELECT Salary, Position FROM Employee WHERE Name = 'Turanga Leela'
SELECT AVG(Salary) FROM Employee WHERE Position = 'Intern'
SELECT AVG(Salary) FROM Employee WHERE Position = 'Intern'
SELECT Level FROM Has_Clearance WHERE Employee IN (SELECT EmployeeID FROM Employee WHERE Position = 'Physician')
SELECT h.Level FROM Has_Clearance h JOIN Employee e ON h.Employee = e.EmployeeID WHERE e.Position = 'physician'
SELECT P.PackageNumber FROM Package P JOIN Client C ON P.Sender = C.AccountNumber WHERE C.Name = 'Leo Wong'
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT P.PackageNumber FROM Package P JOIN Client C ON P.Recipient = C.AccountNumber WHERE C.Name = 'Leo Wong'
SELECT P.PackageNumber FROM Package P JOIN Client C ON P.Recipient = C.AccountNumber WHERE C.Name = 'Leo Wong'
SELECT * FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong') OR Recipient = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT DISTINCT p.PackageNumber FROM Package p JOIN Client c ON p.Sender = c.AccountNumber OR p.Recipient = c.AccountNumber WHERE c.Name = 'Leo Wong'
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT AccountNumber FROM Client WHERE Name = 'Ogden Wernstrom') AND Recipient = (SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong')
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Ogden Wernstrom') AND Recipient = (SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong')
SELECT P.Contents FROM Package P JOIN Client S ON P.Sender = S.AccountNumber WHERE S.Name = 'John Zoidfarb'
SELECT P.Contents FROM Package P JOIN Client S ON P.Sender = S.AccountNumber JOIN Employee E ON S.AccountNumber = E.EmployeeID WHERE E.Name = 'John Zoidfarb'
SELECT P.PackageNumber, P.Weight FROM Package P JOIN Client C ON P.Sender = C.AccountNumber WHERE C.Name LIKE '%John%' ORDER BY P.Weight DESC LIMIT 1
SELECT P.PackageNumber, P.Weight FROM Package P JOIN Client C ON P.Sender = C.AccountNumber WHERE C.Name LIKE 'John%' ORDER BY P.Weight DESC LIMIT 1
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT c.Name, COUNT(p.Shipment) AS num_packages FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber ORDER BY num_packages DESC LIMIT 1
SELECT c.Name, COUNT(p.Shipment) AS TotalPackages FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber ORDER BY TotalPackages DESC LIMIT 1
SELECT c.Name, COUNT(p.Shipment) AS num_packages FROM Client c LEFT JOIN Package p ON c.AccountNumber = p.Recipient GROUP BY c.AccountNumber ORDER BY num_packages ASC LIMIT 1
SELECT COUNT(*) AS Smallest_Number, c.Name AS By_Whom FROM Package p JOIN Client c ON p.Recipient = c.AccountNumber GROUP BY c.Name ORDER BY Smallest_Number LIMIT 1
SELECT c.Name FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber HAVING COUNT(*) > 1
SELECT DISTINCT c.Name FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber HAVING COUNT(*) > 1
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT Name, Coordinates FROM Planet ORDER BY Name
SELECT Name, Coordinates FROM Planet ORDER BY Name
SELECT ShipmentID FROM Shipment WHERE Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Phillip J. Fry')
SELECT ShipmentID FROM Shipment WHERE Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Phillip J Fry')
SELECT Date FROM Shipment
SELECT Date FROM Shipment
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars')
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars')
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') AND Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') AND Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT DISTINCT s.ShipmentID FROM Shipment s JOIN Planet p ON s.Planet = p.PlanetID JOIN Employee e ON s.Manager = e.EmployeeID WHERE p.Name = 'Mars' OR e.Name = 'Turanga Leela'
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') AND Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT p.Name, COUNT(s.ShipmentID) AS TotalShipments FROM Planet p LEFT JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name
SELECT p.Name, COUNT(s.ShipmentID) AS ShipmentCount FROM Planet p LEFT JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name
SELECT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID ORDER BY COUNT(*) DESC LIMIT 1
SELECT e.Name, COUNT(s.ShipmentID) AS NumberOfShipments FROM Employee e JOIN Shipment s ON e.EmployeeID = s.Manager GROUP BY e.EmployeeID, e.Name
SELECT COUNT(*) AS Number_of_Shipments, e.Name AS Manager_Name FROM Shipment s JOIN Employee e ON s.Manager = e.EmployeeID GROUP BY e.Name
SELECT SUM(p.Weight) FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID WHERE pl.Name = 'Mars'
SELECT SUM(p.Weight) FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID WHERE pl.Name = 'Mars'
SELECT p.Name, SUM(pkg.Weight) AS TotalWeight FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pkg ON s.ShipmentID = pkg.Shipment GROUP BY p.Name
SELECT p.Name, SUM(pkg.Weight) AS TotalWeight FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pkg ON s.ShipmentID = pkg.Shipment GROUP BY p.Name
SELECT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pk ON s.ShipmentID = pk.Shipment GROUP BY p.PlanetID HAVING SUM(pk.Weight) > 30
SELECT DISTINCT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pk ON s.ShipmentID = pk.Shipment WHERE pk.Weight > 30 GROUP BY p.PlanetID HAVING SUM(pk.Weight) > 30
SELECT P.PackageNumber FROM Package P JOIN Shipment S ON P.Shipment = S.ShipmentID JOIN Planet Pl ON S.Planet = Pl.PlanetID JOIN Employee E ON S.Manager = E.EmployeeID WHERE Pl.Name = 'Omicron Persei 8' AND E.Name = 'Zapp Brannigan'
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Zapp Brannigan') AND Shipment IN (SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Omicron Persei 8'))
SELECT P.PackageNumber FROM Package P JOIN Shipment S ON P.Shipment = S.ShipmentID JOIN Planet Pl ON S.Planet = Pl.PlanetID WHERE Pl.Name = 'Omicron Persei 8' OR P.Sender IN (SELECT EmployeeID FROM Employee WHERE Name = 'Zapp Brannigan')
SELECT COUNT(*) FROM ( SELECT COUNT(*) AS cnt FROM Package p1 JOIN Shipment s ON p1.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID WHERE pl.Name = 'Omicron Persei 8' UNION SELECT COUNT(*) AS cnt FROM Package p2 JOIN Client c ON p2.Sender = c.AccountNumber WHERE c.Name = 'Zapp Brannigan' )
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT e.Name FROM Employee e WHERE e.EmployeeID NOT IN ( SELECT h.Employee FROM Has_Clearance h JOIN Planet p ON h.Planet = p.PlanetID WHERE p.Name = 'Mars' )
SELECT e.Name FROM Employee e WHERE e.EmployeeID NOT IN ( SELECT h.Employee FROM Has_Clearance h JOIN Planet p ON h.Planet = p.PlanetID WHERE p.Name = 'Mars' )
SELECT e.Name FROM Employee e JOIN Has_Clearance hc ON e.EmployeeID = hc.Employee JOIN Planet p ON hc.Planet = p.PlanetID WHERE p.Name = 'Omega III'
SELECT e.Name FROM Employee e JOIN Has_Clearance hc ON e.EmployeeID = hc.Employee JOIN Planet p ON hc.Planet = p.PlanetID WHERE p.Name = 'Omega III'
SELECT p.Name FROM Planet p INNER JOIN Has_Clearance hc ON p.PlanetID = hc.Planet GROUP BY p.PlanetID HAVING COUNT(*) = 1
SELECT DISTINCT p.Name FROM Planet p JOIN Has_Clearance hc ON p.PlanetID = hc.Planet JOIN Employee e ON hc.Employee = e.EmployeeID GROUP BY p.PlanetID HAVING COUNT(*) = 1
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT COUNT(*) FROM Employee WHERE EmployeeID NOT IN (SELECT Employee FROM Has_Clearance WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars'))
SELECT COUNT(*) FROM Employee WHERE EmployeeID NOT IN (SELECT Employee FROM Has_Clearance WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars'))
SELECT COUNT(*) FROM game
SELECT COUNT(*) FROM game
SELECT g.Title, g.Developers FROM game g ORDER BY g.Units_sold_Millions DESC
SELECT g.Title, g.Developers FROM game g ORDER BY g.Units_sold_Millions DESC
SELECT AVG(g.Units_sold_Millions) FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE g.Developers != 'Nintendo'
SELECT AVG(Units_sold_Millions) FROM game WHERE Developers != 'Nintendo'
SELECT Platform_name, Market_district FROM platform
SELECT Platform_name, Market_district FROM platform
SELECT Platform_name, Platform_ID FROM platform WHERE Download_rank = 1
SELECT Platform_name, Platform_ID FROM platform WHERE Download_rank = 1
SELECT MAX(Rank_of_the_year) AS max_rank, MIN(Rank_of_the_year) AS min_rank FROM player
SELECT MAX(Rank_of_the_year) AS max_rank, MIN(Rank_of_the_year) AS min_rank FROM player
SELECT COUNT(*) FROM player WHERE Rank_of_the_year < 3
SELECT COUNT(*) FROM player WHERE Rank_of_the_year <= 3
SELECT Player_name FROM player ORDER BY Player_name ASC
SELECT Player_name FROM player ORDER BY Player_name
SELECT Player_name, College FROM player ORDER BY Rank_of_the_year DESC
SELECT Player_name, College FROM player ORDER BY Rank_of_the_year DESC
SELECT p.Player_name, p.Rank_of_the_year FROM player p JOIN game_player gp ON p.Player_ID = gp.Player_ID JOIN game g ON gp.Game_ID = g.Game_ID WHERE g.Title = 'Super Mario World'
SELECT p.Player_name, p.Rank_of_the_year FROM player p JOIN game_player gp ON p.Player_ID = gp.Player_ID JOIN game g ON gp.Game_ID = g.Game_ID WHERE g.Title = 'Super Mario World'
SELECT DISTINCT g.Developers FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn'
SELECT DISTINCT g.Developers FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn'
SELECT AVG(g.Units_sold_Millions) FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard'
SELECT AVG(g.Units_sold_Millions) FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard'
SELECT g.Title, p.Platform_name FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID
SELECT g.Title, p.Platform_name FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID
SELECT g.Title FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT g.Title FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT Franchise, COUNT(*) AS num_games FROM game GROUP BY Franchise
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise
SELECT Franchise FROM game GROUP BY Franchise ORDER BY COUNT(*) DESC LIMIT 1
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise ORDER BY game_count DESC LIMIT 1
SELECT DISTINCT g1.Franchise FROM game g1 JOIN game g2 ON g1.Franchise = g2.Franchise AND g1.Game_ID < g2.Game_ID
SELECT DISTINCT g.Franchise FROM game g GROUP BY g.Franchise HAVING COUNT(*) >= 2
SELECT Player_name FROM player WHERE Player_ID NOT IN (SELECT Player_ID FROM game_player)
SELECT p."Player_name" FROM "player" p LEFT JOIN "game_player" gp ON p."Player_ID" = gp."Player_ID" WHERE gp."Game_ID" IS NULL
SELECT DISTINCT g.Title FROM game g JOIN game_player gp1 ON g.Game_ID = gp1.Game_ID JOIN player p1 ON gp1.Player_ID = p1.Player_ID JOIN game_player gp2 ON g.Game_ID = gp2.Game_ID JOIN player p2 ON gp2.Player_ID = p2.Player_ID WHERE p1.College = 'Oklahoma' AND p2.College = 'Auburn'
SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College IN ('Oklahoma', 'Auburn')
SELECT DISTINCT Franchise FROM game
SELECT DISTINCT Franchise FROM game
SELECT g.Title FROM game g WHERE g.Game_ID NOT IN ( SELECT gp.Game_ID FROM game_player gp JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard' )
SELECT g.Title FROM game g WHERE g.Game_ID NOT IN ( SELECT gp.Game_ID FROM game_player gp JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard' )
SELECT Name FROM press ORDER BY Year_Profits_billion DESC
SELECT Name FROM press ORDER BY Year_Profits_billion DESC
SELECT Name FROM press WHERE Year_Profits_billion > 15 OR Month_Profits_billion > 1
SELECT Name FROM press WHERE Year_Profits_billion > 15 OR Month_Profits_billion > 1
SELECT AVG(Month_Profits_billion) AS avg_profit, MAX(Year_Profits_billion) AS max_profit FROM press
SELECT Press_ID, AVG(Month_Profits_billion) AS avg_yearly_profit, MAX(Month_Profits_billion) AS max_yearly_profit FROM press GROUP BY Press_ID
SELECT p.Name FROM press p ORDER BY p.Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion LIMIT 1 UNION ALL SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1 UNION SELECT Name FROM press ORDER BY Month_Profits_billion ASC LIMIT 1
SELECT COUNT(*) FROM author WHERE Age < 30
SELECT COUNT(*) FROM author WHERE Age < 30
SELECT Gender, AVG(Age) AS Average_Age FROM author GROUP BY Gender
SELECT Gender, AVG(Age) AS Average_Age FROM author GROUP BY Gender
SELECT Gender, COUNT(*) AS author_count FROM author WHERE Age > 30 GROUP BY Gender
SELECT Gender, COUNT(*) AS author_count FROM author WHERE Age > 30 GROUP BY Gender
SELECT Title FROM book ORDER BY Release_date DESC
SELECT Title FROM book ORDER BY Release_date DESC
SELECT Book_Series, COUNT(*) AS num_books FROM book GROUP BY Book_Series
SELECT Book_Series, COUNT(*) AS count FROM book GROUP BY Book_Series
SELECT b.Title, b.Release_date FROM book b ORDER BY b.Sale_Amount DESC LIMIT 5
SELECT Title, Release_date FROM book ORDER BY Sale_Amount DESC LIMIT 5
SELECT DISTINCT b.Book_Series FROM book b WHERE b.Sale_Amount > 1000 AND b.Sale_Amount < 500
SELECT DISTINCT b.Book_Series FROM book b WHERE b.Sale_Amount > 1000 OR b.Sale_Amount < 500
SELECT DISTINCT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_Series IN ('MM', 'LT') GROUP BY a.Author_ID HAVING COUNT(DISTINCT b.Book_Series) = 2
SELECT DISTINCT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_Series IN ('MM', 'LT') GROUP BY a.Author_ID HAVING COUNT(DISTINCT b.Book_Series) = 2
SELECT Name, Age FROM author WHERE Author_ID NOT IN (SELECT DISTINCT Author_ID FROM book)
SELECT Name FROM author WHERE Author_ID NOT IN (SELECT DISTINCT Author_ID FROM book)
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID HAVING COUNT(*) > 1
SELECT a.Name FROM author a INNER JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID HAVING COUNT(*) > 1
SELECT b.Title, a.Name AS Author_Name, p.Name AS Publisher_Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY CAST(b.Sale_Amount AS REAL) DESC LIMIT 3
SELECT b.Title, a.Name AS Author_Name, p.Name AS Press_Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY CAST(b.Sale_Amount AS REAL) DESC LIMIT 3
SELECT p.Name, SUM(CAST(b.Sale_Amount AS REAL)) AS Total_Sale_Amount FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Name
SELECT p.Name, SUM(CAST(b.Sale_Amount AS REAL)) AS Total_Sale_Amount FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Name
SELECT p.Name, COUNT(b.Book_ID) AS num_books FROM press p JOIN book b ON p.Press_ID = b.Press_ID WHERE b.Sale_Amount > 1000 GROUP BY p.Press_ID, p.Name
SELECT p.Name, COUNT(b.Book_ID) AS book_count FROM press p JOIN book b ON p.Press_ID = b.Press_ID WHERE b.Sale_Amount > 1000 GROUP BY p.Press_ID, p.Name
SELECT a.Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID ORDER BY b.Sale_Amount DESC LIMIT 1
SELECT a.Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID ORDER BY b.Sale_Amount DESC LIMIT 1
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.Name FROM author a WHERE a.Author_ID NOT IN ( SELECT b.Author_ID FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE p.Name = 'Accor' )
SELECT a.Name FROM author a WHERE a.Author_ID NOT IN ( SELECT b.Author_ID FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE p.Name = 'Accor' )
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID HAVING COUNT(*) > 2
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN ( SELECT Press_ID, COUNT(*) AS book_count FROM book GROUP BY Press_ID HAVING COUNT(*) > 2 ) b ON p.Press_ID = b.Press_ID
SELECT COUNT(*) FROM Authors
SELECT author_name FROM Authors
SELECT author_name, other_details FROM Authors
SELECT other_details FROM Authors WHERE author_name = 'Addison Denesik'
SELECT COUNT(*) FROM Documents
SELECT author_name FROM Documents WHERE document_id = 4
SELECT author_name FROM Documents WHERE document_name = 'Travel to Brazil'
SELECT COUNT(*) FROM Documents WHERE author_name = 'Era Kerluke'
SELECT document_name, document_description FROM Documents
SELECT d.document_id, d.document_name FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE a.author_name = 'Bianka Cummings'
SELECT author_name, other_details FROM Documents WHERE document_name = 'Travel to China'
SELECT author_name, COUNT(*) AS document_count FROM Documents GROUP BY author_name
SELECT a.author_name FROM Authors a JOIN Documents d ON a.author_name = d.author_name GROUP BY a.author_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT author_name FROM Authors WHERE author_name IN ( SELECT author_name FROM Documents GROUP BY author_name HAVING COUNT(*) >= 2 )
SELECT COUNT(*) FROM Business_Processes
SELECT next_process_id, process_name, process_description FROM Business_Processes WHERE process_id = 9
SELECT process_name FROM Business_Processes WHERE process_id = (SELECT next_process_id FROM Business_Processes WHERE process_id = 9)
SELECT COUNT(*) FROM Process_Outcomes
SELECT process_outcome_code, process_outcome_description FROM Process_Outcomes
SELECT process_outcome_description FROM Process_Outcomes WHERE process_outcome_code = 'working'
SELECT COUNT(*) FROM Process_Status
SELECT process_status_code, process_status_description FROM Process_Status
SELECT process_status_description FROM Process_Status WHERE process_status_code = 'ct'
SELECT COUNT(*) FROM Staff
SELECT staff_id, staff_details FROM Staff
SELECT staff_details FROM Staff WHERE staff_id = 100
SELECT COUNT(*) FROM "Ref_Staff_Roles"
SELECT staff_role_code, staff_role_description FROM Ref_Staff_Roles
SELECT staff_role_description FROM Ref_Staff_Roles WHERE staff_role_code = 'HR'
SELECT COUNT(*) FROM Documents d JOIN Documents_Processes dp ON d.document_id = dp.document_id
SELECT DISTINCT dp.process_id FROM Documents_Processes dp JOIN Documents d ON dp.document_id = d.document_id
SELECT document_id FROM Documents WHERE document_id NOT IN (SELECT document_id FROM Documents_Processes)
SELECT process_id FROM Business_Processes WHERE process_id NOT IN (SELECT DISTINCT process_id FROM Documents_Processes)
SELECT po.process_outcome_description, ps.process_status_description FROM Documents_Processes dp JOIN Process_Outcomes po ON dp.process_outcome_code = po.process_outcome_code JOIN Process_Status ps ON dp.process_status_code = ps.process_status_code WHERE dp.document_id = 0
SELECT bp.process_name FROM Documents d JOIN Documents_Processes dp ON d.document_id = dp.document_id JOIN Business_Processes bp ON dp.process_id = bp.process_id WHERE d.document_name = 'Travel to Brazil'
SELECT bp.process_id, COUNT(dp.document_id) AS document_count FROM Business_Processes bp LEFT JOIN Documents_Processes dp ON bp.process_id = dp.process_id GROUP BY bp.process_id
SELECT COUNT(*) FROM "Staff_in_Processes" WHERE "document_id" = 0 AND "process_id" = 9
SELECT s.staff_id, COUNT(DISTINCT sp.document_id) AS num_document_processes FROM Staff s JOIN Staff_in_Processes sp ON s.staff_id = sp.staff_id GROUP BY s.staff_id
SELECT srr.staff_role_code, COUNT(*) AS document_process_count FROM Staff_in_Processes sip JOIN Ref_Staff_Roles srr ON sip.staff_role_code = srr.staff_role_code GROUP BY srr.staff_role_code
SELECT COUNT(DISTINCT staff_role_code) FROM Staff_in_Processes WHERE staff_id = 3
SELECT COUNT(*) FROM Agencies
SELECT COUNT(*) FROM Agencies
SELECT agency_id, agency_details FROM Agencies
SELECT agency_id, agency_details FROM Agencies
SELECT COUNT(*) FROM Clients
SELECT COUNT(*) FROM Clients
SELECT client_id, client_details FROM Clients
SELECT client_id, client_details FROM Clients
SELECT a.agency_id, COUNT(c.client_id) AS client_count FROM Agencies a LEFT JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id
SELECT a.agency_id, COUNT(c.client_id) AS client_count FROM Agencies a LEFT JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(c.client_id) >= 2
SELECT agency_id, agency_details FROM Agencies WHERE agency_id IN (SELECT agency_id FROM Clients GROUP BY agency_id HAVING COUNT(*) >= 2)
SELECT a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id WHERE c.client_details = 'Mac'
SELECT a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id WHERE c.client_details = 'Mac'
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT sic_code, COUNT(*) AS client_count FROM Clients GROUP BY sic_code
SELECT sic_code, COUNT(*) AS client_count FROM Clients GROUP BY sic_code
SELECT client_id, client_details FROM Clients WHERE sic_code = 'Bad'
SELECT client_details, sic_code FROM Clients WHERE sic_code = 'Bad'
SELECT DISTINCT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id
SELECT DISTINCT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id
SELECT agency_id FROM Agencies WHERE agency_id NOT IN (SELECT DISTINCT agency_id FROM Clients)
SELECT agency_id FROM Agencies WHERE agency_id NOT IN (SELECT DISTINCT agency_id FROM Clients)
SELECT COUNT(*) FROM Invoices
SELECT COUNT(*) FROM Invoices
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id
SELECT invoice_id, invoice_status, invoice_details FROM Invoices
SELECT client_id, COUNT(*) AS invoice_count FROM Invoices GROUP BY client_id
SELECT client_id, COUNT(*) AS invoice_count FROM Invoices GROUP BY client_id
SELECT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT client_id FROM Invoices GROUP BY client_id HAVING COUNT(*) >= 2
SELECT client_id FROM Invoices GROUP BY client_id HAVING COUNT(*) >= 2
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status
SELECT invoice_status, COUNT(*) as count FROM Invoices GROUP BY invoice_status
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status ORDER BY invoice_count DESC LIMIT 1
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status ORDER BY invoice_count DESC LIMIT 1
SELECT i.invoice_status, i.invoice_details, c.client_id, c.client_details, a.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id JOIN Agencies a ON c.agency_id = a.agency_id
SELECT i.invoice_status, i.invoice_details, c.client_id, c.client_details, c.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id JOIN Agencies a ON c.agency_id = a.agency_id
SELECT meeting_type, other_details FROM Meetings
SELECT meeting_type, other_details FROM Meetings
SELECT meeting_outcome, purpose_of_meeting FROM Meetings
SELECT meeting_outcome, purpose_of_meeting FROM Meetings
SELECT p.payment_id, p.payment_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id WHERE i.invoice_status = 'Working'
SELECT p.payment_id, p.payment_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id WHERE i.invoice_status = 'Working'
SELECT invoice_id, invoice_status FROM Invoices WHERE invoice_id NOT IN (SELECT DISTINCT invoice_id FROM Payments)
SELECT invoice_id, invoice_status FROM Invoices WHERE invoice_id NOT IN (SELECT DISTINCT invoice_id FROM Payments)
SELECT COUNT(*) FROM Payments
SELECT COUNT(*) FROM Payments
SELECT p.payment_id, p.invoice_id, i.invoice_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id
SELECT payment_id, invoice_id, payment_details FROM Payments
SELECT DISTINCT p.invoice_id, i.invoice_status FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id
SELECT DISTINCT p.invoice_id, i.invoice_status FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id
SELECT invoice_id, COUNT(payment_id) AS num_payments FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY invoice_id
SELECT invoice_id, COUNT(*) AS payment_count FROM Payments GROUP BY invoice_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM Staff
SELECT COUNT(*) FROM Staff
SELECT agency_id, COUNT(*) AS staff_count FROM Staff GROUP BY agency_id
SELECT agency_id, COUNT(*) AS staff_count FROM Staff GROUP BY agency_id
SELECT agency_id, agency_details FROM Agencies WHERE agency_id IN (SELECT agency_id FROM Staff GROUP BY agency_id ORDER BY COUNT(*) DESC LIMIT 1)
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id, a.agency_details ORDER BY COUNT(*) DESC LIMIT 1
SELECT meeting_outcome, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_outcome
SELECT meeting_outcome, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_outcome
SELECT client_id, COUNT(*) AS meeting_count FROM Meetings GROUP BY client_id
SELECT client_id, COUNT(*) AS meeting_count FROM Meetings GROUP BY client_id
SELECT m.meeting_type, c.client_id, COUNT(*) AS meeting_count FROM Meetings m JOIN Clients c ON m.client_id = c.client_id GROUP BY m.meeting_type, c.client_id
SELECT meeting_type, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_type
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT m.meeting_id, COUNT(sm.staff_id) AS staff_count FROM Meetings m LEFT JOIN Staff_in_Meetings sm ON m.meeting_id = sm.meeting_id GROUP BY m.meeting_id
SELECT meeting_id, COUNT(*) AS staff_count FROM Staff_in_Meetings GROUP BY meeting_id
SELECT staff_id, COUNT(meeting_id) AS meeting_count FROM Staff_in_Meetings GROUP BY staff_id ORDER BY meeting_count ASC LIMIT 1
SELECT staff_id FROM Staff_in_Meetings GROUP BY staff_id HAVING COUNT(*) > 0 ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM Staff_in_Meetings
SELECT COUNT(DISTINCT staff_id) FROM Staff_in_Meetings
SELECT COUNT(*) FROM Staff WHERE staff_id NOT IN (SELECT DISTINCT staff_id FROM Staff_in_Meetings)
SELECT COUNT(*) FROM Staff WHERE staff_id NOT IN (SELECT DISTINCT staff_id FROM Staff_in_Meetings)
SELECT DISTINCT c.client_id, c.client_details FROM Clients c WHERE c.client_id IN (SELECT client_id FROM Meetings) OR c.client_id IN (SELECT client_id FROM Invoices)
SELECT DISTINCT c.client_id, c.client_details FROM Clients c WHERE c.client_id IN (SELECT client_id FROM Meetings) OR c.client_id IN (SELECT client_id FROM Invoices)
SELECT s.staff_id, s.staff_details FROM Staff s INNER JOIN Staff_in_Meetings sm ON s.staff_id = sm.staff_id WHERE s.staff_details LIKE '%s%' GROUP BY s.staff_id HAVING COUNT(*) >= 1
SELECT staff_id, staff_details FROM Staff WHERE staff_details LIKE '%s%' AND staff_id IN (SELECT DISTINCT staff_id FROM Staff_in_Meetings)
SELECT c.client_id, c.sic_code, c.agency_id FROM Clients c INNER JOIN Invoices i ON c.client_id = i.invoice_id GROUP BY c.client_id HAVING COUNT(DISTINCT m.meeting_id) = 1
SELECT c.client_id, c.sic_code, c.agency_id FROM Clients c INNER JOIN Invoices i ON c.client_id = i.client_id INNER JOIN Meetings m ON c.client_id = m.client_id GROUP BY c.client_id HAVING COUNT(DISTINCT m.meeting_id) = 1
SELECT m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id JOIN Staff_in_Meetings sm ON m.meeting_id = sm.meeting_id JOIN Staff s ON sm.staff_id = s.staff_id
SELECT m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id JOIN Staff_in_Meetings sm ON m.meeting_id = sm.meeting_id JOIN Staff s ON sm.staff_id = s.staff_id
