SELECT COUNT(*) FROM "club"
SELECT COUNT(*) FROM "club"
SELECT Name FROM "club" ORDER BY Name ASC
SELECT Name FROM "club" ORDER BY Name
SELECT "Manager", "Captain" FROM "club"
SELECT Manager, Captain FROM club
SELECT Name FROM "club" WHERE Manufacturer != 'Nike'
SELECT Name FROM "club" WHERE Manufacturer != 'Nike'
SELECT player.Name FROM player ORDER BY player.Wins_count ASC
SELECT Name FROM player ORDER BY Wins_count ASC
SELECT Name FROM player ORDER BY Earnings DESC LIMIT 1
SELECT Name FROM player ORDER BY Earnings DESC LIMIT 1
SELECT DISTINCT "Country" FROM "player" WHERE "Earnings" > 1200000
SELECT DISTINCT "Country" FROM "player" WHERE "Earnings" > 1200000
SELECT p.Country FROM player p WHERE p.Wins_count > 2 ORDER BY p.Earnings DESC LIMIT 1
SELECT p.Country FROM player p WHERE p.Wins_count > 2 ORDER BY p.Wins_count DESC LIMIT 1
SELECT p.Name AS Player_Name, c.Name AS Club_Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT p.Name AS Player_Name, c.Name AS Club_Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT club.Name FROM club JOIN player ON club.Club_ID = player.Club_ID WHERE player.Wins_count > 2
SELECT club.Name FROM club JOIN player ON club.Club_ID = player.Club_ID WHERE player.Wins_count > 2
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT p.Name FROM "player" p JOIN "club" c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT c.Name FROM "club" c JOIN "player" p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID ORDER BY AVG(p.Earnings) DESC
SELECT c.Name, AVG(p.Earnings) AS avg_earnings FROM "club" c JOIN "player" p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID, c.Name ORDER BY avg_earnings DESC
SELECT Manufacturer, COUNT(*) AS club_count FROM "club" GROUP BY Manufacturer
SELECT "Manufacturer", COUNT(*) AS club_count FROM "club" GROUP BY "Manufacturer"
SELECT Manufacturer, COUNT(*) AS count FROM "club" GROUP BY Manufacturer ORDER BY count DESC LIMIT 1
SELECT Manufacturer, COUNT(*) AS count FROM "club" GROUP BY Manufacturer ORDER BY count DESC LIMIT 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(*) > 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(Club_ID) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(Player_ID) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(Player_ID) > 1
SELECT Name FROM club WHERE Club_ID NOT IN (SELECT Club_ID FROM player)
SELECT Name FROM club WHERE Club_ID NOT IN (SELECT Club_ID FROM player)
SELECT "Country" FROM "player" WHERE "Earnings" > 1400000 OR "Earnings" < 1100000
SELECT Country FROM player WHERE Earnings > 1400000 GROUP BY Country HAVING COUNT(DISTINCT Country) > 1
SELECT COUNT(DISTINCT "Country") FROM "player"
SELECT COUNT(DISTINCT "Country") FROM "player"
SELECT "Earnings" FROM "player" WHERE "Country" IN ('Australia', 'Zimbabwe')
SELECT "Earnings" FROM "player" WHERE "Country" IN ('Australia', 'Zimbabwe')
SELECT DISTINCT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.customer_id HAVING COUNT(DISTINCT o.order_id) > 2 AND COUNT(DISTINCT oi.order_item_id) >= 3
SELECT DISTINCT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.customer_id, c.customer_first_name, c.customer_last_name HAVING COUNT(DISTINCT o.order_id) > 2 AND COUNT(oi.order_item_id) >= 3
SELECT o.order_id, o.order_status_code, COUNT(oi.product_id) AS number_of_products FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code
SELECT o.order_id, o.order_status_code, COUNT(oi.order_item_id) AS product_count FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code
SELECT o.date_order_placed FROM Orders o WHERE o.order_id IN ( SELECT order_id FROM Order_Items GROUP BY order_id HAVING COUNT(*) > 1 ) UNION SELECT o.date_order_placed FROM Orders o WHERE o.order_status_code = 'earliest'
SELECT MIN(date_order_placed) AS earliest_order_date, date_order_placed, COUNT(*) AS item_count FROM Order_Items GROUP BY order_id HAVING COUNT(*) > 1 UNION ALL SELECT date_order_placed, date_order_placed, COUNT(*) AS item_count FROM Order_Items GROUP BY order_id HAVING COUNT(*) > 1 ORDER BY date_order_placed
SELECT customer_first_name, customer_middle_initial, customer_last_name FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Orders)
SELECT customer_first_name, customer_last_name, customer_middle_initial FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Orders)
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p WHERE p.product_id NOT IN ( SELECT oi.product_id FROM Order_Items oi GROUP BY oi.product_id HAVING COUNT(oi.order_id) >= 2 )
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id GROUP BY p.product_id HAVING COUNT(DISTINCT o.order_id) < 2
SELECT o.order_id, o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id HAVING COUNT(oi.product_id) >= 2
SELECT o.order_id, o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id HAVING COUNT(oi.product_id) >= 2
SELECT p.product_id, p.product_name, p.product_price FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.product_id, p.product_name, p.product_price FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT order_id, SUM(p.product_price) AS sum_price FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id GROUP BY order_id ORDER BY sum_price ASC LIMIT 1
SELECT o.order_id, SUM(oi.product_price) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id ORDER BY total_cost ASC LIMIT 1
SELECT payment_method_code, COUNT(*) AS count FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY count DESC LIMIT 1
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY customer_count DESC LIMIT 1
SELECT c.gender_code, COUNT(DISTINCT oi.product_id) AS product_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(DISTINCT p.product_id) AS product_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS order_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS order_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code
SELECT C.customer_first_name, C.customer_middle_initial, C.customer_last_name, CPM.payment_method_code FROM Customers C JOIN Customer_Payment_Methods CPM ON C.customer_id = CPM.customer_id
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, cm.payment_method_code FROM Customers c JOIN Customer_Payment_Methods cm ON c.customer_id = cm.customer_id
SELECT invoice_status_code AS status, invoice_date AS date, shipment_date AS date_of_shipment FROM Shipments JOIN Invoices ON Shipments.invoice_number = Invoices.invoice_number
SELECT invoice_status_code, invoice_date, shipment_date FROM Shipments JOIN Invoices ON Shipments.invoice_number = Invoices.invoice_number
SELECT p.product_name, s.shipment_date FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipments s ON oi.order_id = s.order_id
SELECT p.product_name, s.shipment_date FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipments s ON oi.order_item_id = s.shipment_id
SELECT oi.order_item_status_code, s.shipment_tracking_number FROM Order_Items oi JOIN Shipments s ON oi.order_item_id = s.order_item_id
SELECT ooi.order_item_status_code, si.shipment_tracking_number FROM Order_Items ooi JOIN Shipments si ON ooi.order_item_id = si.order_item_id WHERE ooi.order_item_status_code = 'shipped'
SELECT p.product_name, p.product_color FROM "Products" p JOIN "Order_Items" oi ON p.product_id = oi.product_id JOIN "Shipments" s ON oi.order_item_id = s.shipment_id
SELECT DISTINCT p.product_name, p.product_color FROM "Products" p JOIN "Order_Items" oi ON p.product_id = oi.product_id JOIN "Shipments" s ON oi.order_id = s.order_id
SELECT DISTINCT P.product_name, P.product_price, P.product_description FROM "Products" P JOIN "Order_Items" OI ON P.product_id = OI.product_id JOIN "Orders" O ON OI.order_id = O.order_id JOIN "Customers" C ON O.customer_id = C.customer_id WHERE C.gender_code = 'female'
SELECT DISTINCT p.product_name, p.product_price, p.product_description FROM "Products" p JOIN "Order_Items" oi ON p.product_id = oi.product_id JOIN "Orders" o ON oi.order_id = o.order_id JOIN "Customers" c ON o.customer_id = c.customer_id WHERE c.gender_code = 'female'
SELECT i.invoice_status_code FROM Orders o JOIN Invoices i ON o.order_id = i.invoice_number WHERE o.order_id NOT IN (SELECT DISTINCT order_id FROM Shipments)
SELECT DISTINCT i.invoice_status_code FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number JOIN Orders o ON s.order_id = o.order_id WHERE o.order_id NOT IN ( SELECT DISTINCT s2.order_id FROM Shipments s2 JOIN Order_Items oi ON s2.order_id = oi.order_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id )
SELECT o.order_id, o.date_order_placed, SUM(oi.product_price * 1) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.date_order_placed
SELECT o.order_id, o.date_order_placed, SUM(oi.quantity * p.product_price) AS total_amount_paid FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id, o.date_order_placed
SELECT COUNT(DISTINCT customer_id) FROM Orders
SELECT COUNT(DISTINCT customer_id) FROM Orders
SELECT COUNT(DISTINCT order_item_status_code) FROM Order_Items
SELECT COUNT(DISTINCT order_item_status_code) FROM Order_Items
SELECT COUNT(DISTINCT payment_method_code) FROM Customer_Payment_Methods
SELECT COUNT(DISTINCT payment_method_code) FROM Customer_Payment_Methods
SELECT customer.login_name, customer.login_password FROM "Customers" AS customer WHERE customer.phone_number LIKE '+12%'
SELECT login_name, login_password FROM Customers WHERE phone_number LIKE '+12%'
SELECT product_size FROM "Products" WHERE "product_name" LIKE '%Dell%'
SELECT product_size FROM "Products" WHERE "product_name" LIKE '%Dell%'
SELECT product_price, product_size FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT product_price, product_size FROM "Products" WHERE product_price > (SELECT AVG(product_price) FROM "Products")
SELECT COUNT(DISTINCT p.product_id) FROM "Products" p LEFT JOIN "Order_Items" oi ON p.product_id = oi.product_id LEFT JOIN "Orders" o ON oi.order_id = o.order_id WHERE o.order_id IS NULL
SELECT COUNT(*) FROM "Products" WHERE "product_id" NOT IN ( SELECT DISTINCT "product_id" FROM "Order_Items" )
SELECT COUNT(*) FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Payment_Methods)
SELECT COUNT(*) FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Payment_Methods)
SELECT order_status_code, date_order_placed FROM Orders
SELECT order_status_code, date_order_placed FROM Orders
SELECT address_line_1, town_city, county FROM Customers WHERE country = 'USA'
SELECT address_line_1, town_city, county FROM Customers WHERE country = 'United States'
SELECT C.customer_first_name, P.product_name FROM Customers C JOIN Orders O ON C.customer_id = O.customer_id JOIN Order_Items OI ON O.order_id = OI.order_id JOIN Products P ON OI.product_id = P.product_id
SELECT c.customer_first_name, p.product_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
SELECT COUNT(*) FROM Shipments
SELECT COUNT(DISTINCT p.product_id) FROM "Products" p JOIN "Order_Items" oi ON p.product_id = oi.product_id JOIN "Shipments" s ON oi.order_id = s.order_id
SELECT AVG(product_price) FROM "Products"
SELECT AVG(product_price) FROM "Products"
SELECT AVG(p.product_price) FROM "Products" p JOIN "Order_Items" oi ON p.product_id = oi.product_id
SELECT AVG(p.product_price) FROM "Products" p JOIN "Order_Items" oi ON p.product_id = oi.product_id JOIN "Orders" o ON oi.order_id = o.order_id
SELECT c.email_address, c.town_city, c.county FROM Customers c JOIN Customer_Payment_Methods cpm ON c.customer_id = cpm.customer_id WHERE c.gender_code = ( SELECT gender_code FROM Customers GROUP BY gender_code ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT c.email_address, c.town_city, c.county FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE c.gender_code = ( SELECT gender_code FROM Customers c2 JOIN Orders o2 ON c2.customer_id = o2.customer_id JOIN Order_Items oi2 ON o2.order_id = oi2.order_id JOIN Products p2 ON oi2.product_id = p2.product_id GROUP BY gender_code ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT o.date_order_placed FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id JOIN Customer_Payment_Methods cpm ON c.customer_id = cpm.customer_id GROUP BY o.customer_id HAVING COUNT(cpm.payment_method_code) >= 2
SELECT o.date_order_placed FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id JOIN Customer_Payment_Methods cpm ON c.customer_id = cpm.customer_id GROUP BY o.customer_id, o.order_id, o.date_order_placed HAVING COUNT(cpm.payment_method_code) >= 2
SELECT order_status_code, COUNT(*) AS order_count FROM Orders GROUP BY order_status_code ORDER BY order_count ASC LIMIT 1
SELECT order_status_code, COUNT(*) AS order_count FROM Orders GROUP BY order_status_code ORDER BY order_count ASC LIMIT 1
SELECT p.product_id, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id HAVING COUNT(oi.order_item_id) > 3
SELECT "product_id", "product_description" FROM "Products" WHERE "product_id" IN ( SELECT "product_id" FROM "Order_Items" GROUP BY "product_id" HAVING COUNT(*) > 3 )
SELECT invoice_date, invoice_number FROM Invoices WHERE invoice_number IN ( SELECT shipment_id FROM Shipments GROUP BY shipment_id HAVING COUNT(*) >= 2 )
SELECT invoice_date, invoice_number FROM Invoices WHERE invoice_number IN ( SELECT shipment_id FROM Shipments GROUP BY invoice_number HAVING COUNT(*) >= 2 )
SELECT shipment_tracking_number, shipment_date FROM Shipments
SELECT shipment_tracking_number, shipment_date FROM Shipments
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT product_color, product_description, product_size FROM "Products" WHERE product_price < (SELECT MAX(product_price) FROM "Products")
SELECT Name FROM director WHERE Age > (SELECT AVG(Age) FROM director)
SELECT Name FROM director ORDER BY Age ASC LIMIT 1
SELECT COUNT(*) FROM "channel" WHERE "Internet" LIKE '%bbc%'
SELECT COUNT(DISTINCT Digital_terrestrial_channel) FROM "channel"
SELECT Title, Start_Year FROM program ORDER BY Start_Year DESC
SELECT d.Name, COUNT(p.Program_ID) FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID ORDER BY COUNT(p.Program_ID) DESC LIMIT 1
SELECT d.Name, d.Age FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID ORDER BY COUNT(p.Program_ID) DESC LIMIT 1
SELECT Title FROM program ORDER BY Start_Year DESC LIMIT 1
SELECT c.Name, c.Internet FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID HAVING COUNT(p.Program_ID) > 1
SELECT c.Name, COUNT(p.Program_ID) AS program_count FROM "channel" c LEFT JOIN "program" p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID, c.Name
SELECT COUNT(*) FROM "channel" WHERE "Channel_ID" NOT IN (SELECT "Channel_ID" FROM "program")
SELECT d.Name FROM "program" p JOIN "director" d ON p.Director_ID = d.Director_ID WHERE p.Title = 'Dracula'
SELECT c.Name, c.Internet FROM channel c JOIN director_admin da ON c.Channel_ID = da.Channel_ID GROUP BY c.Channel_ID ORDER BY COUNT(da.Director_ID) DESC LIMIT 1
SELECT Name FROM director WHERE Age BETWEEN 30 AND 60
SELECT DISTINCT c.Name FROM channel c JOIN program p1 ON c.Channel_ID = p1.Channel_ID JOIN director d1 ON p1.Director_ID = d1.Director_ID JOIN program p2 ON c.Channel_ID = p2.Channel_ID JOIN director d2 ON p2.Director_ID = d2.Director_ID WHERE d1.Age < 40 AND d2.Age > 60
SELECT "channel"."Channel_ID", "channel"."Name" FROM "channel" WHERE "channel"."Channel_ID" NOT IN ( SELECT p."Channel_ID" FROM "program" p JOIN "director" d ON p."Director_ID" = d."Director_ID" WHERE d."Name" = 'Hank Baskett' )
SELECT COUNT(*) FROM radio
SELECT Transmitter FROM radio ORDER BY ERP_kW ASC
SELECT tv_show_name, Original_Airdate FROM tv_show
SELECT Station_name FROM "city_channel" WHERE Affiliation != 'ABC'
SELECT "Transmitter" FROM "radio" WHERE "ERP_kW" > 150 OR "ERP_kW" < 30
SELECT Transmitter FROM radio ORDER BY ERP_kW DESC LIMIT 1
SELECT AVG(CAST(ERP_kW AS REAL)) FROM radio
SELECT "Affiliation", COUNT(*) AS channel_count FROM "city_channel" GROUP BY "Affiliation"
SELECT Affiliation, COUNT(*) AS count FROM "city_channel" GROUP BY Affiliation ORDER BY count DESC LIMIT 1
SELECT Affiliation FROM "city_channel" GROUP BY Affiliation HAVING COUNT(*) > 3
SELECT "City", "Station_name" FROM "city_channel" ORDER BY "Station_name" ASC
SELECT r.Transmitter, cc.City FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID
SELECT r.Transmitter, cc.Station_name FROM "radio" r JOIN "city_channel_radio" ccr ON r.Radio_ID = ccr.Radio_ID JOIN "city_channel" cc ON ccr.City_channel_ID = cc.ID ORDER BY r.ERP_kW DESC
SELECT r.Transmitter, COUNT(cc.ID) AS channel_count FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID GROUP BY r.Transmitter
SELECT DISTINCT "Transmitter" FROM "radio" WHERE "Radio_ID" NOT IN (SELECT "Radio_ID" FROM "city_channel_radio")
SELECT "vehicle"."Model" FROM "vehicle" WHERE "vehicle"."Power" > 6000 ORDER BY "vehicle"."Top_Speed" DESC LIMIT 1
SELECT v.Model FROM "vehicle" v WHERE v.Power > 6000 ORDER BY v.Top_Speed DESC LIMIT 1
SELECT Name FROM driver WHERE Citizenship = 'United States'
SELECT Name FROM driver WHERE Citizenship = 'United States'
SELECT MAX(vd_count) AS max_vehicles, driver_id FROM ( SELECT COUNT(*) AS vd_count, driver_id FROM vehicle_driver GROUP BY driver_id )
SELECT d.Driver_ID, COUNT(vd.Vehicle_ID) AS vehicle_count FROM vehicle_driver vd JOIN driver d ON vd.Driver_ID = d.Driver_ID GROUP BY d.Driver_ID ORDER BY vehicle_count DESC LIMIT 1
SELECT MAX("Power") AS max_power, AVG("Power") AS avg_power FROM "vehicle" WHERE "Builder" = 'Zhuzhou'
SELECT MAX("Power") AS max_power, AVG("Power") AS avg_power FROM "vehicle" WHERE "Builder" = 'Zhuzhou'
SELECT v.Vehicle_ID FROM vehicle v JOIN vehicle_driver v_d ON v.Vehicle_ID = v_d.Vehicle_ID GROUP BY v.Vehicle_ID ORDER BY COUNT(v_d.Driver_ID) ASC LIMIT 1
SELECT v.Vehicle_ID FROM "vehicle" v JOIN "vehicle_driver" vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT "Top_Speed", "Power" FROM "vehicle" WHERE "Build_Year" = '1996'
SELECT "Top_Speed", "Power" FROM "vehicle" WHERE "Build_Year" = '1996'
SELECT "vehicle"."Build_Year", "vehicle"."Model", "vehicle"."Builder" FROM "vehicle"
SELECT "Build_Year", "Model", "Builder" FROM "vehicle"
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver vdv ON d.Driver_ID = vdv.Driver_ID JOIN vehicle v ON vdv.Vehicle_ID = v.Vehicle_ID WHERE v.Build_Year = '2012'
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver dv ON d.Driver_ID = dv.Driver_ID JOIN vehicle v ON dv.Vehicle_ID = v.Vehicle_ID WHERE v.Build_Year = '2012'
SELECT COUNT(*) FROM driver WHERE Racing_Series = 'NASCAR'
SELECT COUNT(*) FROM driver WHERE Racing_Series = 'NASCAR'
SELECT AVG("Top_Speed") FROM "vehicle"
SELECT AVG("Top_Speed") FROM "vehicle"
SELECT DISTINCT d.Name FROM driver d JOIN vehicle_driver vdv ON d.Driver_ID = vdv.Driver_ID JOIN vehicle v ON vdv.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT d.Name FROM driver d JOIN vehicle_driver dv ON d.Driver_ID = dv.Driver_ID JOIN vehicle v ON dv.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT "Model" FROM "vehicle" WHERE "Total_Production" > 100 OR "Top_Speed" > 150
SELECT Model FROM vehicle WHERE Total_Production > 100 OR Top_Speed > 150
SELECT "Model", "Build_Year" FROM "vehicle" WHERE "Model" LIKE '%DJ%'
SELECT "Model", "Build_Year" FROM "vehicle" WHERE "Model" LIKE '%DJ%'
SELECT v.Model FROM "vehicle" v WHERE v.Model NOT IN ( SELECT DISTINCT vd.Model FROM "vehicle_driver" vd JOIN "vehicle" v ON vd.Vehicle_ID = v.Vehicle_ID )
SELECT v.Model FROM vehicle v WHERE v.Vehicle_ID NOT IN (SELECT DISTINCT vd.Vehicle_ID FROM vehicle_driver vd)
SELECT DISTINCT v."Vehicle_ID", v."Model" FROM "vehicle" v WHERE v."Vehicle_ID" IN ( SELECT DISTINCT vd."Vehicle_ID" FROM "vehicle_driver" vd GROUP BY vd."Vehicle_ID" HAVING COUNT(DISTINCT vd."Driver_ID") >= 2 ) UNION SELECT v."Vehicle_ID", v."Model" FROM "vehicle" v WHERE v."Builder" = 'Ziyang'
SELECT v."Vehicle_ID", v."Model" FROM "vehicle" v JOIN "vehicle_driver" vd ON v."Vehicle_ID" = vd."Vehicle_ID" WHERE ( (v."Builder" = 'Ziyang') OR ( SELECT COUNT(*) FROM "vehicle_driver" vd2 WHERE vd2."Vehicle_ID" = v."Vehicle_ID" ) = 2 ) GROUP BY v."Vehicle_ID", v."Model" HAVING COUNT(DISTINCT vd."Driver_ID") = 2 OR v."Builder" = 'Ziyang'
SELECT DISTINCT v."Vehicle_ID", v."Model" FROM "vehicle" v JOIN "vehicle_driver" vd ON v."Vehicle_ID" = vd."Vehicle_ID" JOIN "driver" d ON vd."Driver_ID" = d."Driver_ID" WHERE d."Name" = 'Jeff Gordon' UNION SELECT v."Vehicle_ID", v."Model" FROM "vehicle" v JOIN "vehicle_driver" vd ON v."Vehicle_ID" = vd."Vehicle_ID" JOIN "driver" d ON vd."Driver_ID" = d."Driver_ID" GROUP BY v."Vehicle_ID", v."Model" HAVING COUNT(d."Driver_ID") > 2
SELECT v."Vehicle_ID", v."Model" FROM "vehicle" v JOIN "vehicle_driver" vd ON v."Vehicle_ID" = vd."Vehicle_ID" WHERE ( (SELECT COUNT(*) FROM "vehicle_driver" vd2 WHERE vd2."Vehicle_ID" = v."Vehicle_ID") > 2 OR vd."Driver_ID" = (SELECT "Driver_ID" FROM "driver" WHERE "Name" = 'Jeff Gordon') ) GROUP BY v."Vehicle_ID", v."Model" HAVING COUNT(DISTINCT vd."Driver_ID") > 2 OR vd."Driver_ID" = (SELECT "Driver_ID" FROM "driver" WHERE "Name" = 'Jeff Gordon')
SELECT COUNT(*) FROM "vehicle" WHERE "Top_Speed" = (SELECT MAX("Top_Speed") FROM "vehicle")
SELECT COUNT(*) FROM "vehicle" WHERE "Top_Speed" = (SELECT MAX("Top_Speed") FROM "vehicle")
SELECT Name FROM driver ORDER BY Name
SELECT Name FROM driver ORDER BY Name
SELECT "Racing_Series", COUNT(*) AS driver_count FROM "driver" GROUP BY "Racing_Series"
SELECT "Racing_Series", COUNT(*) AS driver_count FROM "driver" GROUP BY "Racing_Series"
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver v ON d.Driver_ID = v.Driver_ID JOIN vehicle v2 ON v.Vehicle_ID = v2.Vehicle_ID WHERE v2.Model = 'DJ1'
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver v ON d.Driver_ID = v.Driver_ID JOIN vehicle v2 ON v.Vehicle_ID = v2.Vehicle_ID WHERE v2.Model = 'DJ1'
SELECT COUNT(*) FROM driver WHERE Driver_ID NOT IN (SELECT DISTINCT Driver_ID FROM vehicle_driver)
SELECT COUNT(*) FROM driver WHERE Driver_ID NOT IN (SELECT DISTINCT Driver_ID FROM vehicle_driver)
SELECT COUNT(*) FROM Exams
SELECT COUNT(*) FROM Exams
SELECT DISTINCT "Subject_Code" FROM "Exams" ORDER BY "Subject_Code"
SELECT DISTINCT Subject_Code FROM Exams ORDER BY Subject_Code
SELECT "Exam_Name", "Exam_Date" FROM "Exams" WHERE "Subject_Code" != 'Database'
SELECT "Exam_Date", "Exam_Name" FROM "Exams" WHERE "Subject_Code" != 'Database'
SELECT Exam_Date FROM Exams WHERE Subject_Code LIKE '%data%' ORDER BY Exam_Date DESC
SELECT Exam_Date FROM Exams WHERE Subject_Code LIKE '%data%' ORDER BY Exam_Date DESC
SELECT "Type_of_Question_Code", COUNT(*) FROM "Questions" GROUP BY "Type_of_Question_Code"
SELECT "Type_of_Question_Code", COUNT(*) AS occurrence_count FROM "Questions" GROUP BY "Type_of_Question_Code"
SELECT DISTINCT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal'
SELECT DISTINCT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal'
SELECT COUNT(DISTINCT "Comments") FROM "Student_Answers"
SELECT COUNT(DISTINCT "Comments") FROM "Student_Answers"
SELECT Student_Answer_Text, COUNT(*) AS count FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY count DESC
SELECT Student_Answer_Text, COUNT(*) AS frequency FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY frequency DESC
SELECT "First_Name", "Date_of_Answer" FROM "Student_Answers" JOIN "Students" ON "Student_Answers"."Student_ID" = "Students"."Student_ID"
SELECT S.First_Name, SA.Date_of_Answer FROM "Student_Answers" AS SA JOIN "Students" AS S ON SA.Student_ID = S.Student_ID ORDER BY SA.Student_Answer_ID
SELECT s.Email_Adress, sa.Date_of_Answer FROM "Students" s JOIN "Student_Answers" sa ON s.Student_ID = sa.Student_ID ORDER BY sa.Date_of_Answer DESC
SELECT s.Email_Adress, sa.Date_of_Answer FROM "Student_Answers" sa JOIN "Students" s ON sa.Student_ID = s.Student_ID ORDER BY sa.Date_of_Answer DESC
SELECT Assessment, COUNT(*) AS count FROM Student_Assessments GROUP BY Assessment ORDER BY count ASC
SELECT Assessment, COUNT(*) AS frequency_count FROM Student_Assessments GROUP BY Assessment ORDER BY frequency_count ASC LIMIT 1
SELECT First_Name FROM Students WHERE Student_ID IN ( SELECT Student_ID FROM Student_Answers GROUP BY Student_ID HAVING COUNT(*) >= 2 )
SELECT First_Name FROM Students WHERE Student_ID IN ( SELECT Student_ID FROM Student_Answers GROUP BY Student_ID HAVING COUNT(*) >= 2 )
SELECT Valid_Answer_Text, COUNT(*) AS count FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY count DESC LIMIT 1
SELECT Valid_Answer_Text FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY COUNT(*) DESC LIMIT 1
SELECT Last_Name FROM "Students" WHERE Gender_MFU != 'M'
SELECT Last_Name FROM "Students" WHERE Gender_MFU != 'M'
SELECT "Gender_MFU", COUNT(*) AS "Count" FROM "Students" GROUP BY "Gender_MFU"
SELECT "Gender_MFU", COUNT(*) AS student_count FROM "Students" GROUP BY "Gender_MFU"
SELECT Last_Name FROM "Students" WHERE Gender_MFU IN ('F', 'M')
SELECT Last_Name FROM "Students" WHERE Gender_MFU IN ('F', 'M')
SELECT First_Name FROM "Students" WHERE Student_ID NOT IN ( SELECT DISTINCT Student_ID FROM "Student_Answers" )
SELECT First_Name FROM Students WHERE Student_ID NOT IN ( SELECT DISTINCT Student_ID FROM Student_Answers )
SELECT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal' AND Comments = 'Absent'
SELECT DISTINCT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal' AND Comments = 'Absent'
SELECT Type_of_Question_Code, COUNT(*) AS question_count FROM Questions GROUP BY Type_of_Question_Code HAVING COUNT(*) >= 3
SELECT "Type_of_Question_Code" FROM "Questions" WHERE "Question_ID" IN ( SELECT "Question_ID" FROM "Questions_in_Exams" GROUP BY "Question_ID" HAVING COUNT("Question_ID") >= 3 )
SELECT * FROM "Students"
SELECT * FROM "Students"
SELECT COUNT(*) FROM "Addresses"
SELECT COUNT(*) FROM "Addresses"
SELECT address_id, address_details FROM Addresses
SELECT address_id, address_details FROM Addresses
SELECT COUNT(*) FROM "Products"
SELECT COUNT(*) FROM "Products"
SELECT "product_id", "product_type_code", "product_name" FROM "Products"
SELECT "product_id", "product_type_code", "product_name" FROM "Products"
SELECT "product_price" FROM "Products" WHERE "product_name" = 'Monitor'
SELECT "product_price" FROM "Products" WHERE "product_name" = 'Monitor'
SELECT MIN("product_price") AS min_price, AVG("product_price") AS avg_price, MAX("product_price") AS max_price FROM "Products"
SELECT MIN("product_price") AS min_price, AVG("product_price") AS avg_price, MAX("product_price") AS max_price FROM "Products"
SELECT AVG("product_price") FROM "Products" WHERE "product_type_code" = 'Clothes'
SELECT AVG("product_price") FROM "Products" WHERE "product_type_code" = 'Clothes'
SELECT COUNT(*) FROM "Products" WHERE "product_type_code" = 'hardware'
SELECT COUNT(*) FROM "Products" WHERE "product_type_code" = 'Hardware'
SELECT product_name, product_price FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT "product_name" FROM "Products" WHERE "product_price" > (SELECT AVG("product_price") FROM "Products")
SELECT product_name, product_price FROM "Products" WHERE "product_type_code" = 'hardware' AND product_price > ( SELECT AVG(product_price) FROM "Products" WHERE "product_type_code" = 'hardware' )
SELECT product_name FROM Products WHERE product_type_code = 'Hardware' AND product_price > (SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Hardware')
SELECT product_name FROM Products WHERE product_type_code = 'Clothes' ORDER BY product_price DESC LIMIT 1
SELECT product_name FROM "Products" WHERE "product_type_code" = 'Clothes' ORDER BY "product_price" DESC LIMIT 1
SELECT "product_id", "product_name" FROM "Products" WHERE "product_type_code" = 'Hardware' ORDER BY "product_price" ASC LIMIT 1
SELECT "product_id", "product_name" FROM "Products" WHERE "product_type_code" = 'Hardware' ORDER BY "product_price" ASC LIMIT 1
SELECT "product_name" FROM "Products" ORDER BY "product_price" DESC
SELECT "product_name" FROM "Products" ORDER BY "product_price" DESC
SELECT * FROM "Products" WHERE "product_type_code" = 'hardware' ORDER BY "product_price" ASC
SELECT product_name FROM "Products" WHERE "product_type_code" = 'Hardware' ORDER BY "product_price" ASC
SELECT "product_type_code", COUNT(*) AS product_count FROM "Products" GROUP BY "product_type_code"
SELECT "product_type_code", COUNT(*) AS product_count FROM "Products" GROUP BY "product_type_code"
SELECT "product_type_code", AVG("product_price") AS avg_price FROM "Products" GROUP BY "product_type_code"
SELECT "product_type_code", AVG("product_price") AS average_price FROM "Products" GROUP BY "product_type_code"
SELECT "product_type_code" FROM "Products" GROUP BY "product_type_code" HAVING COUNT(*) >= 2
SELECT "product_type_code" FROM "Products" GROUP BY "product_type_code" HAVING COUNT(*) >= 2
SELECT "product_type_code" FROM "Products" GROUP BY "product_type_code" ORDER BY COUNT(*) DESC LIMIT 1
SELECT product_type_code, COUNT(*) AS frequency FROM Order_Items JOIN Products ON Order_Items.product_id = Products.product_id GROUP BY product_type_code ORDER BY frequency DESC LIMIT 1
SELECT COUNT(*) FROM Customers
SELECT COUNT(*) FROM Customers
SELECT customer_id, customer_name FROM Customers
SELECT customer_id, customer_name FROM Customers
SELECT customer_address, customer_phone, customer_email FROM Customers WHERE customer_name = 'Jeromy'
SELECT c.customer_address, c.customer_phone, c.customer_email FROM Customers c WHERE c.customer_name = 'Jeromy'
SELECT "payment_method_code", COUNT(*) AS customer_count FROM "Customers" GROUP BY "payment_method_code"
SELECT "payment_method_code", COUNT(*) AS customer_count FROM "Customers" GROUP BY "payment_method_code"
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customers GROUP BY payment_method_code ORDER BY customer_count DESC LIMIT 1
SELECT payment_method_code, COUNT(*) AS count FROM Customers GROUP BY payment_method_code ORDER BY count DESC LIMIT 1
SELECT customer_name FROM Customers GROUP BY customer_name ORDER BY COUNT(DISTINCT payment_method_code) ASC LIMIT 1
SELECT c.customer_name FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id JOIN Order_Items oi ON co.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.customer_id, c.customer_name ORDER BY COUNT(DISTINCT p.product_type_code) ASC LIMIT 1
SELECT c.payment_method_code, c.customer_number FROM Customers c WHERE c.customer_name = 'Jeromy'
SELECT "payment_method_code", "customer_number" FROM "Customers" WHERE "customer_name" = 'Jeromy'
SELECT DISTINCT payment_method_code FROM Customers
SELECT DISTINCT payment_method_code FROM Customers
SELECT "product_id", "product_type_code" FROM "Products" ORDER BY "product_name"
SELECT "product_id", "product_type_code" FROM "Products" ORDER BY "product_name"
SELECT product_type_code, COUNT(*) AS product_count FROM "Products" GROUP BY product_type_code ORDER BY product_count ASC LIMIT 1
SELECT "product_type_code" FROM "Order_Items" GROUP BY "product_type_code" ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM Customer_Orders
SELECT COUNT(*) FROM "Customer_Orders"
SELECT "Customer_Orders"."order_id", "Customer_Orders"."order_date", "Customer_Orders"."order_status_code" FROM "Customer_Orders" JOIN "Customers" ON "Customer_Orders"."customer_id" = "Customers"."customer_id" WHERE "Customers"."customer_name" = 'Jeromy'
SELECT "order_id", "order_date", "order_status_code" FROM "Customer_Orders" WHERE "customer_id" = (SELECT "customer_id" FROM "Customers" WHERE "customer_name" = 'Jeromy')
SELECT c.customer_name, c.customer_id, COUNT(co.order_id) AS order_count FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name
SELECT c.customer_name, c.customer_id, COUNT(co.order_id) AS order_count FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id ORDER BY COUNT(co.order_id) DESC LIMIT 1
SELECT customer_id, customer_name, customer_phone, customer_email FROM Customers WHERE customer_id = ( SELECT customer_id FROM Customer_Orders GROUP BY customer_id ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT order_status_code, COUNT(*) AS order_count FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code, COUNT(*) AS order_count FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code, COUNT(*) AS count FROM Customer_Orders GROUP BY order_status_code ORDER BY count DESC LIMIT 1
SELECT order_status_code, COUNT(*) AS frequency FROM Customer_Orders GROUP BY order_status_code ORDER BY frequency DESC LIMIT 1
SELECT COUNT(*) FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Orders)
SELECT COUNT(*) FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Orders)
SELECT p.product_name FROM "Products" p WHERE p.product_id NOT IN ( SELECT DISTINCT oi.product_id FROM "Order_Items" oi )
SELECT p.product_name FROM "Products" p WHERE p.product_id NOT IN ( SELECT oi.product_id FROM "Order_Items" oi )
SELECT COUNT(DISTINCT oi.product_id) FROM "Order_Items" oi JOIN "Products" p ON oi.product_id = p.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT oi.order_id) FROM "Order_Items" oi JOIN "Products" p ON oi.product_id = p.product_id WHERE p.product_type_code = 'Monitor'
SELECT COUNT(DISTINCT c.customer_id) FROM "Customers" c JOIN "Customer_Orders" co ON c.customer_id = co.customer_id JOIN "Order_Items" oi ON co.order_id = oi.order_id JOIN "Products" p ON oi.product_id = p.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT c.customer_id) FROM "Customers" c JOIN "Customer_Orders" co ON c.customer_id = co.customer_id JOIN "Order_Items" oi ON co.order_id = oi.order_id JOIN "Products" p ON oi.product_id = p.product_id WHERE p.product_type_code = 'Monitor'
SELECT COUNT(DISTINCT customer_id) FROM Customer_Orders
SELECT COUNT(DISTINCT customer_id) FROM Customer_Orders
SELECT customer_id FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Orders)
SELECT customer_id FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Customer_Orders)
SELECT co.order_date, co.order_id FROM "Customer_Orders" co JOIN "Order_Items" oi ON co.order_id = oi.order_id WHERE oi.order_quantity > 6 OR COUNT(*) > 3 GROUP BY co.order_id HAVING COUNT(*) > 3
SELECT co.order_id, co.order_date FROM "Customer_Orders" co JOIN "Order_Items" oi ON co.order_id = oi.order_id WHERE oi.order_quantity > 6 OR COUNT(oi.order_item_id) > 3 GROUP BY co.order_id HAVING COUNT(oi.order_item_id) > 3
SELECT COUNT(*) FROM "building"
SELECT COUNT(*) FROM "building"
SELECT Name FROM "building" ORDER BY Number_of_Stories ASC
SELECT Name FROM "building" ORDER BY Number_of_Stories ASC
SELECT "Address" FROM "building" ORDER BY "Completed_Year" DESC
SELECT "Address" FROM "building" ORDER BY "Completed_Year" DESC
SELECT MAX("Number_of_Stories") FROM "building" WHERE "Completed_Year" != 1980
SELECT MAX("Number_of_Stories") FROM "building" WHERE "Completed_Year" != 1980
SELECT AVG(Population) FROM "region"
SELECT AVG(Population) FROM "region"
SELECT Name FROM region ORDER BY Name ASC
SELECT Name FROM region ORDER BY Name
SELECT Capital FROM region WHERE Area > 10000
SELECT Capital FROM region WHERE Area > 10000
SELECT Capital FROM region ORDER BY Population DESC LIMIT 1
SELECT Name FROM region WHERE Population = (SELECT MAX(Population) FROM region)
SELECT Name FROM region ORDER BY Area DESC LIMIT 5
SELECT Name FROM region ORDER BY Area DESC LIMIT 5
SELECT b.Name AS Building_Name, r.Name AS Region_Name FROM "building" b JOIN "region" r ON b."Region_ID" = r."Region_ID"
SELECT b.Name AS Building_Name, r.Name AS Region_Name FROM "building" b JOIN "region" r ON b.Region_ID = r.Region_ID
SELECT r.Name FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID HAVING COUNT(b.Building_ID) > 1
SELECT region.Name FROM region JOIN "building" ON region.Region_ID = "building".Region_ID GROUP BY region.Region_ID HAVING COUNT("building".Building_ID) > 1
SELECT r.Capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID ORDER BY COUNT(b.Building_ID) DESC LIMIT 1
SELECT r.Capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID ORDER BY COUNT(b.Building_ID) DESC LIMIT 1
SELECT b."Address", r."Capital" FROM "building" AS b JOIN "region" AS r ON b."Region_ID" = r."Region_ID"
SELECT b."Address", r."Name" FROM "building" AS b JOIN "region" AS r ON b."Region_ID" = r."Region_ID"
SELECT COUNT(*) AS number_of_stories FROM "building" WHERE "Region_ID" = (SELECT "Region_ID" FROM "region" WHERE "Name" = 'Abruzzo')
SELECT "building"."Number_of_Stories" FROM "building" JOIN "region" ON "building"."Region_ID" = "region"."Region_ID" WHERE "region"."Name" = 'Abruzzo'
SELECT "Completed_Year", COUNT(*) FROM "building" GROUP BY "Completed_Year"
SELECT Completed_Year, COUNT(*) AS number_of_buildings FROM "building" GROUP BY Completed_Year
SELECT Completed_Year, COUNT(*) FROM "building" GROUP BY Completed_Year ORDER BY COUNT(*) DESC LIMIT 1
SELECT Completed_Year, COUNT(*) AS building_count FROM "building" GROUP BY Completed_Year ORDER BY building_count DESC LIMIT 1
SELECT Name FROM region WHERE Region_ID NOT IN (SELECT Region_ID FROM building)
SELECT Name FROM region WHERE Region_ID NOT IN (SELECT Region_ID FROM building)
SELECT DISTINCT b1.Completed_Year FROM "building" b1 JOIN "building" b2 ON b1.Completed_Year = b2.Completed_Year WHERE b1.Number_of_Stories > 20 AND b2.Number_of_Stories < 15
SELECT DISTINCT Completed_Year FROM "building" WHERE "Number_of_Stories" > 20 OR "Number_of_Stories" < 15
SELECT DISTINCT "Address" FROM "building"
SELECT DISTINCT Address FROM "building"
SELECT "Completed_Year" FROM "building" ORDER BY "Number_of_Stories" DESC
SELECT "Completed_Year" FROM "building" ORDER BY "Number_of_Stories" DESC
SELECT Channel_Details FROM Channels ORDER BY Channel_Details
SELECT Channel_Details FROM Channels ORDER BY Channel_Details
SELECT COUNT(*) FROM "Services"
SELECT COUNT(*) FROM "Services"
SELECT "Analytical_Layer_Type_Code" AS most_common_type, COUNT(*) AS frequency FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code" ORDER BY frequency DESC LIMIT 1
SELECT "Analytical_Layer_Type_Code" FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code" ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT s.Service_ID, s.Service_Details FROM "Services" s JOIN "Customers_and_Services" cas ON s.Service_ID = cas.Service_ID JOIN "Customers" c ON cas.Customer_ID = c.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch'
SELECT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cas ON s."Service_ID" = cas."Service_ID" JOIN "Customers" c ON cas."Customer_ID" = c."Customer_ID" WHERE c."Customer_Details" = 'Hardy Kutch'
SELECT "Service_Details" FROM "Services" WHERE "Service_ID" IN ( SELECT "Service_ID" FROM "Customer_Interactions" GROUP BY "Service_ID" HAVING COUNT(*) > 3 )
SELECT s.Service_Details FROM "Services" s JOIN "Customers_and_Services" cas ON s.Service_ID = cas.Service_ID GROUP BY s.Service_ID HAVING COUNT(*) > 3
SELECT C.Customer_Details FROM Customers C JOIN Customers_and_Services CAS ON C.Customer_ID = CAS.Customer_ID GROUP BY C.Customer_ID ORDER BY COUNT(CAS.Service_ID) DESC LIMIT 1
SELECT "Customer_Details" FROM "Customers" WHERE "Customer_ID" IN (SELECT "Customer_ID" FROM "Customers_and_Services" GROUP BY "Customer_ID" ORDER BY COUNT(*) DESC LIMIT 1)
SELECT C.Customer_Details FROM Customers C JOIN Customers_and_Services CAS ON C.Customer_ID = CAS.Customer_ID GROUP BY C.Customer_ID ORDER BY COUNT(DISTINCT CAS.Service_ID) DESC LIMIT 1
SELECT c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID GROUP BY c.Customer_ID ORDER BY COUNT(DISTINCT cas.Service_ID) DESC LIMIT 1
SELECT * FROM Customers WHERE Customer_ID NOT IN (SELECT DISTINCT Customer_ID FROM Customers_and_Services)
SELECT Customer_Details FROM Customers WHERE Customer_ID NOT IN ( SELECT DISTINCT Customer_ID FROM Customers_and_Services )
SELECT C.Customer_Details FROM Customers C JOIN Customers_and_Services CAS ON C.Customer_ID = CAS.Customer_ID JOIN Services S ON CAS.Service_ID = S.Service_ID WHERE S.Service_ID = ( SELECT Service_ID FROM Services GROUP BY Service_ID HAVING COUNT(*) = ( SELECT COUNT(*) FROM Customers_and_Services GROUP BY Service_ID ORDER BY COUNT(*) ASC LIMIT 1 ) ) ORDER BY C.Customer_Details
SELECT DISTINCT C.Customer_Details FROM Customers C JOIN Customers_and_Services CAS ON C.Customer_ID = CAS.Customer_ID JOIN Services S ON CAS.Service_ID = S.Service_ID JOIN Customer_Interactions CI ON CAS.Customer_ID = CI.Customer_ID AND CAS.Service_ID = CI.Service_ID GROUP BY C.Customer_ID ORDER BY COUNT(DISTINCT S.Service_ID) ASC LIMIT 1
SELECT COUNT(DISTINCT "Customers_and_Services_Details") FROM "Customers_and_Services"
SELECT COUNT(*) FROM "Customers_and_Services"
SELECT * FROM Customers WHERE Customer_Details LIKE '%Kutch%'
SELECT "Customer_Details" FROM "Customers" WHERE "Customer_Details" LIKE '%Kutch%'
SELECT DISTINCT S.Service_Details FROM "Services" S JOIN "Customers_and_Services" CAS ON S.Service_ID = CAS.Service_ID JOIN "Customers" C ON CAS.Customer_ID = C.Customer_ID WHERE C.Customer_Details = 'Hardy Kutch' UNION SELECT DISTINCT S.Service_Details FROM "Services" S JOIN "Customer_Interactions" CI ON S.Service_ID = CI.Service_ID WHERE CI.Status_Code = 'good'
SELECT DISTINCT S."Service_Details" FROM "Services" S JOIN "Customers_and_Services" CAS ON S."Service_ID" = CAS."Service_ID" JOIN "Customers" C ON CAS."Customer_ID" = C."Customer_ID" WHERE C."Customer_Details" = 'Hardy Kutch' UNION SELECT DISTINCT S."Service_Details" FROM "Services" S JOIN "Customer_Interactions" CI ON S."Service_ID" = CI."Service_ID" WHERE CI."Status_Code" = 'good'
SELECT DISTINCT s.Service_Details FROM "Services" s JOIN "Customers_and_Services" cas ON s.Service_ID = cas.Service_ID JOIN "Customer_Interactions" ci ON s.Service_ID = ci.Service_ID JOIN "Customers" c ON cas.Customer_ID = c.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch' AND ci.Status_Code = 'bad'
SELECT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cas ON s."Service_ID" = cas."Service_ID" JOIN "Customers" c ON cas."Customer_ID" = c."Customer_ID" JOIN "Customer_Interactions" ci ON s."Service_ID" = ci."Service_ID" WHERE c."Customer_Details" = 'Hardy Kutch' AND ci."Status_Code" = 'bad'
SELECT "Service_Details" FROM "Services" WHERE "Service_ID" IN ( SELECT "Service_ID" FROM "Customer_Interactions" WHERE "Channel_ID" = 15 )
SELECT "Service_Details" FROM "Services" WHERE "Service_ID" IN ( SELECT DISTINCT "Service_ID" FROM "Customer_Interactions" WHERE "Channel_ID" IN ( SELECT "Channel_ID" FROM "Channels" WHERE "Channel_Details" = '15 ij' ) )
SELECT C.Customer_Details FROM Customers C JOIN Customers_and_Services CS ON C.Customer_ID = CS.Customer_ID JOIN Customer_Interactions CI ON C.Customer_ID = CI.Customer_ID JOIN Channels Ch ON CI.Channel_ID = Ch.Channel_ID JOIN Services S ON CI.Service_ID = S.Service_ID WHERE CI.Status_Code = 'Stuck' AND Ch.Channel_Details = 'bad' AND S.Service_Details = 'bad'
SELECT C.Customer_Details FROM "Customers" C JOIN "Customer_Interactions" CI ON C.Customer_ID = CI.Customer_ID WHERE CI.Status_Code = 'Stuck' AND CI.Services_and_Channels_Details = 'bad'
SELECT COUNT(*) FROM "Integration_Platform" WHERE "Customer_Interaction_ID" IN (SELECT "Customer_Interaction_ID" FROM "Customer_Interactions" WHERE "Status_Code" = 'Successful')
SELECT COUNT(*) FROM "Integration_Platform" WHERE "Integration_Platform_Details" LIKE '%Success%'
SELECT C.Customer_Details FROM Customers C JOIN Customers_and_Services CS ON C.Customer_ID = CS.Customer_ID JOIN Customer_Interactions CI ON C.Customer_ID = CI.Customer_ID JOIN Integration_Platform IP ON CI.Customer_Interaction_ID = IP.Customer_Interaction_ID WHERE IP.Integration_Platform_Details LIKE '%failed%' OR CI.Status_Code = 'failed'
SELECT C.Customer_Details FROM "Customers" C JOIN "Customers_and_Services" CAS ON C.Customer_ID = CAS.Customer_ID JOIN "Customer_Interactions" CI ON CAS.Customer_ID = CI.Customer_ID JOIN "Integration_Platform" IP ON CI.Customer_Interaction_ID = IP.Customer_Interaction_ID WHERE IP.Integration_Platform_Details = 'Fail'
SELECT "Service_Details" FROM "Services" WHERE "Service_ID" NOT IN (SELECT DISTINCT "Service_ID" FROM "Customers_and_Services")
SELECT "Service_Details" FROM "Services" WHERE "Service_ID" NOT IN ( SELECT DISTINCT "Service_ID" FROM "Customers_and_Services" )
SELECT "Analytical_Layer_Type_Code", COUNT(*) AS usage_count FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code"
SELECT "Analytical_Layer_Type_Code", COUNT(*) AS usage_count FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code"
SELECT "Service_Details" FROM "Services" WHERE "Service_ID" IN (SELECT "Service_ID" FROM "Customers_and_Services" WHERE "Customers_and_Services_Details" LIKE '%unsatisfied%')
SELECT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cas ON s."Service_ID" = cas."Service_ID" WHERE cas."Status_Code" = 'unsatisfied'
SELECT COUNT(*) FROM Vehicles
SELECT COUNT(*) FROM Vehicles
SELECT name FROM Vehicles ORDER BY Model_year DESC
SELECT name FROM Vehicles ORDER BY Model_year DESC
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles"
SELECT DISTINCT Type_of_powertrain FROM Vehicles
SELECT name, Type_of_powertrain, Annual_fuel_cost FROM Vehicles WHERE Model_year IN (2013, 2014)
SELECT name, Type_of_powertrain, Annual_fuel_cost FROM Vehicles WHERE Model_year IN (2013, 2014)
SELECT DISTINCT Type_of_powertrain FROM Vehicles WHERE Model_year IN (2014, 2013)
SELECT DISTINCT Type_of_powertrain FROM Vehicles WHERE Model_year IN (2013, 2014) GROUP BY Type_of_powertrain HAVING COUNT(DISTINCT Model_year) = 2
SELECT "Type_of_powertrain", COUNT(*) AS vehicle_count FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT "Type_of_powertrain", COUNT(*) AS vehicle_count FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT Type_of_powertrain, COUNT(*) AS vehicle_count FROM Vehicles GROUP BY Type_of_powertrain ORDER BY vehicle_count DESC LIMIT 1
SELECT Type_of_powertrain, COUNT(*) AS count FROM Vehicles GROUP BY Type_of_powertrain ORDER BY count DESC LIMIT 1
SELECT MIN(Annual_fuel_cost) AS min_cost, MAX(Annual_fuel_cost) AS max_cost, AVG(Annual_fuel_cost) AS avg_cost FROM Vehicles
SELECT MIN(Annual_fuel_cost) AS min_cost, MAX(Annual_fuel_cost) AS max_cost, AVG(Annual_fuel_cost) AS avg_cost FROM Vehicles
SELECT name, Model_year FROM Vehicles WHERE City_fuel_economy_rate <= Highway_fuel_economy_rate
SELECT name, Model_year FROM Vehicles WHERE City_fuel_economy_rate <= Highway_fuel_economy_rate
SELECT Type_of_powertrain, AVG(Annual_fuel_cost) AS avg_annual_fuel_cost FROM Vehicles GROUP BY Type_of_powertrain HAVING COUNT(*) >= 2
SELECT Type_of_powertrain, AVG(Annual_fuel_cost) AS average_annual_fuel_cost FROM Vehicles GROUP BY Type_of_powertrain HAVING COUNT(*) >= 2
SELECT name, age, membership_credit FROM "Customers"
SELECT name, age, membership_credit FROM "Customers"
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT AVG("Customers"."age") FROM "Customers" WHERE "Customers"."membership_credit" > (SELECT AVG("Customers2"."membership_credit") FROM "Customers" AS "Customers2")
SELECT AVG("age") FROM "Customers" WHERE "membership_credit" > (SELECT AVG("membership_credit") FROM "Customers")
SELECT * FROM "Discount"
SELECT * FROM "Discount"
SELECT v.name, rh.total_hours FROM "Renting_history" rh JOIN "Vehicles" v ON rh.vehicles_id = v.id GROUP BY v.id
SELECT v.name, SUM(rh.total_hours) AS total_rental_hours FROM "Vehicles" v JOIN "Renting_history" rh ON v.id = rh.vehicles_id GROUP BY v.id
SELECT v.name FROM Vehicles v WHERE v.id NOT IN (SELECT vehicles_id FROM Renting_history)
SELECT name FROM Vehicles WHERE id NOT IN (SELECT vehicles_id FROM Renting_history)
SELECT name FROM Customers WHERE id IN (SELECT customer_id FROM Renting_history GROUP BY customer_id HAVING COUNT(*) >= 2)
SELECT name FROM Customers WHERE id IN ( SELECT customer_id FROM Renting_history GROUP BY customer_id HAVING COUNT(*) >= 2 )
SELECT v.name, v.Model_year FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT v.name, v.Model_year FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id ORDER BY COUNT(rh.id) DESC LIMIT 1
SELECT v.name FROM "Vehicles" v JOIN "Renting_history" rh ON v.id = rh.vehicles_id ORDER BY rh.total_hours DESC
SELECT v.name FROM "Vehicles" v JOIN "Renting_history" rh ON v.id = rh.vehicles_id ORDER BY rh.total_hours DESC
SELECT d.name FROM "Discount" d JOIN "Renting_history" rh ON d.id = rh.discount_id GROUP BY d.id, d.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.name FROM Discount d JOIN Renting_history rh ON d.id = rh.discount_id GROUP BY d.id, d.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT v.name, v.Type_of_powertrain FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id WHERE rh.total_hours > 30
SELECT v.name, v.Type_of_powertrain FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id WHERE rh.total_hours > 30
SELECT Type_of_powertrain, AVG(City_fuel_economy_rate) AS avg_city_rate, AVG(Highway_fuel_economy_rate) AS avg_highway_rate FROM Vehicles GROUP BY Type_of_powertrain
SELECT "Type_of_powertrain", AVG("City_fuel_economy_rate") AS avg_city_fuel_economy_rate, AVG("Highway_fuel_economy_rate") AS avg_highway_fuel_economy_rate FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT AVG(amount_of_loan) FROM Student_Loans
SELECT AVG(amount_of_loan) FROM Student_Loans
SELECT s."bio_data", s."student_id" FROM "Students" s WHERE s."student_id" IN ( SELECT "student_id" FROM "Classes" GROUP BY "student_id" HAVING COUNT(*) >= 2 ) AND s."student_id" NOT IN ( SELECT "student_id" FROM "Detention" GROUP BY "student_id" HAVING COUNT(*) >= 2 )
SELECT s.bio_data, s.student_id FROM "Students" s WHERE s.student_id IN ( SELECT student_id FROM "Classes" GROUP BY student_id HAVING COUNT(*) >= 2 ) OR s.student_id IN ( SELECT student_id FROM "Detention" GROUP BY student_id HAVING COUNT(*) < 2 )
SELECT DISTINCT T.teacher_details FROM Teachers T JOIN Classes C ON T.teacher_id = C.teacher_id WHERE C.class_details LIKE '%data%' AND C.class_details NOT LIKE 'net%' AND NOT EXISTS ( SELECT 1 FROM Classes C2 WHERE C2.teacher_id = T.teacher_id AND C2.class_details LIKE 'net%' )
SELECT T.teacher_details FROM Teachers T WHERE T.teacher_id IN ( SELECT C.teacher_id FROM Classes C WHERE C.class_details LIKE '%data%' AND C.teacher_id NOT IN ( SELECT C2.teacher_id FROM Classes C2 WHERE C2.class_details LIKE 'net%' ) )
SELECT "bio_data" FROM "Students" WHERE "student_id" NOT IN ( SELECT DISTINCT "student_id" FROM "Detention" UNION SELECT DISTINCT "student_id" FROM "Student_Loans" )
SELECT s.bio_data FROM "Students" s WHERE s.student_id NOT IN ( SELECT DISTINCT student_id FROM "Detention" UNION SELECT DISTINCT student_id FROM "Student_Loans" )
SELECT sl.amount_of_loan, sl.date_of_loan FROM Student_Loans sl JOIN Students s ON sl.student_id = s.student_id JOIN Achievements a ON s.student_id = a.student_id GROUP BY sl.student_loan_id HAVING COUNT(a.achievement_id) >= 2
SELECT sl.amount_of_loan, sl.date_of_loan FROM Student_Loans sl JOIN Students s ON sl.student_id = s.student_id WHERE s.student_id IN ( SELECT student_id FROM Achievements GROUP BY student_id HAVING COUNT(*) >= 2 )
SELECT t.teacher_details, t.teacher_id FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id GROUP BY t.teacher_id ORDER BY COUNT(c.class_id) DESC LIMIT 1
SELECT t.teacher_details, t.teacher_id FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id GROUP BY t.teacher_id ORDER BY COUNT(c.class_id) DESC LIMIT 1
SELECT DISTINCT det.type_code, ref_detention_type.description FROM "Detention" det JOIN "Ref_Detention_Type" ref_detention_type ON det.detention_type_code = ref_detention_type.detention_type_code
SELECT DISTINCT det_type_description FROM "Detention" JOIN "Ref_Detention_Type" ON "Detention"."detention_type_code" = "Ref_Detention_Type"."detention_type_code"
SELECT s.student_details, s.bio_data, at.address_type_description FROM "Students" s JOIN "Students_Addresses" sa ON s.student_id = sa.student_id JOIN "Ref_Address_Types" at ON sa.address_type_code = at.address_type_code
SELECT s.student_details, s.bio_data, at.address_type_description FROM "Students" s JOIN "Students_Addresses" sa ON s.student_id = sa.student_id JOIN "Ref_Address_Types" at ON sa.address_type_code = at.address_type_code
SELECT "Addresses"."address_details", "Students"."bio_data" FROM "Addresses" JOIN "Students_Addresses" ON "Addresses"."address_id" = "Students_Addresses"."address_id" JOIN "Students" ON "Students_Addresses"."student_id" = "Students"."student_id"
SELECT s."bio_data", a."address_details" FROM "Students" s JOIN "Students_Addresses" sa ON s."student_id" = sa."student_id" JOIN "Addresses" a ON sa."address_id" = a."address_id"
SELECT S."bio_data", T."date_of_transcript" FROM "Students" S JOIN "Transcripts" T ON S."student_id" = T."student_id"
SELECT S."bio_data", T."date_of_transcript" FROM "Students" AS S JOIN "Transcripts" AS T ON S."student_id" = T."student_id"
SELECT behaviour_monitoring_details, COUNT(*) AS count FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY count DESC LIMIT 1
SELECT behaviour_monitoring_details, COUNT(*) AS count FROM "Behaviour_Monitoring" GROUP BY behaviour_monitoring_details ORDER BY count DESC LIMIT 1
SELECT s.bio_data, s.student_details FROM Students s JOIN Behaviour_Monitoring bm ON s.student_id = bm.student_id WHERE bm.behaviour_monitoring_details IN ( SELECT behaviour_monitoring_details FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details HAVING COUNT(*) = 3 ) GROUP BY s.student_id HAVING COUNT(DISTINCT behaviour_monitoring_details) = 1 ORDER BY COUNT(*) DESC
SELECT s.bio_data, s.student_details FROM Students s WHERE s.student_id IN ( SELECT student_id FROM Behaviour_Monitoring GROUP BY student_id HAVING COUNT(*) = ( SELECT COUNT(*) FROM Behaviour_Monitoring GROUP BY student_id ORDER BY COUNT(*) DESC LIMIT 1 ) ) AND s.student_id IN ( SELECT student_id FROM Behaviour_Monitoring GROUP BY student_id HAVING COUNT(*) = 3 )
SELECT s.* FROM Students s JOIN Behaviour_Monitoring bm ON s.student_id = bm.student_id WHERE s.student_id IN ( SELECT student_id FROM Behaviour_Monitoring GROUP BY student_id HAVING COUNT(*) = ( SELECT COUNT(*) FROM Behaviour_Monitoring GROUP BY student_id ORDER BY COUNT(*) DESC LIMIT 1 ) ) GROUP BY s.student_id HAVING COUNT(DISTINCT behaviour_monitoring_details) = 1
SELECT s.bio_data FROM "Students" s JOIN "Behaviour_Monitoring" bm ON s.student_id = bm.student_id GROUP BY s.student_id ORDER BY COUNT(bm.behaviour_monitoring_details) DESC LIMIT 1
SELECT S."bio_data", SE."event_date" FROM "Students" AS S JOIN "Student_Events" AS SE ON S."student_id" = SE."student_id"
SELECT s.bio_data, se.event_date FROM "Students" s JOIN "Student_Events" se ON s.student_id = se.student_id
SELECT COUNT(*) AS number, e.event_type_code, rt.event_type_description FROM "Student_Events" e JOIN "Ref_Event_Types" rt ON e.event_type_code = rt.event_type_code GROUP BY e.event_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT event_type_code, event_type_description, COUNT(*) AS student_count FROM Student_Events JOIN Ref_Event_Types ON Student_Events.event_type_code = Ref_Event_Types.event_type_code GROUP BY event_type_code, event_type_description ORDER BY student_count DESC LIMIT 1
SELECT a.achievement_details, at.achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type at ON a.achievement_type_code = at.achievement_type_code
SELECT a.achievement_details, at.achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type at ON a.achievement_type_code = at.achievement_type_code
SELECT COUNT(DISTINCT t.teacher_id) FROM Classes c JOIN Teachers t ON c.teacher_id = t.teacher_id JOIN Students s ON c.student_id = s.student_id WHERE s.student_id NOT IN ( SELECT DISTINCT student_id FROM Achievements )
SELECT COUNT(DISTINCT t.teacher_id) FROM Classes c JOIN Teachers t ON c.teacher_id = t.teacher_id JOIN Students s ON c.student_id = s.student_id WHERE s.student_id NOT IN ( SELECT DISTINCT student_id FROM Achievements )
SELECT "date_of_transcript", "transcript_details" FROM "Transcripts"
SELECT date_of_transcript, transcript_details FROM Transcripts
SELECT achievement_type_code, achievement_details, date_achievement FROM Achievements
SELECT achievement_type_code, achievement_details, date_achievement FROM Achievements
SELECT datetime_detention_start, datetime_detention_end FROM Detention
SELECT datetime_detention_start, datetime_detention_end FROM "Detention"
SELECT * FROM "Students" WHERE "student_details" LIKE '%Suite%'
SELECT "bio_data" FROM "Students" WHERE "student_details" LIKE '%Suite%'
SELECT t.teacher_details, s.student_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Students s ON c.student_id = s.student_id
SELECT t.teacher_details, s.student_details FROM Classes c JOIN Teachers t ON c.teacher_id = t.teacher_id JOIN Students s ON c.student_id = s.student_id
SELECT COUNT(*) AS max_courses, teacher_id FROM Classes GROUP BY teacher_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT teacher_id, COUNT(*) AS num_courses FROM Classes GROUP BY teacher_id ORDER BY num_courses DESC LIMIT 1
SELECT COUNT(*) AS max_courses, student_id FROM Classes GROUP BY student_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT student_id, COUNT(*) AS num_courses FROM Classes GROUP BY student_id ORDER BY num_courses DESC LIMIT 1
SELECT s.student_id, s.student_details FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id HAVING COUNT(c.class_id) = 2
SELECT s.student_id, s.student_details FROM "Students" s JOIN "Classes" c ON s.student_id = c.student_id GROUP BY s.student_id HAVING COUNT(c.class_id) = 2
SELECT "detention_type_code", "detention_type_description" FROM "Ref_Detention_Type" WHERE "detention_type_code" IN ( SELECT "detention_type_code" FROM "Detention" GROUP BY "detention_type_code" ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT "detention_type_code", "detention_type_description" FROM "Ref_Detention_Type" WHERE "detention_type_code" IN ( SELECT "detention_type_code" FROM "Detention" GROUP BY "detention_type_code" ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT s.bio_data, s.student_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id GROUP BY s.student_id HAVING SUM(sl.amount_of_loan) > (SELECT AVG(amount_of_loan) FROM Student_Loans)
SELECT s."bio_data", s."student_details" FROM "Students" s JOIN "Student_Loans" sl ON s."student_id" = sl."student_id" WHERE sl."amount_of_loan" > (SELECT AVG("amount_of_loan") FROM "Student_Loans")
SELECT MIN(date_of_loan) FROM Student_Loans
SELECT MIN(date_of_loan) FROM Student_Loans
SELECT s.bio_data, s.student_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id ORDER BY sl.amount_of_loan ASC LIMIT 1
SELECT s.bio_data, s.student_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id ORDER BY sl.amount_of_loan ASC LIMIT 1
SELECT t.date_of_transcript FROM "Transcripts" t JOIN "Students" s ON t.student_id = s.student_id JOIN "Student_Loans" sl ON s.student_id = sl.student_id WHERE sl.student_loan_id = ( SELECT MAX(sl2.amount_of_loan) FROM "Student_Loans" sl2 ) ORDER BY t.date_of_transcript DESC LIMIT 1
SELECT t.date_of_transcript FROM "Transcripts" t JOIN "Students" s ON t.student_id = s.student_id JOIN "Student_Loans" sl ON s.student_id = sl.student_id ORDER BY sl.amount_of_loan DESC LIMIT 1
SELECT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Students s ON c.student_id = s.student_id JOIN Transcripts tr ON s.student_id = tr.student_id WHERE tr.date_of_transcript = ( SELECT MIN(tr2.date_of_transcript) FROM Transcripts tr2 JOIN Students s2 ON tr2.student_id = s2.student_id ) ORDER BY t.teacher_id
SELECT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Students s ON c.student_id = s.student_id JOIN Transcripts tr ON s.student_id = tr.student_id WHERE tr.date_of_transcript = ( SELECT MIN(tr2.date_of_transcript) FROM Transcripts tr2 JOIN Students s2 ON tr2.student_id = s2.student_id ) ORDER BY t.teacher_details
SELECT student_id, SUM(amount_of_loan) AS total_loan FROM Student_Loans GROUP BY student_id
SELECT s.student_id, SUM(sl.amount_of_loan) AS total_loan_amount FROM "Students" s JOIN "Student_Loans" sl ON s.student_id = sl.student_id GROUP BY s.student_id
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS course_count FROM "Students" s JOIN "Classes" c ON s.student_id = c.student_id GROUP BY s.student_id
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS num_courses FROM Students s LEFT JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data
SELECT COUNT(DISTINCT student_id) FROM "Detention"
SELECT COUNT(DISTINCT student_id) FROM "Detention"
SELECT address_type_code, address_type_description FROM Ref_Address_Types WHERE address_type_code = ( SELECT address_type_code FROM Students_Addresses GROUP BY address_type_code ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT address_type_code, address_type_description FROM Ref_Address_Types INNER JOIN Students_Addresses ON Ref_Address_Types.address_type_code = Students_Addresses.address_type_code GROUP BY address_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT s.bio_data FROM "Students" s WHERE s.student_id NOT IN ( SELECT DISTINCT student_id FROM "Student_Loans" ) AND s.student_id IN ( SELECT DISTINCT student_id FROM "Student_Events" )
SELECT s.bio_data FROM "Students" s WHERE s.student_id IN (SELECT student_id FROM "Student_Events") AND s.student_id NOT IN (SELECT student_id FROM "Student_Loans")
SELECT sa.date_from, sa.date_to FROM "Students_Addresses" sa JOIN "Students" s ON sa.student_id = s.student_id JOIN "Transcripts" t ON s.student_id = t.student_id GROUP BY sa.student_address_id, sa.address_id, sa.address_type_code, sa.student_id HAVING COUNT(t.transcript_id) = 2
SELECT a.address_details, a.address_id, s.student_id, sa.date_from, sa.date_to FROM "Students_Addresses" sa JOIN "Addresses" a ON sa.address_id = a.address_id JOIN "Students" s ON sa.student_id = s.student_id JOIN "Transcripts" t ON s.student_id = t.student_id GROUP BY s.student_id HAVING COUNT(t.transcript_id) = 2
SELECT datetime_detention_start FROM Detention
SELECT datetime_detention_start FROM "Detention"
SELECT Name FROM Author
SELECT Name FROM Author
SELECT "Name", "Address" FROM "Client"
SELECT "Name", "Address" FROM "Client"
SELECT Title, ISBN, SalePrice FROM Book
SELECT Title, ISBN, SalePrice FROM Book
SELECT COUNT(*) FROM "Book"
SELECT COUNT(*) FROM "Book"
SELECT COUNT(*) FROM "Author"
SELECT COUNT(*) FROM "Author"
SELECT COUNT(*) FROM "Client"
SELECT COUNT(*) FROM "Client"
SELECT Name, Address FROM "Client" ORDER BY Name
SELECT Name, Address FROM "Client" ORDER BY Name
SELECT B.Title, A.Name FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor
SELECT B.Title AS BookName, A.Name AS AuthorName FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor
SELECT "Orders"."IdOrder", "Client"."Name" FROM "Orders" JOIN "Client" ON "Orders"."IdClient" = "Client"."IdClient"
SELECT "Orders"."IdOrder", "Client"."Name" FROM "Orders" JOIN "Client" ON "Orders"."IdClient" = "Client"."IdClient"
SELECT a.Name, COUNT(ab.ISBN) AS num_books FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author GROUP BY a.idAuthor
SELECT a.Name, COUNT(b.ISBN) AS num_books FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author JOIN Book b ON ab.ISBN = b.ISBN GROUP BY a.idAuthor
SELECT B.ISBN, COUNT(BO.IdOrder) AS number_of_orders FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN GROUP BY B.ISBN
SELECT B.ISBN, COUNT(BO.IdOrder) AS order_count FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN GROUP BY B.ISBN
SELECT B.ISBN, SUM(BO.amount) AS total_amount FROM "Books_Order" BO JOIN "Book" B ON BO.ISBN = B.ISBN GROUP BY B.ISBN
SELECT B.ISBN, SUM(BO.amount) AS total_amount FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN GROUP BY B.ISBN
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY COUNT(bo.IdOrder) DESC LIMIT 1
SELECT B.Title FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN GROUP BY B.ISBN ORDER BY COUNT(BO.IdOrder) DESC LIMIT 1
SELECT B.Title, B.PurchasePrice FROM Book B JOIN Books_Order BO ON B.ISBN = BO.ISBN GROUP BY B.ISBN ORDER BY SUM(BO.amount) DESC LIMIT 1
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT DISTINCT B.Title FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN
SELECT DISTINCT B.Title FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN JOIN "Orders" O ON BO.IdOrder = O.IdOrder
SELECT DISTINCT "Name" FROM "Client" WHERE "IdClient" IN (SELECT "IdClient" FROM "Orders")
SELECT DISTINCT C.Name FROM "Client" C JOIN "Orders" O ON C."IdClient" = O."IdClient"
SELECT "Client"."Name", COUNT("Orders"."IdOrder") AS "Number of Orders" FROM "Client" JOIN "Orders" ON "Client"."IdClient" = "Orders"."IdClient" GROUP BY "Client"."IdClient"
SELECT C."Name", COUNT(O."IdOrder") AS OrderCount FROM "Client" C JOIN "Orders" O ON C."IdClient" = O."IdClient" GROUP BY C."IdClient"
SELECT Name FROM "Client" WHERE IdClient = (SELECT IdClient FROM "Orders" GROUP BY IdClient ORDER BY COUNT(*) DESC LIMIT 1)
SELECT C.Name FROM "Client" C JOIN "Orders" O ON C."IdClient" = O."IdClient" GROUP BY C."IdClient" ORDER BY COUNT(O."IdOrder") DESC LIMIT 1
SELECT C.Name, SUM(BO.amount) AS TotalAmount FROM "Client" C JOIN "Orders" O ON C."IdClient" = O."IdClient" JOIN "Books_Order" BO ON O."IdOrder" = BO."IdOrder" GROUP BY C."IdClient", C.Name
SELECT c."Name", SUM(b."amount") AS total_amount FROM "Client" c JOIN "Orders" o ON c."IdClient" = o."IdClient" JOIN "Books_Order" bo ON o."IdOrder" = bo."IdOrder" JOIN "Book" b ON bo."ISBN" = b."ISBN" GROUP BY c."IdClient", c."Name"
SELECT C.Name FROM "Client" C JOIN "Orders" O ON C."IdClient" = O."IdClient" JOIN "Books_Order" BO ON O."IdOrder" = BO."IdOrder" JOIN "Book" B ON BO.ISBN = B.ISBN GROUP BY C."IdClient", C.Name ORDER BY SUM(BO.amount) DESC LIMIT 1
SELECT C.Name FROM "Client" C JOIN "Orders" O ON C."IdClient" = O."IdClient" JOIN "Books_Order" BO ON O."IdOrder" = BO."IdOrder" JOIN "Book" B ON BO.ISBN = B.ISBN GROUP BY C."IdClient", C.Name ORDER BY SUM(BO.amount) DESC LIMIT 1
SELECT B.Title FROM "Book" B WHERE B.ISBN NOT IN (SELECT ISBN FROM "Books_Order")
SELECT B.Title FROM "Book" B WHERE B.ISBN NOT IN (SELECT DISTINCT ISBN FROM "Books_Order")
SELECT Name FROM "Client" WHERE "IdClient" NOT IN (SELECT DISTINCT "IdClient" FROM "Orders")
SELECT Name FROM "Client" WHERE "IdClient" NOT IN (SELECT DISTINCT "IdClient" FROM "Orders")
SELECT MAX(SalePrice) AS max_sale_price, MIN(SalePrice) AS min_sale_price FROM Book
SELECT MAX(SalePrice) AS max_sale_price, MIN(SalePrice) AS min_sale_price FROM Book
SELECT AVG("Book"."PurchasePrice") AS avg_purchase_price, AVG("Book"."SalePrice") AS avg_sale_price FROM "Book"
SELECT AVG("Book"."PurchasePrice") AS avg_purchase_price, AVG("Book"."SalePrice") AS avg_sale_price FROM "Book"
SELECT MAX(SalePrice - PurchasePrice) FROM Book
SELECT MAX(SalePrice - PurchasePrice) FROM "Book"
SELECT Title FROM Book WHERE SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book WHERE SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book WHERE SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book WHERE SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book WHERE PurchasePrice = (SELECT MAX(PurchasePrice) FROM Book)
SELECT Title FROM Book ORDER BY PurchasePrice DESC LIMIT 1
SELECT AVG(B.SalePrice) FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor WHERE A.Name = 'George Orwell'
SELECT AVG(B.SalePrice) FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor WHERE A.Name = 'George Orwell'
SELECT B.SalePrice FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor WHERE A.Name = 'Plato'
SELECT B.SalePrice FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor WHERE A.Name = 'Plato'
SELECT Title FROM Book WHERE Author = 'George Orwell' ORDER BY SalePrice ASC LIMIT 1
SELECT B.Title FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN WHERE AB.Author = (SELECT idAuthor FROM "Author" WHERE Name = 'George Orwell') ORDER BY B.SalePrice ASC LIMIT 1
SELECT B.Title FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN WHERE AB.Author = (SELECT idAuthor FROM "Author" WHERE Name = 'Plato') AND B.SalePrice < (SELECT AVG(SalePrice) FROM "Book")
SELECT B.Title FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor WHERE A.Name = 'Plato' AND B.SalePrice < (SELECT AVG(SalePrice) FROM "Book")
SELECT Name FROM Author WHERE idAuthor IN (SELECT Author FROM Author_Book WHERE ISBN = (SELECT ISBN FROM Book WHERE Title = 'Pride and Prejudice'))
SELECT Name FROM Author WHERE idAuthor IN (SELECT Author FROM Author_Book WHERE ISBN = (SELECT ISBN FROM Book WHERE Title = 'Pride and Prejudice'))
SELECT B.Title FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor WHERE A.Name LIKE '%Plato%'
SELECT B.Title FROM "Book" B JOIN "Author_Book" AB ON B.ISBN = AB.ISBN JOIN "Author" A ON AB.Author = A.idAuthor WHERE A.Name LIKE '%Plato%'
SELECT COUNT(*) FROM "Books_Order" WHERE "ISBN" = (SELECT "ISBN" FROM "Book" WHERE "Title" = 'Pride and Prejudice')
SELECT COUNT(*) FROM "Books_Order" bo JOIN "Orders" o ON bo."IdOrder" = o."IdOrder" JOIN "Book" b ON bo."ISBN" = b."ISBN" WHERE b."Title" = 'Pride and Prejudice'
SELECT DISTINCT o."IdOrder" FROM "Orders" o JOIN "Books_Order" bo1 ON o."IdOrder" = bo1."IdOrder" JOIN "Books_Order" bo2 ON o."IdOrder" = bo2."IdOrder" JOIN "Book" b1 ON bo1."ISBN" = b1."ISBN" JOIN "Book" b2 ON bo2."ISBN" = b2."ISBN" WHERE (b1."Title" = 'Pride and Prejudice' OR b2."Title" = 'The Little Prince')
SELECT DISTINCT o."IdOrder" FROM "Books_Order" bo JOIN "Orders" o ON bo."IdOrder" = o."IdOrder" JOIN "Book" b ON bo."ISBN" = b."ISBN" WHERE b."Title" IN ('Pride and Prejudice', 'The Little Prince') GROUP BY o."IdOrder" HAVING COUNT(DISTINCT b."Title") = 2
SELECT DISTINCT b.ISBN FROM "Book" b JOIN "Books_Order" bo1 ON b.ISBN = bo1.ISBN JOIN "Orders" o1 ON bo1.IdOrder = o1.IdOrder JOIN "Client" c1 ON o1.IdClient = c1.IdClient JOIN "Books_Order" bo2 ON b.ISBN = bo2.ISBN JOIN "Orders" o2 ON bo2.IdOrder = o2.IdOrder JOIN "Client" c2 ON o2.IdClient = c2.IdClient WHERE c1.Name = 'Peter Doe' AND c2.Name = 'James Smith'
SELECT DISTINCT B.ISBN FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN JOIN "Orders" O ON BO.IdOrder = O.IdOrder JOIN "Client" C ON O.IdClient = C.IdClient WHERE C.Name = 'Peter Doe' AND C.Name = 'James Smith'
SELECT DISTINCT B.Title FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN JOIN "Orders" O ON BO.IdOrder = O.IdOrder JOIN "Client" C ON O.IdClient = C.IdClient WHERE C.Name = 'Peter Doe' AND C.Name != 'James Smith'
SELECT DISTINCT B.Title FROM "Book" B JOIN "Books_Order" BO ON B.ISBN = BO.ISBN JOIN "Orders" O ON BO.IdOrder = O.IdOrder JOIN "Client" C ON O.IdClient = C.IdClient WHERE C.Name = 'Peter Doe' AND B.ISBN NOT IN ( SELECT B2.ISBN FROM "Book" B2 JOIN "Books_Order" BO2 ON B2.ISBN = BO2.ISBN JOIN "Orders" O2 ON BO2.IdOrder = O2.IdOrder JOIN "Client" C2 ON O2.IdClient = C2.IdClient WHERE C2.Name = 'James Smith' )
SELECT C.Name FROM "Client" C JOIN "Orders" O ON C."IdClient" = O."IdClient" JOIN "Books_Order" BO ON O."IdOrder" = BO."IdOrder" JOIN "Book" B ON BO.ISBN = B.ISBN WHERE B.Title = 'Pride and Prejudice'
SELECT C.Name FROM "Client" C JOIN "Orders" O ON C."IdClient" = O."IdClient" JOIN "Books_Order" BO ON O."IdOrder" = BO."IdOrder" JOIN "Book" B ON BO.ISBN = B.ISBN JOIN "Author_Book" AB ON B.ISBN = AB.ISBN WHERE B.Title = 'Pride and Prejudice'
SELECT COUNT(*) FROM "book"
SELECT Title FROM "book" ORDER BY Title ASC
SELECT Title FROM book ORDER BY Pages DESC
SELECT "Type", "Release" FROM "book"
SELECT Title, MAX(Chapters) AS max_chapters, MIN(Chapters) AS min_chapters FROM "book" GROUP BY "Book_ID"
SELECT Title FROM "book" WHERE Type != 'Poet'
SELECT AVG(Rating) FROM review
SELECT "Title", "Rating" FROM "book" JOIN "review" ON "book"."Book_ID" = "review"."Book_ID"
SELECT r.Rating FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Chapters = (SELECT MAX(Chapters) FROM book)
SELECT r.Rank FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Pages = (SELECT MIN(Pages) FROM book) ORDER BY r.Rank LIMIT 1
SELECT b.Title FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Rank DESC LIMIT 1
SELECT AVG(r.Readers_in_Million) FROM review r JOIN "book" b ON r.Book_ID = b.Book_ID WHERE b.Type = 'Novel'
SELECT "Type", COUNT(*) AS "Number_of_Books" FROM "book" GROUP BY "Type"
SELECT Type, COUNT(*) AS count FROM "book" GROUP BY Type ORDER BY count DESC LIMIT 1
SELECT "Type" FROM "book" GROUP BY "Type" HAVING COUNT(*) >= 3
SELECT b.Title FROM "book" b JOIN "review" r ON b."Book_ID" = r."Book_ID" ORDER BY r."Rating" ASC
SELECT b."Title", b."Audio", r."Readers_in_Million" FROM "book" b JOIN "review" r ON b."Book_ID" = r."Book_ID" ORDER BY r."Readers_in_Million" DESC
SELECT COUNT(*) FROM book WHERE Book_ID NOT IN (SELECT Book_ID FROM review)
SELECT "Type" FROM "book" WHERE "Chapters" > 75 INTERSECT SELECT "Type" FROM "book" WHERE "Chapters" < 50
SELECT COUNT(DISTINCT Type) FROM "book"
SELECT "book"."Type", "book"."Title" FROM "book" WHERE "book"."Book_ID" NOT IN (SELECT "Book_ID" FROM "review")
SELECT COUNT(*) FROM "customer"
SELECT COUNT(*) FROM "customer"
SELECT Name FROM "customer" ORDER BY Level_of_Membership ASC
SELECT Name FROM customer ORDER BY Level_of_Membership ASC
SELECT "Nationality", "Card_Credit" FROM "customer"
SELECT "Nationality", "Card_Credit" FROM "customer"
SELECT Name FROM "customer" WHERE "Nationality" IN ('England', 'Australia')
SELECT Name FROM "customer" WHERE "Nationality" IN ('England', 'Australia')
SELECT AVG("Card_Credit") FROM "customer" WHERE "Level_of_Membership" > 1
SELECT AVG("Card_Credit") FROM "customer" WHERE "Level_of_Membership" > 1
SELECT "Card_Credit" FROM "customer" ORDER BY "Level_of_Membership" DESC LIMIT 1
SELECT "Card_Credit" FROM "customer" ORDER BY "Level_of_Membership" DESC LIMIT 1
SELECT "Nationality", COUNT(*) AS customer_count FROM "customer" GROUP BY "Nationality"
SELECT "Nationality", COUNT(*) AS customer_count FROM "customer" GROUP BY "Nationality"
SELECT Nationality, COUNT(*) AS count FROM customer GROUP BY Nationality ORDER BY count DESC LIMIT 1
SELECT Nationality, COUNT(*) AS customer_count FROM customer GROUP BY Nationality ORDER BY customer_count DESC LIMIT 1
SELECT DISTINCT "Nationality" FROM "customer" WHERE "Card_Credit" < 50 UNION SELECT DISTINCT "Nationality" FROM "customer" WHERE "Card_Credit" > 75
SELECT DISTINCT "Nationality" FROM "customer" WHERE "Card_Credit" > 50 INTERSECT SELECT DISTINCT "Nationality" FROM "customer" WHERE "Card_Credit" < 75
SELECT c.Name, co.Dish_Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID
SELECT c.Name, co.Dish_Name FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID
SELECT c.Name, co.Dish_Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name, co.Dish_Name FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name, SUM(co.Quantity) AS Total_Quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name
SELECT c.Name, SUM(co.Quantity) AS Total_Quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name
SELECT c.Name, SUM(co.Quantity) AS total_quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID HAVING SUM(co.Quantity) > 1
SELECT c.Name FROM "customer" c JOIN "customer_order" co ON c."Customer_ID" = co."Customer_ID" GROUP BY c."Customer_ID" HAVING SUM(co."Quantity") > 1
SELECT DISTINCT Manager FROM branch
SELECT DISTINCT Manager FROM branch
SELECT Name FROM customer WHERE Customer_ID NOT IN (SELECT DISTINCT Customer_ID FROM customer_order)
SELECT c.Name FROM "customer" c WHERE c.Customer_ID NOT IN (SELECT DISTINCT Customer_ID FROM "customer_order")
SELECT COUNT(*) FROM "member"
SELECT Name FROM member ORDER BY Age ASC
SELECT "Name", "Nationality" FROM "member"
SELECT Name FROM member WHERE Nationality != 'England'
SELECT Name FROM member WHERE Age IN (19, 20)
SELECT Name FROM member ORDER BY Age ASC LIMIT 1
SELECT "Nationality", COUNT(*) AS member_count FROM "member" GROUP BY "Nationality"
SELECT Nationality, COUNT(*) AS count, COUNT(*) OVER (PARTITION BY Nationality) AS rank FROM "member" ORDER BY rank DESC LIMIT 1
SELECT Nationality FROM "member" GROUP BY Nationality HAVING COUNT(Member_ID) >= 2
SELECT m.Name AS "Leader_Name", c.Club_Name FROM "club_leader" cl JOIN "member" m ON cl.Member_ID = m.Member_ID JOIN "club" c ON cl.Club_ID = c.Club_ID
SELECT m.Name FROM "member" m JOIN "club_leader" cl ON m."Member_ID" = cl."Member_ID" JOIN "club" c ON cl."Club_ID" = c."Club_ID" WHERE c."Overall_Ranking" > 100
SELECT m.Name FROM "member" m JOIN "club_leader" cl ON m.Member_ID = cl.Member_ID WHERE cl.Year_Join < '2018'
SELECT "club"."Team_Leader" FROM "club" WHERE "club"."Club_Name" = 'Houston'
SELECT m.Name FROM "member" m WHERE m.Member_ID NOT IN (SELECT Member_ID FROM "club_leader")
SELECT DISTINCT "Nationality" FROM "member" WHERE "Age" > 22 INTERSECT SELECT DISTINCT "Nationality" FROM "member" WHERE "Age" < 19
SELECT AVG(m.Age) FROM "member" m JOIN "club_leader" cl ON m.Member_ID = cl.Member_ID
SELECT Club_Name FROM club WHERE Club_Name LIKE '%state%'
SELECT "Collection_Subset_Name" FROM "Collection_Subsets"
SELECT "Collection_Subset_Name" FROM "Collection_Subsets"
SELECT "Collection_Subset_Details" FROM "Collection_Subsets" WHERE "Collection_Subset_Name" = 'Top collection'
SELECT c.* FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Top collection'
SELECT "Document_Subset_Name" FROM "Document_Subsets"
SELECT "Document_Subset_Name" FROM "Document_Subsets"
SELECT "Document_Subset_Details" FROM "Document_Subsets" WHERE "Document_Subset_Name" = 'Best for 2000'
SELECT "Document_Subset_Details" FROM "Document_Subsets" WHERE "Document_Subset_Name" = 'Best for 2000'
SELECT "Document_Object_ID" FROM "Document_Objects"
SELECT "Document_Object_ID" FROM "Document_Objects"
SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Owner" = 'Marlin'
SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Owner" = 'Marlin'
SELECT Owner FROM Document_Objects WHERE Description = 'Braeden Collection'
SELECT Owner FROM Document_Objects WHERE Document_Object_ID IN (SELECT Document_Object_ID FROM Documents_in_Collections WHERE Collection_ID IN (SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Braeden Collection'))
SELECT Owner FROM Document_Objects WHERE Document_Object_ID = (SELECT Parent_Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin')
SELECT DISTINCT Owner FROM Document_Objects WHERE Owner = 'Marlin' AND Parent_Document_Object_ID IS NOT NULL
SELECT DISTINCT "Collection_Description" FROM "Collections" WHERE "Collection_ID" = ( SELECT "Collection_ID" FROM "Documents_in_Collections" WHERE "Document_Object_ID" = ( SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Parent_Document_Object_ID" IS NOT NULL ) )
SELECT DISTINCT "Description" FROM "Document_Objects" WHERE "Parent_Document_Object_ID" IS NOT NULL
SELECT COUNT(*) FROM Document_Objects WHERE Owner = 'Marlin'
SELECT COUNT(*) FROM Document_Objects WHERE Owner = 'Marlin'
SELECT DO.ID FROM "Document_Objects" DO WHERE DO.ID NOT IN ( SELECT Parent_Document_Object_ID FROM "Document_Objects" WHERE Parent_Document_Object_ID IS NOT NULL )
SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Document_Object_ID" NOT IN ( SELECT "Parent_Document_Object_ID" FROM "Document_Objects" )
SELECT DO1.Document_Object_ID, COUNT(DO2.Document_Object_ID) AS child_count FROM Document_Objects DO1 JOIN Document_Subset_Members DSM ON DO1.Document_Object_ID = DSM.Related_Document_Object_ID JOIN Document_Objects DO2 ON DSM.Document_Object_ID = DO2.Document_Object_ID GROUP BY DO1.Document_Object_ID
SELECT "Document_Object_ID" AS "Parent_Document_ID", COUNT("Document_Object_ID") AS "Number_of_Children" FROM "Document_Objects" GROUP BY "Document_Object_ID"
SELECT Collection_Name FROM Collections
SELECT Collection_Name FROM Collections
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Collection_Name FROM Collections WHERE Collection_Name = 'Nice' AND Parent_Collection_ID IS NOT NULL
SELECT Collection_Name FROM Collections WHERE Collection_ID = ( SELECT Related_Collection_ID FROM Collection_Subset_Members WHERE Collection_Subset_ID IN ( SELECT Collection_Subset_ID FROM Collection_Subsets WHERE Collection_Subset_Name = 'Nice' ) )
SELECT Collection_Name FROM Collections WHERE Collection_ID NOT IN ( SELECT Related_Collection_ID FROM Collection_Subset_Members )
SELECT Collection_Name FROM Collections WHERE Parent_Collection_ID IS NULL
SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Document_Object_ID" IN ( SELECT "Document_Object_ID" FROM "Document_Subset_Members" GROUP BY "Document_Object_ID" HAVING COUNT("Document_Object_ID") > 1 )
SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Document_Object_ID" IN ( SELECT "Parent_Document_Object_ID" FROM "Document_Objects" GROUP BY "Parent_Document_Object_ID" HAVING COUNT(*) > 1 )
SELECT COUNT(*) FROM "Collections" c1 WHERE c1.Parent_Collection_ID = (SELECT Collection_ID FROM "Collections" WHERE Collection_Name = 'Best')
SELECT COUNT(*) FROM Collections c1 WHERE c1.Parent_Collection_ID = (SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best')
SELECT DISTINCT "Document_Subset_Members"."Document_Object_ID" FROM "Document_Subset_Members" JOIN "Document_Objects" ON "Document_Subset_Members"."Related_Document_Object_ID" = "Document_Objects"."Document_Object_ID" WHERE "Document_Objects"."Owner" = 'Ransom'
SELECT DISTINCT "Document_Subset_Members".Related_Document_Object_ID FROM "Document_Subset_Members" JOIN "Document_Objects" ON "Document_Subset_Members".Document_Object_ID = "Document_Objects".Document_Object_ID WHERE "Document_Objects".Owner = 'Ransom'
SELECT cs.Collection_Subset_ID, cs.Collection_Subset_Name, COUNT(c.Collection_ID) AS collection_count FROM Collection_Subsets cs JOIN Collection_Subset_Members csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID GROUP BY cs.Collection_Subset_ID, cs.Collection_Subset_Name
SELECT cs.Collection_Subset_ID, cs.Collection_Subset_Name, COUNT(c.Collection_ID) AS collection_count FROM Collection_Subsets cs JOIN Collection_Subset_Members csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID JOIN Collections c ON csm.Related_Collection_ID = c.Collection_ID GROUP BY cs.Collection_Subset_ID, cs.Collection_Subset_Name
SELECT "Document_Object_ID", COUNT(*) AS child_count FROM "Document_Objects" WHERE "Document_Object_ID" = "Parent_Document_Object_ID" GROUP BY "Document_Object_ID" ORDER BY child_count DESC LIMIT 1
SELECT "Document_Object_ID", COUNT(*) AS child_count FROM "Document_Objects" WHERE "Document_Object_ID" = "Parent_Document_Object_ID" GROUP BY "Document_Object_ID"
SELECT "Document_Object_ID", COUNT(*) AS related_count FROM "Document_Subset_Members" GROUP BY "Document_Object_ID" ORDER BY related_count ASC LIMIT 1
SELECT DO.ID FROM Document_Objects AS DO INNER JOIN Documents_in_Collections AS DIC ON DO.ID = DIC.Document_Object_ID GROUP BY DO.ID ORDER BY COUNT(DIC.Document_Object_ID) ASC LIMIT 1
SELECT doc1.Document_Object_ID, COUNT(doc2.Document_Object_ID) AS num_related FROM Document_Objects doc1 JOIN Document_Subset_Members dsm ON doc1.Document_Object_ID = dsm.Document_Object_ID JOIN Document_Objects doc2 ON dsm.Related_Document_Object_ID = doc2.Document_Object_ID GROUP BY doc1.Document_Object_ID HAVING COUNT(doc2.Document_Object_ID) BETWEEN 2 AND 4
SELECT DO.ID, COUNT(DOM.ID) AS related_count FROM Document_Objects DO JOIN Document_Subset_Members DSM ON DO.ID = DSM.Document_Object_ID JOIN Document_Objects DOM ON DSM.Related_Document_Object_ID = DOM.ID GROUP BY DO.ID HAVING COUNT(DOM.ID) BETWEEN 2 AND 4
SELECT DISTINCT "Owner" FROM "Document_Objects" WHERE "Document_Object_ID" IN ( SELECT "Related_Document_Object_ID" FROM "Document_Subset_Members" WHERE "Document_Object_ID" IN ( SELECT "Document_Object_ID" FROM "Documents_in_Collections" WHERE "Collection_ID" IN ( SELECT "Collection_ID" FROM "Collection_Subset_Members" WHERE "Collection_Subset_ID" IN ( SELECT "Collection_Subset_ID" FROM "Collection_Subset_Members" WHERE "Related_Collection_ID" IN ( SELECT "Collection_ID" FROM "Collections" WHERE "Collection_Name" = 'Braeden' ) ) ) ) ) AND "Owner" != 'Braeden'
SELECT DISTINCT "Owner" FROM "Document_Objects" WHERE "Document_Object_ID" IN ( SELECT "Related_Document_Object_ID" FROM "Document_Subset_Members" WHERE "Document_Object_ID" IN ( SELECT "Document_Object_ID" FROM "Documents_in_Collections" WHERE "Collection_ID" IN ( SELECT "Collection_ID" FROM "Collection_Subset_Members" WHERE "Collection_Subset_ID" IN ( SELECT "Collection_Subset_ID" FROM "Collection_Subsets" WHERE "Collection_Subset_Name" = 'Braeden' ) ) ) )
SELECT DISTINCT ds."Document_Subset_Name" FROM "Document_Subset_Members" dsm JOIN "Document_Subsets" ds ON dsm."Document_Subset_ID" = ds."Document_Subset_ID" JOIN "Document_Objects" do ON dsm."Document_Object_ID" = do."Document_Object_ID" WHERE do."Owner" = 'Braeden'
SELECT DISTINCT ds."Document_Subset_Name" FROM "Document_Subset_Members" dsm JOIN "Document_Subsets" ds ON dsm."Document_Subset_ID" = ds."Document_Subset_ID" JOIN "Document_Objects" do ON dsm."Document_Object_ID" = do."Document_Object_ID" WHERE do."Owner" = 'Braeden'
SELECT ds."Document_Subset_ID", ds."Document_Subset_Name", COUNT(DISTINCT dmo."Document_Object_ID") AS num_docs FROM "Document_Subsets" ds JOIN "Document_Subset_Members" dsm ON ds."Document_Subset_ID" = dsm."Document_Subset_ID" JOIN "Document_Objects" dmo ON dsm."Document_Object_ID" = dmo."Document_Object_ID" GROUP BY ds."Document_Subset_ID", ds."Document_Subset_Name"
SELECT "Document_Subset_ID", "Document_Subset_Name", COUNT(DISTINCT "Document_Object_ID") AS "Number_of_Documents" FROM "Document_Subsets" JOIN "Document_Subset_Members" ON "Document_Subsets"."Document_Subset_ID" = "Document_Subset_Members"."Document_Subset_ID" GROUP BY "Document_Subset_ID", "Document_Subset_Name"
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT dmo.Document_Object_ID) AS num_docs FROM "Document_Subsets" ds JOIN "Document_Subset_Members" dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN "Document_Objects" dmo ON dsm.Document_Object_ID = dmo.Document_Object_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY num_docs DESC LIMIT 1
SELECT ds."Document_Subset_ID", ds."Document_Subset_Name", COUNT(DISTINCT dmo."Document_Object_ID") AS document_count FROM "Document_Subsets" ds JOIN "Document_Subset_Members" dsm ON ds."Document_Subset_ID" = dsm."Document_Subset_ID" JOIN "Document_Objects" dmo ON dsm."Document_Object_ID" = dmo."Document_Object_ID" GROUP BY ds."Document_Subset_ID", ds."Document_Subset_Name" ORDER BY document_count DESC LIMIT 1
SELECT DO.Document_Object_ID FROM "Document_Subset_Members" DSM JOIN "Document_Objects" DO ON DSM."Document_Object_ID" = DO."Document_Object_ID" WHERE DSM."Document_Subset_ID" IN ( SELECT "Document_Subset_ID" FROM "Document_Subsets" WHERE "Document_Subset_Name" = 'Best for 2000' )
SELECT DO.Document_Object_ID FROM "Document_Subset_Members" DSM JOIN "Document_Objects" DO ON DSM."Document_Object_ID" = DO."Document_Object_ID" WHERE DSM."Document_Subset_ID" IN (SELECT "Document_Subset_ID" FROM "Document_Subsets" WHERE "Document_Subset_Name" = 'Best for 2000')
SELECT "Document_Subset_Name", "Document_Object_ID" FROM "Document_Subset_Members" WHERE "Document_Object_ID" IS NOT NULL
SELECT ds."Document_Subset_Name", do."Document_Object_ID" FROM "Document_Subset_Members" dsm JOIN "Document_Subsets" ds ON dsm."Document_Subset_ID" = ds."Document_Subset_ID" JOIN "Document_Objects" do ON dsm."Document_Object_ID" = do."Document_Object_ID" WHERE do."Document_Object_ID" = 1
SELECT c.Collection_Name FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Ransom '
SELECT c.Collection_Name FROM "Document_Objects" do JOIN "Collections" c ON do.Document_Object_ID = c.Collection_ID WHERE do.Owner = 'Ransom'
SELECT COUNT(*) AS count, Document_Object_ID FROM Documents_in_Collections GROUP BY Document_Object_ID
SELECT "Document_Object_ID", COUNT(*) AS collection_count FROM "Documents_in_Collections" GROUP BY "Document_Object_ID"
SELECT COUNT(*) FROM Documents_in_Collections WHERE Collection_ID IN (SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best')
SELECT COUNT(*) FROM Documents_in_Collections WHERE Collection_ID IN (SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best')
SELECT DO.Document_Object_ID FROM "Document_Objects" DO JOIN "Documents_in_Collections" DIC ON DO.Document_Object_ID = DIC.Document_Object_ID JOIN "Collections" C ON DIC.Collection_ID = C.Collection_ID WHERE C.Collection_Name = 'Best'
SELECT COUNT(DISTINCT DOC.Document_Object_ID) FROM "Document_Objects" AS DOC JOIN "Documents_in_Collections" AS DIC ON DOC.Document_Object_ID = DIC.Document_Object_ID JOIN "Collections" AS COL ON DIC.Collection_ID = COL.Collection_ID WHERE COL.Collection_Name = 'Best'
SELECT c.Collection_Name, c.Collection_ID, COUNT(DOC.Document_Object_ID) AS Num_Documents FROM Collections c JOIN Documents_in_Collections DOC ON c.Collection_ID = DOC.Collection_ID GROUP BY c.Collection_ID ORDER BY Num_Documents DESC LIMIT 1
SELECT c.Collection_Name, c.Collection_ID, COUNT(DOC.Document_Object_ID) AS document_count FROM Collections c JOIN Documents_in_Collections DOC ON c.Collection_ID = DOC.Collection_ID WHERE c.Collection_Name = 'Best' GROUP BY c.Collection_ID, c.Collection_Name ORDER BY document_count DESC LIMIT 1
SELECT DISTINCT DOC.Document_Object_ID FROM "Document_Objects" DOC JOIN "Document_Subset_Members" DSM ON DOC.Document_Object_ID = DSM.Document_Object_ID JOIN "Document_Subsets" DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID JOIN "Documents_in_Collections" DIC ON DOC.Document_Object_ID = DIC.Document_Object_ID JOIN "Collections" COL ON DIC.Collection_ID = COL.Collection_ID WHERE DS.Document_Subset_Name = 'Best for 2000' AND COL.Collection_Name = 'Best'
SELECT DISTINCT DO.Document_Object_ID FROM "Document_Objects" AS DO JOIN "Document_Subset_Members" AS DSM ON DO.Document_Object_ID = DSM.Document_Object_ID JOIN "Document_Subsets" AS DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID JOIN "Documents_in_Collections" AS DIC ON DO.Document_Object_ID = DIC.Document_Object_ID JOIN "Collections" AS C ON DIC.Collection_ID = C.Collection_ID WHERE DS.Document_Subset_Name = 'Best for 2000' OR C.Collection_Name = 'Best'
SELECT DISTINCT doc.Document_Object_ID FROM "Document_Objects" doc JOIN "Documents_in_Collections" doc_col ON doc.Document_Object_ID = doc_col.Document_Object_ID JOIN "Collections" col ON doc_col.Collection_ID = col.Collection_ID JOIN "Document_Subset_Members" ds_mem ON doc.Document_Object_ID = ds_mem.Document_Object_ID JOIN "Document_Subsets" ds ON ds_mem.Document_Subset_ID = ds.Document_Subset_ID WHERE col.Collection_Name = 'Best' AND ds.Document_Subset_Name = 'Best' AND ds_mem.Document_Object_ID = 2000
SELECT DISTINCT DO.Document_Object_ID FROM "Document_Objects" DO JOIN "Documents_in_Collections" DIC ON DO.Document_Object_ID = DIC.Document_Object_ID JOIN "Collections" C ON DIC.Collection_ID = C.Collection_ID JOIN "Document_Subset_Members" DSM ON DO.Document_Object_ID = DSM.Document_Object_ID WHERE C.Collection_Name = 'Best' AND DSM.Document_Subset_ID NOT IN ( SELECT DS.Document_Subset_ID FROM "Document_Subsets" DS WHERE DS.Document_Subset_Name = 'Best for 2000' )
SELECT DISTINCT DOC.Document_Object_ID FROM "Document_Objects" AS DOC JOIN "Document_Subset_Members" AS DSM ON DOC.Document_Object_ID = DSM.Document_Object_ID JOIN "Document_Subsets" AS DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID JOIN "Documents_in_Collections" AS DIC ON DOC.Document_Object_ID = DIC.Document_Object_ID JOIN "Collections" AS COL ON DIC.Collection_ID = COL.Collection_ID WHERE (DS.Document_Subset_Name = 'Best for 2000' OR COL.Collection_Name = 'Best')
SELECT DISTINCT DO.Document_Object_ID FROM "Document_Objects" DO JOIN "Document_Subset_Members" DSM ON DO.Document_Object_ID = DSM.Document_Object_ID JOIN "Document_Subsets" DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID JOIN "Documents_in_Collections" DIC ON DO.Document_Object_ID = DIC.Document_Object_ID JOIN "Collections" C ON DIC.Collection_ID = C.Collection_ID WHERE DS.Document_Subset_Name = 'Best for 2000' OR C.Collection_Name = 'Best'
SELECT Collection_Name FROM Collections WHERE Collection_ID IN ( SELECT Related_Collection_ID FROM Collection_Subset_Members WHERE Collection_Subset_ID IN ( SELECT Collection_Subset_ID FROM Collection_Subsets WHERE Collection_Subset_Name = 'Best' ) )
SELECT Collection_Name FROM Collections WHERE Collection_ID IN ( SELECT Related_Collection_ID FROM Collection_Subset_Members WHERE Collection_Subset_ID IN ( SELECT Collection_Subset_ID FROM Collection_Subset_Members WHERE Collection_ID = ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best' ) ) )
SELECT COUNT(*) FROM Collections c1 JOIN Collection_Subset_Members csm ON c1.Collection_ID = csm.Collection_ID JOIN Collections c2 ON csm.Related_Collection_ID = c2.Collection_ID WHERE c2.Collection_Name = 'Best'
SELECT COUNT(DISTINCT c.Collection_ID) FROM "Collections" c JOIN "Collection_Subset_Members" csm ON c.Collection_ID = csm.Related_Collection_ID WHERE c.Collection_Name = 'Best'
SELECT cs.Collection_Subset_Name FROM "Collection_Subset_Members" csm JOIN "Collection_Subsets" cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID JOIN "Collections" c ON csm.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best in'
SELECT cs.Collection_Subset_Name FROM "Collection_Subset_Members" csm JOIN "Collection_Subsets" cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID JOIN "Collections" c ON csm.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT COUNT(*) FROM songs WHERE name LIKE '%Love%'
SELECT s.name FROM "songs" s ORDER BY s.name ASC
SELECT name, language FROM songs
SELECT MAX(voice_sound_quality) AS max_score, MIN(voice_sound_quality) AS min_score FROM performance_score
SELECT pvs.voice_sound_quality, pvs.rhythm_tempo, pvs.stage_presence FROM performance_score pvs JOIN participants p ON pvs.participant_id = p.id WHERE p.name = 'Freeway'
SELECT "id", "language", "original_artist" FROM "songs" WHERE "name" != 'Love'
SELECT s.name, s.original_artist FROM songs s WHERE s.english_translation = 'All the streets of love'
SELECT DISTINCT p.stage_presence FROM performance_score p JOIN songs s ON p.songs_id = s.id WHERE s.language = 'English'
SELECT p.id, p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id HAVING COUNT(ps.songs_id) >= 2
SELECT p.id, p.name, p.popularity FROM participants p JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id ORDER BY COUNT(ps.songs_id) ASC
SELECT p.id, p.name FROM "participants" p JOIN "performance_score" ps ON p.id = ps.participant_id WHERE ps.voice_sound_quality = 5 OR ps.rhythm_tempo = 5
SELECT voice_sound_quality FROM performance_score WHERE songs_id = (SELECT id FROM songs WHERE name = 'The Balkan Girls' AND language = 'English')
SELECT s.id, s.name FROM songs s JOIN performance_score ps ON s.id = ps.songs_id GROUP BY s.id ORDER BY COUNT(ps.participant_id) DESC LIMIT 1
SELECT COUNT(*) FROM performance_score WHERE stage_presence < 7 OR stage_presence > 9
SELECT COUNT(*) FROM songs WHERE id NOT IN (SELECT DISTINCT songs_id FROM performance_score)
SELECT s.language, AVG(ps.rhythm_tempo) AS avg_rhythm_score FROM performance_score ps JOIN songs s ON ps.songs_id = s.id GROUP BY s.language
SELECT DISTINCT p.name FROM "participants" p JOIN "performance_score" ps ON p.id = ps.participant_id JOIN "songs" s ON ps.songs_id = s.id WHERE s.language = 'English'
SELECT p.name, p.popularity FROM participants p JOIN performance_score ps ON p.id = ps.participant_id JOIN songs s ON ps.songs_id = s.id WHERE s.language IN ('Croatian', 'English') GROUP BY p.id HAVING COUNT(DISTINCT s.language) = 2
SELECT name FROM songs WHERE name LIKE '%Is%'
SELECT s.original_artist FROM "songs" s JOIN "performance_score" ps ON s.id = ps.songs_id WHERE ps.rhythm_tempo > 5 ORDER BY ps.voice_sound_quality DESC
SELECT COUNT(*) FROM "City"
SELECT COUNT(*) FROM "City"
SELECT DISTINCT state FROM City
SELECT DISTINCT state FROM City
SELECT COUNT(DISTINCT country) FROM City
SELECT COUNT(*) FROM "City"
SELECT city_name, city_code, state, country FROM City
SELECT city_name, city_code, state, country FROM City
SELECT latitude, longitude FROM City WHERE city_name = 'Baltimore'
SELECT latitude, longitude FROM City WHERE city_name = 'Baltimore'
SELECT city_name FROM City WHERE state = 'PA'
SELECT city_name FROM City WHERE state = 'PA'
SELECT COUNT(*) FROM "City" WHERE "country" = 'Canada'
SELECT COUNT(*) FROM "City" WHERE "country" = 'Canada'
SELECT city_name FROM City WHERE country = 'USA' ORDER BY latitude
SELECT city_name FROM City WHERE country = 'USA' ORDER BY latitude
SELECT state, COUNT(*) AS num_cities FROM City GROUP BY state
SELECT state, COUNT(*) AS city_count FROM City GROUP BY state
SELECT country, COUNT(*) AS num_cities FROM City GROUP BY country
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country
SELECT state FROM City GROUP BY state HAVING COUNT(city_code) >= 2
SELECT state FROM City GROUP BY state HAVING COUNT(*) >= 2
SELECT state, COUNT(*) AS city_count FROM City GROUP BY state ORDER BY city_count DESC LIMIT 1
SELECT state, COUNT(*) AS city_count FROM City GROUP BY state ORDER BY city_count DESC LIMIT 1
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country ORDER BY city_count ASC LIMIT 1
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country ORDER BY city_count ASC LIMIT 1
SELECT Fname, LName FROM "Student" WHERE "city_code" IN (SELECT "city_code" FROM "City" WHERE "state" = 'MD')
SELECT "Fname", "LName" FROM "Student" WHERE "city_code" IN (SELECT "city_code" FROM "City" WHERE "state" = 'MD')
SELECT COUNT(*) FROM "Student" s JOIN "City" c ON s.city_code = c.city_code WHERE c.country = 'China'
SELECT COUNT(*) FROM "Student" JOIN "City" ON "Student"."city_code" = "City"."city_code" WHERE "City"."country" = 'China'
SELECT "Fname", "Major" FROM "Student" WHERE "city_code" = (SELECT "city_name" FROM "City" WHERE "city_name" = 'Baltimore')
SELECT S.Fname, S.Major FROM "Student" AS S JOIN "City" AS C ON S.city_code = C.city_code WHERE C.city_name = 'Baltimore'
SELECT "Country", COUNT(*) AS student_count FROM "Student" JOIN "City" ON "Student"."city_code" = "City"."city_code" GROUP BY "Country"
SELECT "Country", COUNT(*) AS student_count FROM "Student" JOIN "City" ON "Student"."city_code" = "City"."city_code" GROUP BY "City"."country"
SELECT "City"."city_name", COUNT("Student"."StuID") AS student_count FROM "City" LEFT JOIN "Student" ON "City"."city_code" = "Student"."city_code" GROUP BY "City"."city_code"
SELECT "City"."city_name", COUNT("Student"."StuID") AS student_count FROM "City" LEFT JOIN "Student" ON "City"."city_code" = "Student"."city_code" GROUP BY "City"."city_code"
SELECT state, COUNT(*) AS student_count FROM "Student" GROUP BY state ORDER BY student_count DESC LIMIT 1
SELECT state, COUNT(*) AS student_count FROM "Student" GROUP BY state ORDER BY student_count DESC LIMIT 1
SELECT C.country, COUNT(S.StuID) AS student_count FROM "City" C JOIN "Student" S ON C.city_code = S.city_code GROUP BY C.country ORDER BY student_count ASC LIMIT 1
SELECT country, COUNT(*) AS student_count FROM "City" JOIN "Student" ON "City".city_code = "Student".city_code GROUP BY country ORDER BY student_count ASC LIMIT 1
SELECT DISTINCT C.city_name FROM City C JOIN Student S ON C.city_code = S.city_code GROUP BY C.city_code HAVING COUNT(S.StuID) >= 3
SELECT city_name FROM City WHERE city_code IN ( SELECT city_code FROM Student GROUP BY city_code HAVING COUNT(*) >= 3 )
SELECT state FROM City WHERE city_code IN ( SELECT DISTINCT city_code FROM Student GROUP BY city_code HAVING COUNT(*) > 5 )
SELECT state, COUNT(*) AS student_count FROM "Student" GROUP BY state HAVING COUNT(*) > 5
SELECT StuID FROM "Student" WHERE "city_code" NOT IN (SELECT city_code FROM "City" WHERE "country" = 'USA')
SELECT StuID FROM "Student" WHERE "city_code" NOT IN (SELECT city_code FROM "City" WHERE "country" = 'USA')
SELECT "StuID" FROM "Student" WHERE "Sex" = 'F' AND "city_code" IN (SELECT "city_code" FROM "City" WHERE "state" = 'PA')
SELECT "StuID" FROM "Student" WHERE "Sex" = 'Female' AND "city_code" IN (SELECT "city_code" FROM "City" WHERE "state" = 'PA')
SELECT StuID FROM "Student" WHERE Sex = 'Male' AND city_code NOT IN (SELECT city_code FROM "City" WHERE country = 'USA')
SELECT StuID FROM "Student" WHERE Sex = 'Male' AND "city_code" NOT IN (SELECT city_code FROM "City" WHERE country = 'USA')
SELECT distance FROM Direct_distance WHERE city1_code = 'BAL' AND city2_code = 'CHI' UNION SELECT distance FROM Direct_distance WHERE city1_code = 'CHI' AND city2_code = 'BAL'
SELECT distance FROM Direct_distance WHERE (city1_code = 'BAL' AND city2_code = 'CHI') OR (city1_code = 'CHI' AND city2_code = 'BAL')
SELECT distance FROM Direct_distance WHERE (city1_code = 'Boston' AND city2_code = 'Newark') OR (city1_code = 'Newark' AND city2_code = 'Boston')
SELECT distance FROM Direct_distance WHERE city1_code = 'Boston' AND city2_code = 'Newark' OR city1_code = 'Newark' AND city2_code = 'Boston'
SELECT AVG(distance) AS avg_distance, MIN(distance) AS min_distance, MAX(distance) AS max_distance FROM Direct_distance
SELECT AVG(distance) AS avg_distance, MIN(distance) AS min_distance, MAX(distance) AS max_distance FROM "Direct_distance"
SELECT city1_code, city2_code FROM Direct_distance ORDER BY distance DESC LIMIT 2
SELECT city1_code FROM Direct_distance ORDER BY distance DESC LIMIT 1
SELECT city1_code, city2_code FROM Direct_distance WHERE distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT city1_code FROM Direct_distance WHERE distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT DISTINCT "city1_code", "city2_code" FROM "Direct_distance" WHERE "distance" < 1000
SELECT DISTINCT city1_code FROM "Direct_distance" WHERE distance < 1000
SELECT SUM(distance) AS total_distance FROM Direct_distance WHERE city1_code = 'BAL' OR city2_code = 'BAL'
SELECT SUM(distance) FROM Direct_distance WHERE city1_code = 'BAL' OR city2_code = 'BAL'
SELECT AVG(d.distance) AS average_distance FROM "Direct_distance" d JOIN "City" c ON d.city1_code = c.city_code WHERE c.city_name = 'Boston'
SELECT AVG(d.distance) AS average_distance FROM "Direct_distance" d JOIN "City" c1 ON d.city1_code = c1.city_code JOIN "City" c2 ON d.city2_code = c2.city_code WHERE c1.city_name = 'Boston'
SELECT city_name FROM City WHERE city_code = (SELECT city1_code FROM Direct_distance WHERE city2_code = (SELECT city_code FROM City WHERE city_name = 'Chicago')) ORDER BY distance ASC LIMIT 1
SELECT DISTINCT c.city_name FROM "City" c JOIN "Direct_distance" dd ON c.city_code = dd.city2_code WHERE dd.city1_code = (SELECT city_code FROM "City" WHERE city_name = 'Chicago') ORDER BY dd.distance ASC LIMIT 1
SELECT c.city_name FROM "City" c JOIN "Direct_distance" dd ON c.city_code = dd.city2_code WHERE dd.city1_code = (SELECT city_code FROM "City" WHERE city_name = 'Boston') ORDER BY dd.distance DESC LIMIT 1
SELECT c.city_name FROM City c JOIN Direct_distance dd ON c.city_code = dd.city1_code WHERE dd.city1_code = 'Boston' ORDER BY dd.distance DESC LIMIT 1
SELECT c.city_code, SUM(dd.distance) AS total_distance FROM "City" c JOIN "Direct_distance" dd ON c.city_code = dd.city1_code GROUP BY c.city_code
SELECT "City"."city_code", SUM("Direct_distance"."distance") AS total_distance FROM "City" JOIN "Direct_distance" ON "City"."city_code" = "Direct_distance"."city1_code" GROUP BY "City"."city_code"
SELECT c.city_name, AVG(dd.distance) AS avg_distance FROM City c JOIN Direct_distance dd ON c.city_code = dd.city1_code GROUP BY c.city_name
SELECT C.city_name, AVG(D.distance) AS avg_distance FROM "City" C JOIN "Direct_distance" D ON C.city_code = D.city1_code GROUP BY C.city_code
SELECT d.distance FROM "Direct_distance" d JOIN "City" c1 ON d.city1_code = c1.city_code JOIN "City" c2 ON d.city2_code = c2.city_code JOIN "Student" s1 ON s1.StuID = (SELECT Advisor FROM "Student" WHERE "LName" = 'Smith' AND "Fname" = 'Linda') JOIN "Student" s2 ON s2.StuID = (SELECT Advisor FROM "Student" WHERE "LName" = 'Kim' AND "Fname" = 'Tracy') WHERE c1.city_code = s1.city_code AND c2.city_code = s2.city_code
SELECT d.distance FROM "Student" s1, "Student" s2, "Direct_distance" d WHERE s1.Fname = 'Linda' AND s1.LName = 'Smith' AND s2.Fname = 'Tracy' AND s2.LName = 'Kim' AND s1.city_code = d.city1_code AND s2.city_code = d.city2_code
SELECT S.Fname, S.LName FROM "Student" S JOIN "City" C ON S.city_code = C.city_code JOIN "Direct_distance" D ON C.city_code = D.city2_code WHERE S.LName = 'Smith' AND S.Fname = 'Linda' ORDER BY D.distance DESC LIMIT 1
SELECT Fname, LName FROM Student WHERE StuID = (SELECT StuID FROM Student WHERE city_code = (SELECT city_code FROM City WHERE city_name = 'Linda Smith')) ORDER BY distance DESC LIMIT 1
SELECT state FROM City WHERE city_code = (SELECT city_code FROM Student WHERE Fname = 'Linda')
SELECT C.state FROM "Student" S JOIN "City" C ON S.city_code = C.city_code WHERE S.Fname = 'Linda'
SELECT * FROM "Sailors" WHERE "age" > 30
SELECT * FROM "Sailors" WHERE "age" > 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT B.name, B.color, R.day FROM "Boats" B JOIN "Reserves" R ON B.bid = R.bid WHERE R.sid = 1
SELECT DISTINCT bid FROM Reserves WHERE sid = 1
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid = 102
SELECT S.name FROM Sailors S JOIN Reserves R ON S.sid = R.sid WHERE R.bid = 102
SELECT DISTINCT bid FROM Reserves
SELECT DISTINCT bid FROM Reserves
SELECT name FROM Sailors WHERE name LIKE '%e%'
SELECT name FROM Sailors WHERE name LIKE '%e%'
SELECT sid FROM Sailors WHERE age > (SELECT MAX(age) FROM Sailors)
SELECT sid FROM Sailors WHERE age > (SELECT MIN(age) FROM Sailors)
SELECT DISTINCT name FROM Sailors WHERE age > (SELECT MAX(age) FROM Sailors WHERE rating > 7)
SELECT DISTINCT S1.name FROM Sailors S1 JOIN Sailors S2 ON S1.sid != S2.sid WHERE S1.age > S2.age AND S2.rating > 7
SELECT S.name, S.sid FROM Sailors S JOIN Reserves R ON S.sid = R.sid
SELECT DISTINCT S.name, S.sid FROM Sailors S JOIN Reserves R ON S.sid = R.sid
SELECT sid, name FROM Sailors WHERE sid IN (SELECT sid FROM Reserves GROUP BY sid HAVING COUNT(*) > 1)
SELECT DISTINCT S.name FROM Sailors S JOIN Reserves R ON S.sid = R.sid GROUP BY S.sid HAVING COUNT(R.bid) >= 2
SELECT DISTINCT R.sid FROM "Reserves" R JOIN "Boats" B ON R.bid = B.bid WHERE B.color = 'red' OR B.color = 'blue'
SELECT DISTINCT R.sid FROM "Reserves" R JOIN "Boats" B ON R.bid = B.bid WHERE B.color = 'red' OR B.color = 'blue'
SELECT S.name, S.sid FROM Sailors S JOIN Reserves R ON S.sid = R.sid JOIN Boats B ON R.bid = B.bid WHERE B.color = 'red' OR B.color = 'blue'
SELECT S.name, S.sid FROM Sailors S JOIN Reserves R ON S.sid = R.sid JOIN Boats B ON R.bid = B.bid WHERE B.color = 'red' OR B.color = 'blue'
SELECT DISTINCT R.sid FROM "Reserves" R JOIN "Boats" B ON R.bid = B.bid WHERE B.color = 'red' OR B.color = 'blue'
SELECT DISTINCT R.sid FROM "Reserves" R JOIN "Boats" B ON R.bid = B.bid WHERE B.color = 'red' OR B.color = 'blue'
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' OR b.color = 'blue'
SELECT DISTINCT S.name, S.sid FROM Sailors S JOIN Reserves R ON S.sid = R.sid JOIN Boats B ON R.bid = B.bid WHERE B.color = 'red' OR B.color = 'blue'
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT s.name, s.sid FROM Sailors s WHERE s.sid NOT IN (SELECT sid FROM Reserves)
SELECT S.name, S.sid FROM Sailors S WHERE S.sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT S.name FROM Sailors S JOIN Reserves R ON S.sid = R.sid WHERE R.bid = 103
SELECT S.name FROM Sailors S JOIN Reserves R ON S.sid = R.sid WHERE R.bid = 103
SELECT name FROM Sailors WHERE rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT name FROM Sailors WHERE rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT name FROM Sailors WHERE rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT name FROM Sailors WHERE rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT S.name, S.sid FROM Sailors S JOIN Reserves R ON S.sid = R.sid WHERE S.rating > 2
SELECT S.name, S.sid FROM Sailors S JOIN Reserves R ON S.sid = R.sid WHERE S.rating >= 3
SELECT name, age FROM Sailors ORDER BY age DESC LIMIT 1
SELECT name, age FROM Sailors ORDER BY age DESC LIMIT 1
SELECT COUNT(*) FROM "Sailors"
SELECT COUNT(*) FROM "Sailors"
SELECT AVG("age") FROM "Sailors" WHERE "rating" = 7
SELECT AVG("age") FROM "Sailors" WHERE "rating" = 7
SELECT COUNT(*) FROM "Sailors" WHERE "name" LIKE 'D%'
SELECT COUNT(*) FROM "Sailors" WHERE "name" LIKE 'D%'
SELECT AVG(rating) AS avg_rating, MAX(age) AS max_age FROM Sailors
SELECT AVG(rating) AS avg_rating, MAX(age) AS max_age FROM Sailors
SELECT "bid", COUNT(*) AS reservation_count FROM "Reserves" GROUP BY "bid"
SELECT "Boats"."bid", COUNT("Reserves"."bid") AS reservation_count FROM "Boats" INNER JOIN "Reserves" ON "Boats"."bid" = "Reserves"."bid" GROUP BY "Boats"."bid"
SELECT COUNT(*) AS number_of_reservations, B.bid FROM "Boats" B JOIN "Reserves" R ON B.bid = R.bid WHERE B.bid > 50 GROUP BY B.bid
SELECT COUNT(*) AS reservation_count, b.bid FROM "Boats" b JOIN "Reserves" r ON b.bid = r.bid WHERE b.bid > 50 GROUP BY b.bid
SELECT bid, COUNT(*) AS num_reservations FROM Reserves GROUP BY bid HAVING COUNT(*) > 1
SELECT bid, COUNT(*) AS reservation_count FROM Reserves GROUP BY bid HAVING COUNT(*) > 1
SELECT bid, COUNT(*) AS num_reservations FROM Reserves WHERE sid > 1 GROUP BY bid
SELECT "Boats"."bid", COUNT(*) FROM "Reserves" JOIN "Boats" ON "Reserves"."bid" = "Boats"."bid" WHERE "Reserves"."sid" > 1 GROUP BY "Boats"."bid"
SELECT s.rating, AVG(s.age) AS avg_age FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' GROUP BY s.rating
SELECT s.rating, AVG(s.age) AS avg_age FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' GROUP BY s.rating
SELECT name, rating, age FROM Sailors ORDER BY rating, age
SELECT name, rating, age FROM Sailors ORDER BY rating, age
SELECT COUNT(*) FROM "Boats"
SELECT COUNT(*) FROM "Boats"
SELECT COUNT(*) FROM "Boats" WHERE "color" = 'red'
SELECT COUNT(*) FROM "Boats" WHERE "color" = 'red'
SELECT B.name FROM "Boats" B JOIN "Reserves" R ON B.bid = R.bid JOIN "Sailors" S ON R.sid = S.sid WHERE S.age BETWEEN 20 AND 30
SELECT B.name FROM "Boats" B JOIN "Reserves" R ON B.bid = R.bid JOIN "Sailors" S ON R.sid = S.sid WHERE S.age >= 20 AND S.age <= 30
SELECT name FROM Sailors WHERE rating > (SELECT MAX(rating) FROM Sailors s2 WHERE EXISTS (SELECT 1 FROM Reserves r WHERE r.sid = s2.sid AND r.bid IN (SELECT bid FROM Boats WHERE color = 'red')))
SELECT name FROM Sailors WHERE rating > (SELECT MAX(rating) FROM Sailors s2 WHERE EXISTS (SELECT 1 FROM Reserves r WHERE r.sid = s2.sid AND r.bid IN (SELECT bid FROM Boats WHERE color = 'red')))
SELECT MAX(rating) FROM "Sailors"
SELECT MAX(rating) FROM "Sailors"
SELECT S.name FROM "Sailors" S JOIN "Reserves" R ON S.sid = R.sid JOIN "Boats" B ON R.bid = B.bid WHERE B.name = 'Melon'
SELECT S.name FROM Sailors S JOIN Reserves R ON S.sid = R.sid JOIN Boats B ON R.bid = B.bid WHERE B.name = 'Melon'
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT "Model" FROM "headphone" ORDER BY "Price" DESC LIMIT 1
SELECT Model FROM headphone ORDER BY Price DESC LIMIT 1
SELECT DISTINCT "Model" FROM "headphone" ORDER BY "Model"
SELECT DISTINCT "Model" FROM "headphone" ORDER BY "Model"
SELECT "Class" FROM "headphone" GROUP BY "Class" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "Class", COUNT(*) AS count FROM "headphone" GROUP BY "Class" ORDER BY count DESC LIMIT 1
SELECT "Class" FROM "headphone" GROUP BY "Class" HAVING COUNT("Headphone_ID") > 2
SELECT h.Class FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Class HAVING COUNT(s.Headphone_ID) <= 2
SELECT "Class", COUNT(*) AS number_of_headphones FROM "headphone" WHERE "Price" > 200 GROUP BY "Class"
SELECT "Class", COUNT(*) AS count FROM "headphone" WHERE "Price" > 200 GROUP BY "Class"
SELECT COUNT(DISTINCT Earpads) FROM "headphone"
SELECT COUNT(DISTINCT "Earpads") FROM "headphone"
SELECT Earpads, COUNT(*) AS usage_count FROM stock GROUP BY Earpads ORDER BY usage_count DESC LIMIT 2
SELECT "Earpads", COUNT(*) AS count FROM "stock" GROUP BY "Earpads" ORDER BY count DESC LIMIT 2
SELECT "Model", "Class", "Construction" FROM "headphone" ORDER BY "Price" LIMIT 1
SELECT "Model", "Class", "Construction" FROM "headphone" WHERE "Price" = (SELECT MIN("Price") FROM "headphone")
SELECT "Construction", AVG("Price") AS "Average_Price" FROM "headphone" GROUP BY "Construction"
SELECT "Construction", AVG("Price") AS average_price FROM "headphone" GROUP BY "Construction"
SELECT DISTINCT "Class" FROM "headphone" WHERE "Earpads" = 'Bowls' INTERSECT SELECT DISTINCT "Class" FROM "headphone" WHERE "Earpads" = 'Comfort Pads'
SELECT DISTINCT "Class" FROM "headphone" WHERE "Earpads" IN ('Bowls', 'Comfort Pads')
SELECT "Earpads" FROM "headphone" WHERE "Construction" != 'plastic'
SELECT Earpads FROM "headphone" WHERE "Construction" != 'plastic'
SELECT Model FROM "headphone" WHERE Price < (SELECT AVG(Price) FROM "headphone")
SELECT "Model" FROM "headphone" WHERE "Price" < (SELECT AVG("Price") FROM "headphone")
SELECT s.Name, s.Date_Opened FROM store s ORDER BY s.Date_Opened
SELECT s.Name FROM "store" s ORDER BY s.Date_Opened
SELECT Name, Parking FROM store WHERE Neighborhood = 'Taranza'
SELECT s.Name, s.Parking FROM store s WHERE s.Neighborhood = 'Tarzana'
SELECT COUNT(DISTINCT Neighborhood) FROM store
SELECT COUNT(DISTINCT Neighborhood) FROM store
SELECT "Neighborhood", COUNT(*) AS store_count FROM "store" GROUP BY "Neighborhood"
SELECT "Neighborhood", COUNT(*) AS store_count FROM "store" GROUP BY "Neighborhood"
SELECT s.Name, SUM(st.Quantity) AS total_headphones FROM store s JOIN stock st ON s.Store_ID = st.Store_ID GROUP BY s.Store_ID ORDER BY total_headphones DESC LIMIT 1
SELECT s.Name, SUM(st.Quantity) AS total_quantity FROM store s JOIN stock st ON s.Store_ID = st.Store_ID GROUP BY s.Store_ID
SELECT s.Name FROM store s WHERE s.Store_ID NOT IN (SELECT DISTINCT Store_ID FROM stock)
SELECT s.Name FROM store s WHERE s.Store_ID NOT IN (SELECT DISTINCT Store_ID FROM stock)
SELECT h.Model FROM "headphone" h WHERE h.Headphone_ID NOT IN (SELECT DISTINCT Headphone_ID FROM "stock")
SELECT h.Model FROM "headphone" h WHERE h.Headphone_ID NOT IN (SELECT DISTINCT s.Headphone_ID FROM "stock" s)
SELECT h.Model FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Model ORDER BY SUM(s.Quantity) DESC LIMIT 1
SELECT h.Model FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Headphone_ID ORDER BY SUM(s.Quantity) DESC LIMIT 1
SELECT COUNT(*) FROM stock WHERE Store_ID = (SELECT Store_ID FROM store WHERE Name = 'Woodman')
SELECT SUM(s.Quantity) FROM stock s JOIN store st ON s.Store_ID = st.Store_ID WHERE st.Name = 'Woodman'
SELECT s.Neighborhood FROM store s WHERE s.Store_ID NOT IN (SELECT DISTINCT Store_ID FROM stock)
SELECT s.Neighborhood FROM store s WHERE s.Store_ID NOT IN (SELECT DISTINCT Store_ID FROM stock)
SELECT COUNT(*) FROM "conference"
SELECT COUNT(*) FROM "conference"
SELECT DISTINCT "Conference_Name" FROM "conference"
SELECT DISTINCT "Conference_Name" FROM "conference"
SELECT "Conference_Name", "Year", "Location" FROM "conference"
SELECT "Conference_Name", "Year", "Location" FROM "conference"
SELECT "Conference_Name", COUNT(*) AS conference_count FROM "conference" GROUP BY "Conference_Name"
SELECT "Conference_Name", COUNT(*) AS occurrence_count FROM "conference" GROUP BY "Conference_Name"
SELECT "Year", COUNT(*) AS num_conferences FROM "conference" GROUP BY "Year"
SELECT COUNT(*) FROM conference
SELECT Year, COUNT(*) AS num_conferences FROM "conference" GROUP BY Year ORDER BY num_conferences ASC LIMIT 1
SELECT Year, COUNT(*) AS conference_count FROM "conference" GROUP BY Year ORDER BY conference_count ASC LIMIT 1
SELECT Location FROM conference GROUP BY Location HAVING COUNT(*) >= 2
SELECT Location FROM conference GROUP BY Location HAVING COUNT(*) >= 2
SELECT "Institution_Name", "Location", "Founded" FROM "institution"
SELECT Institution_Name, Location, Founded FROM institution
SELECT COUNT(*) FROM institution WHERE Founded >= 1850 AND Founded <= 1900
SELECT COUNT(*) FROM institution WHERE Founded >= 1850 AND Founded <= 1900
SELECT "Institution_Name", "Location" FROM "institution" ORDER BY "Founded" DESC LIMIT 1
SELECT Institution_Name, Location FROM institution ORDER BY Founded DESC LIMIT 1
SELECT institution.Institution_Name, COUNT(staff.staff_ID) AS staff_count FROM institution JOIN staff ON institution.Institution_ID = staff.Institution_ID WHERE institution.Founded > 1800 GROUP BY institution.Institution_Name
SELECT i.Institution_ID, COUNT(s.staff_ID) AS staff_count, i.Institution_Name FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800 GROUP BY i.Institution_ID, i.Institution_Name
SELECT institution.Institution_Name FROM institution WHERE institution.Institution_ID NOT IN ( SELECT DISTINCT staff.Institution_ID FROM staff )
SELECT institution.Institution_Name FROM institution WHERE institution.Institution_ID NOT IN ( SELECT DISTINCT staff.Institution_ID FROM staff )
SELECT name FROM staff WHERE Age > (SELECT AVG(Age) FROM staff)
SELECT name FROM staff WHERE Age > (SELECT AVG(Age) FROM staff)
SELECT MIN(Age) AS min_age, MAX(Age) AS max_age FROM staff WHERE Nationality = 'United States'
SELECT MAX(Age) AS max_age, MIN(Age) AS min_age FROM staff
SELECT DISTINCT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID WHERE s.Nationality = 'Canada'
SELECT c.Conference_Name FROM "conference" c JOIN "conference_participation" cp ON c.Conference_ID = cp.Conference_ID JOIN "staff" s ON cp.staff_ID = s.staff_ID WHERE s.Nationality = 'Canada'
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID JOIN conference_participation cp2 ON s.staff_ID = cp2.staff_ID WHERE cp1.role = 'speaker' AND cp2.role = 'sponsor'
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID JOIN conference_participation cp2 ON s.staff_ID = cp2.staff_ID WHERE cp1.role = 'speaker' AND cp2.role = 'sponsor'
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID JOIN conference cp ON cp1.Conference_ID = cp.Conference_ID JOIN conference_participation cp2 ON s.staff_ID = cp2.staff_ID JOIN conference cp2 ON cp2.Conference_ID = cp2.Conference_ID WHERE cp.Conference_Name = 'ACL' AND cp2.Conference_Name = 'Naccl'
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID JOIN conference cp2 ON cp1.Conference_ID = cp2.Conference_ID JOIN conference_participation cp3 ON s.staff_ID = cp3.staff_ID JOIN conference cp4 ON cp3.Conference_ID = cp4.Conference_ID WHERE cp2.Conference_Name = 'ACL' AND cp4.Conference_Name = 'NACCL'
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS participant_count FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name, c.Year
SELECT c.Conference_ID, c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS num_participants FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name ORDER BY COUNT(cp.staff_ID) DESC LIMIT 2
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name ORDER BY COUNT(cp.staff_ID) DESC LIMIT 2
SELECT s.name, s.Nationality FROM staff s WHERE s.staff_ID NOT IN ( SELECT DISTINCT staff_ID FROM conference_participation WHERE Conference_ID IN ( SELECT Conference_ID FROM conference WHERE Conference_Name = 'ACL' ) )
SELECT s.name, s.Nationality FROM staff s WHERE s.staff_ID NOT IN ( SELECT DISTINCT staff_ID FROM conference_participation WHERE Conference_ID IN ( SELECT Conference_ID FROM conference WHERE Conference_Name = 'ACL' ) )
SELECT i.Institution_Name, i.Location FROM institution i WHERE i.Institution_ID NOT IN ( SELECT DISTINCT c.staff_ID FROM conference_participation cp JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year = 2004 )
SELECT i.Institution_Name, i.Location FROM institution i WHERE i.Institution_ID NOT IN ( SELECT DISTINCT c.staff_ID FROM conference_participation cp JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year = 2004 )
SELECT pilot_name FROM PilotSkills ORDER BY age ASC LIMIT 1
SELECT pilot_name FROM "PilotSkills" ORDER BY age ASC LIMIT 1
SELECT pilot_name, age FROM "PilotSkills" WHERE age < (SELECT AVG(age) FROM "PilotSkills") ORDER BY age
SELECT pilot_name FROM PilotSkills WHERE age < (SELECT AVG(age) FROM PilotSkills) ORDER BY age ASC
SELECT * FROM "PilotSkills" WHERE "age" < 30
SELECT * FROM "PilotSkills" WHERE "age" < 30
SELECT pilot_name FROM "PilotSkills" WHERE "plane_name" = 'Piper Cub' AND age < 35
SELECT "pilot_name" FROM "PilotSkills" WHERE "age" < 35 AND "plane_name" = 'Piper Cub'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT "location" FROM "Hangar" WHERE "plane_name" = 'F-14 Fighter'
SELECT COUNT(DISTINCT "location") FROM "Hangar"
SELECT COUNT(DISTINCT location) FROM "Hangar"
SELECT "Hangar"."plane_name" FROM "PilotSkills" JOIN "Hangar" ON "PilotSkills"."plane_name" = "Hangar"."plane_name" WHERE "PilotSkills"."pilot_name" = 'Jones' AND "PilotSkills"."age" = 32
SELECT plane_name FROM "PilotSkills" WHERE pilot_name = 'Jones' AND age = 32
SELECT COUNT(*) FROM "PilotSkills" WHERE "age" > 40
SELECT COUNT(*) FROM "PilotSkills" WHERE "age" > 40
SELECT COUNT(*) FROM "PilotSkills" WHERE "plane_name" = 'B-52 Bomber' AND "age" < 35
SELECT COUNT(*) FROM "PilotSkills" WHERE "age" < 35 AND "plane_name" = 'B-52 Bomber'
SELECT p.pilot_name, p.age FROM "PilotSkills" p JOIN "Hangar" h ON p.plane_name = h.plane_name WHERE h.plane_name = 'Piper Cub' ORDER BY p.age ASC LIMIT 1
SELECT p.pilot_name FROM "PilotSkills" p JOIN "Hangar" h ON p.plane_name = h.plane_name WHERE h.plane_name = 'Piper Cub' ORDER BY p.age ASC LIMIT 1
SELECT plane_name FROM Hangar ORDER BY plane_name LIMIT 1
SELECT plane_name FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT plane_name FROM Hangar ORDER BY plane_name LIMIT 1
SELECT plane_name FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM "PilotSkills" WHERE "Hangar"."location" = 'Chicago'
SELECT COUNT(*) FROM "PilotSkills" WHERE "plane_name" IN (SELECT "plane_name" FROM "Hangar" WHERE "location" = 'Chicago')
SELECT "plane_name" FROM "PilotSkills" WHERE "pilot_name" = 'Smith' AND "age" = 41
SELECT "plane_name" FROM "PilotSkills" WHERE "pilot_name" = 'Smith' AND "age" = 41
SELECT COUNT(DISTINCT "plane_name") FROM "PilotSkills"
SELECT COUNT(DISTINCT "plane_name") FROM "PilotSkills"
SELECT COUNT(*) FROM "PilotSkills" WHERE "pilot_name" = 'Smith'
SELECT COUNT(*) FROM "PilotSkills" WHERE "pilot_name" = 'Smith'
SELECT COUNT(*) FROM "PilotSkills" WHERE "age" > 40
SELECT COUNT(*) FROM "PilotSkills" WHERE "age" > 40
SELECT pilot_name FROM "PilotSkills" WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM "PilotSkills" WHERE age >= 30 AND age <= 40 ORDER BY age ASC
SELECT pilot_name FROM "PilotSkills" ORDER BY age DESC
SELECT pilot_name FROM "PilotSkills" ORDER BY age DESC
SELECT "location" FROM "Hangar" ORDER BY "plane_name"
SELECT "Hangar"."location", "Hangar"."plane_name" FROM "Hangar" ORDER BY "Hangar"."plane_name"
SELECT DISTINCT "Hangar"."plane_name" FROM "Hangar" JOIN "PilotSkills" ON "Hangar"."plane_name" = "PilotSkills"."plane_name" ORDER BY "Hangar"."plane_name"
SELECT DISTINCT plane_name FROM "PilotSkills" ORDER BY plane_name
SELECT COUNT(*) FROM "PilotSkills" WHERE age > 40 OR age < 30
SELECT COUNT(*) FROM "PilotSkills" WHERE age > 40 OR age < 30
SELECT pilot_name, age FROM "PilotSkills" WHERE plane_name = 'Piper Cub' AND age > 35 OR plane_name = 'F-14 Fighter' AND age < 30
SELECT pilot_name, age FROM "PilotSkills" WHERE plane_name = 'Piper Cub' AND age > 35 OR plane_name = 'F-14 Fighter' AND age < 30
SELECT * FROM "PilotSkills" WHERE "plane_name" = 'Piper Cub' AND "plane_name" != 'B-52 Bomber'
SELECT DISTINCT "PilotSkills"."pilot_name" FROM "PilotSkills" WHERE "PilotSkills"."plane_name" = 'Piper Cub' AND "PilotSkills"."plane_name" != 'B-52 Bomber'
SELECT DISTINCT "pilot_name" FROM "PilotSkills" WHERE "plane_name" IN ('Piper Cub', 'B-52 Bomber')
SELECT DISTINCT "PilotSkills"."pilot_name" FROM "PilotSkills" WHERE "PilotSkills"."plane_name" IN ( SELECT "plane_name" FROM "Hangar" WHERE "location" = 'Piper Cub' ) AND "PilotSkills"."plane_name" IN ( SELECT "plane_name" FROM "Hangar" WHERE "location" = 'B-52 Bomber' )
SELECT AVG(age) AS average_age, MIN(age) AS smallest_age FROM "PilotSkills"
SELECT AVG(age) AS average_age, MIN(age) AS minimum_age FROM "PilotSkills"
SELECT DISTINCT "PilotSkills"."pilot_name" FROM "PilotSkills" WHERE "PilotSkills"."plane_name" IN ( SELECT "plane_name" FROM "Hangar" WHERE "location" = 'Austin' ) AND "PilotSkills"."plane_name" IN ( SELECT "plane_name" FROM "Hangar" WHERE "location" = 'Boston' )
SELECT DISTINCT "PilotSkills"."pilot_name" FROM "PilotSkills" WHERE "PilotSkills"."plane_name" IN ( SELECT "Hangar"."plane_name" FROM "Hangar" WHERE "Hangar"."location" IN ('Austin', 'Boston') )
SELECT "pilot_name" FROM "PilotSkills" WHERE "plane_name" IN ('Piper Cub', 'F-14 Fighter')
SELECT pilot_name FROM "PilotSkills" WHERE "plane_name" IN ('Piper Cub', 'F-14 Fighter')
SELECT AVG("PilotSkills"."age") AS average_age, "Hangar"."location" FROM "PilotSkills" JOIN "Hangar" ON "PilotSkills"."plane_name" = "Hangar"."plane_name" GROUP BY "Hangar"."location"
SELECT "plane_name", AVG("age") AS avg_age FROM "PilotSkills" GROUP BY "plane_name"
SELECT COUNT(*) AS number_of_planes, "Hangar"."plane_name" AS plane_type FROM "Hangar" GROUP BY "Hangar"."plane_name"
SELECT "plane_name", COUNT(*) FROM "PilotSkills" GROUP BY "plane_name"
SELECT plane_name, pilot_name FROM PilotSkills ORDER BY plane_name LIMIT 1
SELECT h.plane_name, p.pilot_name FROM "PilotSkills" p JOIN "Hangar" h ON p.plane_name = h.plane_name ORDER BY h.plane_name, p.age DESC LIMIT 1 OFFSET 0
SELECT p.pilot_name, p.plane_name FROM "PilotSkills" p JOIN "Hangar" h ON p.plane_name = h.plane_name ORDER BY p.age DESC LIMIT 1
SELECT h.plane_name, p.pilot_name FROM "PilotSkills" p JOIN "Hangar" h ON p.plane_name = h.plane_name ORDER BY p.age ASC LIMIT 1
SELECT pilot_name, MAX(age) AS max_age FROM "PilotSkills" GROUP BY pilot_name
SELECT pilot_name, MAX(age) AS max_age FROM "PilotSkills" GROUP BY pilot_name
SELECT h.location AS city, COUNT(p.pilot_name) AS pilot_count, AVG(p.age) AS avg_age FROM "PilotSkills" p JOIN "Hangar" h ON p.plane_name = h.plane_name GROUP BY h.location
SELECT h.location, COUNT(p.pilot_name) AS pilot_count, AVG(p.age) AS average_age FROM "Hangar" h JOIN "PilotSkills" p ON h.plane_name = p.plane_name GROUP BY h.location
SELECT COUNT(*) FROM "PilotSkills" p JOIN "Hangar" h ON p."plane_name" = h."plane_name" WHERE h."location" IS NOT NULL GROUP BY h."location" HAVING AVG(p."age") < 35
SELECT h.plane_name, COUNT(p.pilot_name) AS pilot_count FROM "Hangar" h JOIN "PilotSkills" p ON h.plane_name = p.plane_name GROUP BY h.plane_name HAVING AVG(p.age) < 35
SELECT h.location FROM "Hangar" h JOIN "PilotSkills" ps ON h.plane_name = ps.plane_name ORDER BY ps.age ASC LIMIT 1
SELECT h.location FROM "Hangar" h JOIN "PilotSkills" ps ON h.plane_name = ps.plane_name ORDER BY ps.age ASC LIMIT 1
SELECT "PilotSkills"."pilot_name", "PilotSkills"."age" FROM "PilotSkills" JOIN "Hangar" ON "PilotSkills"."plane_name" = "Hangar"."plane_name" WHERE "Hangar"."location" = 'Austin'
SELECT "PilotSkills"."pilot_name", "PilotSkills"."age" FROM "PilotSkills" JOIN "Hangar" ON "PilotSkills"."plane_name" = "Hangar"."plane_name" WHERE "Hangar"."location" = 'Austin'
SELECT DISTINCT "PilotSkills"."pilot_name" FROM "PilotSkills" WHERE "PilotSkills"."age" > ( SELECT MIN("PilotSkills"."age") FROM "PilotSkills" WHERE "PilotSkills"."plane_name" = 'Piper Cub' ) ORDER BY "PilotSkills"."pilot_name"
SELECT pilot_name FROM "PilotSkills" WHERE age > ( SELECT MAX(age) FROM "PilotSkills" WHERE "plane_name" = 'Piper Cub' ) ORDER BY pilot_name
SELECT COUNT(*) FROM "PilotSkills" p1 WHERE p1.age < ( SELECT MIN(p2.age) FROM "PilotSkills" p2 WHERE p2."plane_name" = 'F-14 Fighter' )
SELECT COUNT(*) FROM "PilotSkills" p1 WHERE p1.age < ( SELECT MIN(p2.age) FROM "PilotSkills" p2 WHERE p2.plane_name = 'F-14 Fighter' )
SELECT plane_name FROM "Hangar" WHERE plane_name LIKE '%Bomber%'
SELECT plane_name FROM "Hangar" WHERE plane_name LIKE '%Bomber%'
SELECT COUNT(*) FROM "PilotSkills" WHERE age > (SELECT MIN(age) FROM "PilotSkills" WHERE "plane_name" = 'Piper Cub')
SELECT COUNT(*) FROM "PilotSkills" p1 WHERE p1.age > ( SELECT MIN(p2.age) FROM "PilotSkills" p2 WHERE p2.plane_name = 'Piper Cub' )
SELECT Name FROM district ORDER BY Area_km DESC LIMIT 1
SELECT "Area_km", "Government_website" FROM "district" WHERE "Population" = (SELECT MIN("Population") FROM "district")
SELECT Name, Population FROM district WHERE Area_km > (SELECT AVG(Area_km) FROM district)
SELECT MAX("Area_km") AS biggest_area, AVG("Area_km") AS average_area FROM "district"
SELECT SUM("Population") FROM "district" ORDER BY "Area_km" DESC LIMIT 3
SELECT "District_ID", "Name", "Government_website" FROM "district" ORDER BY "Population"
SELECT Name FROM "district" WHERE "Government_website" LIKE '%.gov'
SELECT "District_ID", "Name" FROM "district" WHERE "Population" > 4000 OR "Area_km" > 3000
SELECT s.Name, s.Speach_title FROM spokesman s
SELECT AVG(s.Points), AVG(s.Age) FROM spokesman s WHERE s.Rank_position = 1
SELECT Name, Points FROM spokesman WHERE Age < 40
SELECT Name FROM spokesman ORDER BY Age DESC LIMIT 1
SELECT * FROM spokesman WHERE Points < (SELECT AVG(Points) FROM spokesman)
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID ORDER BY COUNT(sd.Spokesman_ID) DESC LIMIT 1
SELECT s.Name FROM spokesman s JOIN spokesman_district spd ON s.Spokesman_ID = spd.Spokesman_ID JOIN district d ON spd.District_ID = d.District_ID WHERE spd.Start_year < '2004'
SELECT d.Name, COUNT(s.Spokesman_ID) AS number_of_spokesmen FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID JOIN spokesman s ON sd.Spokesman_ID = s.Spokesman_ID GROUP BY d.District_ID, d.Name
SELECT DISTINCT d.Name FROM district d JOIN spokesman_district spd ON d.District_ID = spd.District_ID JOIN spokesman s ON spd.Spokesman_ID = s.Spokesman_ID WHERE s.Rank_position = 1 AND s.Rank_position = 2
SELECT DISTINCT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID HAVING COUNT(sd.Spokesman_ID) > 1
SELECT COUNT(DISTINCT d.District_ID) FROM district d LEFT JOIN spokesman_district sd ON d.District_ID = sd.District_ID WHERE sd.District_ID IS NULL
SELECT s.Name FROM spokesman s WHERE s.Spokesman_ID NOT IN (SELECT DISTINCT Spokesman_ID FROM spokesman_district)
SELECT SUM(d.Population) AS total_population, AVG(d.Population) AS average_population FROM district d INNER JOIN spokesman_district sd ON d.District_ID = sd.District_ID
SELECT title FROM Sculptures ORDER BY year DESC LIMIT 1
SELECT title FROM Sculptures ORDER BY year DESC LIMIT 1
SELECT title, location FROM Paintings WHERE year = (SELECT MAX(year) FROM Paintings)
SELECT title, location FROM Paintings ORDER BY year ASC LIMIT 1
SELECT title FROM Sculptures WHERE location = 'gallery 226'
SELECT title FROM Sculptures WHERE location = 'gallery 226'
SELECT title, location FROM Paintings
SELECT title, location FROM Paintings
SELECT title, location FROM Sculptures
SELECT title, location FROM Sculptures
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT fname, lname FROM Artists WHERE birthYear > 1850
SELECT fname, lname FROM Artists WHERE birthYear > 1850
SELECT title, year FROM Sculptures WHERE location != 'gallery 226'
SELECT s.title, s.year FROM "Sculptures" s WHERE s.location != 'gallery 226'
SELECT DISTINCT A.lname, A.fname FROM "Artists" A JOIN "Sculptures" S ON A.artistID = S.sculptorID WHERE S.year < 1900
SELECT DISTINCT A.lname, A.fname FROM "Artists" A JOIN "Sculptures" S ON A.artistID = S.sculptorID WHERE S.year < 1900 ORDER BY A.artistID
SELECT DISTINCT A.birthYear FROM "Artists" A JOIN "Sculptures" S ON A.artistID = S.sculptorID WHERE S.year > 1920
SELECT DISTINCT A.birthYear FROM "Artists" A JOIN "Sculptures" S ON A.artistID = S.sculptorID WHERE S.year > 1920
SELECT fname, lname FROM Artists WHERE artistID = (SELECT painterID FROM Paintings ORDER BY year DESC LIMIT 1) OR artistID = (SELECT sculptorID FROM Sculptures ORDER BY year DESC LIMIT 1) ORDER BY birthYear DESC, deathYear DESC LIMIT 1
SELECT fname, lname FROM Artists WHERE deathYear - birthYear = (SELECT MAX(deathYear - birthYear) FROM Artists)
SELECT MAX("deathYear" - "birthYear") AS age FROM "Artists"
SELECT MAX("deathYear" - "birthYear") AS max_age FROM "Artists"
SELECT fname, (deathYear - birthYear) AS age FROM Artists WHERE deathYear - birthYear = (SELECT MAX(deathYear - birthYear) FROM Artists)
SELECT a.fname, (julianday('now') - julianday(a.birthYear)) * 365.25 AS age FROM "Artists" a ORDER BY (julianday('now') - julianday(a.birthYear)) * 365.25 DESC LIMIT 1
SELECT COUNT(*) FROM Paintings WHERE location = 'gallery 240'
SELECT COUNT(*) FROM Paintings WHERE location = 'gallery 240'
SELECT COUNT(*) FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.deathYear IS NOT NULL AND a.birthYear IS NOT NULL AND a.deathYear - a.birthYear = ( SELECT MAX(deathYear - birthYear) FROM Artists WHERE deathYear IS NOT NULL AND birthYear IS NOT NULL )
SELECT COUNT(*) AS painting_count FROM Paintings JOIN Artists ON Paintings.painterID = Artists.artistID WHERE Artists.deathYear IS NOT NULL AND (Artists.deathYear - Artists.birthYear) = ( SELECT MAX(artist2.deathYear - artist2.birthYear) FROM Artists artist2 WHERE artist2.deathYear IS NOT NULL )
SELECT P.title, P.year, A.fname, A.lname FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE A.fname = 'Mary'
SELECT P.title, P.year FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE A.fname = 'Mary'
SELECT P.width_mm FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE A.birthYear < 1850
SELECT P.width_mm FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE A.birthYear < 1850
SELECT P.location, P.medium FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE A.fname = 'Pablo'
SELECT P.location, P.medium FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE A.fname = 'Pablo'
SELECT DISTINCT A.lname, A.fname FROM Artists A JOIN Paintings P ON A.artistID = P.painterID JOIN Sculptures S ON A.artistID = S.sculptorID
SELECT DISTINCT A.lname, A.fname FROM Artists A WHERE A.artistID IN ( SELECT painterID FROM Paintings ) AND A.artistID IN ( SELECT sculptorID FROM Sculptures )
SELECT DISTINCT a.lname, a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.mediumOn = 'lithographic'
SELECT DISTINCT a.lname, a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium IN ('oil', 'lithographic')
SELECT A.birthYear FROM "Artists" AS A JOIN "Paintings" AS P ON A.artistID = P.painterID WHERE P.year = 1884 AND P.medium = 'canvas'
SELECT a.birthYear FROM "Artists" a JOIN "Paintings" p ON a.artistID = p.painterID WHERE p.year = 1884
SELECT DISTINCT A.fname FROM "Artists" AS A JOIN "Paintings" AS P ON A.artistID = P.painterID WHERE P.medium = 'oil' AND P.location = 'gallery 241'
SELECT A.fname FROM "Artists" AS A JOIN "Paintings" AS P ON A.artistID = P.painterID WHERE P.medium = 'oil' AND P.location = '241'
SELECT medium, COUNT(*) AS work_count FROM Paintings GROUP BY medium UNION SELECT medium, COUNT(*) AS work_count FROM Sculptures GROUP BY medium
SELECT medium, COUNT(*) AS work_count FROM Paintings UNION SELECT medium, COUNT(*) AS work_count FROM Sculptures GROUP BY medium
SELECT medium, AVG(height_mm) AS avg_height FROM Paintings GROUP BY medium
SELECT medium, AVG(height_mm) AS avg_height FROM Paintings GROUP BY medium
SELECT COUNT(*) AS number_of_paintings, location FROM Paintings WHERE year < 1900 GROUP BY location
SELECT COUNT(*) AS painting_count, location FROM Paintings WHERE year < 1900 GROUP BY location
SELECT title FROM Paintings WHERE year > 1910 AND medium = 'oil'
SELECT title FROM Paintings WHERE medium = 'oil' AND year > 1910
SELECT DISTINCT P.painterID FROM "Paintings" P WHERE P.medium = 'oil' AND P.location = 'gallery 240'
SELECT DISTINCT P.painterID FROM "Paintings" P WHERE P.medium = 'oil' AND P.location = 'gallery 240'
SELECT DISTINCT P1.title FROM Paintings P1 WHERE P1.height_mm > ( SELECT MAX(P2.height_mm) FROM Paintings P2 WHERE P2.medium = 'canvas' )
SELECT DISTINCT P1.title FROM Paintings P1 WHERE P1.height_mm > ( SELECT MAX(P2.height_mm) FROM Paintings P2 WHERE P2.medium = 'canvas' )
SELECT DISTINCT P1.paintingID FROM Paintings P1 JOIN Paintings P2 ON P1.painterID = P2.painterID WHERE P1.year < P2.year AND P2.location = 'gallery 240'
SELECT DISTINCT P1.paintingID FROM Paintings P1 JOIN Paintings P2 ON P1.painterID = P2.painterID WHERE P1.year < P2.year AND P2.location = '240'
SELECT paintingID FROM Paintings ORDER BY year ASC LIMIT 1
SELECT paintingID FROM Paintings ORDER BY year ASC LIMIT 1
SELECT a.fname, a.lname FROM "Artists" a JOIN "Sculptures" s ON a.artistID = s.sculptorID WHERE LOWER(s.title) LIKE '%female%'
SELECT a.fname, a.lname FROM "Artists" a JOIN "Sculptures" s ON a.artistID = s.sculptorID WHERE s.title LIKE '%female%'
SELECT DISTINCT title FROM Paintings ORDER BY title
SELECT DISTINCT title FROM Paintings ORDER BY title
SELECT title FROM Paintings ORDER BY LENGTH(title)
SELECT title FROM Paintings ORDER BY height_mm ASC
SELECT p.title AS painting_title, s.title AS sculpture_title FROM Paintings p JOIN Artists a ON p.painterID = a.artistID JOIN Sculptures s ON a.artistID = s.sculptorID WHERE p.year BETWEEN 1900 AND 1950 AND s.year BETWEEN 1900 AND 1950
SELECT p.title AS painting_title, s.title AS sculpture_title FROM Paintings p JOIN Artists a ON p.painterID = a.artistID LEFT JOIN Sculptures s ON a.artistID = s.sculptorID WHERE p.year BETWEEN 1900 AND 1950 OR s.year BETWEEN 1900 AND 1950
SELECT P.title, S.title FROM Paintings P JOIN Artists A ON P.painterID = A.artistID JOIN Sculptures S ON A.artistID = S.sculptorID WHERE A.artistID = 222
SELECT P.title, S.title FROM Paintings P JOIN Artists A ON P.painterID = A.artistID JOIN Sculptures S ON A.artistID = S.sculptorID WHERE A.artistID = 222
SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM Paintings WHERE year < 1900 GROUP BY painterID)
SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.fname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID GROUP BY a.artistID ORDER BY COUNT(s.sculptureID) DESC LIMIT 1
SELECT a.fname FROM "Artists" a JOIN "Paintings" p ON a.artistID = p.painterID JOIN "Sculptures" s ON a.artistID = s.sculptorID GROUP BY a.artistID ORDER BY COUNT(*) DESC LIMIT 1
SELECT title FROM Paintings WHERE width_mm < 600 OR height_mm > 800
SELECT title FROM Paintings WHERE width_mm < 600 OR height_mm > 800
SELECT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930 UNION SELECT DISTINCT location FROM Sculptures WHERE year < 1885 OR year > 1930
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT DISTINCT location FROM Paintings WHERE medium IN ('on panel', 'on canvas')
SELECT location FROM Paintings WHERE medium IN ('on panels', 'on canvas')
SELECT location FROM Paintings WHERE year < 1885 AND year > 1930
SELECT DISTINCT P.location FROM Paintings P WHERE P.year < 1885 OR P.year > 1930
SELECT AVG(P.height_mm), AVG(P.width_mm) FROM Paintings P WHERE P.medium = 'oil' AND P.location = 'gallery 241'
SELECT AVG(P.height_mm), AVG(P.width_mm) FROM Paintings P WHERE P.medium = 'oil' AND P.location = '241'
SELECT MAX(height_mm) AS max_height, paintingID FROM Paintings WHERE year < 1900 GROUP BY paintingID
SELECT height_mm, paintingID FROM Paintings WHERE year < 1900 ORDER BY height_mm DESC LIMIT 1
SELECT year, MAX(height_mm) AS max_height, MAX(width_mm) AS max_width FROM Paintings GROUP BY year
SELECT year, MAX(height_mm) AS max_height, MAX(width_mm) AS max_width FROM Paintings GROUP BY year
SELECT a.lname, a.fname, AVG(p.height_mm) AS avg_height, AVG(p.width_mm) AS avg_width FROM Paintings p JOIN Artists a ON p.painterID = a.artistID GROUP BY a.artistID ORDER BY a.lname, a.fname
SELECT a.lname, a.fname, AVG(p.height_mm) AS avg_height, AVG(p.width_mm) AS avg_width FROM Paintings p JOIN Artists a ON p.painterID = a.artistID GROUP BY a.artistID ORDER BY a.lname, a.fname
SELECT a.fname, COUNT(p.paintingID) AS num_works FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID HAVING COUNT(p.paintingID) >= 2
SELECT a.fname, COUNT(p.paintingID) AS num_paintings FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID HAVING COUNT(p.paintingID) >= 2
SELECT A.deathYear FROM "Artists" A JOIN "Paintings" P ON A.artistID = P.painterID GROUP BY A.artistID HAVING COUNT(P.paintingID) <= 3
SELECT a.deathYear FROM "Artists" a JOIN "Paintings" p ON a.artistID = p.painterID GROUP BY a.artistID HAVING COUNT(p.paintingID) < 4
SELECT a.deathYear FROM "Artists" a JOIN "Sculptures" s ON a.artistID = s.sculptorID GROUP BY a.artistID ORDER BY COUNT(s.sculptureID) ASC LIMIT 1
SELECT a.deathYear FROM "Artists" a JOIN "Sculptures" s ON a.artistID = s.sculptorID GROUP BY a.artistID ORDER BY COUNT(s.sculptureID) ASC LIMIT 1
SELECT paintingID, height_mm FROM Paintings WHERE location = '240' ORDER BY width_mm DESC LIMIT 1
SELECT height_mm, paintingID FROM Paintings WHERE location = '240' ORDER BY width_mm DESC LIMIT 1
SELECT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = '240')
SELECT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = '240')
SELECT paintingID FROM Paintings WHERE height_mm > (SELECT MAX(height_mm) FROM Paintings WHERE year > 1900)
SELECT paintingID FROM Paintings WHERE height_mm > (SELECT MAX(height_mm) FROM Paintings WHERE year > 1900)
SELECT artistID, COUNT(*) AS painting_count FROM Paintings WHERE medium = 'oil' GROUP BY artistID ORDER BY painting_count DESC LIMIT 3
SELECT a.lname, a.fname, COUNT(p.paintingID) AS painting_count FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' GROUP BY a.artistID ORDER BY painting_count DESC LIMIT 1
SELECT paintingID, location, title FROM Paintings WHERE medium = 'oil' ORDER BY year
SELECT paintingID, location, title FROM Paintings WHERE medium = 'oil' ORDER BY year ASC
SELECT year, location, title FROM Paintings WHERE height_mm > 1000 ORDER BY title
SELECT P.year, P.location, A.fname || ' ' || A.lname AS name FROM Paintings P JOIN Artists A ON P.painterID = A.artistID WHERE P.height_mm > 1000 ORDER BY name
SELECT A.fname, A.lname FROM Artists A WHERE A.artistID IN ( SELECT P.painterID FROM Paintings P ) AND A.artistID NOT IN ( SELECT S.sculptorID FROM Sculptures S )
SELECT a.lname, a.fname FROM "Artists" a WHERE a.artistID NOT IN (SELECT sculptorID FROM "Sculptures") AND a.artistID IN (SELECT painterID FROM "Paintings")
SELECT DISTINCT P.location FROM Paintings P WHERE P.year < 1885 AND P.mediumOn != 'canvas' AND P.medium != 'canvas' AND NOT EXISTS ( SELECT 1 FROM Paintings P2 WHERE P2.painterID = P.painterID AND (P2.medium = 'canvas' OR P2.mediumOn = 'canvas') )
SELECT * FROM Paintings WHERE year < 1885 AND medium != 'canvas' AND mediumOn != 'canvas'
SELECT COUNT(*) FROM race
SELECT COUNT(*) FROM race
SELECT "Winning_driver", "Winning_team" FROM "race" ORDER BY "Winning_team" ASC
SELECT "Winning_driver", "Winning_team" FROM "race" ORDER BY "Winning_team"
SELECT DISTINCT r.Winning_driver FROM "race" r WHERE r.Pole_Position != 'Junior Strous' AND r.Winning_driver IS NOT NULL
SELECT r.Winning_driver FROM "race" r WHERE r.Pole_Position != 'Junior Strous'
SELECT DISTINCT "Constructor" FROM "driver" ORDER BY "Age" ASC
SELECT Constructor FROM "driver" ORDER BY Age ASC
SELECT DISTINCT "Entrant" FROM "driver" WHERE "Age" >= 20
SELECT DISTINCT Entrant FROM "driver" WHERE Age >= 20
SELECT MAX(Age) AS max_age, MIN(Age) AS min_age FROM "driver"
SELECT MAX(Age) AS max_age, MIN(Age) AS min_age FROM "driver"
SELECT COUNT(DISTINCT Engine) FROM "driver" WHERE Age > 30 OR Age < 20
SELECT COUNT(DISTINCT Engine) FROM "driver" WHERE Age > 30 OR Age < 20
SELECT Driver_Name FROM "driver" ORDER BY Driver_Name DESC
SELECT "Driver_Name" FROM "driver" ORDER BY "Driver_Name" DESC
SELECT d."Driver_Name", r."Race_Name" FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID"
SELECT d."Driver_Name", r."Race_Name" FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID"
SELECT "Driver_Name", COUNT("race"."Road") AS race_count FROM "race" JOIN "driver" ON "race"."Driver_ID" = "driver"."Driver_ID" GROUP BY "Driver_Name"
SELECT "driver"."Driver_ID", COUNT("race"."Road") AS race_count FROM "driver" JOIN "race" ON "driver"."Driver_ID" = "race"."Driver_ID" GROUP BY "driver"."Driver_ID"
SELECT d.Age FROM "driver" d JOIN "race" r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID ORDER BY COUNT(r.Road) DESC LIMIT 1
SELECT MAX(d.Age) FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID" GROUP BY d."Driver_ID" ORDER BY COUNT(r."Road") DESC LIMIT 1
SELECT d."Driver_Name", d."Age" FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID" GROUP BY d."Driver_ID" HAVING COUNT(r."Road") >= 2
SELECT d."Driver_Name", d."Age" FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID" GROUP BY d."Driver_ID" HAVING COUNT(r."Road") >= 2
SELECT race.Race_Name FROM race JOIN driver ON race.Driver_ID = driver.Driver_ID WHERE driver.Age >= 26
SELECT r.Race_Name FROM "race" r JOIN "driver" d ON r.Driver_ID = d.Driver_ID WHERE d.Age >= 26
SELECT "Driver_Name" FROM "driver" WHERE "Constructor" != 'Bugatti'
SELECT "Driver_Name" FROM "driver" WHERE "Constructor" != 'Bugatti'
SELECT Constructor, COUNT(*) AS driver_count FROM "driver" GROUP BY Constructor
SELECT Constructor, COUNT(*) AS driver_count FROM "driver" GROUP BY Constructor
SELECT Engine, COUNT(*) AS count FROM "driver" GROUP BY Engine ORDER BY count DESC LIMIT 1
SELECT Engine, COUNT(*) AS count FROM "driver" GROUP BY Engine ORDER BY count DESC LIMIT 1
SELECT Engine FROM "driver" GROUP BY Engine HAVING COUNT(*) >= 2
SELECT Engine FROM "driver" GROUP BY Engine HAVING COUNT(*) >= 2
SELECT "Driver_Name" FROM "driver" WHERE "Driver_ID" NOT IN (SELECT DISTINCT "Driver_ID" FROM "race")
SELECT "Driver_Name" FROM "driver" WHERE "Driver_ID" NOT IN (SELECT DISTINCT "Driver_ID" FROM "race")
SELECT DISTINCT Constructor FROM driver WHERE Age < 20 INTERSECT SELECT DISTINCT Constructor FROM driver WHERE Age > 30
SELECT DISTINCT Constructor FROM driver WHERE Age < 20 INTERSECT SELECT DISTINCT Constructor FROM driver WHERE Age > 30
SELECT "Winning_team" FROM "race" GROUP BY "Winning_team" HAVING COUNT(*) > 1
SELECT "Winning_team" AS Team, COUNT(*) AS Race_Count FROM "race" GROUP BY "Winning_team" HAVING COUNT(*) > 1
SELECT DISTINCT "Driver_Name" FROM "race" WHERE "Pole_Position" IN ('James Hinchcliffe', 'Carl Skerlong')
SELECT DISTINCT "Driver_Name" FROM "race" WHERE "Pole_Position" IN ('James Hinchcliffe', 'Carl Skerlong') AND "Driver_ID" IN ( SELECT "Driver_ID" FROM "race" WHERE "Pole_Position" IN ('James Hinchcliffe', 'Carl Skerlong') ) AND "Driver_Name" IN ( SELECT "Driver_Name" FROM "driver" WHERE "Driver_ID" IN ( SELECT "Driver_ID" FROM "race" WHERE "Pole_Position" IN ('James Hinchcliffe', 'Carl Skerlong') ) )
SELECT "Driver_Name" FROM "driver" WHERE "Driver_ID" NOT IN ( SELECT "Driver_ID" FROM "race" WHERE "Pole_Position" = 'James Hinchcliffe' )
SELECT "Driver_Name" FROM "driver" WHERE "Driver_ID" NOT IN (SELECT "Driver_ID" FROM "race" WHERE "Pole_Position" = 'James Hinchcliffe')
SELECT COUNT(*) FROM "languages"
SELECT COUNT(*) FROM "languages"
SELECT name FROM languages ORDER BY name ASC
SELECT l.name FROM "languages" l ORDER BY l.name
SELECT name FROM languages WHERE name LIKE '%ish%'
SELECT name FROM languages WHERE name LIKE '%ish%'
SELECT name FROM countries ORDER BY overall_score DESC
SELECT c.name FROM countries c ORDER BY c.overall_score DESC
SELECT AVG(overall_score) FROM countries
SELECT AVG(overall_score) FROM countries
SELECT MAX(c.health_score) AS max_health, MIN(c.health_score) AS min_health FROM countries c WHERE c.name != 'Norway'
SELECT MAX(health_score) AS max_health, MIN(health_score) AS min_health FROM countries WHERE name != 'Norway'
SELECT COUNT(DISTINCT ol.language_id) FROM official_languages ol
SELECT COUNT(DISTINCT l.name) FROM official_languages ol JOIN languages l ON ol.language_id = l.id
SELECT name FROM countries ORDER BY education_score DESC
SELECT name FROM countries ORDER BY education_score DESC
SELECT name FROM countries ORDER BY politics_score DESC LIMIT 1
SELECT name FROM countries ORDER BY politics_score DESC LIMIT 1
SELECT c.name AS country_name, l.name AS language_name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id
SELECT c.name AS country_name, l.name AS language_name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id
SELECT l.name, COUNT(c.id) FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.id, l.name
SELECT l.name, COUNT(ol.country_id) FROM official_languages ol JOIN languages l ON ol.language_id = l.id GROUP BY l.id, l.name
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name ORDER BY COUNT(ol.country_id) DESC LIMIT 1
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id HAVING COUNT(DISTINCT ol.country_id) >= 2
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.name HAVING COUNT(DISTINCT ol.country_id) >= 2
SELECT AVG(c.overall_score) FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id WHERE l.name = 'English'
SELECT AVG(c.overall_score) FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id WHERE l.name = 'English'
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name ORDER BY COUNT(*) DESC LIMIT 3
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name ORDER BY COUNT(DISTINCT ol.country_id) DESC LIMIT 3
SELECT l.name, AVG(c.overall_score) FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.id ORDER BY AVG(c.overall_score) DESC
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.id ORDER BY AVG(c.overall_score) DESC
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id GROUP BY c.id ORDER BY COUNT(ol.language_id) DESC LIMIT 1
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id GROUP BY c.id, c.name ORDER BY COUNT(ol.language_id) DESC LIMIT 1
SELECT name FROM languages WHERE id NOT IN (SELECT language_id FROM official_languages)
SELECT l.name FROM languages l WHERE l.id NOT IN (SELECT language_id FROM official_languages)
SELECT c.name FROM countries c LEFT JOIN official_languages ol ON c.id = ol.country_id WHERE ol.language_id IS NULL
SELECT c.name FROM countries c LEFT JOIN official_languages ol ON c.id = ol.country_id WHERE ol.language_id IS NULL
SELECT DISTINCT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id WHERE c.overall_score > 95 OR c.overall_score < 90
SELECT DISTINCT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id WHERE c.overall_score > 95 OR c.overall_score < 90
SELECT country, town_city FROM Addresses
SELECT country, town_city FROM Addresses
SELECT DISTINCT county_state_province FROM Properties JOIN Addresses ON Properties.property_address_id = Addresses.address_id
SELECT DISTINCT p.property_id, a.county_state_province FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id
SELECT feature_description FROM Features WHERE feature_name = 'rooftop'
SELECT feature_description FROM Features WHERE feature_name = 'rooftop'
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT f.feature_name, f.feature_description, COUNT(*) AS feature_count FROM Property_Features pf JOIN Features f ON pf.feature_id = f.feature_id GROUP BY f.feature_id ORDER BY feature_count DESC LIMIT 1
SELECT MIN(room_count) FROM Rooms
SELECT MIN(room_count) FROM Properties
SELECT COUNT(*) FROM Properties WHERE parking_lots = 1 OR garage_yn = 'Y'
SELECT COUNT(*) FROM Properties WHERE (parking_lots = '1' OR garage_yn = 'Y')
SELECT DISTINCT u.age_category_code FROM Users u WHERE u.other_user_details LIKE '%Mother%'
SELECT u.age_category_code, u.user_category_code FROM Users u WHERE u.other_user_details LIKE '%Mother%'
SELECT U.first_name FROM Users U JOIN Properties P ON U.user_id = P.owner_user_id GROUP BY U.user_id ORDER BY COUNT(P.property_id) DESC LIMIT 1
SELECT u.first_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id GROUP BY u.user_id ORDER BY COUNT(p.property_id) DESC LIMIT 1
SELECT AVG(CAST(room_count AS REAL)) AS avg_room_count FROM Properties WHERE 'Garden' IN (SELECT feature_name FROM Property_Features WHERE property_id = Properties.property_id)
SELECT AVG(r.room_size) AS avg_rooms FROM Rooms r JOIN Properties p ON r.property_id = p.property_id JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'garden'
SELECT DISTINCT town_city FROM Properties JOIN Property_Features ON Properties.property_id = Property_Features.property_id JOIN Features ON Property_Features.feature_id = Features.feature_id WHERE Features.feature_name = 'swimming pool'
SELECT DISTINCT town_city FROM Properties JOIN Property_Features ON Properties.property_id = Property_Features.property_id JOIN Features ON Property_Features.feature_id = Features.feature_id WHERE Features.feature_name = 'swimming pool'
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price ASC LIMIT 1
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price ASC LIMIT 1
SELECT AVG(CAST(room_count AS REAL)) FROM Rooms
SELECT AVG(CAST(room_count AS REAL)) FROM Properties
SELECT COUNT(DISTINCT room_size) FROM Rooms
SELECT COUNT(DISTINCT room_size) FROM Rooms
SELECT u.user_id, us.search_string FROM User_Searches us JOIN Users u ON us.user_id = u.user_id GROUP BY u.user_id, us.search_string HAVING COUNT(*) >= 2
SELECT user_id, search_seq FROM User_Searches GROUP BY user_id HAVING COUNT(*) >= 2
SELECT MAX(search_datetime) FROM User_Searches
SELECT MAX(search_datetime) FROM User_Searches
SELECT search_datetime, search_string FROM User_Searches ORDER BY search_string DESC
SELECT search_string, search_datetime FROM User_Searches ORDER BY search_string DESC
SELECT DISTINCT a.zip_postcode FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id WHERE p.owner_user_id IN ( SELECT u.user_id FROM Users u GROUP BY u.user_id HAVING COUNT(p.property_id) <= 2 ) AND p.owner_user_id NOT IN ( SELECT u.user_id FROM Users u GROUP BY u.user_id HAVING COUNT(p.property_id) > 2 ) AND p.owner_user_id IN ( SELECT u.user_id FROM Users u GROUP BY u.user_id HAVING COUNT(p.property_id) <= 2 ) AND p.owner_user_id NOT IN ( SELECT u.user_id FROM Users u GROUP BY u.user_id HAVING COUNT(p.property_id) > 2 ) AND p.owner_user_id IN ( SELECT u.user_id FROM Users u GROUP BY u.user_id HAVING COUNT(p.property_id) <= 2 ) AND p.owner_user_id NOT IN ( SELECT u.user_id FROM Users u GROUP BY u.user_id HAVING
SELECT DISTINCT a.zip_postcode FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id WHERE p.owner_user_id NOT IN ( SELECT user_id FROM User_Property_History GROUP BY user_id HAVING COUNT(*) <= 2 )
SELECT u.user_category_code, u.user_id FROM Users u JOIN User_Searches us ON u.user_id = us.user_id GROUP BY u.user_id HAVING COUNT(us.search_seq) = 1
SELECT u.user_id, u.user_category_code FROM Users u JOIN User_Searches us ON u.user_id = us.user_id GROUP BY u.user_id, u.user_category_code HAVING COUNT(us.search_seq) = 1
SELECT u.age_category_code FROM Users u JOIN User_Searches us ON u.user_id = us.user_id WHERE us.search_seq = 1
SELECT u.age_category_code FROM Users u JOIN User_Searches us ON u.user_id = us.user_id ORDER BY us.search_datetime ASC LIMIT 1
SELECT u.login_name FROM Users u JOIN "Ref_User_Categories" ucat ON u.user_category_code = ucat.user_category_code WHERE ucat.user_category_description = 'Senior Citizen' ORDER BY u.first_name
SELECT u.login_name FROM Users u JOIN "Ref_Age_Categories" rac ON u.age_category_code = rac.age_category_code WHERE rac.age_category_description = 'Senior Citizens' ORDER BY u.first_name
SELECT COUNT(*) FROM User_Searches WHERE user_id IN (SELECT user_id FROM Users WHERE is_buyer = 'true')
SELECT COUNT(*) FROM User_Searches JOIN Users ON User_Searches.user_id = Users.user_id WHERE Users.is_buyer = 'true'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT first_name, middle_name, last_name, login_name FROM Users WHERE is_seller = '1'
SELECT first_name, middle_name, last_name, login_name FROM Users WHERE is_seller = 'true'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Addresses a JOIN Properties p ON a.address_id = p.property_address_id JOIN Users u ON p.owner_user_id = u.user_id WHERE u.age_category_code = (SELECT age_category_code FROM "Ref_Age_Categories" WHERE age_category_description = 'Senior Citizens')
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Addresses a JOIN Users u ON a.address_id = u.user_address_id JOIN "Ref_User_Categories" ucat ON u.user_category_code = ucat.user_category_code WHERE ucat.user_category_description = 'senior citizens'
SELECT COUNT(*) FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id GROUP BY p.property_id HAVING COUNT(pf.feature_id) >= 2
SELECT COUNT(*) FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id GROUP BY p.property_id HAVING COUNT(pf.feature_id) >= 2
SELECT property_id, COUNT(*) AS photo_count FROM Property_Photos GROUP BY property_id
SELECT property_id, COUNT(*) AS photo_count FROM Property_Photos GROUP BY property_id
SELECT u.user_id, COUNT(pp.photo_seq) AS num_photos FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY u.user_id
SELECT u.user_id, COUNT(pp.property_id) AS photo_count FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY u.user_id
SELECT SUM(p.price_max) FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id WHERE u.user_category_code IN ( SELECT user_category_code FROM Ref_User_Categories WHERE user_category_description LIKE '%single mother%' OR user_category_description LIKE '%student%' )
SELECT SUM(p.price_max) FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id WHERE u.user_category_code IN ( SELECT user_category_code FROM Ref_User_Categories WHERE user_category_description LIKE '%single mother%' UNION SELECT user_category_code FROM Ref_User_Categories WHERE user_category_description LIKE '%student%' )
SELECT uh.datestamp, p.property_name FROM "User_Property_History" uh JOIN "Properties" p ON uh.property_id = p.property_id ORDER BY uh.datestamp
SELECT uh.datestamp, p.property_name FROM "User_Property_History" uh JOIN "Properties" p ON uh.property_id = p.property_id ORDER BY uh.datestamp
SELECT "property_type_description", "property_type_code" FROM "Ref_Property_Types" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "Ref_Property_Types"."property_type_code", "Ref_Property_Types"."property_type_description" FROM "Properties" JOIN "Ref_Property_Types" ON "Properties"."property_type_code" = "Ref_Property_Types"."property_type_code" GROUP BY "Ref_Property_Types"."property_type_code" ORDER BY COUNT(*) DESC LIMIT 1
SELECT age_category_description FROM "Ref_Age_Categories" WHERE age_category_code = 'Over 60'
SELECT age_category_description FROM "Ref_Age_Categories" WHERE age_category_code = 'Over 60'
SELECT room_size, COUNT(*) AS count FROM Rooms GROUP BY room_size
SELECT room_size, COUNT(*) AS room_count FROM Rooms GROUP BY room_size
SELECT a.country FROM "Addresses" a JOIN "Users" u ON a.address_id = u.user_address_id WHERE u.first_name = 'Robbie'
SELECT a.country FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id WHERE u.first_name = 'Robbie'
SELECT u.first_name, u.middle_name, u.last_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Addresses a ON p.property_address_id = a.address_id JOIN Users u2 ON a.address_id = u2.user_address_id WHERE u.user_id = u2.user_id
SELECT U.first_name, U.last_name FROM Users U JOIN Properties P ON U.user_id = P.owner_user_id JOIN Addresses A ON P.property_address_id = A.address_id WHERE U.user_id = P.owner_user_id
SELECT search_string FROM User_Searches WHERE user_id IN ( SELECT user_id FROM Users WHERE user_id NOT IN ( SELECT owner_user_id FROM Properties ) )
SELECT DISTINCT us.search_string FROM "User_Searches" us JOIN "Users" u ON us.user_id = u.user_id WHERE u.user_id NOT IN (SELECT owner_user_id FROM "Properties") ORDER BY us.search_string
SELECT u.last_name, u.user_id FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id GROUP BY u.user_id HAVING COUNT(p.property_id) >= 2 AND COUNT(DISTINCT us.search_seq) <= 2
SELECT u.last_name, u.user_id FROM Users u JOIN User_Property_History uph ON u.user_id = uph.user_id JOIN Properties p ON u.user_id = p.owner_user_id WHERE u.user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) <= 2 ) AND u.user_id IN ( SELECT owner_user_id FROM Properties GROUP BY owner_user_id HAVING COUNT(*) >= 2 )
SELECT COUNT(*) FROM "bike" WHERE "weight" > 780
SELECT "product_name", "weight" FROM "bike" ORDER BY "price" ASC
SELECT heat, name, nation FROM cyclist
SELECT MAX(weight) AS max_weight, MIN(weight) AS min_weight FROM "bike"
SELECT AVG("price") FROM "bike" WHERE "material" = 'Carbon CC'
SELECT name, result FROM cyclist WHERE nation != 'Russia'
SELECT DISTINCT b.id, b.product_name FROM "bike" b JOIN "cyclists_own_bikes" cob ON b.id = cob.bike_id WHERE cob.purchase_year > 2015
SELECT b.id, b.product_name FROM "bike" b JOIN "cyclists_own_bikes" cob ON b.id = cob.bike_id GROUP BY b.id HAVING COUNT(cob.cyclist_id) >= 4
SELECT c.id, c.name FROM cyclist c JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id GROUP BY c.id ORDER BY COUNT(cob.bike_id) DESC LIMIT 1
SELECT DISTINCT b.product_name FROM "bike" b JOIN "cyclists_own_bikes" cob ON b.id = cob.bike_id JOIN "cyclist" c ON cob.cyclist_id = c.id WHERE c.nation IN ('Russia', 'Great Britain')
SELECT COUNT(DISTINCT heat) FROM cyclist
SELECT COUNT(*) FROM cyclist c WHERE c.id NOT IN (SELECT cyclist_id FROM cyclists_own_bikes WHERE purchase_year > 2015)
SELECT DISTINCT b.product_name FROM "bike" b JOIN "cyclists_own_bikes" cob ON b.id = cob.bike_id JOIN "cyclist" c ON cob.cyclist_id = c.id WHERE b.product_name LIKE '%racing%' AND c.result > 4.21558
SELECT b.product_name, b.price FROM "bike" b JOIN "cyclists_own_bikes" cob1 ON b.id = cob1.bike_id JOIN "cyclist" c1 ON cob1.cyclist_id = c1.id JOIN "cyclists_own_bikes" cob2 ON b.id = cob2.bike_id JOIN "cyclist" c2 ON cob2.cyclist_id = c2.id WHERE c1.name = 'Bradley Wiggins' AND c2.name = 'Antonio Tauler'
SELECT c.name, c.nation, c.result FROM cyclist c WHERE c.id NOT IN (SELECT cyclist_id FROM cyclists_own_bikes)
SELECT product_name FROM "bike" WHERE material LIKE '%fiber%'
SELECT c.id AS cyclist_id, COUNT(cb.bike_id) AS bike_count FROM cyclist c LEFT JOIN cyclists_own_bikes cb ON c.id = cb.cyclist_id GROUP BY c.id ORDER BY c.id
SELECT g.Flavor, g.Price FROM goods g WHERE g.Food = 'cake' ORDER BY g.Price DESC LIMIT 1
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'cake' ORDER BY g.Price DESC LIMIT 1
SELECT g.Flavor, g.Price FROM goods g WHERE g.Food = 'cookie' ORDER BY g.Price ASC LIMIT 1
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'cookie' ORDER BY g.Price LIMIT 1
SELECT Id FROM goods WHERE Flavor = 'apple'
SELECT Id FROM goods WHERE Flavor = 'apple'
SELECT Id FROM goods WHERE Price < 3
SELECT Id FROM goods WHERE Price < 3
SELECT DISTINCT c."Id" FROM "customers" c JOIN "receipts" r ON c."Id" = r."CustomerId" JOIN "items" i ON r."ReceiptNumber" = i."Receipt" JOIN "goods" g ON i."Item" = g."Id" WHERE g."Flavor" = 'lemon' AND g."Food" = 'cake'
SELECT DISTINCT c."Id" FROM "customers" c JOIN "receipts" r ON c."Id" = r."CustomerId" JOIN "items" i ON r."ReceiptNumber" = i."Receipt" JOIN "goods" g ON i."Item" = g."Id" WHERE g."Flavor" = 'lemon' AND g."Food" = 'cake'
SELECT g.Food, COUNT(DISTINCT r.CustomerId) AS customer_count FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber GROUP BY g.Food
SELECT g.Food, COUNT(DISTINCT r.CustomerId) AS customer_count FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber GROUP BY g.Food
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId GROUP BY c.Id HAVING COUNT(r.ReceiptNumber) >= 15
SELECT CustomerId FROM receipts GROUP BY CustomerId HAVING COUNT(*) >= 15
SELECT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt WHERE i.Food = 'Bakery' GROUP BY c.Id, c.LastName HAVING COUNT(*) > 10
SELECT DISTINCT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId GROUP BY c.Id HAVING COUNT(r.ReceiptNumber) > 10
SELECT COUNT(DISTINCT Flavor) FROM goods WHERE Food = 'Cake'
SELECT COUNT(DISTINCT g.Flavor) FROM goods g WHERE g.Food = 'Cake'
SELECT DISTINCT Flavor FROM goods WHERE Food = 'Croissant'
SELECT Flavor FROM goods WHERE Food = 'croissant'
SELECT DISTINCT i.Item FROM items i JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId = 15
SELECT DISTINCT i.Item FROM items i JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId = 15
SELECT Food, AVG(Price) AS avg_price, MAX(Price) AS max_price, MIN(Price) AS min_price FROM goods GROUP BY Food
SELECT Food, AVG(Price) AS AveragePrice, MIN(Price) AS MinPrice, MAX(Price) AS MaxPrice FROM goods GROUP BY Food
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i1 ON r.ReceiptNumber = i1.ReceiptNumber JOIN goods g1 ON i1.Item = g1.Id JOIN items i2 ON r.ReceiptNumber = i2.ReceiptNumber JOIN goods g2 ON i2.Item = g2.Id WHERE g1.Flavor = 'Cake' AND g2.Flavor = 'Cookie'
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i1 ON r.ReceiptNumber = i1.Receipt JOIN goods g1 ON i1.Item = g1.Id JOIN items i2 ON r.ReceiptNumber = i2.Receipt JOIN goods g2 ON i2.Item = g2.Id WHERE g1.Food = 'Cake' AND g2.Food = 'Cookie'
SELECT r.ReceiptNumber FROM receipts r JOIN customers c ON r.CustomerId = c.Id JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE c.LastName = 'LOGAN' AND g.Food = 'Croissant'
SELECT r.ReceiptNumber FROM receipts r JOIN customers c ON r.CustomerId = c.Id JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE c.LastName = 'Logan' AND g.Food = 'croissant'
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price = (SELECT MAX(g2.Price) FROM items i2 JOIN goods g2 ON i2.Item = g2.Id WHERE i2.Receipt = r.ReceiptNumber) ORDER BY g.Price DESC LIMIT 1
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE (r.ReceiptNumber, g.Price) IN ( SELECT r2.ReceiptNumber, MAX(g2.Price) FROM receipts r2 JOIN items i2 ON r2.ReceiptNumber = i2.Receipt JOIN goods g2 ON i2.Item = g2.Id GROUP BY r2.ReceiptNumber ) ORDER BY g.Price DESC LIMIT 1
SELECT g.Item FROM items i JOIN goods g ON i.Item = g.Id GROUP BY g.Item ORDER BY COUNT(*) ASC LIMIT 1
SELECT Item, COUNT(*) AS purchase_count FROM items GROUP BY Item ORDER BY purchase_count ASC LIMIT 1
SELECT "Food", COUNT(*) AS "Count" FROM "goods" GROUP BY "Food"
SELECT "Food", COUNT(*) AS "Count" FROM "goods" GROUP BY "Food"
SELECT "Food", AVG("Price") AS "Average_Price" FROM "goods" GROUP BY "Food"
SELECT "Food", AVG("Price") AS "AveragePrice" FROM "goods" GROUP BY "Food"
SELECT Id FROM goods WHERE Flavor = 'Apricot' AND Price < 5
SELECT Id FROM goods WHERE Flavor = 'Apricot' AND Price < 5
SELECT g.Flavor FROM goods g WHERE g.Food = 'cake' AND g.Price > 10
SELECT g.Flavor FROM goods g WHERE g.Food = 'cake' AND g.Price > 10
SELECT DISTINCT g.Id, g.Price FROM goods g WHERE g.Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT g.Id, g.Price FROM goods g WHERE g.Price < (SELECT AVG(g2.Price) FROM goods g2)
SELECT DISTINCT g1.Id FROM goods g1 WHERE g1.Price < (SELECT MIN(g2.Price) FROM goods g2 WHERE g2.Flavor = 'Tart')
SELECT DISTINCT g.Id FROM goods g WHERE g.Price < (SELECT MIN(Price) FROM goods WHERE Food = 'Tart')
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 15
SELECT r.Date FROM receipts r JOIN items i ON r.CustomerId = r.CustomerId JOIN goods g ON i.Item = g.Id WHERE g.Price > 15
SELECT Id FROM goods WHERE Id LIKE '%APP%'
SELECT "Id" FROM "goods" WHERE "Id" LIKE '%APP%'
SELECT g.Id, g.Price FROM goods g WHERE g.Id = '70'
SELECT "Id", "Price" FROM "goods" WHERE "Id" = '70'
SELECT LastName FROM "customers" ORDER BY LastName
SELECT LastName FROM "customers" ORDER BY LastName
SELECT "Id" FROM "goods" ORDER BY "Id"
SELECT DISTINCT "goods"."Id" FROM "goods"
SELECT * FROM receipts WHERE ReceiptNumber IN ( SELECT DISTINCT Receipt FROM items JOIN goods ON items.Item = goods.Id WHERE goods.Flavor = 'apple' AND goods.Food = 'pie' ) OR CustomerId = 12
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE (g.Flavor = 'apple' AND g.Food = 'pie') OR r.CustomerId = 12
SELECT * FROM receipts WHERE Date = (SELECT MAX(Date) FROM receipts)
SELECT ReceiptNumber, Date FROM receipts ORDER BY Date DESC LIMIT 1
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.Date = (SELECT MIN(Date) FROM receipts) OR g.Price > 10
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 10 OR r.ReceiptNumber = ( SELECT MIN(r2.ReceiptNumber) FROM receipts r2 WHERE r2.CustomerId = r.CustomerId )
SELECT "Id" FROM "goods" WHERE "Flavor" IN ('Cookie', 'Cake') AND "Price" BETWEEN 3 AND 7
SELECT "Id" FROM "goods" WHERE "Flavor" IN ('Cookies', 'Cakes') AND "Price" BETWEEN 3 AND 7
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT AVG(g.Price) FROM goods g WHERE g.Flavor IN ('blackberry', 'blueberry')
SELECT AVG("Price") FROM "goods" WHERE "Flavor" IN ('blackberry', 'blueberry')
SELECT MIN(Price) FROM goods WHERE Flavor = 'cheese'
SELECT * FROM goods WHERE Flavor = 'cheese' ORDER BY Price ASC LIMIT 1
SELECT Flavor, MAX(Price) AS highest_price, MIN(Price) AS lowest_price, AVG(Price) AS average_price FROM goods GROUP BY Flavor ORDER BY Flavor
SELECT Flavor, MAX(Price) AS MaxPrice, MIN(Price) AS MinPrice, AVG(Price) AS AvgPrice FROM goods GROUP BY Flavor ORDER BY Flavor
SELECT MIN("Price") AS min_price, MAX("Price") AS max_price, "Food" FROM "goods" GROUP BY "Food" ORDER BY "Food"
SELECT MIN("Price") AS min_price, MAX("Price") AS max_price, "Food" FROM "goods" GROUP BY "Food" ORDER BY "Food"
SELECT Date, COUNT(*) AS receipt_count FROM receipts GROUP BY Date ORDER BY receipt_count DESC LIMIT 3
SELECT Date, COUNT(*) AS receipt_count FROM receipts GROUP BY Date ORDER BY receipt_count DESC LIMIT 3
SELECT c.FirstName, c.LastName, COUNT(r.ReceiptNumber) AS shopping_count FROM customers c JOIN receipts r ON c.Id = r.CustomerId GROUP BY c.Id ORDER BY shopping_count DESC LIMIT 1
SELECT c."Id", COUNT(r."ReceiptNumber") AS purchase_count FROM "receipts" r JOIN "customers" c ON r."CustomerId" = c."Id" GROUP BY c."Id" ORDER BY purchase_count DESC LIMIT 1
SELECT Date, COUNT(DISTINCT CustomerId) AS distinct_customers FROM receipts GROUP BY Date
SELECT "Date", COUNT(*) FROM "receipts" GROUP BY "Date"
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'Tart'
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'Tarts'
SELECT goods.Id FROM goods WHERE goods.Flavor = 'Cookies' AND goods.Price < (SELECT MIN(Price) FROM goods WHERE Flavor = 'Croissant')
SELECT g.Id FROM goods g WHERE g.Flavor = 'croissant' AND g.Price < (SELECT MIN(Price) FROM goods WHERE Flavor = 'croissant')
SELECT Id FROM goods WHERE Food = 'Cake' AND Price >= (SELECT AVG(Price) FROM goods WHERE Food = 'Tart')
SELECT Id FROM goods WHERE Food = 'Cake' AND Price >= (SELECT AVG(Price) FROM goods WHERE Food = 'Tart')
SELECT g.Id FROM goods g WHERE g.Price > (SELECT AVG(g2.Price) * 2 FROM goods g2)
SELECT Id FROM goods WHERE Price > (SELECT AVG(Price) FROM goods) * 2
SELECT g.Id, g.Flavor, g.Food FROM goods g ORDER BY g.Price
SELECT g.Id, g.Flavor, g.Food FROM goods g ORDER BY g.Price
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'Cake' ORDER BY g.Flavor
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'Cake' ORDER BY g.Flavor
SELECT DISTINCT i.Item FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'chocolate' AND i.Receipt NOT IN ( SELECT r.ReceiptNumber FROM receipts r JOIN items i2 ON i2.Receipt = r.ReceiptNumber JOIN goods g2 ON i2.Item = g2.Id WHERE g2.Flavor = 'chocolate' GROUP BY r.ReceiptNumber HAVING COUNT(i2.Item) > 10 )
SELECT i.Item FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'chocolate' GROUP BY i.Item HAVING COUNT(*) <= 10
SELECT g.Flavor FROM "goods" AS g WHERE g.Food = 'Cake' AND g.Flavor NOT IN ( SELECT g2.Flavor FROM "goods" AS g2 WHERE g2.Food = 'Tart' )
SELECT Flavor FROM goods WHERE Food = 'Cake' AND Food != 'Tart'
SELECT g.Flavor, g.Food, g.Price, COUNT(i.Receipt) AS popularity FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id ORDER BY popularity DESC LIMIT 3
SELECT Item, COUNT(*) AS purchase_count FROM items GROUP BY Item ORDER BY purchase_count DESC LIMIT 3
SELECT c.Id FROM "customers" c JOIN "receipts" r ON c.Id = r.CustomerId GROUP BY c.Id HAVING SUM(r.ReceiptNumber) > 150
SELECT c.Id FROM "customers" c JOIN "receipts" r ON c.Id = r.CustomerId GROUP BY c.Id HAVING SUM(r.ReceiptNumber) > 150
SELECT DISTINCT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY c.Id HAVING AVG(g.Price) > 5
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY c.Id HAVING AVG(g.Price) > 5
SELECT DATE(r.Date) AS sale_day FROM receipts r JOIN items i ON r.CustomerId = ( SELECT c.Id FROM customers c WHERE c.Id = r.CustomerId ) JOIN goods g ON i.Item = g.Id GROUP BY DATE(r.Date) HAVING SUM(g.Price) > 100
SELECT r.Date FROM receipts r JOIN items i ON r.CustomerId = r.CustomerId JOIN goods g ON i.Item = g.Id GROUP BY r.Date HAVING SUM(g.Price) > 100
SELECT COUNT(*) FROM driver
SELECT COUNT(*) FROM driver
SELECT Make, COUNT(*) AS driver_count FROM driver WHERE Points > 150 GROUP BY Make
SELECT "Make", COUNT(*) FROM "driver" WHERE "Points" > 150 GROUP BY "Make"
SELECT d.Make, AVG(d.Age) AS average_age FROM driver d GROUP BY d.Make
SELECT AVG(d.Age) AS average_age, t.Make FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID GROUP BY t.Make
SELECT AVG(Driver.Laps) FROM driver WHERE Age < 20
SELECT AVG(d.Laps) FROM driver d WHERE d.Age < 20
SELECT "Manager", "Sponsor" FROM "team" ORDER BY "Car_Owner"
SELECT "Team", "Manager", "Sponsor" FROM "team" ORDER BY "Car_Owner"
SELECT Make, COUNT(*) AS team_count FROM team GROUP BY Make HAVING COUNT(*) > 1
SELECT Make, COUNT(*) AS team_count FROM team GROUP BY Make HAVING COUNT(*) > 1
SELECT "Make" FROM "team" WHERE "Car_Owner" = 'Buddy Arrington'
SELECT "Make" FROM "team" WHERE "Car_Owner" = 'Buddy Arrington'
SELECT MAX(Points) AS max_points, MIN(Points) AS min_points FROM driver
SELECT MIN(Points) AS min_points, MAX(Points) AS max_points FROM driver
SELECT COUNT(*) FROM driver WHERE Points < 150
SELECT COUNT(*) FROM driver WHERE Points < 150
SELECT Driver FROM driver ORDER BY Age ASC
SELECT "Driver", "Age" FROM "driver" ORDER BY "Age" ASC
SELECT Driver FROM driver ORDER BY Points DESC
SELECT "Driver", "Points" FROM "driver" ORDER BY "Points" DESC
SELECT d.Driver, c.Country FROM driver d JOIN "country" c ON d.Country = c.Country_Id
SELECT "Driver", "Country" FROM "driver"
SELECT MAX(d.Points) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Capital = 'Dublin'
SELECT MAX(d.Points) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Capital = 'Dublin'
SELECT AVG(d.Age) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Official_native_language = 'English'
SELECT AVG(d.Age) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Official_native_language = 'English'
SELECT DISTINCT "country"."Country" FROM "country" JOIN "driver" ON "country"."Country_Id" = "driver"."Country" WHERE "driver"."Points" > 150
SELECT DISTINCT "Country"."Country" FROM "country" JOIN "driver" ON "country"."Country_Id" = "driver"."Country" WHERE "driver"."Points" > 150
SELECT "Capital" FROM "country" WHERE "Country_Id" = (SELECT "Country" FROM "driver" ORDER BY "Points" DESC LIMIT 1)
SELECT c.Capital FROM "country" c JOIN "driver" d ON c."Country_Id" = d."Country" JOIN "team_driver" td ON d."Driver_ID" = td."Driver_ID" ORDER BY d."Points" DESC LIMIT 1
SELECT "Make", COUNT(*) AS "Number of drivers" FROM "driver" GROUP BY "Make"
SELECT "Make", COUNT(*) AS driver_count FROM "driver" GROUP BY "Make"
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make ORDER BY driver_count DESC LIMIT 1
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make ORDER BY driver_count DESC LIMIT 1
SELECT DISTINCT Make FROM driver GROUP BY Make HAVING COUNT(Driver_ID) >= 3
SELECT Make FROM driver GROUP BY Make HAVING COUNT(Driver_ID) >= 3
SELECT t.Team FROM team t WHERE t.Team_ID NOT IN (SELECT DISTINCT td.Team_ID FROM team_driver td)
SELECT t.Team FROM team t WHERE t.Team_ID NOT IN (SELECT DISTINCT td.Team_ID FROM team_driver td)
SELECT "Country" FROM "country" WHERE "Country_Id" IN ( SELECT "d"."Country" FROM "driver" "d" WHERE "d"."Make" = 'Dodge' ) AND "Country_Id" IN ( SELECT "d"."Country" FROM "driver" "d" WHERE "d"."Make" = 'Chevrolet' )
SELECT DISTINCT d1.Country FROM driver d1 JOIN driver d2 ON d1.Country = d2.Country WHERE d1.Make = 'Dodge' AND d2.Make = 'Chevrolet'
SELECT SUM(Points) AS total_points, AVG(Points) AS average_points FROM driver
SELECT SUM(Points) AS total_points, AVG(Points) AS average_points FROM driver
SELECT Country FROM country WHERE Country NOT IN (SELECT DISTINCT Country FROM driver)
SELECT DISTINCT "Country"."Country" FROM "country" WHERE "Country_Id" NOT IN (SELECT "Country" FROM "driver")
SELECT t.Manager, t.Sponsor FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Team_ID ORDER BY COUNT(d.Driver_ID) DESC LIMIT 1
SELECT t.Manager, t.Sponsor FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Team_ID ORDER BY COUNT(d.Driver_ID) DESC LIMIT 1
SELECT t."Manager", t."Car_Owner" FROM "team" t JOIN "team_driver" td ON t."Team_ID" = td."Team_ID" JOIN "driver" d ON td."Driver_ID" = d."Driver_ID" GROUP BY t."Team_ID", t."Manager", t."Car_Owner" HAVING COUNT(d."Driver_ID") >= 2
SELECT t.Manager, t.Car_Owner FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Team_ID HAVING COUNT(d.Driver_ID) >= 2
SELECT COUNT(*) FROM "institution"
SELECT COUNT(*) FROM "institution"
SELECT Name FROM "institution" ORDER BY Name ASC
SELECT Name FROM "institution" ORDER BY Name
SELECT Name FROM "institution" ORDER BY Founded ASC
SELECT Name FROM institution ORDER BY Founded
SELECT "City", "Province" FROM "institution"
SELECT "City", "Province" FROM "institution"
SELECT MAX(Enrollment) AS max_enrollment, MIN(Enrollment) AS min_enrollment FROM "institution"
SELECT MAX(Enrollment) AS max_enrollment, MIN(Enrollment) AS min_enrollment FROM "institution"
SELECT Affiliation FROM "institution" WHERE "City" != 'Vancouver'
SELECT Affiliation FROM "institution" WHERE "City" != 'Vancouver'
SELECT "Stadium", "Capacity" FROM "institution" ORDER BY "Capacity" DESC
SELECT "Stadium" FROM "institution" ORDER BY "Capacity" DESC
SELECT "Stadium" FROM "institution" ORDER BY "Enrollment" DESC LIMIT 1
SELECT "Stadium" FROM "institution" WHERE "Enrollment" = (SELECT MAX("Enrollment") FROM "institution")
SELECT "Name", "Nickname" FROM "institution" JOIN "Championship" ON "institution"."Institution_ID" = "Championship"."Institution_ID"
SELECT i."Name", c."Nickname" FROM "institution" i JOIN "Championship" c ON i."Institution_ID" = c."Institution_ID"
SELECT c.Nickname FROM "Championship" c JOIN "institution" i ON c.Institution_ID = i.Institution_ID ORDER BY i.Enrollment ASC LIMIT 1
SELECT c.Nickname FROM "Championship" c JOIN "institution" i ON c.Institution_ID = i.Institution_ID ORDER BY i.Enrollment ASC LIMIT 1
SELECT i.Name FROM "institution" i JOIN "Championship" c ON i.Institution_ID = c.Institution_ID ORDER BY c.Number_of_Championships DESC
SELECT i.Name FROM "institution" i JOIN "Championship" c ON i.Institution_ID = c.Institution_ID ORDER BY c.Number_of_Championships DESC
SELECT "Name" FROM "institution" WHERE "Institution_ID" IN (SELECT "Institution_ID" FROM "Championship")
SELECT i.Name FROM "institution" i JOIN "Championship" c ON i.Institution_ID = c.Institution_ID WHERE c.Number_of_Championships >= 1
SELECT SUM(C.championships) FROM "Championship" C JOIN "institution" I ON C.Institution_ID = I.Institution_ID WHERE I.Affiliation = 'public'
SELECT SUM(C.championships) FROM "Championship" C JOIN "institution" I ON C.Institution_ID = I.Institution_ID WHERE I.Affiliation = 'Public'
SELECT "Affiliation", COUNT(*) AS institution_count FROM "institution" GROUP BY "Affiliation"
SELECT "Affiliation", COUNT(*) AS institution_count FROM "institution" GROUP BY "Affiliation"
SELECT Affiliation, COUNT(*) AS count FROM "institution" GROUP BY Affiliation ORDER BY count DESC LIMIT 1
SELECT Affiliation, COUNT(*) AS count, COUNT(*) AS most_common_affiliation FROM "institution" GROUP BY Affiliation ORDER BY count DESC LIMIT 1
SELECT "Founded" FROM "institution" GROUP BY "Founded" HAVING COUNT(*) > 1
SELECT "Founded", COUNT(*) FROM "institution" GROUP BY "Founded" HAVING COUNT(*) > 1
SELECT c.Nickname FROM "Championship" c JOIN "institution" i ON c.Institution_ID = i.Institution_ID ORDER BY i.Capacity DESC
SELECT c.Nickname, i.Capacity FROM "Championship" c JOIN "institution" i ON c.Institution_ID = i.Institution_ID ORDER BY i.Capacity DESC
SELECT SUM("Enrollment") FROM "institution" WHERE "City" IN ('Vancouver', 'Calgary')
SELECT "Enrollment" FROM "institution" WHERE "City" IN ('Vancouver', 'Calgary')
SELECT Province FROM "institution" WHERE "Founded" < 1920 OR "Founded" > 1950 GROUP BY Province HAVING COUNT(DISTINCT "Founded") > 1
SELECT DISTINCT "Province" FROM "institution" WHERE "Founded" < 1920 OR "Founded" > 1950
SELECT COUNT(DISTINCT Province) FROM "institution"
SELECT COUNT(DISTINCT Province) FROM "institution"
SELECT * FROM "Warehouses"
SELECT * FROM "Warehouses"
SELECT DISTINCT Contents FROM Boxes WHERE Warehouse = (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT DISTINCT Contents FROM Boxes WHERE Warehouse = (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT Contents FROM Boxes WHERE Value > 150
SELECT Contents FROM Boxes WHERE Value > 150
SELECT "Warehouse", AVG("Value") FROM "Boxes" GROUP BY "Warehouse"
SELECT "Warehouse", AVG("Value") AS average_value FROM "Boxes" GROUP BY "Warehouse"
SELECT AVG("Value") AS average_value, SUM("Value") AS total_value FROM "Boxes"
SELECT AVG("Value") AS average_value, SUM("Value") AS total_value FROM "Boxes"
SELECT AVG(Capacity) AS avg_capacity, SUM(Capacity) AS total_capacity FROM "Warehouses"
SELECT AVG(Capacity) AS avg_capacity, SUM(Capacity) AS total_capacity FROM "Warehouses"
SELECT Contents, AVG(Value) AS avg_value, MAX(Value) AS max_value FROM Boxes GROUP BY Contents
SELECT Contents, AVG(Value) AS avg_value, MAX(Value) AS max_value FROM Boxes GROUP BY Contents
SELECT Contents FROM Boxes GROUP BY Contents ORDER BY SUM(Value) DESC LIMIT 1
SELECT Contents FROM Boxes ORDER BY Value DESC LIMIT 1
SELECT AVG("Value") FROM "Boxes"
SELECT AVG("Value") FROM "Boxes"
SELECT DISTINCT Contents FROM Boxes
SELECT DISTINCT Contents FROM Boxes
SELECT COUNT(DISTINCT Contents) FROM Boxes
SELECT COUNT(DISTINCT Contents) FROM Boxes
SELECT DISTINCT "Location" FROM "Warehouses"
SELECT DISTINCT "Location" FROM "Warehouses"
SELECT B.Code FROM "Boxes" AS B JOIN "Warehouses" AS W ON B.Warehouse = W.Code WHERE W.Location IN ('Chicago', 'New York')
SELECT B.Code FROM "Boxes" AS B JOIN "Warehouses" AS W ON B.Warehouse = W.Code WHERE W.Location IN ('Chicago', 'New York')
SELECT SUM(B.Value) AS total_value FROM Boxes B JOIN Warehouses W ON B.Warehouse = W.Code WHERE W.Location IN ('Chicago', 'New York')
SELECT SUM("Boxes"."Value") AS total_value FROM "Boxes" WHERE "Boxes"."Warehouse" IN (SELECT "Code" FROM "Warehouses" WHERE "Location" IN ('Chicago', 'New York'))
SELECT Contents FROM Boxes WHERE Warehouse IN (SELECT Code FROM Warehouses WHERE Location IN ('Chicago', 'New York'))
SELECT Contents FROM Boxes WHERE Warehouse IN (SELECT Code FROM Warehouses WHERE Location = 'Chicago') AND Warehouse IN (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT Contents FROM Boxes WHERE Warehouse NOT IN (SELECT Code FROM Warehouses WHERE Location = 'New York')
SELECT Contents FROM Boxes WHERE Warehouse IN (SELECT Code FROM Warehouses WHERE Location = 'New York') ORDER BY Contents
SELECT "Location" FROM "Warehouses" WHERE "Code" IN (SELECT "Warehouse" FROM "Boxes" WHERE "Contents" = 'Rocks') AND "Code" NOT IN (SELECT "Warehouse" FROM "Boxes" WHERE "Contents" = 'Scissors')
SELECT W.Location FROM "Warehouses" W JOIN "Boxes" B ON W.Code = B.Warehouse WHERE B.Contents LIKE '%Rocks%' AND B.Contents NOT LIKE '%Scissors%'
SELECT DISTINCT W.Code, W.Location, W.Capacity FROM "Warehouses" W JOIN "Boxes" B ON W.Code = B.Warehouse WHERE B.ContENTS IN ('Rocks', 'Scissors')
SELECT DISTINCT W.Code FROM "Warehouses" W JOIN "Boxes" B ON W.Code = B.Warehouse WHERE B.ContENTS IN ('Rocks', 'Scissors')
SELECT "Location" FROM "Warehouses" WHERE "Code" IN (SELECT "Warehouse" FROM "Boxes" WHERE "Contents" IN ('Rocks', 'Scissors'))
SELECT "Location" FROM "Warehouses" WHERE "Code" IN (SELECT "Warehouse" FROM "Boxes" WHERE "Contents" LIKE '%Rocks%' OR "Contents" LIKE '%Scissors%')
SELECT "Code", "Contents" FROM "Boxes" ORDER BY "Value"
SELECT "Code", "Contents" FROM "Boxes" ORDER BY "Value"
SELECT "Code", "Contents" FROM "Boxes" ORDER BY "Value" ASC LIMIT 1
SELECT "Code", "Contents" FROM "Boxes" ORDER BY "Value" ASC LIMIT 1
SELECT DISTINCT Contents FROM Boxes WHERE Value > (SELECT AVG(Value) FROM Boxes)
SELECT Contents FROM Boxes WHERE Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT Contents FROM Boxes ORDER BY Contents
SELECT DISTINCT Contents FROM Boxes ORDER BY Contents
SELECT Code FROM Boxes WHERE Value > (SELECT MIN(Value) FROM Boxes WHERE Contents = 'Rocks')
SELECT B.Code FROM "Boxes" AS B WHERE B.Value > ( SELECT MAX(B2.Value) FROM "Boxes" AS B2 WHERE B2.Contents = 'Rocks' )
SELECT Code, Contents FROM Boxes WHERE Value > (SELECT MIN(Value) FROM Boxes WHERE Contents = 'Scissors')
SELECT B.Code, B.Contents FROM "Boxes" AS B WHERE B.Value > ( SELECT MAX(B2.Value) FROM "Boxes" AS B2 WHERE B2.Contents = 'Scissors' )
SELECT SUM(B.Value) AS total_value FROM "Boxes" B JOIN "Warehouses" W ON B.Warehouse = W.Code WHERE W.Code = (SELECT Code FROM "Warehouses" ORDER BY Capacity DESC LIMIT 1)
SELECT SUM(B.Value) AS total_value FROM "Boxes" B JOIN "Warehouses" W ON B.Warehouse = W.Code WHERE W.Capacity = (SELECT MAX(Capacity) FROM "Warehouses")
SELECT "Warehouse", AVG("Value") AS avg_value FROM "Boxes" GROUP BY "Warehouse" HAVING AVG("Value") > 150
SELECT Warehouse, AVG(Value) AS avg_value FROM Boxes GROUP BY Warehouse HAVING AVG(Value) > 150
SELECT "Contents", COUNT(*) AS number_of_boxes, SUM("Value") AS total_value FROM "Boxes" GROUP BY "Contents"
SELECT Contents, SUM(Value) AS total_value, COUNT(*) AS number_of_boxes FROM Boxes GROUP BY Contents
SELECT Location, SUM(Capacity) AS Total_Capacity, AVG(Capacity) AS Average_Capacity, MAX(Capacity) AS Max_Capacity FROM "Warehouses" GROUP BY Location
SELECT "Location", SUM("Capacity") AS total_capacity, AVG("Capacity") AS average_capacity, MAX("Capacity") AS max_capacity FROM "Warehouses" GROUP BY "Location"
SELECT SUM(Capacity) FROM "Warehouses"
SELECT SUM(Capacity) FROM "Warehouses"
SELECT b.Location, MAX(b.Value) AS MaxValue FROM "Boxes" b JOIN "Warehouses" w ON b.Warehouse = w.Code GROUP BY b.Location
SELECT w.Location, MAX(b.Value) AS max_value FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Location
SELECT "Code", COUNT(*) AS box_count FROM "Boxes" GROUP BY "Warehouse"
SELECT "Warehouse", COUNT(*) AS box_count FROM "Boxes" GROUP BY "Warehouse"
SELECT COUNT(DISTINCT w."Location") FROM "Boxes" b JOIN "Warehouses" w ON b."Warehouse" = w."Code" WHERE b."Contents" = 'Rocks'
SELECT COUNT(DISTINCT B.Warehouse) FROM "Boxes" B WHERE B.Contents = 'Rocks'
SELECT B.Code, W.Location FROM Boxes B JOIN Warehouses W ON B.Warehouse = W.Code
SELECT B."Code", W."Location" FROM "Boxes" B JOIN "Warehouses" W ON B."Warehouse" = W."Code"
SELECT "Code" FROM "Boxes" WHERE "Warehouse" = (SELECT "Code" FROM "Warehouses" WHERE "Location" = 'Chicago')
SELECT B.Code FROM "Boxes" B JOIN "Warehouses" W ON B.Warehouse = W.Code WHERE W.Location = 'Chicago'
SELECT "Warehouse", COUNT(*) AS box_count FROM "Boxes" GROUP BY "Warehouse"
SELECT "Warehouse", COUNT(*) AS box_count FROM "Boxes" GROUP BY "Warehouse"
SELECT "Warehouse", COUNT(DISTINCT "Contents") AS distinct_contents_count FROM "Boxes" GROUP BY "Warehouse"
SELECT "Warehouse", COUNT(DISTINCT "Contents") AS content_count FROM "Boxes" GROUP BY "Warehouse"
SELECT "Code" FROM "Warehouses" WHERE "Capacity" < 0
SELECT "Code" FROM "Warehouses" WHERE "Code" IN (SELECT "Warehouse" FROM "Boxes" GROUP BY "Warehouse" HAVING COUNT(*) > "Capacity")
SELECT SUM("Value") FROM "Boxes" WHERE "Warehouse" NOT IN (SELECT "Code" FROM "Warehouses" WHERE "Location" = 'Chicago')
SELECT SUM(B.Value) FROM "Boxes" AS B JOIN "Warehouses" AS W ON B.Warehouse = W.Code WHERE W.Location != 'Chicago'
SELECT University_Name, City, State FROM "university" ORDER BY University_Name
SELECT University_Name, City, State FROM university ORDER BY University_Name
SELECT COUNT(*) FROM "university" WHERE "State" IN ('Illinois', 'Ohio')
SELECT COUNT(*) FROM "university" WHERE "State" IN ('Illinois', 'Ohio')
SELECT MAX(Enrollment) AS max_enrollment, AVG(Enrollment) AS avg_enrollment, MIN(Enrollment) AS min_enrollment FROM "university"
SELECT MAX("Enrollment") AS max_enrollment, AVG("Enrollment") AS avg_enrollment, MIN("Enrollment") AS min_enrollment FROM "university"
SELECT "Team_Name" FROM "university" WHERE "Enrollment" > (SELECT AVG("Enrollment") FROM "university")
SELECT "Team_Name" FROM "university" WHERE "Enrollment" > (SELECT AVG("Enrollment") FROM "university")
SELECT DISTINCT Home_Conference FROM "university"
SELECT DISTINCT Home_Conference FROM "university"
SELECT "Home_Conference", COUNT(*) AS "Number_of_Universities" FROM "university" GROUP BY "Home_Conference"
SELECT "Home_Conference", COUNT(*) AS university_count FROM "university" GROUP BY "Home_Conference"
SELECT State, COUNT(*) AS university_count FROM "university" GROUP BY State ORDER BY university_count DESC LIMIT 1
SELECT State, COUNT(*) AS university_count FROM "university" GROUP BY State ORDER BY university_count DESC LIMIT 1
SELECT Home_Conference, AVG(Enrollment) AS avg_enrollment FROM "university" WHERE Enrollment > 2000 GROUP BY Home_Conference
SELECT Home_Conference FROM "university" GROUP BY Home_Conference HAVING AVG(Enrollment) > 2000
SELECT Home_Conference, SUM(Enrollment) AS Total_Enrollment FROM "university" GROUP BY Home_Conference ORDER BY Total_Enrollment ASC LIMIT 1
SELECT Home_Conference, SUM(Enrollment) AS total_enrollment FROM "university" GROUP BY Home_Conference ORDER BY total_enrollment ASC LIMIT 1
SELECT m."Major_Name", m."Major_Code" FROM "major" m ORDER BY m."Major_Code"
SELECT Major_Name, Major_Code FROM major ORDER BY Major_Code
SELECT m.Major_Name, m.Major_Code, mr.Rank FROM major_ranking mr JOIN major m ON mr.Major_ID = m.Major_ID JOIN university u ON mr.University_ID = u.University_ID WHERE u.University_Name = 'Augustana College'
SELECT m.Rank, m.Major_Name FROM "major_ranking" m JOIN "major" maj ON m.Major_ID = maj.Major_ID JOIN "university" u ON m.University_ID = u.University_ID WHERE u.University_Name = 'Augustana College'
SELECT u.University_Name, u.City, u.State FROM "university" u JOIN "major_ranking" mr ON u.University_ID = mr.University_ID JOIN "major" m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank = 1
SELECT "university"."University_Name", "university"."City", "university"."State" FROM "university" JOIN "major_ranking" ON "university"."University_ID" = "major_ranking"."University_ID" JOIN "major" ON "major_ranking"."Major_ID" = "major"."Major_ID" WHERE "major"."Major_Name" = 'Accounting' ORDER BY "major_ranking"."Rank" LIMIT 1
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE mr.Rank = 1 GROUP BY u.University_ID, u.University_Name ORDER BY COUNT(m.Major_ID) DESC LIMIT 1
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID WHERE mr.Rank = 1 GROUP BY u.University_ID, u.University_Name ORDER BY COUNT(mr.Major_ID) DESC LIMIT 1
SELECT u."University_Name" FROM "university" u WHERE u."University_ID" NOT IN ( SELECT mr."University_ID" FROM "major_ranking" mr WHERE mr."Rank" = 1 )
SELECT u.University_Name FROM "university" u WHERE u.University_ID NOT IN ( SELECT mr.University_ID FROM "major_ranking" mr WHERE mr.Rank = 1 )
SELECT u.University_Name FROM "university" u JOIN "major_ranking" mr ON u.University_ID = mr.University_ID JOIN "major" m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND m.Major_Name = 'Urban Education'
SELECT u.University_Name FROM "university" u JOIN "major_ranking" mr ON u.University_ID = mr.University_ID JOIN "major" m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name IN ('Accounting', 'Urban Education') GROUP BY u.University_ID HAVING COUNT(DISTINCT m.Major_Name) = 2
SELECT u.University_Name, o.Total FROM "university" u JOIN "overall_ranking" o ON u.University_ID = o.University_ID WHERE u.State = 'Wisconsin'
SELECT "University_Name", "Rank" FROM "overall_ranking" JOIN "university" ON "overall_ranking"."University_ID" = "university"."University_ID" WHERE "university"."State" = 'Wisconsin'
SELECT u.University_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID ORDER BY o.Research_point DESC LIMIT 1
SELECT "University_Name" FROM "university" WHERE "University_ID" = (SELECT "University_ID" FROM "overall_ranking" ORDER BY "Research_point" DESC LIMIT 1)
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" r ON u."University_ID" = r."University_ID" ORDER BY r."Reputation_point" ASC
SELECT u.University_Name FROM "university" u JOIN "overall_ranking" r ON u.University_ID = r.University_ID ORDER BY r.Reputation_point ASC
SELECT u.University_Name FROM "university" u JOIN "major_ranking" mr ON u.University_ID = mr.University_ID JOIN "major" m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank <= 3
SELECT u.University_Name FROM "university" u JOIN "major_ranking" mr ON u.University_ID = mr.University_ID JOIN "major" m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank <= 3
SELECT SUM(u.Enrollment) AS total_enrollment FROM "university" u JOIN "overall_ranking" r ON u.University_ID = r.University_ID WHERE r.Rank <= 5
SELECT SUM(u.Enrollment) AS total_enrollment FROM "university" u JOIN "overall_ranking" r ON u."University_ID" = r."University_ID" WHERE r."Rank" <= 5
SELECT "University_Name", "Citation_point" FROM "overall_ranking" ORDER BY "Reputation_point" DESC LIMIT 3
SELECT u.University_Name, o.Citation_point FROM "overall_ranking" o JOIN "university" u ON o.University_ID = u.University_ID ORDER BY o.Reputation_point DESC LIMIT 3
SELECT State FROM university WHERE Enrollment < 3000 GROUP BY State HAVING COUNT(*) > 2
SELECT State FROM university WHERE Enrollment < 3000 GROUP BY State HAVING COUNT(*) > 2
SELECT "Title" FROM "Movies" WHERE "Rating" IS NULL
SELECT m.Title FROM "Movies" m WHERE m.Rating IS NULL
SELECT Title FROM "Movies" WHERE "Rating" = 'G'
SELECT Title FROM Movies WHERE Rating = 'G'
SELECT "Movies"."Title" FROM "Movies" JOIN "MovieTheaters" ON "Movies"."Code" = "MovieTheaters"."Movie" WHERE "MovieTheaters"."Name" = 'Odeon'
SELECT "Movies"."Title" FROM "Movies" JOIN "MovieTheaters" ON "Movies"."Code" = "MovieTheaters"."Movie" WHERE "MovieTheaters"."Name" = 'Odeon'
SELECT M.Title AS MovieName, MT.Name AS TheaterName FROM "Movies" M JOIN "MovieTheaters" MT ON M.Code = MT.Movie
SELECT M.Title, MT.Name FROM "Movies" M JOIN "MovieTheaters" MT ON M.Code = MT.Movie
SELECT COUNT(*) FROM "Movies" WHERE "Rating" = 'G'
SELECT COUNT(*) FROM "Movies" WHERE "Rating" = 'G'
SELECT COUNT(DISTINCT "Movies"."Code") FROM "Movies" JOIN "MovieTheaters" ON "Movies"."Code" = "MovieTheaters"."Movie"
SELECT COUNT(*) FROM "Movies" m JOIN "MovieTheaters" t ON m."Code" = t."Movie"
SELECT COUNT(DISTINCT "Movies"."Code") FROM "Movies" JOIN "MovieTheaters" ON "Movies"."Code" = "MovieTheaters"."Movie"
SELECT COUNT(DISTINCT "Movies"."Code") FROM "Movies"
SELECT COUNT(DISTINCT "Code") FROM "MovieTheaters"
SELECT COUNT(*) FROM "MovieTheaters"
SELECT "Rating" FROM "Movies" WHERE "Title" LIKE '%Citizen%'
SELECT "Rating" FROM "Movies" WHERE "Title" LIKE '%Citizen%'
SELECT "MovieTheaters"."Name" FROM "MovieTheaters" JOIN "Movies" ON "MovieTheaters"."Movie" = "Movies"."Code" WHERE "Movies"."Rating" IN ('G', 'PG')
SELECT "MovieTheaters"."Name" FROM "MovieTheaters" JOIN "Movies" ON "MovieTheaters"."Movie" = "Movies"."Code" WHERE "Movies"."Rating" IN ('G', 'PG')
SELECT "Title" FROM "Movies" WHERE "Code" IN (SELECT "Movie" FROM "MovieTheaters" WHERE "Name" IN ('Odeon', 'Imperial'))
SELECT DISTINCT "Movies"."Title" FROM "Movies" JOIN "MovieTheaters" ON "Movies"."Code" = "MovieTheaters"."Movie" WHERE "MovieTheaters"."Name" IN ('Odeon', 'Imperial')
SELECT m.Title FROM "Movies" m JOIN "MovieTheaters" mt1 ON m.Code = mt1.Movie JOIN "MovieTheaters" mt2 ON m.Code = mt2.Movie WHERE mt1.Name = 'Odeon' AND mt2.Name = 'Imperial'
SELECT m.Title FROM "Movies" m JOIN "MovieTheaters" mt1 ON m.Code = mt1.Movie JOIN "MovieTheaters" mt2 ON m.Code = mt2.Movie WHERE mt1.Name = 'Odeon' AND mt2.Name = 'Imperial'
SELECT "Title" FROM "Movies" WHERE "Code" NOT IN (SELECT "Movie" FROM "MovieTheaters" WHERE "Name" = 'Odeon')
SELECT M.Title FROM "Movies" M WHERE NOT EXISTS (SELECT 1 FROM "MovieTheaters" MT WHERE MT.Movie = M.Code AND MT.Name = 'Odeon')
SELECT Title FROM "Movies" ORDER BY Title
SELECT Title FROM "Movies" ORDER BY Title
SELECT "Title" FROM "Movies" ORDER BY "Rating"
SELECT "Title" FROM "Movies" ORDER BY "Rating"
SELECT Name FROM MovieTheaters GROUP BY Code HAVING COUNT(Movie) = (SELECT MAX(COUNT(Movie)) FROM MovieTheaters GROUP BY Code)
SELECT Name FROM MovieTheaters GROUP BY Code ORDER BY COUNT(Movie) DESC LIMIT 1
SELECT m.Title FROM "Movies" m JOIN "MovieTheaters" mt ON m.Code = mt.Movie GROUP BY m.Code HAVING COUNT(mt.Code) = (SELECT COUNT(mt2.Code) FROM "MovieTheaters" mt2 GROUP BY mt2.Movie ORDER BY COUNT(mt2.Code) DESC LIMIT 1)
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie GROUP BY m.Code HAVING COUNT(*) = (SELECT COUNT(*) FROM MovieTheaters GROUP BY Movie) ORDER BY COUNT(*) DESC LIMIT 1
SELECT Rating, COUNT(*) AS movie_count FROM "Movies" GROUP BY Rating
SELECT "Rating", COUNT(*) AS "Count" FROM "Movies" GROUP BY "Rating"
SELECT COUNT(*) FROM "Movies" WHERE "Rating" IS NOT NULL
SELECT COUNT(*) FROM "Movies" WHERE "Rating" IS NOT NULL
SELECT Name FROM MovieTheaters WHERE Movie IS NOT NULL
SELECT "MovieTheaters"."Name" FROM "MovieTheaters" WHERE "Movie" IS NOT NULL
SELECT Name FROM MovieTheaters WHERE Movie IS NULL
SELECT Name FROM MovieTheaters WHERE Code NOT IN (SELECT Movie FROM MovieTheaters)
SELECT "MovieTheaters"."Name" FROM "MovieTheaters" JOIN "Movies" ON "MovieTheaters"."Movie" = "Movies"."Code" WHERE "Movies"."Rating" = 'G'
SELECT "MovieTheaters"."Name" FROM "MovieTheaters" JOIN "Movies" ON "MovieTheaters"."Movie" = "Movies"."Code" WHERE "Movies"."Rating" = 'G'
SELECT "Title" FROM "Movies"
SELECT Title FROM "Movies"
SELECT DISTINCT Rating FROM "Movies"
SELECT DISTINCT Rating FROM "Movies"
SELECT * FROM "Movies" WHERE "Rating" IS NULL
SELECT * FROM "Movies" WHERE "Rating" IS NULL
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters)
SELECT "Title" FROM "Movies" WHERE "Code" NOT IN (SELECT "Movie" FROM "MovieTheaters")
SELECT c.Name, p.Weight FROM Package p JOIN Client c ON p.Recipient = c.AccountNumber ORDER BY p.Weight DESC LIMIT 1
SELECT c.Name FROM "Client" c JOIN "Package" p ON c.AccountNumber = p.Recipient ORDER BY p.Weight DESC LIMIT 1
SELECT SUM(P.Weight) FROM Package P JOIN Shipment S ON P.Shipment = S.ShipmentID JOIN "Employee" E ON S.Manager = E.EmployeeID WHERE E.Name = 'Leo Wong'
SELECT SUM(P.Weight) FROM "Package" P JOIN "Shipment" S ON P."Shipment" = S."ShipmentID" JOIN "Employee" E ON S."Manager" = E."EmployeeID" WHERE E."Name" = 'Leo Wong'
SELECT Position FROM "Employee" WHERE Name = 'Amy Wong'
SELECT Position FROM "Employee" WHERE Name = 'Amy Wong'
SELECT Salary, Position FROM "Employee" WHERE Name = 'Leela'
SELECT "Salary", "Position" FROM "Employee" WHERE "Name" = 'Turanga Leela'
SELECT AVG("Salary") FROM "Employee" WHERE "Position" = 'Intern'
SELECT AVG("Salary") FROM "Employee" WHERE "Position" = 'Intern'
SELECT Level FROM "Has_Clearance" WHERE "Employee" = (SELECT "EmployeeID" FROM "Employee" WHERE "Name" = 'Physician')
SELECT h.Level FROM "Has_Clearance" h JOIN "Employee" e ON h.Employee = e.EmployeeID WHERE e.Position = 'Physician'
SELECT P.PackageNumber FROM "Package" P JOIN "Shipment" S ON P."Shipment" = S."ShipmentID" JOIN "Employee" E ON S."Manager" = E."EmployeeID" WHERE E."Name" = 'Leo Wong'
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT P.PackageNumber FROM "Package" P JOIN "Shipment" S ON P."Shipment" = S."ShipmentID" JOIN "Has_Clearance" HC ON S."Planet" = HC."Planet" JOIN "Employee" E ON HC."Employee" = E."EmployeeID" WHERE E."Name" = 'Leo Wong'
SELECT P.PackageNumber FROM "Package" P JOIN "Shipment" S ON P."Shipment" = S."ShipmentID" JOIN "Employee" E ON S."Manager" = E."EmployeeID" WHERE E."Name" = 'Leo Wong' AND P."Recipient" = (SELECT "AccountNumber" FROM "Client" WHERE "Name" = 'Leo Wong')
SELECT * FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong') OR Recipient = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT DISTINCT PackageNumber FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong') OR Recipient = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT EmployeeID FROM "Employee" WHERE Name = 'Ogden Wernstrom') AND Recipient = (SELECT EmployeeID FROM "Employee" WHERE Name = 'Leo Wong')
SELECT COUNT(*) FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN "Employee" e ON s.Manager = e.EmployeeID JOIN "Employee" r ON p.Sender = e.EmployeeID JOIN "Employee" w ON p.Recipient = w.EmployeeID WHERE e.Name = 'Ogden Wernstrom' AND w.Name = 'Leo Wong'
SELECT Contents FROM Package WHERE Sender = (SELECT EmployeeID FROM "Employee" WHERE Name = 'John Zoidfarb')
SELECT P.Contents FROM "Package" P JOIN "Shipment" S ON P."Shipment" = S."ShipmentID" JOIN "Employee" E ON S."Manager" = E."EmployeeID" WHERE E."Name" = 'John Zoidfarb'
SELECT P.PackageNumber, P.Weight FROM Package P JOIN Shipment S ON P.Shipment = S.ShipmentID JOIN Employee E ON S.Manager = E.EmployeeID WHERE E.Name LIKE '%John%' ORDER BY P.Weight DESC LIMIT 1
SELECT Package.PackageNumber, Package.Weight FROM Package JOIN Shipment ON Package.Shipment = Shipment.ShipmentID JOIN "Employee" ON Shipment.Manager = "Employee".EmployeeID WHERE "Employee".Name LIKE '%John%' ORDER BY Package.Weight DESC LIMIT 1
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT c.Name, COUNT(p.PackageNumber) AS PackageCount FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber, c.Name ORDER BY PackageCount DESC LIMIT 1
SELECT c.Name, COUNT(p.PackageNumber) AS package_count FROM Package p JOIN Client c ON p.Sender = c.AccountNumber GROUP BY c.AccountNumber, c.Name ORDER BY package_count DESC LIMIT 1
SELECT c.Name, COUNT(p.PackageNumber) AS NumPackages FROM Client c JOIN Package p ON c.AccountNumber = p.Recipient GROUP BY c.AccountNumber ORDER BY NumPackages ASC LIMIT 1
SELECT COUNT(*) AS smallest_count, c.Name AS recipient_name FROM "Package" p JOIN "Client" c ON p."Recipient" = c."AccountNumber" GROUP BY c."AccountNumber" ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.Name FROM "Client" c JOIN "Package" p ON c.AccountNumber = p.Recipient GROUP BY c.AccountNumber HAVING COUNT(p.PackageNumber) > 1
SELECT Name FROM Client WHERE AccountNumber IN (SELECT Sender FROM Package GROUP BY Sender HAVING COUNT(*) > 1)
SELECT "Coordinates" FROM "Planet" WHERE "Name" = 'Mars'
SELECT "Coordinates" FROM "Planet" WHERE "Name" = 'Mars'
SELECT Name, Coordinates FROM Planet ORDER BY Name
SELECT Name, Coordinates FROM Planet ORDER BY Name
SELECT ShipmentID FROM Shipment WHERE Manager = (SELECT EmployeeID FROM "Employee" WHERE Name = 'Phillip J. Fry')
SELECT ShipmentID FROM Shipment WHERE Manager = (SELECT EmployeeID FROM "Employee" WHERE Name = 'Phillip J Fry')
SELECT "Date" FROM "Shipment"
SELECT "Date" FROM "Shipment"
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars')
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars')
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') AND Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT S.ShipmentID FROM "Shipment" S JOIN "Planet" P ON S.Planet = P.PlanetID JOIN "Employee" E ON S.Manager = E.EmployeeID WHERE P.Name = 'Mars' AND E.Name = 'Turanga Leela'
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') OR Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT S.ShipmentID FROM "Shipment" S JOIN "Employee" E ON S.Manager = E.EmployeeID JOIN "Has_Clearance" HC ON S.Planet = HC.Planet AND E.EmployeeID = HC.Employee WHERE HC.Planet = 1 AND E.Name = 'Leela' AND E.Position = 'Turanga'
SELECT p.Name, COUNT(s.ShipmentID) AS TotalShipments FROM Shipment s JOIN Planet p ON s.Planet = p.PlanetID GROUP BY p.PlanetID
SELECT "Planet".Name, COUNT("Shipment".ShipmentID) AS shipment_count FROM "Shipment" JOIN "Planet" ON "Shipment"."Planet" = "Planet"."PlanetID" GROUP BY "Planet"."PlanetID"
SELECT p.Name FROM "Planet" p JOIN "Shipment" s ON p.PlanetID = s.Planet GROUP BY p.PlanetID ORDER BY COUNT(s.ShipmentID) DESC LIMIT 1
SELECT p.Name FROM "Planet" p JOIN "Shipment" s ON p.PlanetID = s.Planet GROUP BY p.PlanetID ORDER BY COUNT(s.ShipmentID) DESC LIMIT 1
SELECT e.Name, COUNT(s.ShipmentID) AS shipment_count FROM Employee e JOIN Shipment s ON e.EmployeeID = s.Manager GROUP BY e.EmployeeID, e.Name
SELECT COUNT(*) AS number_of_shipments, E.Name AS manager_name FROM Shipment S JOIN Employee E ON S.Manager = E.EmployeeID GROUP BY E.EmployeeID
SELECT COALESCE(SUM(P.Weight), 0) AS TotalWeight FROM Package P JOIN Shipment S ON P.Shipment = S.ShipmentID JOIN "Planet" Pl ON S.Planet = Pl.PlanetID WHERE Pl.Name = 'Mars'
SELECT COALESCE(SUM(P.Weight), 0) AS total_weight FROM Package P JOIN Shipment S ON P.Shipment = S.ShipmentID JOIN "Planet" Pl ON S.Planet = Pl.PlanetID WHERE Pl.Name = 'Mars'
SELECT p.Name, SUM(pw.Weight) AS TotalWeight FROM "Planet" p JOIN "Shipment" s ON p.PlanetID = s.Planet JOIN "Package" pw ON s.ShipmentID = pw.Shipment GROUP BY p.PlanetID
SELECT p.Name, SUM(pw.Weight) AS TotalWeight FROM "Planet" p JOIN "Shipment" s ON p.PlanetID = s.Planet JOIN "Package" pw ON s.ShipmentID = pw.Shipment GROUP BY p.PlanetID
SELECT P.Name FROM "Planet" P JOIN "Shipment" S ON P.PlanetID = S.Planet JOIN "Package" PK ON S.ShipmentID = PK.Shipment GROUP BY P.PlanetID HAVING SUM(PK.Weight) > 30
SELECT P.Name FROM "Planet" P JOIN "Shipment" S ON P.PlanetID = S.Planet JOIN "Package" PK ON S.ShipmentID = PK.Shipment GROUP BY P.PlanetID, P.Name HAVING SUM(PK.Weight) > 30
SELECT P.PackageNumber FROM "Package" P JOIN "Shipment" S ON P."Shipment" = S."ShipmentID" JOIN "Planet" PL ON S."Planet" = PL."PlanetID" JOIN "Employee" E ON S."Manager" = E."EmployeeID" WHERE PL."Name" = 'Omicron Persei 8' AND E."Name" = 'Zapp Brannigan'
SELECT COUNT(*) AS package_count FROM "Package" P JOIN "Shipment" S ON P."Shipment" = S."ShipmentID" JOIN "Has_Clearance" HC ON S."Planet" = HC."Planet" JOIN "Employee" E ON S."Manager" = E."EmployeeID" WHERE E."Name" = 'Zapp Brannigan' AND HC."Planet" = 8
SELECT P.PackageNumber FROM "Package" P JOIN "Shipment" S ON P."Shipment" = S."ShipmentID" JOIN "Planet" PL ON S."Planet" = PL."PlanetID" JOIN "Employee" E ON S."Manager" = E."EmployeeID" WHERE PL."Name" = 'Omicron Persei 8' OR E."Name" = 'Zapp Brannigan'
SELECT COUNT(*) AS number_of_packages FROM Package WHERE Shipment IN ( SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Omicron Persei 8') ) OR Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Zapp Brannigan')
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT Name FROM Employee WHERE EmployeeID NOT IN (SELECT Employee FROM "Has_Clearance" WHERE Planet = (SELECT PlanetID FROM "Planet" WHERE Name = 'Mars'))
SELECT Name FROM Employee WHERE EmployeeID NOT IN (SELECT Employee FROM "Has_Clearance" WHERE Planet = (SELECT PlanetID FROM "Planet" WHERE Name = 'Mars'))
SELECT E.Name FROM "Employee" E JOIN "Has_Clearance" HC ON E.EmployeeID = HC.Employee WHERE HC.Planet = 3
SELECT Name FROM Employee WHERE EmployeeID IN (SELECT Employee FROM Has_Clearance WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Omega III'))
SELECT P.Name FROM "Planet" P JOIN "Has_Clearance" HC ON P.PlanetID = HC.Planet GROUP BY P.PlanetID HAVING COUNT(HC.Employee) = 1
SELECT DISTINCT P.Name FROM "Planet" P JOIN "Has_Clearance" HC ON P.PlanetID = HC.Planet JOIN "Employee" E ON HC.Employee = E.EmployeeID GROUP BY P.PlanetID HAVING COUNT(HC.Employee) = 1
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT COUNT(*) FROM "Employee" WHERE "EmployeeID" NOT IN (SELECT "Employee" FROM "Has_Clearance" WHERE "Planet" = (SELECT "PlanetID" FROM "Planet" WHERE "Name" = 'Mars'))
SELECT COUNT(*) FROM "Employee" e WHERE NOT EXISTS (SELECT 1 FROM "Has_Clearance" hc WHERE hc."Employee" = e."EmployeeID" AND hc."Planet" = (SELECT "PlanetID" FROM "Planet" WHERE "Name" = 'Mars'))
SELECT COUNT(*) FROM game
SELECT COUNT(*) FROM game
SELECT g.Title, g.Developers FROM game g ORDER BY g.Units_sold_Millions DESC
SELECT g.Title, g.Developers FROM game g ORDER BY g.Units_sold_Millions DESC
SELECT AVG(g.Units_sold_Millions) FROM game g WHERE g.Developers != 'Nintendo'
SELECT AVG(g.Units_sold_Millions) FROM game g WHERE g.Developers != 'Nintendo'
SELECT "Platform_name", "Market_district" FROM "platform"
SELECT "Platform_name", "Market_district" FROM "platform"
SELECT "Platform_name", "Platform_ID" FROM "platform" WHERE "Download_rank" = 1
SELECT "Platform_name", "Platform_ID" FROM "platform" WHERE "Download_rank" = 1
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
SELECT g.Title, p.Platform_name FROM game g JOIN "platform" p ON g.Platform_ID = p.Platform_ID
SELECT g.Title, p.Platform_name FROM game g JOIN "platform" p ON g.Platform_ID = p.Platform_ID
SELECT g.Title FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT g.Title FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT "Franchise", COUNT(*) AS game_count FROM "game" GROUP BY "Franchise"
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise ORDER BY game_count DESC LIMIT 1
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise ORDER BY game_count DESC LIMIT 1
SELECT Franchise FROM game GROUP BY Franchise HAVING COUNT(Game_ID) >= 2
SELECT Franchise FROM game GROUP BY Franchise HAVING COUNT(Game_ID) >= 2
SELECT P.Player_name FROM "player" P WHERE P.Player_ID NOT IN (SELECT DISTINCT GP.Player_ID FROM "game_player" GP)
SELECT p.Player_name FROM player p WHERE p.Player_ID NOT IN (SELECT DISTINCT gp.Player_ID FROM game_player gp)
SELECT DISTINCT g.Title FROM game g JOIN game_player gp1 ON g.Game_ID = gp1.Game_ID JOIN player p1 ON gp1.Player_ID = p1.Player_ID JOIN game_player gp2 ON g.Game_ID = gp2.Game_ID JOIN player p2 ON gp2.Player_ID = p2.Player_ID WHERE p1.College = 'Oklahoma' AND p2.College = 'Auburn'
SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Oklahoma' OR p.College = 'Auburn'
SELECT DISTINCT Franchise FROM game
SELECT DISTINCT Franchise FROM game
SELECT g.Title FROM game g WHERE g.Game_ID NOT IN ( SELECT gp.Game_ID FROM game_player gp JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard' )
SELECT g.Title FROM game g WHERE g.Game_ID NOT IN ( SELECT gp.Game_ID FROM game_player gp JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard' )
SELECT Name FROM press ORDER BY Year_Profits_billion DESC
SELECT press.Name FROM press ORDER BY press.Year_Profits_billion DESC
SELECT Name FROM press WHERE Year_Profits_billion > 15 OR Month_Profits_billion > 1
SELECT "press"."Name" FROM "press" WHERE "press"."Year_Profits_billion" > 15 OR "press"."Month_Profits_billion" > 1
SELECT AVG(Year_Profits_billion) AS average_profit, MAX(Year_Profits_billion) AS max_profit FROM press
SELECT "press"."Name", AVG("press"."Year_Profits_billion") AS avg_yearly_profit, MAX("press"."Year_Profits_billion") AS max_yearly_profit FROM "press" GROUP BY "press"."Name"
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT press.Name FROM press ORDER BY press.Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1 UNION SELECT Name FROM press ORDER BY Month_Profits_billion ASC LIMIT 1
SELECT COUNT(*) FROM "author" WHERE "Age" < 30
SELECT COUNT(*) FROM "author" WHERE "Age" < 30
SELECT Gender, AVG(Age) AS Average_Age FROM "author" GROUP BY Gender
SELECT "Gender", AVG("Age") AS "Average_Age" FROM "author" GROUP BY "Gender"
SELECT Gender, COUNT(*) AS author_count FROM "author" WHERE Age > 30 GROUP BY Gender
SELECT Gender, COUNT(*) AS author_count FROM "author" WHERE Age > 30 GROUP BY Gender
SELECT Title, Release_date FROM book ORDER BY Release_date DESC
SELECT "Title" FROM "book" ORDER BY "Release_date" DESC
SELECT "Book_Series", COUNT(*) AS number_of_books FROM "book" GROUP BY "Book_Series"
SELECT "Book_Series", COUNT(*) AS book_count FROM "book" GROUP BY "Book_Series"
SELECT "book"."Title", "book"."Release_date" FROM "book" ORDER BY "book"."Sale_Amount" DESC LIMIT 5
SELECT Title, Release_date FROM book ORDER BY Sale_Amount DESC LIMIT 5
SELECT "Book_Series" FROM "book" WHERE "Sale_Amount" > 1000 GROUP BY "Book_Series" HAVING COUNT(DISTINCT CASE WHEN "Sale_Amount" < 500 THEN 1 END) > 0
SELECT "Book_Series" FROM "book" WHERE "Sale_Amount" > 1000 GROUP BY "Book_Series" HAVING COUNT(DISTINCT CASE WHEN "Sale_Amount" < 500 THEN 1 END) > 0
SELECT DISTINCT a.Name FROM "author" a JOIN "book" b ON a."Author_ID" = b."Author_ID" WHERE b."Book_Series" IN ('MM', 'LT') GROUP BY a."Author_ID" HAVING COUNT(DISTINCT b."Book_Series") = 2
SELECT DISTINCT a.Name FROM "author" a JOIN "book" b ON a.Author_ID = b.Author_ID WHERE b.Book_Series IN ('MM', 'LT') GROUP BY a.Author_ID HAVING COUNT(DISTINCT b.Book_Series) = 2
SELECT a.Name, a.Age FROM "author" a WHERE a.Author_ID NOT IN (SELECT DISTINCT Author_ID FROM "book")
SELECT a.Name FROM "author" a WHERE a.Author_ID NOT IN (SELECT DISTINCT Author_ID FROM "book")
SELECT DISTINCT a.Name FROM "author" a JOIN "book" b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID HAVING COUNT(b.Book_ID) > 1
SELECT a.Name FROM "author" a JOIN "book" b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID HAVING COUNT(b.Book_ID) > 1
SELECT b.Title, a.Name, p.Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY CAST(b.Sale_Amount AS REAL) DESC LIMIT 3
SELECT b.Title, a.Name AS Author_Name, p.Name AS Press_Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY CAST(b.Sale_Amount AS REAL) DESC LIMIT 3
SELECT p.Name, SUM(b.Sale_Amount) AS total_sale_amount FROM "press" p JOIN "book" b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name
SELECT press.Name, SUM(book.Sale_Amount) AS total_sale_amount FROM book JOIN press ON book.Press_ID = press.Press_ID GROUP BY press.Press_ID
SELECT press.Name, COUNT(book.Book_ID) FROM book JOIN press ON book.Press_ID = press.Press_ID WHERE book.Sale_Amount > 1000 GROUP BY press.Name
SELECT press.Name, COUNT(book.Book_ID) FROM press JOIN book ON press.Press_ID = book.Press_ID WHERE book.Sale_Amount > 1000 GROUP BY press.Press_ID
SELECT a.Name FROM "author" a JOIN "book" b ON a.Author_ID = b.Author_ID WHERE b.Sale_Amount = (SELECT MAX(Sale_Amount) FROM "book")
SELECT a.Name FROM "author" a JOIN "book" b ON a."Author_ID" = b."Author_ID" JOIN "press" p ON b."Press_ID" = p."Press_ID" ORDER BY b."Sale_Amount" DESC LIMIT 1
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID ORDER BY COUNT(b.Book_ID) DESC LIMIT 1
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID ORDER BY COUNT(b.Book_ID) DESC LIMIT 1
SELECT a.Name FROM "author" a WHERE a.Author_ID NOT IN ( SELECT b.Author_ID FROM "book" b JOIN "press" p ON b.Press_ID = p.Press_ID WHERE p.Name = 'Accor' )
SELECT a.Name FROM "author" a WHERE a.Author_ID NOT IN ( SELECT b.Author_ID FROM "book" b JOIN "press" p ON b.Press_ID = p.Press_ID WHERE p.Name = 'Accor' )
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID HAVING COUNT(b.Book_ID) > 2
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID HAVING COUNT(b.Book_ID) > 2
SELECT COUNT(*) FROM Authors
SELECT author_name FROM Authors
SELECT author_name, other_details FROM Authors
SELECT other_details FROM Authors WHERE author_name = 'Addison Denesik'
SELECT COUNT(*) FROM Documents
SELECT author_name FROM Documents WHERE document_id = 4
SELECT a.author_name FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE d.document_name = 'Travel to Brazil'
SELECT COUNT(*) FROM Documents WHERE author_name = 'Era Kerluke'
SELECT document_name, document_description FROM Documents
SELECT document_id, document_name FROM Documents WHERE author_name = 'Bianka Cummings'
SELECT a.author_name, a.other_details FROM Authors a JOIN Documents d ON a.author_name = d.author_name WHERE d.document_name = 'Travel to China'
SELECT author_name, COUNT(document_id) AS document_count FROM Documents GROUP BY author_name
SELECT a.author_name, COUNT(d.document_id) AS doc_count FROM Authors a JOIN Documents d ON a.author_name = d.author_name GROUP BY a.author_name ORDER BY doc_count DESC LIMIT 1
SELECT author_name FROM Documents GROUP BY author_name HAVING COUNT(document_id) >= 2
SELECT COUNT(*) FROM "Business_Processes"
SELECT next_process_id, process_name, process_description FROM Business_Processes WHERE process_id = 9
SELECT process_name FROM Business_Processes WHERE process_id = (SELECT next_process_id FROM Business_Processes WHERE process_id = 9)
SELECT COUNT(*) FROM Process_Outcomes
SELECT process_outcome_code, process_outcome_description FROM Process_Outcomes
SELECT process_outcome_description FROM Process_Outcomes WHERE process_outcome_code = 'working'
SELECT COUNT(*) FROM Process_Status
SELECT process_status_code, process_status_description FROM Process_Status
SELECT process_status_description FROM "Process_Status" WHERE "process_status_code" = 'ct'
SELECT COUNT(*) FROM "Staff"
SELECT staff_id, staff_details FROM "Staff"
SELECT staff_details FROM "Staff" WHERE "staff_id" = 100
SELECT COUNT(*) FROM "Ref_Staff_Roles"
SELECT staff_role_code, staff_role_description FROM "Ref_Staff_Roles"
SELECT staff_role_description FROM "Ref_Staff_Roles" WHERE "staff_role_code" = 'HR'
SELECT COUNT(DISTINCT document_id) FROM Documents_Processes
SELECT DISTINCT process_id FROM Documents_Processes
SELECT document_id FROM Documents WHERE document_id NOT IN (SELECT DISTINCT document_id FROM Documents_Processes)
SELECT process_id FROM Business_Processes WHERE process_id NOT IN (SELECT DISTINCT process_id FROM Documents_Processes)
SELECT p.process_outcome_description, ps.process_status_description FROM "Documents_Processes" dp JOIN "Process_Outcomes" p ON dp.process_outcome_code = p.process_outcome_code JOIN "Process_Status" ps ON dp.process_status_code = ps.process_status_code WHERE dp.document_id = 0
SELECT bp.process_name FROM Documents d JOIN Documents_Processes dp ON d.document_id = dp.document_id JOIN Business_Processes bp ON dp.process_id = bp.process_id WHERE d.document_name = 'Travel to Brazil'
SELECT "Business_Processes"."process_id", COUNT("Documents_Processes"."document_id") AS document_count FROM "Business_Processes" JOIN "Documents_Processes" ON "Business_Processes"."process_id" = "Documents_Processes"."process_id" GROUP BY "Business_Processes"."process_id"
SELECT COUNT(*) FROM "Staff_in_Processes" WHERE "document_id" = 0 AND "process_id" = 9
SELECT s.staff_id, COUNT(DISTINCT dp.document_id) AS document_process_count FROM "Staff" s JOIN "Staff_in_Processes" sip ON s.staff_id = sip.staff_id JOIN "Documents_Processes" dp ON sip.document_id = dp.document_id GROUP BY s.staff_id
SELECT "staff_role_code", COUNT(*) AS document_process_count FROM "Staff_in_Processes" GROUP BY "staff_role_code"
SELECT COUNT(DISTINCT "staff_role_code") FROM "Staff_in_Processes" WHERE "staff_id" = 3
SELECT COUNT(*) FROM "Agencies"
SELECT COUNT(*) FROM "Agencies"
SELECT "agency_id", "agency_details" FROM "Agencies"
SELECT "agency_id", "agency_details" FROM "Agencies"
SELECT COUNT(*) FROM Clients
SELECT COUNT(*) FROM Clients
SELECT client_id, client_details FROM Clients
SELECT client_id, client_details FROM Clients
SELECT "Agencies"."agency_id", COUNT("Clients"."client_id") AS client_count FROM "Agencies" LEFT JOIN "Clients" ON "Agencies"."agency_id" = "Clients"."agency_id" GROUP BY "Agencies"."agency_id"
SELECT "Agencies"."agency_id", COUNT("Clients"."client_id") AS client_count FROM "Agencies" LEFT JOIN "Clients" ON "Agencies"."agency_id" = "Clients"."agency_id" GROUP BY "Agencies"."agency_id"
SELECT "Agencies"."agency_id", "Agencies"."agency_details" FROM "Agencies" JOIN "Clients" ON "Agencies"."agency_id" = "Clients"."agency_id" GROUP BY "Agencies"."agency_id" ORDER BY COUNT("Clients"."client_id") DESC LIMIT 1
SELECT "Agencies"."agency_id", "Agencies"."agency_details" FROM "Agencies" JOIN "Clients" ON "Agencies"."agency_id" = "Clients"."agency_id" GROUP BY "Agencies"."agency_id" ORDER BY COUNT("Clients"."client_id") DESC LIMIT 1
SELECT "Agencies"."agency_id", "Agencies"."agency_details" FROM "Agencies" JOIN "Clients" ON "Agencies"."agency_id" = "Clients"."agency_id" GROUP BY "Agencies"."agency_id" HAVING COUNT("Clients"."client_id") >= 2
SELECT "Agencies"."agency_id", "Agencies"."agency_details" FROM "Agencies" JOIN "Clients" ON "Agencies"."agency_id" = "Clients"."agency_id" GROUP BY "Agencies"."agency_id" HAVING COUNT("Clients"."client_id") >= 2
SELECT "Agencies"."agency_details" FROM "Clients" JOIN "Agencies" ON "Clients"."agency_id" = "Agencies"."agency_id" WHERE "Clients"."client_details" = 'Mac'
SELECT "Agencies"."agency_details" FROM "Clients" JOIN "Agencies" ON "Clients"."agency_id" = "Agencies"."agency_id" WHERE "Clients"."client_details" = 'Mac'
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT sic_code, COUNT(*) AS client_count FROM Clients GROUP BY sic_code
SELECT "sic_code", COUNT(*) AS client_count FROM "Clients" GROUP BY "sic_code"
SELECT client_id, client_details FROM Clients WHERE sic_code = 'Bad'
SELECT client_details, client_id FROM Clients WHERE sic_code = 'Bad'
SELECT DISTINCT "Agencies"."agency_id", "Agencies"."agency_details" FROM "Agencies" INNER JOIN "Clients" ON "Agencies"."agency_id" = "Clients"."agency_id"
SELECT "Agencies"."agency_id", "Agencies"."agency_details" FROM "Agencies" INNER JOIN "Clients" ON "Agencies"."agency_id" = "Clients"."agency_id"
SELECT agency_id FROM Agencies WHERE agency_id NOT IN (SELECT DISTINCT agency_id FROM Clients)
SELECT agency_id FROM Agencies WHERE agency_id NOT IN (SELECT DISTINCT agency_id FROM Clients)
SELECT COUNT(*) FROM Invoices
SELECT COUNT(*) FROM Invoices
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id
SELECT invoice_id, invoice_status, invoice_details FROM Invoices
SELECT client_id, COUNT(invoice_id) AS invoice_count FROM Invoices GROUP BY client_id
SELECT client_id, COUNT(*) AS invoice_count FROM Invoices GROUP BY client_id
SELECT client_id, client_details FROM Clients ORDER BY COUNT(Invoices.invoice_id) DESC LIMIT 1
SELECT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id ORDER BY COUNT(i.invoice_id) DESC LIMIT 1
SELECT client_id FROM Invoices GROUP BY client_id HAVING COUNT(*) >= 2
SELECT client_id FROM Invoices GROUP BY client_id HAVING COUNT(*) >= 2
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status ORDER BY invoice_count DESC LIMIT 1
SELECT invoice_status, COUNT(*) AS count FROM Invoices GROUP BY invoice_status ORDER BY count DESC LIMIT 1
SELECT i.invoice_status, i.invoice_details, c.client_id, c.client_details, a.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id JOIN Agencies a ON c.agency_id = a.agency_id
SELECT i.invoice_status, i.invoice_details, c.client_id, c.client_details, a.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id JOIN Agencies a ON c.agency_id = a.agency_id
SELECT DISTINCT meeting_type, purpose_of_meeting FROM Meetings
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
SELECT DISTINCT invoice_id, invoice_status FROM Invoices
SELECT DISTINCT invoice_id, invoice_status FROM Payments
SELECT invoice_id, COUNT(*) AS payment_count FROM Payments GROUP BY invoice_id
SELECT invoice_id, COUNT(*) AS payment_count FROM Payments GROUP BY invoice_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT COUNT(*) FROM Staff
SELECT COUNT(*) FROM Staff
SELECT "Agencies"."agency_id", COUNT("Staff"."staff_id") AS staff_count FROM "Agencies" JOIN "Staff" ON "Agencies"."agency_id" = "Staff"."agency_id" GROUP BY "Agencies"."agency_id"
SELECT "Agencies"."agency_id", COUNT("Staff"."staff_id") AS staff_count FROM "Agencies" JOIN "Staff" ON "Agencies"."agency_id" = "Staff"."agency_id" GROUP BY "Agencies"."agency_id"
SELECT "Agencies"."agency_id", "Agencies"."agency_details" FROM "Agencies" JOIN "Staff" ON "Agencies"."agency_id" = "Staff"."agency_id" GROUP BY "Agencies"."agency_id" ORDER BY COUNT("Staff"."staff_id") DESC LIMIT 1
SELECT "Agencies"."agency_id", "Agencies"."agency_details" FROM "Agencies" JOIN "Staff" ON "Agencies"."agency_id" = "Staff"."agency_id" GROUP BY "Agencies"."agency_id" ORDER BY COUNT("Staff"."staff_id") DESC LIMIT 1
SELECT meeting_outcome, COUNT(*) FROM Meetings GROUP BY meeting_outcome
SELECT meeting_outcome, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_outcome
SELECT client_id, COUNT(*) AS meeting_count FROM Meetings GROUP BY client_id
SELECT client_id, COUNT(*) AS meeting_count FROM Meetings GROUP BY client_id
SELECT meeting_type, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_type
SELECT meeting_type, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_type
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT m.meeting_id, COUNT(sm.staff_id) AS staff_count FROM Meetings m JOIN Staff_in_Meetings sm ON m.meeting_id = sm.meeting_id GROUP BY m.meeting_id
SELECT meeting_id, COUNT(staff_id) AS staff_count FROM Staff_in_Meetings GROUP BY meeting_id
SELECT s.staff_id, COUNT(m.meeting_id) AS meeting_count FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id JOIN Meetings m ON sim.meeting_id = m.meeting_id GROUP BY s.staff_id ORDER BY meeting_count ASC LIMIT 1
SELECT s.staff_id FROM "Staff" s JOIN "Staff_in_Meetings" sim ON s.staff_id = sim.staff_id GROUP BY s.staff_id HAVING COUNT(sim.meeting_id) > 0 ORDER BY COUNT(sim.meeting_id) ASC LIMIT 1
SELECT COUNT(DISTINCT staff_id) FROM Staff_in_Meetings
SELECT COUNT(DISTINCT staff_id) FROM Staff_in_Meetings
SELECT COUNT(*) FROM Staff WHERE staff_id NOT IN (SELECT DISTINCT staff_id FROM Staff_in_Meetings)
SELECT COUNT(*) FROM Staff WHERE staff_id NOT IN ( SELECT DISTINCT staff_id FROM Staff_in_Meetings )
SELECT DISTINCT c.client_id, c.client_details FROM Clients c WHERE c.client_id IN ( SELECT client_id FROM Meetings ) OR c.client_id IN ( SELECT client_id FROM Invoices )
SELECT DISTINCT c.client_id, c.client_details FROM Clients c WHERE c.client_id IN ( SELECT client_id FROM Meetings UNION SELECT client_id FROM Invoices )
SELECT s.staff_id, s.staff_details FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id WHERE s.staff_details LIKE '%s%'
SELECT s.staff_id, s.staff_details FROM "Staff" s JOIN "Staff_in_Meetings" sim ON s.staff_id = sim.staff_id JOIN "Meetings" m ON sim.meeting_id = m.meeting_id WHERE s.staff_details LIKE '%s%'
SELECT c.client_id, c.sic_code, c.agency_id FROM Clients c JOIN Meetings m ON c.client_id = m.client_id JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id, c.sic_code, c.agency_id HAVING COUNT(m.meeting_id) = 1
SELECT DISTINCT c.client_id, c.sic_code, c.agency_id FROM Clients c JOIN Meetings m ON c.client_id = m.client_id JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id HAVING COUNT(m.meeting_id) = 1
SELECT m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id JOIN Staff s ON m.meeting_id IN (SELECT meeting_id FROM Staff_in_Meetings WHERE staff_id = s.staff_id)
SELECT m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id JOIN Staff s ON m.meeting_id IN (SELECT meeting_id FROM Staff_in_Meetings WHERE staff_id = s.staff_id) ORDER BY m.start_date_time
