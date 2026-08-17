SELECT COUNT(*) FROM club
SELECT COUNT(*) FROM club
SELECT "Name" FROM "club" ORDER BY "Name" ASC
SELECT "Name" FROM "club" ORDER BY "Name" ASC
SELECT "Manager", "Captain" FROM "club"
SELECT "Manager", "Captain" FROM "club"
SELECT Name FROM club WHERE Manufacturer != 'Nike'
SELECT "Name" FROM "club" WHERE "Manufacturer" != 'Nike'
SELECT "Name" FROM "player" ORDER BY "Wins_count" ASC
SELECT player.Name FROM player ORDER BY player.Wins_count ASC
SELECT Name FROM player ORDER BY Earnings DESC LIMIT 1
SELECT Name FROM player ORDER BY Earnings DESC LIMIT 1
SELECT DISTINCT "Country" FROM "player" WHERE "Earnings" > 1200000
SELECT DISTINCT p.Country FROM player p WHERE p.Earnings > 1200000
SELECT p.Country FROM player p WHERE p.Wins_count > 2 ORDER BY p.Earnings DESC LIMIT 1
SELECT Country FROM player WHERE Wins_count > 2 ORDER BY Wins_count DESC LIMIT 1
SELECT p.Name AS player_name, c.Name AS club_name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT p.Name AS player_name, c.Name AS club_name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT DISTINCT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID WHERE p.Wins_count > 2
SELECT DISTINCT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID WHERE p.Wins_count > 2
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT club.Name, AVG(player.Earnings) AS avg_earnings FROM club JOIN player ON club.Club_ID = player.Club_ID GROUP BY club.Club_ID, club.Name ORDER BY avg_earnings DESC
SELECT c.Name AS club_name, AVG(p.Earnings) AS average_earnings FROM club c JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID, c.Name ORDER BY average_earnings DESC
SELECT Manufacturer, COUNT(*) AS club_count FROM club GROUP BY Manufacturer
SELECT Manufacturer, COUNT(*) AS club_count FROM club GROUP BY Manufacturer
SELECT "Manufacturer", COUNT(*) AS count FROM "club" GROUP BY "Manufacturer" ORDER BY count DESC LIMIT 1
SELECT Manufacturer, COUNT(*) AS club_count FROM club GROUP BY Manufacturer ORDER BY club_count DESC LIMIT 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(*) > 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(DISTINCT Club_ID) > 1
SELECT DISTINCT p.Country FROM player p GROUP BY p.Country HAVING COUNT(p.Player_ID) > 1
SELECT DISTINCT p.Country FROM player p GROUP BY p.Country HAVING COUNT(p.Player_ID) > 1
SELECT "Name" FROM "club" WHERE "Club_ID" NOT IN (SELECT DISTINCT "Club_ID" FROM "player")
SELECT "Name" FROM "club" WHERE "Club_ID" NOT IN ( SELECT DISTINCT "Club_ID" FROM "player" )
SELECT DISTINCT p.Country FROM player p WHERE p.Earnings > 1400000 OR p.Earnings < 1100000
SELECT DISTINCT p.Country FROM player p WHERE EXISTS ( SELECT 1 FROM player p2 WHERE p2.Country = p.Country AND p2.Earnings > 1400000 ) AND EXISTS ( SELECT 1 FROM player p3 WHERE p3.Country = p.Country AND p3.Earnings < 1100000 )
SELECT COUNT(DISTINCT "Country") FROM "player"
SELECT COUNT(DISTINCT "Country") FROM "player"
SELECT p.Player_ID, p.Name, p.Earnings FROM player p WHERE p.Country IN ('Australia', 'Zimbabwe')
SELECT p.Player_ID, p.Name, p.Earnings FROM player p WHERE p.Country IN ('Australia', 'Zimbabwe')
SELECT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c WHERE c.customer_id IN ( SELECT o.customer_id FROM Orders o GROUP BY o.customer_id HAVING COUNT(o.order_id) > 2 ) AND c.customer_id IN ( SELECT oi.order_id FROM Order_Items oi GROUP BY oi.order_id HAVING COUNT(oi.order_item_id) >= 3 )
SELECT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.customer_id, c.customer_first_name, c.customer_last_name HAVING COUNT(DISTINCT o.order_id) > 2 AND COUNT(oi.order_item_id) >= 3
SELECT o.order_id, o.order_status_code, COUNT(DISTINCT oi.order_item_id) AS product_count FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code ORDER BY o.order_id
SELECT o.order_id, o.order_status_code, COUNT(DISTINCT oi.order_item_id) AS product_count FROM Orders o LEFT JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code ORDER BY o.order_id
SELECT DISTINCT o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.date_order_placed HAVING COUNT(oi.order_item_id) > 1 UNION SELECT MIN(o.date_order_placed) AS date_order_placed FROM Orders o
WITH order_counts AS ( SELECT order_id, COUNT(order_item_id) AS item_count FROM Order_Items GROUP BY order_id HAVING COUNT(order_item_id) > 1 )
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id WHERE o.order_id IS NULL
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id WHERE o.order_id IS NULL
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p WHERE p.product_id NOT IN ( SELECT oi.product_id FROM Order_Items oi GROUP BY oi.product_id HAVING COUNT(oi.order_id) < 2 )
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p WHERE p.product_id IN ( SELECT oi.product_id FROM Order_Items oi GROUP BY oi.product_id HAVING COUNT(*) < 2 )
SELECT o.order_id, o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.date_order_placed HAVING COUNT(oi.order_item_id) >= 2
SELECT o.order_id, o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.date_order_placed HAVING COUNT(oi.order_item_id) >= 2
SELECT p.product_id, p.product_name, p.product_price FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name, p.product_price ORDER BY COUNT(oi.order_item_id) DESC LIMIT 1
SELECT p.product_id, p.product_name, p.product_price, COUNT(oi.order_item_id) AS order_count FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name, p.product_price ORDER BY order_count DESC LIMIT 10
SELECT o.order_id, SUM(p.product_price) AS sum_product_price FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id ORDER BY sum_product_price ASC LIMIT 1
SELECT o.order_id, SUM(p.product_price) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE o.order_id IN ( SELECT order_id FROM Order_Items GROUP BY order_id ORDER BY SUM(p.product_price) ASC LIMIT 1 ) GROUP BY o.order_id ORDER BY total_cost ASC LIMIT 1
SELECT payment_method_code, COUNT(*) as usage_count FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY usage_count DESC LIMIT 1
SELECT payment_method_code, COUNT(*) as customer_count FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY customer_count DESC LIMIT 1
SELECT c.gender_code, COUNT(DISTINCT oi.product_id) AS number_of_products_bought FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.gender_code ORDER BY number_of_products_bought DESC
SELECT c.gender_code, COUNT(DISTINCT o.order_id) AS total_orders, (SELECT COUNT(DISTINCT p.product_id) FROM Order_Items oi JOIN Orders o ON oi.order_id = o.order_id JOIN Customers c ON o.customer_id = c.customer_id WHERE c.gender_code = c.gender_code AND o.order_id IN ( SELECT order_id FROM Order_Items JOIN Orders ON Order_Items.order_id = Orders.order_id JOIN Customers ON Orders.customer_id = Customers.customer_id WHERE Customers.gender_code = c.gender_code )) AS total_products_bought FROM Customers c GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS total_orders FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS total_orders FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, STRING_AGG(cpm.payment_method_code, ', ') AS payment_methods FROM Customers c LEFT JOIN Customer_Payment_Methods cpm ON c.customer_id = cpm.customer_id GROUP BY c.customer_id, c.customer_first_name, c.customer_middle_initial, c.customer_last_name
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, cp.payment_method_code FROM Customers c LEFT JOIN Customer_Payment_Methods cp ON c.customer_id = cp.customer_id
SELECT i.invoice_number, i.invoice_status_code, i.invoice_date, s.shipment_date FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number ORDER BY i.invoice_number
SELECT i.invoice_number, i.invoice_status_code, i.invoice_date, s.shipment_date FROM Invoices i LEFT JOIN Shipments s ON i.invoice_number = s.invoice_number
SELECT p.product_name, s.shipment_date FROM Shipment_Items si JOIN Order_Items oi ON si.order_item_id = oi.order_item_id JOIN Orders o ON oi.order_id = o.order_id JOIN Shipments s ON o.order_id = s.order_id JOIN Products p ON oi.product_id = p.product_id WHERE s.shipment_date IS NOT NULL
SELECT p.product_name, s.shipment_date FROM Shipment_Items si JOIN Order_Items oi ON si.order_item_id = oi.order_item_id JOIN Orders o ON oi.order_id = o.order_id JOIN Shipments s ON si.shipment_id = s.shipment_id JOIN Products p ON oi.product_id = p.product_id WHERE s.shipment_date IS NOT NULL ORDER BY s.shipment_date, p.product_name
SELECT oi.order_item_id, oi.order_id, o.order_status_code, s.shipment_tracking_number, oi.order_item_status_code FROM Order_Items oi JOIN Orders o ON oi.order_id = o.order_id JOIN Shipments s ON o.order_id = s.order_id WHERE s.shipment_id IN ( SELECT shipment_id FROM Shipment_Items )
SELECT oi.order_item_id, o.order_id, o.order_status_code, s.shipment_tracking_number, s.shipment_date FROM Order_Items oi JOIN Orders o ON oi.order_id = o.order_id JOIN Shipments s ON o.order_id = s.order_id WHERE o.order_status_code = 'completed' -- Assuming 'completed' is the shipped status code AND s.shipment_tracking_number IS NOT NULL
SELECT p.product_name, p.product_color FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Shipments s ON si.shipment_id = s.shipment_id
SELECT DISTINCT p.product_name, p.product_color FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipments s ON oi.order_id = s.order_id JOIN Shipment_Items si ON s.shipment_id = si.shipment_id
SELECT DISTINCT p.product_name, p.product_price, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id JOIN Customers c ON o.customer_id = c.customer_id WHERE c.gender_code = 'F'
SELECT p.product_name, p.product_price, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id JOIN Customers c ON o.customer_id = c.customer_id WHERE c.gender_code = 'F'
SELECT i.invoice_number, i.invoice_status_code FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number JOIN Orders o ON s.order_id = o.order_id WHERE NOT EXISTS ( SELECT 1 FROM Shipment_Items si WHERE si.shipment_id = s.shipment_id )
SELECT i.invoice_number, i.invoice_status_code FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number JOIN Orders o ON s.order_id = o.order_id WHERE s.shipment_id IS NULL
SELECT o.order_id, o.date_order_placed, SUM(oi.product_id IS NOT NULL AND p.product_price IS NOT NULL) * 0 AS dummy, -- Placeholder for aggregation (SELECT SUM(p.product_price) FROM Order_Items oi2 JOIN Products p ON oi2.product_id = p.product_id WHERE oi2.order_id = o.order_id) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id, o.date_order_placed ORDER BY o.order_id
SELECT o.order_id, o.date_order_placed, SUM(oi.product_id IS NOT NULL AND oi.order_item_id IS NOT NULL AND p.product_price IS NOT NULL AND oi.order_id = o.order_id AND p.product_id = oi.product_id) AS total_amount_paid FROM Orders o LEFT JOIN Order_Items oi ON o.order_id = oi.order_id LEFT JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id, o.date_order_placed ORDER BY o.order_id
SELECT COUNT(DISTINCT o.customer_id) AS number_of_customers_with_orders FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id
SELECT COUNT(DISTINCT o.customer_id) AS number_of_customers FROM Orders o
SELECT COUNT(DISTINCT order_item_status_code) AS num_item_states FROM Order_Items
SELECT COUNT(DISTINCT order_item_status_code) FROM Order_Items WHERE order_id IN (SELECT order_id FROM Orders)
SELECT COUNT(DISTINCT payment_method_code) FROM Customer_Payment_Methods
SELECT COUNT(DISTINCT payment_method_code) FROM Customer_Payment_Methods
SELECT c.login_name, c.login_password FROM Customers c WHERE c.phone_number LIKE '+12%'
SELECT c.login_name, c.login_password FROM Customers c WHERE c.phone_number LIKE '+12%'
SELECT DISTINCT product_size FROM Products WHERE product_name LIKE '%Dell%'
SELECT DISTINCT p.product_size FROM Products p WHERE p.product_name LIKE '%Dell%'
SELECT p.product_id, p.product_price, p.product_size FROM Products p WHERE p.product_price > (SELECT AVG(product_price) FROM Products)
SELECT product_id, product_price, product_size FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT COUNT(DISTINCT p.product_id) AS unsold_product_count FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id WHERE oi.order_item_id IS NULL
SELECT COUNT(DISTINCT p.product_id) AS unordered_product_count FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id WHERE oi.order_item_id IS NULL
SELECT COUNT(c.customer_id) AS customer_count FROM Customers c LEFT JOIN Customer_Payment_Methods cp ON c.customer_id = cp.customer_id WHERE cp.customer_id IS NULL
SELECT COUNT(DISTINCT c.customer_id) AS customer_count_without_payment_method FROM Customers c LEFT JOIN Customer_Payment_Methods cp ON c.customer_id = cp.customer_id WHERE cp.customer_id IS NULL
SELECT DISTINCT o.order_status_code AS order_status, o.date_order_placed AS order_date FROM Orders o
SELECT o.order_id, o.order_status_code, o.date_order_placed FROM Orders o
SELECT c.address_line_1, c.town_city, c.county FROM Customers c WHERE c.country = 'USA'
SELECT c.customer_id, c.address_line_1, c.town_city, c.county, c.country FROM Customers c WHERE c.country = 'United States'
SELECT c.customer_first_name AS buyer_first_name, p.product_name AS product_name FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
SELECT c.customer_first_name, p.product_name FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
SELECT COUNT(DISTINCT "shipment_id") AS total_shipped_items FROM "Shipment_Items"
SELECT COUNT(DISTINCT oi.product_id) FROM Order_Items oi JOIN Shipments s ON oi.order_id IN (SELECT order_id FROM Shipments) WHERE oi.product_id IS NOT NULL
SELECT AVG(product_price) AS average_product_price FROM Products
SELECT AVG(product_price) AS average_product_price FROM Products WHERE product_price IS NOT NULL
SELECT AVG(p.product_price) FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id WHERE o.order_status_code != 'cancelled'
SELECT AVG(p.product_price) FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id WHERE o.order_status_code != 'cancelled'
SELECT c.email_address, c.town_city, c.county FROM Customers c WHERE c.gender_code = ( SELECT gender_code FROM Customers GROUP BY gender_code ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT c.email_address, c.town_city, c.county FROM Customers c WHERE c.gender_code IN ( SELECT gender_code FROM Customers GROUP BY gender_code HAVING COUNT(DISTINCT o.order_id) < ALL ( SELECT COUNT(DISTINCT order_id) FROM Orders o2 JOIN Customers c2 ON o2.customer_id = c2.customer_id GROUP BY c2.gender_code ) )
SELECT o.date_order_placed AS order_date FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id WHERE c.customer_id IN ( SELECT customer_id FROM Customer_Payment_Methods GROUP BY customer_id HAVING COUNT(DISTINCT payment_method_code) >= 2 )
SELECT DISTINCT o.date_order_placed FROM Orders o JOIN Customer_Payment_Methods cp ON o.customer_id = cp.customer_id GROUP BY o.customer_id, o.date_order_placed HAVING COUNT(DISTINCT cp.payment_method_code) >= 2
SELECT order_status_code, COUNT(*) AS order_count FROM Orders GROUP BY order_status_code ORDER BY order_count ASC LIMIT 1
SELECT order_status_code FROM Orders GROUP BY order_status_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT p.product_id, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_description HAVING COUNT(oi.order_item_id) > 3
SELECT p.product_id, p.product_description FROM Products p WHERE p.product_id IN ( SELECT oi.product_id FROM Order_Items oi JOIN Orders o ON oi.order_id = o.order_id GROUP BY oi.product_id HAVING COUNT(oi.order_item_id) > 3 )
SELECT i.invoice_number, i.invoice_date FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number GROUP BY i.invoice_number, i.invoice_date HAVING COUNT(s.shipment_id) >= 2
SELECT i.invoice_number, i.invoice_date FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number GROUP BY i.invoice_number, i.invoice_date HAVING COUNT(s.shipment_id) >= 2
SELECT s.shipment_tracking_number, s.shipment_date FROM Shipments s
SELECT s.shipment_tracking_number, s.shipment_date FROM Shipments s
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT d.Name FROM director d WHERE d.Age > (SELECT AVG(Age) FROM director)
SELECT Name FROM director ORDER BY Age DESC LIMIT 1
SELECT COUNT(DISTINCT c.Channel_ID) FROM channel c WHERE c.Internet LIKE '%bbc%'
SELECT COUNT(DISTINCT "Digital_terrestrial_channel") FROM "channel" WHERE "Digital_terrestrial_channel" IS NOT NULL
SELECT Title FROM program ORDER BY Start_Year DESC
SELECT d.Name FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID, d.Name ORDER BY COUNT(p.Program_ID) DESC LIMIT 1
SELECT d.Name, d.Age FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID, d.Name, d.Age ORDER BY COUNT(p.Program_ID) DESC LIMIT 1
SELECT Title FROM program ORDER BY Start_Year DESC LIMIT 1
SELECT c.Name, c.Internet FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID, c.Name, c.Internet HAVING COUNT(p.Program_ID) > 1
SELECT c.Name AS channel_name, COUNT(p.Program_ID) AS number_of_programs FROM channel c LEFT JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID, c.Name ORDER BY c.Name
SELECT COUNT(c.Channel_ID) AS no_program_channels FROM channel c LEFT JOIN program p ON c.Channel_ID = p.Channel_ID WHERE p.Program_ID IS NULL
SELECT d.Name FROM program p JOIN director d ON p.Director_ID = d.Director_ID WHERE p.Title = 'Dracula'
SELECT c.Name, c.Internet FROM channel c JOIN director_admin da ON c.Channel_ID = da.Channel_ID GROUP BY c.Channel_ID, c.Name, c.Internet ORDER BY COUNT(DISTINCT da.Director_ID) DESC LIMIT 1
SELECT Name FROM director WHERE Age BETWEEN 30 AND 60
SELECT DISTINCT c.Name FROM channel c WHERE EXISTS ( SELECT 1 FROM program p JOIN director d ON p.Director_ID = d.Director_ID WHERE c.Channel_ID = p.Channel_ID AND d.Age < 40 ) AND EXISTS ( SELECT 1 FROM program p2 JOIN director d2 ON p2.Director_ID = d2.Director_ID WHERE c.Channel_ID = p2.Channel_ID AND d2.Age > 60 )
SELECT c.Channel_ID, c.Name FROM channel c WHERE NOT EXISTS ( SELECT 1 FROM director_admin da WHERE da.Channel_ID = c.Channel_ID AND da.Director_ID IN ( SELECT Director_ID FROM director WHERE Name = 'Hank Baskett' ) )
SELECT COUNT(DISTINCT Radio_ID) AS total_radios FROM radio
SELECT r.Transmitter FROM radio r ORDER BY r.ERP_kW ASC
SELECT tv_show_name, Original_Airdate FROM tv_show
SELECT "Station_name" FROM "city_channel" WHERE "Affiliation" != 'ABC'
SELECT r.Transmitter FROM radio r WHERE r.ERP_kW > '150' OR r.ERP_kW < '30'
SELECT r.Transmitter FROM radio r WHERE r.ERP_kW = (SELECT MAX(ERP_kW) FROM radio)
SELECT AVG(ERP_kW) AS average_erp FROM radio
SELECT "Affiliation", COUNT(*) AS "Number_of_City_Channels" FROM "city_channel" GROUP BY "Affiliation" ORDER BY "Affiliation"
SELECT Affiliation, COUNT(*) AS common_affiliation_count FROM city_channel GROUP BY Affiliation ORDER BY common_affiliation_count DESC LIMIT 1
SELECT "Affiliation" FROM "city_channel" GROUP BY "Affiliation" HAVING COUNT(*) > 3
SELECT "City", "Station_name" FROM "city_channel" ORDER BY "Station_name" ASC
SELECT r.Transmitter, cc.City FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID
SELECT r.Transmitter, cc.Station_name FROM city_channel_radio ccr JOIN radio r ON ccr.Radio_ID = r.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID ORDER BY r.ERP_kW DESC
SELECT r.Transmitter, COUNT(ccr.City_channel_ID) AS city_channel_count FROM radio r LEFT JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID GROUP BY r.Transmitter
SELECT DISTINCT r.Transmitter FROM radio r LEFT JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID WHERE ccr.City_channel_ID IS NULL
SELECT "Model" FROM "vehicle" WHERE "Top_Speed" = (SELECT MAX("Top_Speed") FROM "vehicle" WHERE "Power" > 6000) AND "Power" > 6000
SELECT Model FROM vehicle WHERE Power > 6000 ORDER BY Top_Speed DESC LIMIT 1
SELECT d.Name FROM driver d WHERE d.Citizenship = 'United States'
SELECT d.Name FROM driver d WHERE d.Citizenship = 'United States'
SELECT MAX(COUNT(DISTINCT "Vehicle_ID")) AS max_vehicles_driven, (SELECT "Driver_ID" FROM vehicle_driver GROUP BY "Driver_ID" HAVING COUNT(DISTINCT "Vehicle_ID") = (SELECT MAX(COUNT(DISTINCT "Vehicle_ID")) FROM vehicle_driver GROUP BY "Driver_ID")) FROM vehicle_driver GROUP BY "Driver_ID" HAVING COUNT(DISTINCT "Vehicle_ID") = (SELECT MAX(COUNT(DISTINCT "Vehicle_ID")) FROM vehicle_driver GROUP BY "Driver_ID") LIMIT 1
SELECT d.Driver_ID, COUNT(vd.Vehicle_ID) AS vehicle_count FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID GROUP BY d.Driver_ID ORDER BY vehicle_count DESC LIMIT 1
SELECT MAX("Power") AS max_power, AVG("Power") AS avg_power FROM "vehicle" WHERE "Builder" = 'Zhuzhou'
SELECT MAX("Power") AS max_power, AVG("Power") AS avg_power FROM "vehicle" WHERE "Builder" = 'Zhuzhou'
SELECT v.Vehicle_ID FROM vehicle v WHERE v.Vehicle_ID IN ( SELECT v2.Vehicle_ID FROM vehicle_driver v2 GROUP BY v2.Vehicle_ID ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT v.Vehicle_ID FROM vehicle v LEFT JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID ORDER BY COUNT(vd.Driver_ID) ASC LIMIT 1
SELECT "Top_Speed", "Power" FROM "vehicle" WHERE "Build_Year" = '1996'
SELECT "Top_Speed", "Power" FROM "vehicle" WHERE "Build_Year" = '1996'
SELECT "Build_Year", "Model", "Builder" FROM "vehicle"
SELECT "Vehicle_ID", "Build_Year", "Model", "Builder" FROM "vehicle"
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Build_Year = '2012'
SELECT COUNT(DISTINCT d.Driver_ID) FROM vehicle_driver vd JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID JOIN driver d ON vd.Driver_ID = d.Driver_ID WHERE v.Build_Year = '2012'
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID WHERE d.Racing_Series = 'NASCAR'
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID WHERE d.Racing_Series = 'NASCAR'
SELECT AVG("Top_Speed") FROM "vehicle"
SELECT AVG("Top_Speed") FROM "vehicle"
SELECT DISTINCT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT "Model" FROM "vehicle" WHERE "Total_Production" > 100 OR "Top_Speed" > 150
SELECT v.Model FROM vehicle v WHERE v."Total_Production" > 100 OR v."Top_Speed" > 150
SELECT "Model", "Build_Year" FROM "vehicle" WHERE "Model" LIKE '%DJ%'
SELECT "Model", "Build_Year" FROM "vehicle" WHERE "Model" LIKE '%DJ%'
SELECT v."Model" FROM "vehicle" v WHERE v."Vehicle_ID" NOT IN ( SELECT "Vehicle_ID" FROM "vehicle_driver" )
SELECT v."Model" FROM "vehicle" v WHERE v."Vehicle_ID" NOT IN ( SELECT "Vehicle_ID" FROM "vehicle_driver" )
SELECT v.Vehicle_ID, v.Model FROM vehicle v WHERE EXISTS ( SELECT 1 FROM vehicle_driver vd WHERE vd.Vehicle_ID = v.Vehicle_ID GROUP BY vd.Vehicle_ID HAVING COUNT(*) >= 2 ) OR v.Builder = 'Ziyang'
SELECT v.Vehicle_ID, v.Model FROM vehicle v WHERE EXISTS ( SELECT 1 FROM vehicle_driver vd WHERE vd.Vehicle_ID = v.Vehicle_ID GROUP BY vd.Vehicle_ID HAVING COUNT(*) = 2 ) OR v.Builder = 'Ziyang'
SELECT v.Vehicle_ID, v.Model FROM vehicle v WHERE v.Vehicle_ID IN ( SELECT v2.Vehicle_ID FROM vehicle_driver vd JOIN vehicle v2 ON vd.Vehicle_ID = v2.Vehicle_ID GROUP BY v2.Vehicle_ID HAVING COUNT(DISTINCT vd.Driver_ID) > 2 ) OR EXISTS ( SELECT 1 FROM vehicle_driver vd JOIN driver d ON vd.Driver_ID = d.Driver_ID WHERE vd.Vehicle_ID = v.Vehicle_ID AND d.Name = 'Jeff Gordon' )
SELECT v.Vehicle_ID, v.Model FROM vehicle v WHERE v.Vehicle_ID IN ( SELECT v2.Vehicle_ID FROM vehicle_driver vd JOIN vehicle v2 ON vd.Vehicle_ID = v2.Vehicle_ID GROUP BY vd.Vehicle_ID HAVING COUNT(DISTINCT vd.Driver_ID) > 2 ) OR EXISTS ( SELECT 1 FROM vehicle_driver vd JOIN driver d ON vd.Driver_ID = d.Driver_ID WHERE vd.Vehicle_ID = v.Vehicle_ID AND d.Name = 'Jeff Gordon' )
SELECT COUNT(DISTINCT v.Vehicle_ID) FROM vehicle v WHERE v.Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT COUNT(*) AS max_top_speed_vehicle_count FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT d.Name FROM driver d ORDER BY d.Name ASC
SELECT d.Name FROM driver d ORDER BY d.Name ASC
SELECT Racing_Series, COUNT(DISTINCT Driver_ID) AS Number_of_Drivers FROM driver GROUP BY Racing_Series
SELECT "Racing_Series", COUNT(*) AS "Number_of_Drivers" FROM "driver" GROUP BY "Racing_Series" ORDER BY "Racing_Series"
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Model = 'DJ1'
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Model = 'DJ1'
SELECT COUNT(d.Driver_ID) AS drivers_without_cars FROM driver d LEFT JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID WHERE vd.Driver_ID IS NULL
SELECT COUNT(d.Driver_ID) AS no_drivers_without_vehicles FROM driver d LEFT JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID WHERE vd.Driver_ID IS NULL
SELECT COUNT(DISTINCT "Exam_ID") AS total_exams FROM "Exams"
SELECT COUNT(DISTINCT "Exam_ID") AS total_exams FROM "Exams"
SELECT DISTINCT "Subject_Code" FROM "Exams" ORDER BY "Subject_Code" ASC
SELECT DISTINCT "Subject_Code" FROM "Exams" ORDER BY "Subject_Code" ASC
SELECT e.Exam_ID, e.Exam_Name, e.Exam_Date FROM Exams e WHERE e.Subject_Code != 'Database'
SELECT e.Exam_ID, e.Exam_Date, e.Exam_Name FROM Exams e WHERE e.Subject_Code != 'Database'
SELECT "Exam_Date" FROM "Exams" WHERE "Subject_Code" LIKE '%data%' ORDER BY "Exam_Date" DESC
SELECT "Exam_Date" FROM "Exams" WHERE "Subject_Code" LIKE '%data%' ORDER BY "Exam_Date" DESC
SELECT q."Type_of_Question_Code" AS question_type, COUNT(q."Question_ID") AS question_count FROM Questions q GROUP BY q."Type_of_Question_Code" ORDER BY question_count DESC
SELECT Type_of_Question_Code, COUNT(*) AS occurrence_count FROM Questions GROUP BY Type_of_Question_Code ORDER BY Type_of_Question_Code
SELECT DISTINCT "Student_Answer_Text" FROM "Student_Answers" WHERE "Comments" = 'Normal'
SELECT DISTINCT "Student_Answer_Text" FROM "Student_Answers" WHERE "Comments" = 'Normal'
SELECT COUNT(DISTINCT "Comments") FROM "Student_Answers" WHERE "Comments" IS NOT NULL
SELECT COUNT(DISTINCT "Comments") AS different_comments_count FROM "Student_Answers" WHERE "Comments" IS NOT NULL
SELECT Student_Answer_Text, COUNT(*) AS count FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY count DESC
SELECT Student_Answer_Text, COUNT(*) AS frequency FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY frequency DESC
SELECT s.First_Name, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID
SELECT s.First_Name, sa.Date_of_Answer FROM Student_Answers sa JOIN Students s ON sa.Student_ID = s.Student_ID
SELECT s."Email_Adress", sa."Date_of_Answer" FROM "Student_Answers" sa JOIN "Students" s ON sa."Student_ID" = s."Student_ID" ORDER BY sa."Date_of_Answer" DESC
SELECT s."Email_Adress" AS student_email, sa."Date_of_Answer" AS answer_date FROM "Student_Answers" sa JOIN "Students" s ON sa."Student_ID" = s."Student_ID" ORDER BY sa."Date_of_Answer" DESC
SELECT Assessment, COUNT(*) AS frequency FROM Student_Assessments GROUP BY Assessment ORDER BY frequency ASC LIMIT 1
SELECT Assessment, COUNT(*) AS frequency FROM Student_Assessments GROUP BY Assessment ORDER BY frequency ASC LIMIT 1
SELECT DISTINCT s.First_Name FROM Students s WHERE s.Student_ID IN ( SELECT DISTINCT Student_ID FROM Student_Answers GROUP BY Student_ID HAVING COUNT(*) >= 2 )
SELECT DISTINCT s.First_Name FROM Students s WHERE s.Student_ID IN ( SELECT DISTINCT Student_ID FROM Student_Answers GROUP BY Student_ID HAVING COUNT(*) >= 2 )
SELECT Valid_Answer_Text, COUNT(*) AS frequency FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY frequency DESC LIMIT 1
SELECT "Valid_Answer_Text" FROM "Valid_Answers" GROUP BY "Valid_Answer_Text" ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT DISTINCT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT "Gender_MFU", COUNT(*) AS "Number_of_Students" FROM "Students" GROUP BY "Gender_MFU"
SELECT "Gender_MFU", COUNT(*) AS "Number_of_Students" FROM "Students" GROUP BY "Gender_MFU"
SELECT DISTINCT Last_Name FROM Students WHERE Gender_MFU IN ('F', 'M')
SELECT DISTINCT s.Last_Name FROM Students s WHERE s.Gender_MFU IN ('F', 'M')
SELECT s.First_Name FROM Students s WHERE s.Student_ID NOT IN ( SELECT DISTINCT Student_ID FROM Student_Answers )
SELECT s.First_Name FROM Students s WHERE s.Student_ID NOT IN ( SELECT DISTINCT Student_ID FROM Student_Answers )
SELECT DISTINCT s."Student_Answer_Text" FROM "Student_Answers" s WHERE s."Comments" IN ('Normal', 'Absent')
SELECT DISTINCT s."Student_Answer_Text" FROM "Student_Answers" sa WHERE sa."Comments" IN ('Normal', 'Absent') GROUP BY sa."Student_Answer_Text" HAVING COUNT(DISTINCT sa."Comments") = 2
SELECT Type_of_Question_Code FROM Questions GROUP BY Type_of_Question_Code HAVING COUNT(*) >= 3
SELECT Type_of_Question_Code FROM Questions WHERE Question_ID IN ( SELECT Question_ID FROM Questions_in_Exams GROUP BY Question_ID HAVING COUNT(*) >= 3 )
SELECT Student_ID, First_Name, Middle_Name, Last_Name, Gender_MFU, Student_Address, Email_Adress, Cell_Mobile_Phone, Home_Phone FROM Students
SELECT s.Student_ID, s.First_Name, s.Middle_Name, s.Last_Name, s.Gender_MFU, s.Student_Address, s.Email_Adress, s.Cell_Mobile_Phone, s.Home_Phone FROM Students s
SELECT COUNT(DISTINCT address_id) FROM Addresses
SELECT COUNT(*) AS address_count FROM Addresses
SELECT address_id, address_details FROM Addresses
SELECT address_id, address_details FROM Addresses
SELECT COUNT(DISTINCT product_id) AS total_products FROM Products
SELECT COUNT(*) AS product_count FROM Products
SELECT product_id, product_type_code, product_name FROM Products
SELECT product_id, product_type_code, product_name FROM Products
SELECT product_price FROM Products WHERE product_name = 'Monitor'
SELECT product_price FROM Products WHERE product_name = 'Monitor'
SELECT MIN(product_price) AS min_price, AVG(product_price) AS avg_price, MAX(product_price) AS max_price FROM Products
SELECT MIN(product_price) AS min_price, AVG(product_price) AS avg_price, MAX(product_price) AS max_price FROM Products
SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Clothes'
SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Clothes'
SELECT COUNT(*) AS hardware_product_count FROM Products WHERE product_type_code = 'hardware'
SELECT COUNT(*) AS hardware_product_count FROM Products WHERE product_type_code = 'Hardware'
SELECT "product_name", "product_price" FROM "Products" WHERE "product_price" > (SELECT AVG("product_price") FROM "Products")
SELECT "product_name" FROM "Products" WHERE "product_price" > (SELECT AVG("product_price") FROM "Products")
SELECT p.product_name FROM Products p JOIN Customer_Orders co ON p.product_id IN ( SELECT oi.product_id FROM Order_Items oi JOIN Customer_Orders co ON oi.order_id = co.order_id WHERE co.order_status_code = 'completed' -- Assuming completed orders are relevant ) WHERE p.product_type_code = 'hardware' AND p.product_price > ( SELECT AVG(product_price) FROM Products WHERE product_type_code = 'hardware' )
SELECT p.product_name FROM Products p WHERE p.product_type_code = 'Hardware' AND p.product_price > ( SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Hardware' )
SELECT product_name FROM Products WHERE product_type_code = 'Clothes' ORDER BY product_price DESC LIMIT 1
SELECT "product_name" FROM "Products" WHERE "product_type_code" = 'Clothes' ORDER BY "product_price" DESC LIMIT 1
SELECT product_id, product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC LIMIT 1
SELECT product_id, product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC LIMIT 1
SELECT "product_name" FROM "Products" ORDER BY "product_price" DESC
SELECT "product_name" FROM "Products" ORDER BY "product_price" DESC
SELECT product_id, product_name, product_price FROM Products WHERE product_type_code = 'hardware' ORDER BY product_price ASC
SELECT "product_name" FROM "Products" WHERE "product_type_code" = 'Hardware' ORDER BY "product_price" ASC
SELECT product_type_code, COUNT(*) AS product_count FROM Products GROUP BY product_type_code
SELECT product_type_code, COUNT(*) AS product_count FROM Products GROUP BY product_type_code
SELECT p.product_type_code, AVG(p.product_price) AS average_price FROM Products p GROUP BY p.product_type_code
SELECT product_type_code, AVG(product_price) AS average_price FROM Products GROUP BY product_type_code
SELECT product_type_code FROM Products GROUP BY product_type_code HAVING COUNT(*) >= 2
SELECT DISTINCT "product_type_code" FROM "Products" GROUP BY "product_type_code" HAVING COUNT(*) >= 2
SELECT product_type_code, COUNT(*) as product_count FROM Products GROUP BY product_type_code ORDER BY product_count DESC LIMIT 1
SELECT product_type_code, COUNT(*) as frequency FROM Products GROUP BY product_type_code ORDER BY frequency DESC LIMIT 1
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM Customers
SELECT COUNT(DISTINCT customer_id) AS customer_count FROM Customers
SELECT c.customer_id, c.customer_name FROM Customers c
SELECT c.customer_id, c.customer_name FROM Customers c
SELECT c.customer_address, c.customer_phone, c.customer_email FROM Customers c WHERE c.customer_name = 'Jeromy'
SELECT c.customer_address, c.customer_phone, c.customer_email FROM Customers c WHERE c.customer_name = 'Jeromy'
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customers GROUP BY payment_method_code
SELECT payment_method_code, COUNT(DISTINCT customer_id) AS customer_count FROM Customers GROUP BY payment_method_code
SELECT payment_method_code, COUNT(*) as customer_count FROM Customers GROUP BY payment_method_code ORDER BY customer_count DESC LIMIT 1
SELECT payment_method_code FROM Customers GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.customer_name, c.payment_method_code FROM Customers c GROUP BY c.customer_id, c.payment_method_code HAVING COUNT(*) = (SELECT MIN(count) FROM (SELECT payment_method_code, COUNT(*) as count FROM Customers GROUP BY payment_method_code) as subquery)
SELECT c.customer_name FROM Customers c GROUP BY c.customer_id, c.customer_name HAVING COUNT(DISTINCT c.payment_method_code) = ( SELECT MIN(count_methods) FROM ( SELECT COUNT(DISTINCT payment_method_code) AS count_methods FROM Customers GROUP BY payment_method_code ) )
SELECT c.payment_method_code, c.customer_number FROM Customers c WHERE c.customer_name = 'Jeromy'
SELECT c.payment_method_code, c.customer_number FROM Customers c WHERE c.customer_name = 'Jeromy'
SELECT DISTINCT payment_method_code FROM Customers
SELECT DISTINCT "payment_method_code" FROM "Customers"
SELECT product_id, product_type_code FROM Products ORDER BY product_name
SELECT product_id, product_type_code FROM Products ORDER BY product_name ASC
SELECT p.product_type_code FROM Products p GROUP BY p.product_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT product_type_code FROM Products GROUP BY product_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) AS total_customer_orders FROM Customer_Orders
SELECT COUNT(*) AS total_orders FROM Customer_Orders
SELECT co.order_id, co.order_date, co.order_status_code FROM Customer_Orders co JOIN Customers c ON co.customer_id = c.customer_id WHERE c.customer_name = 'Jeromy'
SELECT co.order_id, co.order_date, co.order_status_code FROM Customer_Orders co JOIN Customers c ON co.customer_id = c.customer_id WHERE c.customer_name = 'Jeromy'
SELECT c.customer_id, c.customer_name, COUNT(co.order_id) AS number_of_orders FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name ORDER BY number_of_orders DESC
SELECT c.customer_id, c.customer_name, COUNT(co.order_id) AS number_of_orders FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name, c.customer_phone, c.customer_email ORDER BY COUNT(co.order_id) DESC LIMIT 1
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN ( SELECT customer_id, COUNT(*) AS order_count FROM Customer_Orders GROUP BY customer_id ORDER BY order_count DESC LIMIT 1 ) co ON c.customer_id = co.customer_id
SELECT order_status_code, COUNT(order_id) AS number_of_orders FROM Customer_Orders GROUP BY order_status_code ORDER BY number_of_orders DESC
SELECT order_status_code, COUNT(*) AS order_count FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code, COUNT(*) as frequency FROM Customer_Orders GROUP BY order_status_code ORDER BY frequency DESC LIMIT 1
SELECT order_status_code, COUNT(*) as frequency FROM Customer_Orders GROUP BY order_status_code ORDER BY frequency DESC LIMIT 1
SELECT COUNT(DISTINCT c.customer_id) AS no_orders_customers FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id WHERE co.order_id IS NULL
SELECT COUNT(c.customer_id) AS no_orders_customers FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id WHERE co.order_id IS NULL
SELECT p.product_name FROM Products p WHERE p.product_id NOT IN ( SELECT DISTINCT oi.product_id FROM Order_Items oi JOIN Customer_Orders co ON oi.order_id = co.order_id )
SELECT p.product_name FROM Products p WHERE p.product_id NOT IN ( SELECT DISTINCT oi.product_id FROM Order_Items oi JOIN Customer_Orders co ON oi.order_id = co.order_id )
SELECT COUNT(DISTINCT oi.product_id) FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT oi.product_id) FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id WHERE p.product_name LIKE '%Monitor%'
SELECT COUNT(DISTINCT c.customer_id) FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id JOIN Order_Items oi ON co.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT c.customer_id) FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id JOIN Order_Items oi ON co.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE p.product_type_code = 'Monitor'
SELECT COUNT(DISTINCT c.customer_id) FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id
SELECT COUNT(DISTINCT customer_id) FROM Customer_Orders
SELECT c.customer_id FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id WHERE co.order_id IS NULL
SELECT c.customer_id FROM Customers c WHERE c.customer_id NOT IN ( SELECT DISTINCT customer_id FROM Customer_Orders )
SELECT co.order_id, co.order_date FROM Customer_Orders co JOIN Order_Items oi ON co.order_id = oi.order_id GROUP BY co.order_id, co.order_date HAVING MAX(CAST(oi.order_quantity AS INTEGER)) > 6 OR COUNT(DISTINCT oi.product_id) > 3
SELECT co.order_id, co.order_date FROM Customer_Orders co JOIN Order_Items oi ON co.order_id = oi.order_id GROUP BY co.order_id, co.order_date HAVING SUM(CAST(oi.order_quantity AS INTEGER)) > 6 OR COUNT(DISTINCT oi.product_id) > 3
SELECT COUNT(*) AS total_buildings FROM building
SELECT COUNT(*) AS total_buildings FROM building
SELECT Name FROM building ORDER BY Number_of_Stories ASC
SELECT Name FROM building ORDER BY Number_of_Stories ASC
SELECT Address FROM building ORDER BY Completed_Year DESC
SELECT Address FROM building ORDER BY Completed_Year DESC
SELECT MAX("Number_of_Stories") FROM "building" WHERE "Completed_Year" != 1980 AND "Completed_Year" IS NOT NULL
SELECT MAX("Number_of_Stories") FROM "building" WHERE "Completed_Year" != 1980
SELECT AVG(Population) FROM region
SELECT AVG(Population) FROM region
SELECT Name FROM region ORDER BY Name ASC
SELECT Name FROM region ORDER BY Name ASC
SELECT region.Name, region.Capital FROM region WHERE region.Area > 10000
SELECT r.Name, r.Capital FROM region r WHERE r.Area > 10000
SELECT Capital FROM region ORDER BY Population DESC LIMIT 1
SELECT Capital FROM region ORDER BY Population DESC LIMIT 1
SELECT r.Name FROM region r ORDER BY r.Area DESC LIMIT 5
SELECT Name FROM region ORDER BY Area DESC LIMIT 5
SELECT b.Name AS building_name, r.Name AS region_name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT b.Name AS building_name, r.Name AS region_name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT r.Name FROM region r WHERE r.Region_ID IN ( SELECT DISTINCT region_id FROM building GROUP BY region_id HAVING COUNT(*) > 1 )
SELECT DISTINCT r.Name FROM region r WHERE r.Region_ID IN ( SELECT DISTINCT region_id FROM building GROUP BY region_id HAVING COUNT(*) > 1 )
SELECT r.Capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID ORDER BY COUNT(b.Building_ID) DESC LIMIT 1
SELECT r.Name, r.Capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID ORDER BY COUNT(b.Building_ID) DESC LIMIT 1
SELECT b.Address, r.Capital FROM building b JOIN region r ON b.Region_ID = r.Region_ID ORDER BY b.Address
SELECT b.Address, r.Name AS Region_Name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT b."Number_of_Stories" FROM "building" b JOIN "region" r ON b."Region_ID" = r."Region_ID" WHERE r."Name" = 'Abruzzo'
SELECT b."Building_ID", b."Number_of_Stories" FROM "building" b JOIN "region" r ON b."Region_ID" = r."Region_ID" WHERE r."Name" = 'Abruzzo'
SELECT "Completed_Year", COUNT(*) AS "Number_of_Buildings" FROM "building" GROUP BY "Completed_Year" ORDER BY "Completed_Year"
SELECT "Completed_Year" AS "Year", COUNT(*) AS "Number_of_Buildings" FROM "building" GROUP BY "Completed_Year" ORDER BY "Completed_Year"
SELECT Completed_Year FROM building GROUP BY Completed_Year ORDER BY COUNT(*) DESC LIMIT 1
SELECT MAX(Completed_Year) AS Most_Recent_Year FROM building WHERE Completed_Year IS NOT NULL
SELECT r.Name FROM region r WHERE r.Region_ID NOT IN ( SELECT DISTINCT b.Region_ID FROM building b )
SELECT r.Name FROM region r WHERE NOT EXISTS ( SELECT 1 FROM building b WHERE b.Region_ID = r.Region_ID )
SELECT DISTINCT b."Completed_Year" FROM "building" b WHERE b."Number_of_Stories" > 20 OR b."Number_of_Stories" < 15
SELECT DISTINCT Completed_Year FROM building WHERE Number_of_Stories > 20 OR Number_of_Stories < 15
SELECT DISTINCT Address FROM building
SELECT DISTINCT Address FROM building
SELECT "Building_ID", "Completed_Year" FROM "building" ORDER BY "Number_of_Stories" DESC
SELECT Building_ID, Completed_Year FROM building ORDER BY Number_of_Stories DESC
SELECT Channel_Details FROM Channels ORDER BY Channel_Details ASC
SELECT DISTINCT Channel_Details FROM Channels ORDER BY Channel_Details ASC
SELECT COUNT(DISTINCT "Service_ID") AS total_services FROM "Services"
SELECT COUNT(DISTINCT "Service_ID") AS total_services FROM "Services"
SELECT Analytical_Layer_Type_Code FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT Analytical_Layer_Type_Code, COUNT(*) as frequency FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code ORDER BY frequency DESC LIMIT 1
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID JOIN Customers c ON cas.Customer_ID = c.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch'
SELECT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cas ON s."Service_ID" = cas."Service_ID" JOIN "Customers" c ON cas."Customer_ID" = c."Customer_ID" WHERE c."Customer_Details" = 'Hardy Kutch'
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID GROUP BY s.Service_ID, s.Service_Details HAVING COUNT(cas.Customers_and_Services_ID) > 3
SELECT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cs ON s."Service_ID" = cs."Service_ID" GROUP BY s."Service_ID", s."Service_Details" HAVING COUNT(cs."Customers_and_Services_ID") > 3
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cs ON c.Customer_ID = cs.Customer_ID GROUP BY c.Customer_ID, c.Customer_Details ORDER BY COUNT(cs.Customers_and_Services_ID) DESC LIMIT 1
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cs ON c.Customer_ID = cs.Customer_ID GROUP BY c.Customer_ID, c.Customer_Details ORDER BY COUNT(cs.Service_ID) DESC LIMIT 1
SELECT c.Customer_ID, COUNT(DISTINCT cs.Service_ID) AS service_count FROM Customers c JOIN Customers_and_Services cs ON c.Customer_ID = cs.Customer_ID GROUP BY c.Customer_ID ORDER BY service_count DESC LIMIT 1
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID GROUP BY c.Customer_ID, c.Customer_Details ORDER BY COUNT(DISTINCT cas.Service_ID) DESC LIMIT 1
SELECT c.Customer_ID, c.Customer_Details FROM Customers c WHERE c.Customer_ID NOT IN ( SELECT DISTINCT Customer_ID FROM Customers_and_Services )
SELECT c.Customer_Details FROM Customers c WHERE c.Customer_ID NOT IN ( SELECT DISTINCT Customer_ID FROM Customers_and_Services )
SELECT c.Customer_ID, c.Customer_Details FROM Customers c WHERE c.Customer_ID IN ( SELECT cs.Customer_ID FROM Customers_and_Services cs WHERE cs.Service_ID IN ( SELECT s.Service_ID FROM Services s JOIN Customers_and_Services cs2 ON s.Service_ID = cs2.Service_ID GROUP BY s.Service_ID ORDER BY COUNT(cs2.Customer_ID) LIMIT 1 ) )
SELECT DISTINCT c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID WHERE cas.Service_ID IN ( SELECT Service_ID FROM Customers_and_Services GROUP BY Service_ID ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT COUNT(DISTINCT "Customers_and_Services_ID") AS distinct_customer_service_pairs FROM "Customers_and_Services"
SELECT COUNT(DISTINCT "Customer_ID") AS total_customers, COUNT(DISTINCT "Service_ID") AS total_services FROM "Customers", "Services"
SELECT DISTINCT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID WHERE c.Customer_Details LIKE '%Kutch%'
SELECT c.Customer_ID, c.Customer_Details FROM Customers c WHERE c.Customer_Details LIKE '%Kutch%'
SELECT DISTINCT s.Service_ID, s.Service_Details FROM Services s WHERE s.Service_ID IN ( SELECT cs.Service_ID FROM Customers_and_Services cs JOIN Customers c ON cs.Customer_ID = c.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch' ) OR EXISTS ( SELECT 1 FROM Customer_Interactions ci WHERE ci.Service_ID = s.Service_ID AND ci.Status_Code = 'good' )
SELECT DISTINCT s."Service_Details" FROM "Services" s WHERE s."Service_ID" IN ( -- Services used by Hardy Kutch SELECT "Service_ID" FROM "Customers_and_Services" WHERE "Customer_ID" IN ( SELECT "Customer_ID" FROM "Customers" WHERE "Customer_Details" LIKE '%Hardy Kutch%' ) ) OR s."Service_ID" IN ( -- Services rated as "good" in customer interactions SELECT "Service_ID" FROM "Customer_Interactions" WHERE "Status_Code" = 'good' )
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID JOIN Customer_Interactions ci ON s.Service_ID = ci.Service_ID WHERE ci.Customer_ID = ( SELECT Customer_ID FROM Customers WHERE Customer_Details LIKE '%Hardy Kutch%' ) AND ci.Status_Code = 'bad'
SELECT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cas ON s."Service_ID" = cas."Service_ID" JOIN "Customer_Interactions" ci ON s."Service_ID" = ci."Service_ID" WHERE cas."Customer_ID" = ( SELECT "Customer_ID" FROM "Customers" WHERE "Customer_Details" LIKE '%Hardy Kutch%' ) AND ci."Status_Code" = 'bad'
SELECT s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID JOIN Customer_Interactions ci ON s.Service_ID = ci.Service_ID JOIN Channels ch ON ci.Channel_ID = ch.Channel_ID WHERE ci.Customer_ID IN ( SELECT Customer_ID FROM Customers WHERE Customer_Details LIKE '%15 ij%' ) AND ch.Channel_Details = '15 ij'
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customer_Interactions ci ON s.Service_ID = ci.Service_ID JOIN Channels c ON ci.Channel_ID = c.Channel_ID WHERE c.Channel_Details = '15 ij'
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON c.Customer_ID = ci.Customer_ID JOIN Services s ON ci.Service_ID = s.Service_ID JOIN Channels ch ON ci.Channel_ID = ch.Channel_ID WHERE ci.Status_Code = 'Stuck' AND ci.Services_and_Channels_Details LIKE '%bad%'
SELECT c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON c.Customer_ID = ci.Customer_ID WHERE ci.Status_Code = 'Stuck' AND ci.Services_and_Channels_Details LIKE '%bad%'
SELECT COUNT(*) AS successful_integration_platforms FROM Integration_Platform JOIN Customer_Interactions ON Integration_Platform.Customer_Interaction_ID = Customer_Interactions.Customer_Interaction_ID WHERE Customer_Interactions.Status_Code = 'success'
SELECT COUNT(*) FROM Integration_Platform WHERE Integration_Platform_Details LIKE '%Success%'
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON c.Customer_ID = ci.Customer_ID JOIN Integration_Platform ip ON ci.Customer_Interaction_ID = ip.Customer_Interaction_ID WHERE ip.Integration_Platform_Details LIKE '%failed%'
SELECT DISTINCT c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON c.Customer_ID = ci.Customer_ID JOIN Integration_Platform ip ON ci.Customer_Interaction_ID = ip.Customer_Interaction_ID WHERE ip.Integration_Platform_Details = 'Fail'
SELECT s.Service_ID, s.Service_Details FROM Services s WHERE NOT EXISTS ( SELECT 1 FROM Customers_and_Services cas WHERE cas.Service_ID = s.Service_ID )
SELECT s."Service_Details" FROM "Services" s LEFT JOIN "Customers_and_Services" cas ON s."Service_ID" = cas."Service_ID" WHERE cas."Customers_and_Services_ID" IS NULL
SELECT "Analytical_Layer_Type_Code", COUNT(*) AS "usage_count" FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code" ORDER BY "usage_count" DESC
SELECT "Analytical_Layer_Type_Code", COUNT(*) AS "Usage_Count" FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code" ORDER BY "Usage_Count" DESC
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID WHERE cas.Customers_and_Services_Details LIKE '%unsatisfied%'
SELECT s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cs ON s."Service_ID" = cs."Service_ID" WHERE cs."Customers_and_Services_ID" IN ( SELECT "Customer_Interaction_ID" FROM "Customer_Interactions" WHERE "Status_Code" = 'unsatisfied' )
SELECT COUNT(*) AS total_vehicles FROM Vehicles
SELECT COUNT(*) FROM Vehicles
SELECT "name" FROM "Vehicles" ORDER BY "Model_year" DESC
SELECT "name", "Model_year" FROM "Vehicles" ORDER BY "Model_year" DESC
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles"
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles"
SELECT V.name, V."Type_of_powertrain", V."Annual_fuel_cost" FROM Vehicles V WHERE V."Model_year" IN (2013, 2014)
SELECT V.name AS vehicle_name, V."Type_of_powertrain" AS powertrain_type, V."Annual_fuel_cost" AS yearly_fuel_cost FROM Vehicles V WHERE V."Model_year" IN (2013, 2014)
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles" WHERE "Model_year" IN (2013, 2014)
SELECT DISTINCT v."Type_of_powertrain" FROM "Vehicles" v WHERE v."Model_year" IN (2013, 2014) GROUP BY v."Type_of_powertrain" HAVING COUNT(DISTINCT v."Model_year") = 2
SELECT "Type_of_powertrain", COUNT(*) AS "number_of_vehicles" FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT "Type_of_powertrain", COUNT(*) AS vehicle_count FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT "Type_of_powertrain", COUNT(*) as vehicle_count FROM "Vehicles" GROUP BY "Type_of_powertrain" ORDER BY vehicle_count DESC LIMIT 1
SELECT "Type_of_powertrain", COUNT(*) as count FROM "Vehicles" GROUP BY "Type_of_powertrain" ORDER BY count DESC LIMIT 1
SELECT MIN(Annual_fuel_cost) AS min_annual_fuel_cost, MAX(Annual_fuel_cost) AS max_annual_fuel_cost, AVG(Annual_fuel_cost) AS avg_annual_fuel_cost FROM Vehicles
SELECT MIN(Annual_fuel_cost) AS min_annual_fuel_cost, MAX(Annual_fuel_cost) AS max_annual_fuel_cost, AVG(Annual_fuel_cost) AS avg_annual_fuel_cost FROM Vehicles
SELECT V.name, V.Model_year FROM Vehicles V WHERE V.City_fuel_economy_rate <= V.Highway_fuel_economy_rate
SELECT V.name, V.Model_year FROM Vehicles V WHERE V.City_fuel_economy_rate <= V.Highway_fuel_economy_rate
SELECT "Type_of_powertrain", AVG("Annual_fuel_cost") AS average_annual_fuel_cost FROM "Vehicles" GROUP BY "Type_of_powertrain" HAVING COUNT(*) >= 2
SELECT "Type_of_powertrain", AVG("Annual_fuel_cost") AS average_annual_fuel_cost FROM "Vehicles" GROUP BY "Type_of_powertrain" HAVING COUNT(*) >= 2
SELECT Customers.id, Customers.name, Customers.age, Customers.membership_credit FROM Customers
SELECT Customers.id, name, age, membership_credit FROM Customers
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT AVG(Customers.age) FROM Customers WHERE Customers.membership_credit > (SELECT AVG(membership_credit) FROM Customers)
SELECT AVG(Customers.age) FROM Customers WHERE Customers.membership_credit > (SELECT AVG(membership_credit) FROM Customers)
SELECT * FROM Discount
SELECT * FROM Discount
SELECT v.name AS vehicle_name, SUM(rh.total_hours) AS total_hours_rented FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.name ORDER BY total_hours_rented DESC
SELECT v.name AS vehicle_name, SUM(r.total_hours) AS total_rental_hours FROM Vehicles v JOIN Renting_history r ON v.id = r.vehicles_id GROUP BY v.id, v.name
SELECT V.name FROM Vehicles V WHERE V.id NOT IN ( SELECT vehicles_id FROM Renting_history )
SELECT V.name FROM Vehicles V WHERE V.id NOT IN ( SELECT vehicles_id FROM Renting_history )
SELECT DISTINCT c.name FROM Customers c JOIN Renting_history rh ON c.id = rh.customer_id GROUP BY c.id, c.name HAVING COUNT(rh.id) >= 2
SELECT DISTINCT c.name FROM Customers c JOIN Renting_history rh ON c.id = rh.customer_id GROUP BY c.id, c.name HAVING COUNT(rh.id) >= 2
SELECT V.name, V.Model_year FROM Vehicles V JOIN Renting_history RH ON V.id = RH.vehicles_id GROUP BY V.id, V.name, V.Model_year ORDER BY COUNT(RH.id) DESC LIMIT 1
SELECT V.name, V.Model_year FROM Vehicles V JOIN Renting_history RH ON V.id = RH.vehicles_id GROUP BY V.id, V.name, V.Model_year ORDER BY COUNT(RH.id) DESC LIMIT 1
SELECT Vehicles.name, SUM(Renting_history.total_hours) as total_hours FROM Renting_history JOIN Vehicles ON Renting_history.vehicles_id = Vehicles.id GROUP BY Vehicles.id, Vehicles.name ORDER BY total_hours DESC
SELECT V.name FROM Vehicles V JOIN Renting_history RH ON V.id = RH.vehicles_id GROUP BY V.id, V.name ORDER BY SUM(RH.total_hours) DESC
SELECT d.name FROM Discount d JOIN Renting_history rh ON d.id = rh.discount_id GROUP BY d.name ORDER BY COUNT(rh.id) DESC LIMIT 1
SELECT d.name FROM Discount d JOIN Renting_history rh ON d.id = rh.discount_id GROUP BY d.id, d.name ORDER BY COUNT(rh.id) DESC LIMIT 1
SELECT v.name, v."Type_of_powertrain" FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id WHERE rh."total_hours" > 30
SELECT V.name, V.Type_of_powertrain FROM Vehicles V JOIN Renting_history RH ON V.id = RH.vehicles_id GROUP BY V.id, V.name, V.Type_of_powertrain HAVING SUM(RH.total_hours) > 30
SELECT "Type_of_powertrain", AVG("City_fuel_economy_rate") AS avg_city_rate, AVG("Highway_fuel_economy_rate") AS avg_highway_rate FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT "Type_of_powertrain", AVG("City_fuel_economy_rate") AS avg_city_fuel_economy, AVG("Highway_fuel_economy_rate") AS avg_highway_fuel_economy FROM "Vehicles" GROUP BY "Type_of_powertrain"
SELECT AVG(amount_of_loan) FROM Student_Loans
SELECT AVG(amount_of_loan) FROM Student_Loans
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_id IN ( -- Students with 2 or more classes SELECT student_id FROM Classes GROUP BY student_id HAVING COUNT(*) >= 2 ) OR s.student_id IN ( -- Students with less than 2 detentions SELECT student_id FROM Detention GROUP BY student_id HAVING COUNT(*) < 2 )
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_id IN ( SELECT DISTINCT student_id FROM Classes GROUP BY student_id HAVING COUNT(class_id) >= 2 ) OR s.student_id IN ( SELECT DISTINCT student_id FROM Detention GROUP BY student_id HAVING COUNT(detention_id) < 2 )
SELECT DISTINCT t.teacher_id, t.teacher_details FROM Teachers t WHERE EXISTS ( SELECT 1 FROM Classes c WHERE c.teacher_id = t.teacher_id AND c.class_details LIKE '%data%' ) AND NOT EXISTS ( SELECT 1 FROM Classes c WHERE c.teacher_id = t.teacher_id AND c.class_details LIKE 'net%' )
SELECT DISTINCT t.teacher_details FROM Teachers t WHERE EXISTS ( SELECT 1 FROM Classes c WHERE c.teacher_id = t.teacher_id AND c.class_details LIKE '%data%' ) AND NOT EXISTS ( SELECT 1 FROM Classes c WHERE c.teacher_id = t.teacher_id AND c.class_details LIKE 'net%' )
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_id NOT IN ( SELECT DISTINCT student_id FROM Detention ) AND s.student_id NOT IN ( SELECT DISTINCT student_id FROM Student_Loans )
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_id NOT IN ( SELECT DISTINCT student_id FROM Detention ) AND s.student_id NOT IN ( SELECT DISTINCT student_id FROM Student_Loans )
SELECT sl.student_loan_id, sl.date_of_loan, sl.amount_of_loan FROM Student_Loans sl JOIN Achievements a ON sl.student_id = a.student_id GROUP BY sl.student_id, sl.student_loan_id, sl.date_of_loan, sl.amount_of_loan HAVING COUNT(DISTINCT a.achievement_id) >= 2
SELECT sl.student_loan_id, sl.date_of_loan, sl.amount_of_loan FROM Student_Loans sl JOIN Achievements a ON sl.student_id = a.student_id GROUP BY sl.student_id HAVING COUNT(a.achievement_id) >= 2
SELECT t.teacher_id, t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id GROUP BY t.teacher_id, t.teacher_details ORDER BY COUNT(c.class_id) DESC LIMIT 1
SELECT t.teacher_id, t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id GROUP BY t.teacher_id, t.teacher_details ORDER BY COUNT(c.class_id) DESC LIMIT 1
SELECT DISTINCT d.detention_summary FROM Detention d JOIN Ref_Detention_Type rdt ON d.detention_type_code = rdt.event_type_code
SELECT DISTINCT d.detention_summary FROM Detention d JOIN Ref_Detention_Type dt ON d.detention_type_code = dt.event_type_code
SELECT s.student_id, s.bio_data AS personal_details, sat.address_type_code, rat.address_type_description FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Ref_Address_Types rat ON sa.address_type_code = rat.address_type_code
SELECT s.student_id, s.bio_data AS personal_details, sat.address_type_code, rat.address_type_description FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Ref_Address_Types rat ON sa.address_type_code = rat.address_type_code
SELECT s.student_id, s.bio_data, sa.address_details FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Addresses a ON sa.address_id = a.address_id
SELECT s.student_id, s.bio_data, sa.address_details FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Addresses a ON sa.address_id = a.address_id
SELECT s.student_id, s.bio_data, t.date_of_transcript FROM Students s JOIN Transcripts t ON s.student_id = t.student_id
SELECT s.student_id, s.bio_data, t.date_of_transcript FROM Students s LEFT JOIN Transcripts t ON s.student_id = t.student_id
SELECT COUNT(DISTINCT bm.student_id) AS student_count, bm.behaviour_monitoring_details AS result_details FROM Behaviour_Monitoring bm GROUP BY bm.behaviour_monitoring_details ORDER BY student_count DESC LIMIT 1
SELECT "behaviour_monitoring_details", COUNT(*) AS count FROM "Behaviour_Monitoring" GROUP BY "behaviour_monitoring_details" ORDER BY count DESC LIMIT 1
SELECT s.student_id, s.bio_data, s.student_details FROM Students s WHERE s.student_id IN ( SELECT bm.student_id FROM Behaviour_Monitoring bm GROUP BY bm.student_id HAVING COUNT(*) = ( SELECT COUNT(*) FROM Behaviour_Monitoring GROUP BY student_id ORDER BY COUNT(*) DESC LIMIT 1 OFFSET 1 ) ) AND s.student_id IN ( SELECT bm.student_id FROM Behaviour_Monitoring bm GROUP BY bm.student_id HAVING COUNT(*) = 3 )
WITH behaviour_counts AS ( SELECT student_id, COUNT(*) AS behaviour_count FROM Behaviour_Monitoring GROUP BY student_id ), top_behaviour_count AS ( SELECT MAX(behaviour_count) AS max_count FROM behaviour_counts ) SELECT s.student_id, s.bio_data, s.student_details FROM Students s JOIN behaviour_counts bc ON s.student_id = bc.student_id JOIN top_behaviour_count tbc ON bc.behaviour_count = tbc.max_count WHERE tbc.max_count = 3
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_id IN ( SELECT b.student_id FROM ( SELECT student_id, COUNT(*) as count, ROW_NUMBER() OVER (PARTITION BY student_id ORDER BY LENGTH(behaviour_monitoring_details) DESC) as rn FROM Behaviour_Monitoring ) b WHERE b.rn = 1 GROUP BY b.student_id HAVING COUNT(*) = ( SELECT COUNT(*) FROM Behaviour_Monitoring WHERE student_id = b.student_id ) )
SELECT s.student_id, s.bio_data FROM Students s JOIN ( SELECT student_id, COUNT(*) as monitoring_count FROM Behaviour_Monitoring GROUP BY student_id ORDER BY monitoring_count DESC LIMIT 1 ) bm ON s.student_id = bm.student_id
SELECT s.student_id, s.bio_data, se.event_date FROM Students s JOIN Student_Events se ON s.student_id = se.student_id ORDER BY se.event_date
SELECT s.student_id, s.bio_data, se.event_date FROM Students s JOIN Student_Events se ON s.student_id = se.student_id WHERE se.event_id IS NOT NULL
SELECT e.event_type_code, r.event_type_description, COUNT(DISTINCT s.student_id) AS student_count FROM Student_Events e JOIN Ref_Event_Types r ON e.event_type_code = r.event_type_code JOIN Students s ON e.student_id = s.student_id GROUP BY e.event_type_code, r.event_type_description ORDER BY student_count DESC LIMIT 1
SELECT r.event_type_code, r.event_type_description, COUNT(DISTINCT s.student_id) AS student_count FROM Student_Events se JOIN Ref_Event_Types r ON se.event_type_code = r.event_type_code GROUP BY r.event_type_code, r.event_type_description ORDER BY student_count DESC LIMIT 1
SELECT a.achievement_details AS achievement_detail, r.achievement_type_description AS type_description FROM Achievements a JOIN Ref_Achievement_Type r ON a.achievement_type_code = r.achievement_type_code
SELECT a.achievement_details AS achievement_detail, r.achievement_type_description AS achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type r ON a.achievement_type_code = r.achievement_type_code
SELECT COUNT(DISTINCT c.teacher_id) AS teacher_count FROM Classes c WHERE c.student_id NOT IN ( SELECT DISTINCT a.student_id FROM Achievements a )
SELECT COUNT(DISTINCT t.teacher_id) AS teacher_count FROM Teachers t WHERE NOT EXISTS ( SELECT 1 FROM Classes c JOIN Students s ON c.student_id = s.student_id JOIN Achievements a ON s.student_id = a.student_id WHERE c.teacher_id = t.teacher_id )
SELECT "date_of_transcript", "transcript_details" FROM "Transcripts"
SELECT t.date_of_transcript AS date, t.transcript_details AS details FROM Transcripts t
SELECT a.achievement_type_code, a.achievement_details, a.date_achievement FROM Achievements a
SELECT a.achievement_type_code, r.achievement_type_description AS event_type_description, a.achievement_details, a.date_achievement FROM Achievements a JOIN Ref_Achievement_Type r ON a.achievement_type_code = r.achievement_type_code
SELECT datetime_detention_start AS detention_start_time, datetime_detention_end AS detention_end_time FROM Detention
SELECT datetime_detention_start AS "starting_time", datetime_detention_end AS "ending_time" FROM Detention
SELECT s.student_id, s.bio_data FROM Students s WHERE s.bio_data LIKE '%Suite%'
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_details LIKE '%Suite%'
SELECT c1.student_id, s1.student_details, c1.teacher_id, t.teacher_details FROM Classes c1 JOIN Students s1 ON c1.student_id = s1.student_id JOIN Teachers t ON c1.teacher_id = t.teacher_id WHERE EXISTS ( SELECT 1 FROM Classes c2 JOIN Teachers t2 ON c2.teacher_id = t2.teacher_id WHERE c2.student_id = c1.student_id AND c2.teacher_id = c1.teacher_id AND c2.class_id != c1.class_id )
SELECT t.teacher_details AS teacher_details, s.student_id, s.bio_data AS student_bio_data, s.student_details AS student_details FROM Classes c JOIN Teachers t ON c.teacher_id = t.teacher_id JOIN Students s ON c.student_id = s.student_id
SELECT MAX(class_count) AS max_courses, teacher_id FROM ( SELECT teacher_id, COUNT(*) AS class_count FROM Classes GROUP BY teacher_id ) WHERE class_count = (SELECT MAX(class_count) FROM ( SELECT COUNT(*) AS class_count FROM Classes GROUP BY teacher_id ))
SELECT teacher_id, COUNT(*) AS course_count FROM Classes GROUP BY teacher_id ORDER BY course_count DESC LIMIT 1
WITH student_course_counts AS ( SELECT student_id, COUNT(class_id) AS course_count FROM Classes GROUP BY student_id ) SELECT MAX(course_count) AS max_courses, (SELECT student_id FROM student_course_counts ORDER BY course_count DESC LIMIT 1) AS student_id_with_max_courses
SELECT s.student_id, COUNT(c.class_id) AS num_courses FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id ORDER BY num_courses DESC LIMIT 1
SELECT s.student_id, s.student_details FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.student_details HAVING COUNT(c.class_id) = 2
SELECT s.student_id, s.bio_data, s.student_details FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id HAVING COUNT(c.class_id) = 2
SELECT d.detention_type_code, r.event_type_description AS description FROM Detention d JOIN Ref_Detention_Type r ON d.detention_type_code = r.event_type_code GROUP BY d.detention_type_code, r.event_type_description ORDER BY COUNT(*) ASC LIMIT 1
SELECT event_type_code, event_type_description FROM Ref_Detention_Type ORDER BY ( SELECT COUNT(*) FROM Detention WHERE detention_type_code = Ref_Detention_Type.event_type_code ) ASC LIMIT 1
SELECT s.student_id, s.bio_data, s.student_details, sl.amount_of_loan FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan > ( SELECT AVG(amount_of_loan) FROM Student_Loans WHERE amount_of_loan IS NOT NULL )
SELECT s.student_id, s.bio_data, s.student_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan > (SELECT AVG(amount_of_loan) FROM Student_Loans)
SELECT MIN("date_of_loan") FROM "Student_Loans"
SELECT MIN(date_of_loan) AS earliest_loan_date FROM Student_Loans
SELECT s.student_id, s.bio_data FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan = (SELECT MIN(amount_of_loan) FROM Student_Loans)
SELECT s.student_id, s.bio_data FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.student_id IN ( SELECT student_id FROM Student_Loans ORDER BY amount_of_loan ASC LIMIT 1 )
SELECT t.date_of_transcript FROM Transcripts t JOIN Student_Loans sl ON t.student_id = sl.student_id WHERE sl.amount_of_loan = (SELECT MAX(amount_of_loan) FROM Student_Loans)
SELECT t.date_of_transcript FROM Transcripts t JOIN Student_Loans sl ON t.student_id = sl.student_id WHERE sl.student_id IN ( SELECT student_id FROM Student_Loans ORDER BY amount_of_loan DESC LIMIT 1 )
SELECT DISTINCT t.teacher_details FROM Classes c JOIN Teachers t ON c.teacher_id = t.teacher_id WHERE c.student_id IN ( SELECT s.student_id FROM Transcripts s ORDER BY s.date_of_transcript ASC LIMIT 1 )
SELECT t.teacher_details FROM Classes c JOIN Teachers t ON c.teacher_id = t.teacher_id WHERE c.student_id IN ( SELECT s.student_id FROM Transcripts s ORDER BY s.date_of_transcript ASC LIMIT 1 )
SELECT s.student_id, SUM(sl.amount_of_loan) AS total_loan_amount FROM Students s LEFT JOIN Student_Loans sl ON s.student_id = sl.student_id GROUP BY s.student_id ORDER BY s.student_id
SELECT s.student_id, COALESCE(SUM(sl.amount_of_loan), 0) AS total_amount_of_loan FROM Students s LEFT JOIN Student_Loans sl ON s.student_id = sl.student_id GROUP BY s.student_id
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS course_count FROM Students s LEFT JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data ORDER BY s.student_id
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS number_of_courses FROM Students s LEFT JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data ORDER BY s.student_id
SELECT COUNT(DISTINCT s.student_id) FROM Students s JOIN Detention d ON s.student_id = d.student_id
SELECT COUNT(DISTINCT s.student_id) FROM Students s JOIN Detention d ON s.student_id = d.student_id
SELECT address_type_code, address_type_description FROM Ref_Address_Types ORDER BY ( SELECT COUNT(*) FROM Students_Addresses sa WHERE sa.address_type_code = Ref_Address_Types.address_type_code ) DESC LIMIT 1
SELECT a.address_type_code, r.address_type_description, COUNT(sa.student_address_id) AS count FROM Students_Addresses sa JOIN Ref_Address_Types r ON sa.address_type_code = r.address_type_code GROUP BY sa.address_type_code, r.address_type_description ORDER BY count DESC LIMIT 1
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_id NOT IN ( SELECT DISTINCT student_id FROM Student_Loans ) AND EXISTS ( SELECT 1 FROM Student_Events e WHERE e.student_id = s.student_id )
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_id IN ( SELECT DISTINCT student_id FROM Student_Events ) AND NOT EXISTS ( SELECT 1 FROM Student_Loans sl WHERE sl.student_id = s.student_id )
SELECT s.student_id, sma.date_from AS address_start_time, sma.date_to AS address_end_time FROM Students s JOIN Students_Addresses sma ON s.student_id = sma.student_id JOIN Transcripts t ON s.student_id = t.student_id GROUP BY s.student_id, sma.student_address_id HAVING COUNT(t.transcript_id) = 2
SELECT s.student_id, MIN(sa.date_from) AS address_start_time, MAX(sa.date_to) AS address_end_time FROM Students s JOIN Transcripts t ON s.student_id = t.student_id JOIN Students_Addresses sa ON s.student_id = sa.student_id GROUP BY s.student_id HAVING COUNT(t.transcript_id) = 2
SELECT MIN(datetime_detention_start) AS earliest_detention_start FROM Detention
SELECT datetime_detention_start FROM Detention
SELECT DISTINCT Name FROM Author
SELECT DISTINCT "Name" FROM "Author"
SELECT "Name", "Address" FROM "Client"
SELECT "Name", "Address" FROM "Client"
SELECT Book.ISBN, Book.Title, Book.SalePrice FROM Book
SELECT Book.ISBN, Book.Title, Book.SalePrice FROM Book
SELECT COUNT(DISTINCT ISBN) AS total_books FROM Book
SELECT COUNT(DISTINCT "ISBN") AS total_books FROM "Book"
SELECT COUNT(DISTINCT "Author"."idAuthor") AS number_of_authors FROM "Author"
SELECT COUNT(DISTINCT "Author"."idAuthor") AS number_of_authors FROM "Author"
SELECT COUNT(DISTINCT "IdClient") FROM "Client"
SELECT COUNT(DISTINCT "IdClient") FROM "Client"
SELECT "Name", "Address" FROM "Client" ORDER BY "Name" ASC
SELECT Client.Name, Client.Address FROM Client ORDER BY Client.Name ASC
SELECT b.Title, a.Name FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor
SELECT b.Title AS "Book Name", a.Name AS "Author Name" FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor
SELECT Orders.IdOrder, Client.Name FROM Orders JOIN Client ON Orders.IdClient = Client.IdClient
SELECT Orders.IdOrder, Client.Name FROM Orders JOIN Client ON Orders.IdClient = Client.IdClient
SELECT a.Name AS author_name, COUNT(b.ISBN) AS book_count FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author JOIN Book b ON ab.ISBN = b.ISBN GROUP BY a.Name
SELECT a.Name AS author_name, COUNT(DISTINCT b.ISBN) AS number_of_books FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author JOIN Book b ON ab.ISBN = b.ISBN GROUP BY a.idAuthor, a.Name ORDER BY a.Name
SELECT b.ISBN, COUNT(bo.IdOrder) AS order_count FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY b.ISBN
SELECT b.ISBN, COUNT(bo.IdOrder) AS order_count FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY b.ISBN
SELECT b.ISBN, COALESCE(SUM(bo.amount), 0) AS total_amount_ordered FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY b.ISBN
SELECT b.ISBN, SUM(bo.amount) AS total_amount_ordered FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY b.ISBN
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN, b.Title ORDER BY COUNT(bo.ISBN) DESC LIMIT 1
SELECT Book.Title FROM Book JOIN Books_Order ON Book.ISBN = Books_Order.ISBN GROUP BY Book.ISBN, Book.Title ORDER BY SUM(Books_Order.amount) DESC LIMIT 1
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN, b.Title, b.PurchasePrice ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN, b.Title, b.PurchasePrice ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT DISTINCT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdOrder
SELECT DISTINCT b.Title FROM Books_Order bo JOIN Book b ON bo.ISBN = b.ISBN WHERE bo.IdOrder IN ( SELECT IdOrder FROM Orders WHERE DateOrder < datetime('now') )
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient
SELECT Client.Name, COUNT(Orders.IdOrder) AS num_orders FROM Client LEFT JOIN Orders ON Client.IdClient = Orders.IdClient GROUP BY Client.Name
SELECT c.Name AS client_name, COUNT(o.IdOrder) AS order_count FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name ORDER BY c.Name
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name ORDER BY COUNT(o.IdOrder) DESC LIMIT 1
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name ORDER BY COUNT(o.IdOrder) DESC LIMIT 1
SELECT c.Name AS client_name, SUM(bo.amount) AS total_amount_books_ordered FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.IdClient, c.Name ORDER BY c.Name
SELECT c.Name AS ClientName, SUM(bo.amount) AS TotalBooksOrdered FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient LEFT JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.IdClient, c.Name ORDER BY TotalBooksOrdered DESC
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.IdClient, c.Name ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN GROUP BY c.IdClient, c.Name ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT b.Title FROM Book b WHERE b.ISBN NOT IN ( SELECT ISBN FROM Books_Order )
SELECT b.Title FROM Book b WHERE b.ISBN NOT IN ( SELECT DISTINCT ISBN FROM Books_Order )
SELECT DISTINCT c.Name FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient WHERE o.IdOrder IS NULL
SELECT c."Name" FROM "Client" c WHERE c."IdClient" NOT IN ( SELECT DISTINCT "IdClient" FROM "Orders" )
SELECT MAX("SalePrice") AS max_sale_price, MIN("SalePrice") AS min_sale_price FROM "Book"
SELECT MAX("SalePrice") AS max_sale_price, MIN("SalePrice") AS min_sale_price FROM "Book"
SELECT AVG(PurchasePrice) AS avg_purchase_price, AVG(SalePrice) AS avg_sale_price FROM Book
SELECT AVG(PurchasePrice) AS avg_purchase_price, AVG(SalePrice) AS avg_sale_price FROM Book
SELECT MAX(SalePrice - PurchasePrice) AS max_difference FROM Book
SELECT MAX(SalePrice - PurchasePrice) AS largest_difference FROM Book
SELECT b.Title FROM Book b WHERE b.SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Book.Title FROM Book WHERE SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book WHERE SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book WHERE SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book WHERE PurchasePrice = (SELECT MAX(PurchasePrice) FROM Book)
SELECT Title FROM Book WHERE PurchasePrice = (SELECT MAX(PurchasePrice) FROM Book)
SELECT AVG(b.SalePrice) FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'George Orwell'
SELECT AVG(b.SalePrice) FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'George Orwell'
SELECT b.SalePrice FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato'
SELECT b.SalePrice FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato'
SELECT Title FROM Book WHERE Author = 'George Orwell' ORDER BY SalePrice ASC LIMIT 1
SELECT Title FROM Book WHERE Author = 'George Orwell' ORDER BY SalePrice ASC LIMIT 1
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato' AND b.SalePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato' AND b.SalePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT b.Author FROM Book b WHERE b.Title = 'Pride and Prejudice'
SELECT a.Name FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author JOIN Book b ON ab.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT DISTINCT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name LIKE '%Plato%'
SELECT DISTINCT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name LIKE '%Plato%'
SELECT COUNT(DISTINCT o.IdOrder) FROM Books_Order bo JOIN Book b ON bo.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT COUNT(DISTINCT o.IdOrder) FROM Orders o JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT DISTINCT o.IdOrder FROM Orders o JOIN Books_Order bo1 ON o.IdOrder = bo1.IdOrder JOIN Book b1 ON bo1.ISBN = b1.ISBN AND b1.Title = 'Pride and Prejudice' JOIN Books_Order bo2 ON o.IdOrder = bo2.IdOrder JOIN Book b2 ON bo2.ISBN = b2.ISBN AND b2.Title = 'The Little Prince'
SELECT DISTINCT o.IdOrder FROM Orders o JOIN Books_Order bo1 ON o.IdOrder = bo1.IdOrder JOIN Book b1 ON bo1.ISBN = b1.ISBN AND b1.Title = 'Pride and Prejudice' JOIN Books_Order bo2 ON o.IdOrder = bo2.IdOrder JOIN Book b2 ON bo2.ISBN = b2.ISBN AND b2.Title = 'The Little Prince'
SELECT DISTINCT b1."ISBN" FROM "Books_Order" b1 JOIN "Orders" o1 ON b1."IdOrder" = o1."IdOrder" JOIN "Client" c1 ON o1."IdClient" = c1."IdClient" JOIN "Books_Order" b2 ON b1."ISBN" = b2."ISBN" JOIN "Orders" o2 ON b2."IdOrder" = o2."IdOrder" JOIN "Client" c2 ON o2."IdClient" = c2."IdClient" WHERE c1."Name" = 'Peter Doe' AND c2."Name" = 'James Smith'
SELECT DISTINCT b1."ISBN" FROM "Books_Order" b1 JOIN "Orders" o1 ON b1."IdOrder" = o1."IdOrder" JOIN "Client" c1 ON o1."IdClient" = c1."IdClient" WHERE c1."Name" = 'Peter Doe' AND EXISTS ( SELECT 1 FROM "Books_Order" b2 JOIN "Orders" o2 ON b2."IdOrder" = o2."IdOrder" JOIN "Client" c2 ON o2."IdClient" = c2."IdClient" WHERE b2."ISBN" = b1."ISBN" AND c2."Name" = 'James Smith' )
SELECT b.Title FROM Book b WHERE b.ISBN IN ( SELECT bo.ISBN FROM Books_Order bo JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name = 'Peter Doe' ) AND b.ISBN NOT IN ( SELECT bo.ISBN FROM Books_Order bo JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name = 'James Smith' )
SELECT DISTINCT b.Title FROM Book b WHERE b.ISBN IN ( SELECT bo.ISBN FROM Books_Order bo JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Client c1 ON o.IdClient = c1.IdClient WHERE c1.Name = 'Peter Doe' ) AND b.ISBN NOT IN ( SELECT bo.ISBN FROM Books_Order bo JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Client c2 ON o.IdClient = c2.IdClient WHERE c2.Name = 'James Smith' )
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT COUNT(*) AS total_books FROM book
SELECT Title FROM book ORDER BY Title ASC
SELECT Title FROM book ORDER BY Pages DESC
SELECT "Type", "Release" FROM "book"
SELECT Book_ID, MAX(Chapters) AS max_chapters, MIN(Chapters) AS min_chapters FROM book GROUP BY Book_ID
SELECT Title FROM book WHERE Type != 'Poet'
SELECT AVG(Rating) FROM review
SELECT b.Title, r.Rating FROM book b JOIN review r ON b.Book_ID = r.Book_ID
SELECT r.Rating FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Chapters = (SELECT MAX(Chapters) FROM book)
SELECT r.Rank FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Pages = (SELECT MIN(Pages) FROM book)
SELECT b.Title FROM book b JOIN review r ON b.Book_ID = r.Book_ID WHERE r.Rank = (SELECT MIN(Rank) FROM review)
SELECT AVG(r.Readers_in_Million) FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Type = 'Novel'
SELECT "Type", COUNT(*) AS "Number_of_Books" FROM "book" GROUP BY "Type"
SELECT "Type", COUNT(*) AS common_type_count FROM "book" GROUP BY "Type" ORDER BY common_type_count DESC LIMIT 1
SELECT DISTINCT "Type" FROM "book" WHERE "Book_ID" IN ( SELECT "Book_ID" FROM "book" GROUP BY "Book_ID" HAVING COUNT(*) >= 3 )
SELECT b.Title FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Rating ASC
SELECT b.Title, r.Readers_in_Million, b.Audio FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Readers_in_Million DESC
SELECT b.Book_ID FROM book b LEFT JOIN review r ON b.Book_ID = r.Book_ID WHERE r.Review_ID IS NULL
SELECT DISTINCT b."Type" FROM "book" b WHERE EXISTS ( SELECT 1 FROM "book" b2 WHERE b2."Type" = b."Type" AND b2."Chapters" > 75 ) AND EXISTS ( SELECT 1 FROM "book" b3 WHERE b3."Type" = b."Type" AND b3."Chapters" < 50 )
SELECT COUNT(DISTINCT "Type") FROM "book"
SELECT b.Title, b.Type FROM book b LEFT JOIN review r ON b.Book_ID = r.Book_ID WHERE r.Review_ID IS NULL
SELECT COUNT(DISTINCT "Customer_ID") FROM "customer"
SELECT COUNT(*) AS customer_count FROM customer
SELECT "Name" FROM "customer" ORDER BY "Level_of_Membership" ASC
SELECT "Name" FROM "customer" ORDER BY "Level_of_Membership" ASC
SELECT "Nationality", "Card_Credit" FROM "customer"
SELECT "customer"."Nationality", "customer"."Card_Credit" FROM "customer"
SELECT "Name" FROM "customer" WHERE "Nationality" IN ('England', 'Australia')
SELECT "Name" FROM "customer" WHERE "Nationality" IN ('England', 'Australia')
SELECT AVG("Card_Credit") FROM "customer" WHERE "Level_of_Membership" > 1
SELECT AVG("Card_Credit") FROM "customer" WHERE "Level_of_Membership" > 1
SELECT "Card_Credit" FROM "customer" WHERE "Level_of_Membership" = (SELECT MAX("Level_of_Membership") FROM "customer")
SELECT "Card_Credit" FROM "customer" WHERE "Level_of_Membership" = (SELECT MAX("Level_of_Membership") FROM "customer")
SELECT "Nationality", COUNT(*) AS "Number_of_customers" FROM "customer" GROUP BY "Nationality" ORDER BY "Number_of_customers" DESC
SELECT "Nationality", COUNT(*) AS "Number_of_Customers" FROM "customer" GROUP BY "Nationality" ORDER BY "Nationality"
SELECT "Nationality", COUNT(*) AS count FROM "customer" GROUP BY "Nationality" ORDER BY count DESC LIMIT 1
SELECT "Nationality" FROM "customer" GROUP BY "Nationality" ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT c.Nationality FROM customer c WHERE EXISTS ( SELECT 1 FROM customer c2 WHERE c2.Nationality = c.Nationality AND c2.Card_Credit < 50 ) AND EXISTS ( SELECT 1 FROM customer c3 WHERE c3.Nationality = c.Nationality AND c3.Card_Credit > 75 )
SELECT DISTINCT c.Nationality FROM customer c WHERE EXISTS ( SELECT 1 FROM customer c2 WHERE c2.Nationality = c.Nationality AND c2.Card_Credit > 50 ) AND EXISTS ( SELECT 1 FROM customer c3 WHERE c3.Nationality = c.Nationality AND c3.Card_Credit < 75 )
SELECT c.Name AS customer_name, co.Dish_Name AS dish_name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID
SELECT c.Name AS customer_name, co.Dish_Name AS dish_name FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID
SELECT c.Name AS customer_name, co.Dish_Name FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name AS customer_name, co.Dish_Name AS dish_name, co.Quantity FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name, SUM(co.Quantity) AS Total_Quantities FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name ORDER BY c.Name
SELECT c.Name, SUM(co.Quantity) AS Total_Quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name ORDER BY Total_Quantity DESC
SELECT c.Customer_ID, c.Name, SUM(co.Quantity) AS total_quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name HAVING SUM(co.Quantity) > 1
SELECT c.Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name HAVING SUM(co.Quantity) > 1
SELECT DISTINCT Manager FROM branch
SELECT DISTINCT Manager FROM branch
SELECT c.Name FROM customer c WHERE c.Customer_ID NOT IN ( SELECT DISTINCT Customer_ID FROM customer_order )
SELECT c.Name FROM customer c WHERE c.Customer_ID NOT IN ( SELECT DISTINCT Customer_ID FROM customer_order )
SELECT COUNT(*) FROM member
SELECT "Name" FROM "member" ORDER BY "Age" ASC
SELECT "Name", "Nationality" FROM "member"
SELECT "Name" FROM "member" WHERE "Nationality" != 'England'
SELECT "Name" FROM "member" WHERE "Age" IN (19, 20)
SELECT Name FROM member ORDER BY Age DESC LIMIT 1
SELECT "Nationality", COUNT(*) AS "Number_of_Members" FROM "member" GROUP BY "Nationality" ORDER BY "Number_of_Members" DESC
SELECT "Nationality", COUNT(*) AS count FROM "member" GROUP BY "Nationality" ORDER BY count DESC LIMIT 1
SELECT DISTINCT "Nationality" FROM "member" GROUP BY "Nationality" HAVING COUNT(*) >= 2
SELECT c.Club_Name AS Club_Name, m.Name AS Leader_Name FROM club c JOIN club_leader cl ON c.Club_ID = cl.Club_ID JOIN member m ON cl.Member_ID = m.Member_ID ORDER BY c.Club_Name
SELECT m.Name FROM club_leader cl JOIN member m ON cl.Member_ID = m.Member_ID JOIN club c ON cl.Club_ID = c.Club_ID WHERE c.Overall_Ranking > 100
SELECT m.Name FROM club_leader cl JOIN member m ON cl.Member_ID = m.Member_ID WHERE cl.Year_Join < '2018'
SELECT m.Name FROM club c JOIN club_leader cl ON c.Club_ID = cl.Club_ID JOIN member m ON cl.Member_ID = m.Member_ID WHERE c.Club_Name = 'Houston' AND c.Team_Leader = m.Name
SELECT m.Name FROM member m WHERE m.Member_ID NOT IN ( SELECT cl.Member_ID FROM club_leader cl )
SELECT DISTINCT m."Nationality" FROM "member" m WHERE m."Member_ID" IN ( SELECT cl."Member_ID" FROM "club_leader" cl JOIN "member" m2 ON cl."Member_ID" = m2."Member_ID" WHERE m2."Age" > 22 ) AND m."Member_ID" IN ( SELECT cl."Member_ID" FROM "club_leader" cl JOIN "member" m3 ON cl."Member_ID" = m3."Member_ID" WHERE m3."Age" < 19 )
SELECT AVG(m.Age) FROM club_leader cl JOIN member m ON cl.Member_ID = m.Member_ID
SELECT Club_Name FROM club WHERE Club_Name LIKE '%state%'
SELECT cs."Collection_Subset_Name" FROM "Collection_Subsets" cs JOIN "Collection_Subset_Members" csm ON cs."Collection_Subset_ID" = csm."Collection_Subset_ID" GROUP BY cs."Collection_Subset_Name"
SELECT "Collection_Subset_Name" FROM "Collection_Subsets"
SELECT csm."Collection_Subset_ID", cs."Collection_Subset_Name", cs."Collecrtion_Subset_Details" FROM "Collection_Subset_Members" csm JOIN "Collection_Subsets" cs ON csm."Collection_Subset_ID" = cs."Collection_Subset_ID" WHERE cs."Collection_Subset_Name" = 'Top collection'
SELECT c.Collection_Description FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Related_Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Top collection'
SELECT ds.Document_Subset_Name FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID GROUP BY ds.Document_Subset_Name
SELECT "Document_Subset_Name" FROM "Document_Subsets"
SELECT ds.Document_Subset_Details FROM Document_Subsets ds WHERE ds.Document_Subset_Name = 'Best for 2000'
SELECT ds."Document_Subset_ID", ds."Document_Subset_Name", ds."Document_Subset_Details" FROM "Document_Subsets" ds WHERE ds."Document_Subset_Name" = 'Best for 2000'
SELECT "Document_Object_ID" FROM "Document_Objects"
SELECT DISTINCT "Document_Object_ID" FROM "Document_Objects"
SELECT DISTINCT d1."Document_Object_ID" FROM "Document_Objects" d1 JOIN "Documents_in_Collections" dic ON d1."Document_Object_ID" = dic."Document_Object_ID" JOIN "Document_Objects" d2 ON d1."Parent_Document_Object_ID" = d2."Document_Object_ID" WHERE d1."Owner" = 'Marlin' AND d2."Document_Object_ID" IS NOT NULL
SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Owner" = 'Marlin'
SELECT Owner FROM Document_Objects WHERE Description = 'Braeden Collection'
SELECT DISTINCT Owner FROM Document_Objects WHERE Description = 'Braeden Collection'
SELECT DISTINCT o.Owner FROM Document_Objects o JOIN Document_Objects parent ON o.Parent_Document_Object_ID = parent.Document_Object_ID WHERE parent.Owner = 'Marlin'
SELECT DISTINCT d."Owner" FROM "Document_Objects" d WHERE d."Document_Object_ID" IN ( SELECT "Related_Document_Object_ID" FROM "Document_Subset_Members" WHERE "Document_Object_ID" IN ( SELECT "Document_Object_ID" FROM "Documents_in_Collections" WHERE "Document_Object_ID" IN ( SELECT "Document_Object_ID" FROM "Document_Objects" d2 WHERE d2."Owner" = 'Marlin' ) ) ) AND EXISTS ( SELECT 1 FROM "Document_Objects" parent WHERE parent."Document_Object_ID" = d."Parent_Document_Object_ID" )
SELECT DISTINCT Description FROM Document_Objects WHERE Document_Object_ID NOT IN ( SELECT Parent_Document_Object_ID FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL )
SELECT DISTINCT "Description" FROM "Document_Objects" WHERE "Document_Object_ID" IN ( SELECT "Parent_Document_Object_ID" FROM "Document_Objects" WHERE "Parent_Document_Object_ID" IS NOT NULL )
SELECT COUNT(DISTINCT "Document_Objects"."Document_Object_ID") FROM "Document_Objects" WHERE "Owner" = 'Marlin'
SELECT COUNT(*) AS document_count FROM Document_Objects WHERE Owner = 'Marlin'
SELECT DISTINCT "Document_Object_ID" FROM "Document_Objects" WHERE "Document_Object_ID" NOT IN ( SELECT "Parent_Document_Object_ID" FROM "Document_Objects" WHERE "Parent_Document_Object_ID" IS NOT NULL )
SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Document_Object_ID" NOT IN ( SELECT "Parent_Document_Object_ID" FROM "Document_Objects" WHERE "Parent_Document_Object_ID" IS NOT NULL )
SELECT d1.Document_Object_ID AS parent_document_id, COUNT(d2.Document_Object_ID) AS child_document_count FROM Document_Objects d1 LEFT JOIN Document_Objects d2 ON d1.Document_Object_ID = d2.Parent_Document_Object_ID GROUP BY d1.Document_Object_ID ORDER BY d1.Document_Object_ID
SELECT d1.Document_Object_ID AS parent_document_id, COUNT(d2.Document_Object_ID) AS child_document_count FROM Document_Objects d1 LEFT JOIN Document_Objects d2 ON d1.Document_Object_ID = d2.Parent_Document_Object_ID GROUP BY d1.Document_Object_ID HAVING COUNT(d2.Document_Object_ID) > 0 ORDER BY d1.Document_Object_ID
SELECT "Collection_Name" FROM "Collections"
SELECT DISTINCT "Collection_Name" FROM "Collections"
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT c.Parent_Collection_ID, p.Collection_Name FROM Collections c JOIN Collections p ON c.Parent_Collection_ID = p.Collection_ID WHERE c.Collection_Name = 'Nice'
SELECT c.Collection_Name FROM Collections c WHERE c.Collection_ID IN ( SELECT Related_Collection_ID FROM Collection_Subset_Members WHERE Collection_ID IN ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Nice' ) ) AND c.Collection_ID != ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Nice' )
SELECT c.Collection_Name FROM Collections c WHERE c.Collection_ID NOT IN ( SELECT DISTINCT Parent_Collection_ID FROM Collections WHERE Parent_Collection_ID IS NOT NULL )
SELECT c.Collection_Name FROM Collections c WHERE NOT EXISTS ( SELECT 1 FROM Collections parent WHERE parent.Parent_Collection_ID = c.Collection_ID )
SELECT DISTINCT "Parent_Document_Object_ID" AS "Document_ID" FROM "Document_Objects" WHERE "Document_Object_ID" IN ( SELECT "Parent_Document_Object_ID" FROM "Document_Objects" GROUP BY "Parent_Document_Object_ID" HAVING COUNT(*) > 1 )
SELECT DISTINCT parent_document_object_id AS document_id FROM Document_Objects WHERE Document_Object_ID IN ( SELECT related_document_object_id FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL GROUP BY related_document_object_id HAVING COUNT(*) > 1 )
SELECT COUNT(*) AS child_collection_count FROM Collections WHERE Parent_Collection_ID IN ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best' )
SELECT COUNT(*) AS child_collection_count FROM Collections WHERE Parent_Collection_ID IN ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best' )
SELECT DISTINCT d1."Document_Object_ID" FROM "Document_Objects" d1 JOIN "Document_Subset_Members" dsm ON d1."Document_Object_ID" = dsm."Related_Document_Object_ID" JOIN "Document_Objects" d2 ON dsm."Document_Object_ID" = d2."Document_Object_ID" WHERE d2."Owner" = 'Ransom' AND d1."Document_Object_ID" != d2."Document_Object_ID"
SELECT DISTINCT "Related_Document_Object_ID" FROM "Document_Subset_Members" WHERE "Document_Object_ID" IN ( SELECT "Document_Object_ID" FROM "Document_Objects" WHERE "Owner" = 'Ransom' )
SELECT csm.Collection_Subset_ID, cs.Collection_Subset_Name, COUNT(DISTINCT csm.Collection_ID) AS number_of_collections FROM Collection_Subset_Members csm JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID GROUP BY csm.Collection_Subset_ID, cs.Collection_Subset_Name ORDER BY csm.Collection_Subset_ID
SELECT csm.Collection_Subset_ID, cs.Collection_Subset_Name, COUNT(DISTINCT csm.Collection_ID) AS number_of_collections FROM Collection_Subset_Members csm JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID GROUP BY csm.Collection_Subset_ID, cs.Collection_Subset_Name ORDER BY csm.Collection_Subset_ID
SELECT d."Document_Object_ID" AS document_id, COUNT(CASE WHEN d."Document_Object_ID" = doc."Parent_Document_Object_ID" THEN 1 END) AS child_count FROM "Document_Objects" d LEFT JOIN "Document_Objects" doc ON d."Document_Object_ID" = doc."Parent_Document_Object_ID" GROUP BY d."Document_Object_ID" HAVING COUNT(CASE WHEN d."Document_Object_ID" = doc."Parent_Document_Object_ID" THEN 1 END) > 0 ORDER BY child_count DESC LIMIT 1
SELECT "Document_Object_ID", COUNT("Document_Object_ID") AS child_count FROM "Document_Objects" WHERE "Document_Object_ID" IN ( SELECT "Parent_Document_Object_ID" FROM "Document_Objects" WHERE "Parent_Document_Object_ID" IS NOT NULL ) GROUP BY "Document_Object_ID" ORDER BY "Document_Object_ID"
SELECT d1.Document_Object_ID, COUNT(d2.Document_Object_ID) AS related_documents_count FROM Document_Objects d1 LEFT JOIN Document_Subset_Members dsm ON d1.Document_Object_ID = dsm.Related_Document_Object_ID LEFT JOIN Document_Objects d2 ON dsm.Document_Object_ID = d2.Document_Object_ID GROUP BY d1.Document_Object_ID HAVING COUNT(d2.Document_Object_ID) = (SELECT MIN(related_documents_count) FROM ( SELECT COUNT(d2.Document_Object_ID) AS related_documents_count FROM Document_Objects d1 LEFT JOIN Document_Subset_Members dsm ON d1.Document_Object_ID = dsm.Related_Document_Object_ID LEFT JOIN Document_Objects d2 ON dsm.Document_Object_ID = d2.Document_Object_ID GROUP BY d1.Document_Object_ID ) AS subquery) ORDER BY d1.Document_Object_ID
SELECT Document_Object_ID FROM Document_Objects WHERE Document_Object_ID NOT IN ( SELECT DISTINCT Document_Object_ID FROM Documents_in_Collections ) ORDER BY Document_Object_ID LIMIT 1
SELECT d1.Document_Object_ID, COUNT(d2.Document_Object_ID) AS related_document_count FROM Document_Objects d1 JOIN Document_Subset_Members dsm ON d1.Document_Object_ID = dsm.Related_Document_Object_ID JOIN Document_Objects d2 ON dsm.Document_Object_ID = d2.Document_Object_ID WHERE d1.Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Subset_Members GROUP BY Document_Object_ID HAVING COUNT(*) BETWEEN 2 AND 4 ) GROUP BY d1.Document_Object_ID HAVING COUNT(d2.Document_Object_ID) BETWEEN 2 AND 4 ORDER BY d1.Document_Object_ID
SELECT d.Document_Object_ID, COUNT(DISTINCT r.Document_Object_ID) AS related_count FROM Document_Objects d JOIN Document_Subset_Members r ON d.Document_Object_ID = r.Related_Document_Object_ID GROUP BY d.Document_Object_ID HAVING COUNT(DISTINCT r.Document_Object_ID) BETWEEN 2 AND 4 ORDER BY d.Document_Object_ID
SELECT DISTINCT d1.Owner FROM Document_Objects d1 JOIN Documents_in_Collections dic1 ON d1.Document_Object_ID = dic1.Document_Object_ID JOIN Document_Objects d2 ON d2.Owner = 'Braeden' JOIN Documents_in_Collections dic2 ON d2.Document_Object_ID = dic2.Document_Object_ID WHERE EXISTS ( SELECT 1 FROM Document_Subset_Members dsm WHERE dsm.Document_Object_ID = d1.Document_Object_ID AND dsm.Related_Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Subset_Members WHERE Related_Document_Object_ID = d2.Document_Object_ID ) )
SELECT DISTINCT d1."Owner" FROM "Document_Objects" d1 JOIN "Documents_in_Collections" dic1 ON d1."Document_Object_ID" = dic1."Document_Object_ID" JOIN "Documents_in_Collections" dic2 ON dic1."Collection_ID" = dic2."Collection_ID" JOIN "Document_Objects" d2 ON dic2."Document_Object_ID" = d2."Document_Object_ID" WHERE d2."Owner" = 'Braeden'
SELECT ds.Document_Subset_Name FROM Document_Subset_Members dsm JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID WHERE do.Owner = 'Braeden' GROUP BY ds.Document_Subset_Name HAVING COUNT(*) = 1
SELECT DISTINCT ds.Document_Subset_Name FROM Document_Subsets ds JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Document_Objects do ON dsm.Related_Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Braeden'
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT d.Document_Object_ID) AS num_documents FROM Document_Subsets ds JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Document_Objects d ON dsm.Related_Document_Object_ID = d.Document_Object_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY ds.Document_Subset_ID
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT d.Document_Object_ID) AS number_of_documents FROM Document_Subsets ds LEFT JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID LEFT JOIN Document_Objects d ON dsm.Document_Object_ID = d.Document_Object_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY ds.Document_Subset_ID
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT dsm.Document_Object_ID) AS number_of_documents FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY number_of_documents DESC LIMIT 1
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT dsm.Related_Document_Object_ID) AS document_count FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY document_count DESC LIMIT 1
SELECT DISTINCT d."Document_Object_ID" FROM "Document_Subset_Members" dsm JOIN "Document_Subsets" ds ON dsm."Document_Subset_ID" = ds."Document_Subset_ID" JOIN "Document_Objects" do ON dsm."Document_Object_ID" = do."Document_Object_ID" WHERE ds."Document_Subset_Name" = 'Best for 2000'
SELECT DISTINCT d."Document_Object_ID" FROM "Document_Subset_Members" dsm JOIN "Document_Subsets" ds ON dsm."Document_Subset_ID" = ds."Document_Subset_ID" JOIN "Document_Objects" do ON dsm."Related_Document_Object_ID" = do."Document_Object_ID" WHERE ds."Document_Subset_Name" = 'Best for 2000'
SELECT ds."Document_Subset_Name", dsm."Document_Object_ID" AS "Document_ID" FROM "Document_Subset_Members" dsm JOIN "Document_Subsets" ds ON dsm."Document_Subset_ID" = ds."Document_Subset_ID" JOIN "Document_Objects" d ON dsm."Related_Document_Object_ID" = d."Document_Object_ID" WHERE dsm."Document_Object_ID" IN ( SELECT "Document_Object_ID" FROM "Document_Objects" ) ORDER BY dsm."Document_Object_ID", ds."Document_Subset_Name"
SELECT ds.Document_Subset_Name, d.Document_Object_ID, d.Description FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID JOIN Document_Objects d ON dsm.Document_Object_ID = d.Document_Object_ID ORDER BY d.Document_Object_ID, ds.Document_Subset_Name
SELECT c.Collection_Name FROM Documents_in_Collections dic JOIN Collections c ON dic.Collection_ID = c.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Ransom'
SELECT c.Collection_Name FROM Documents_in_Collections dic JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID JOIN Collections c ON dic.Collection_ID = c.Collection_ID WHERE do.Owner = 'Ransom'
SELECT d."Document_Object_ID", COUNT(dc."Collection_ID") AS collection_count FROM "Document_Objects" d JOIN "Documents_in_Collections" dic ON d."Document_Object_ID" = dic."Document_Object_ID" JOIN "Collections" c ON dic."Collection_ID" = c."Collection_ID" GROUP BY d."Document_Object_ID" ORDER BY d."Document_Object_ID"
SELECT d."Document_Object_ID", COUNT(DISTINCT c."Collection_ID") AS "Number_of_Collections" FROM "Document_Objects" d JOIN "Documents_in_Collections" dic ON d."Document_Object_ID" = dic."Document_Object_ID" JOIN "Collections" c ON dic."Collection_ID" = c."Collection_ID" GROUP BY d."Document_Object_ID" ORDER BY d."Document_Object_ID"
SELECT COUNT(DISTINCT d."Document_Object_ID") FROM "Documents_in_Collections" dic JOIN "Collections" c ON dic."Collection_ID" = c."Collection_ID" WHERE c."Collection_Name" = 'Best'
SELECT COUNT(DISTINCT d."Document_Object_ID") FROM "Documents_in_Collections" dic JOIN "Collections" c ON dic."Collection_ID" = c."Collection_ID" WHERE c."Collection_Name" = 'Best'
SELECT DISTINCT d."Document_Object_ID" FROM "Documents_in_Collections" dic JOIN "Collections" c ON dic."Collection_ID" = c."Collection_ID" JOIN "Document_Objects" d ON dic."Document_Object_ID" = d."Document_Object_ID" WHERE c."Collection_Name" = 'Best'
SELECT COUNT(DOCUMENT_OBJECT_ID) FROM DOCUMENTS_IN_COLLECTIONS JOIN COLLECTIONS ON DOCUMENTS_IN_COLLECTIONS.COLLECTION_ID = COLLECTIONS.COLLECTION_ID WHERE COLLECTIONS.COLLECTION_NAME = 'Best'
SELECT c.Collection_ID, c.Collection_Name, COUNT(d.Document_Object_ID) AS Number_of_Documents FROM Collections c JOIN Documents_in_Collections d ON c.Collection_ID = d.Collection_ID GROUP BY c.Collection_ID, c.Collection_Name ORDER BY Number_of_Documents DESC LIMIT 1
SELECT c.Collection_ID, c.Collection_Name, COUNT(d.Document_Object_ID) AS document_count FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID WHERE c.Collection_Name = 'Best' GROUP BY c.Collection_ID, c.Collection_Name ORDER BY document_count DESC LIMIT 1
SELECT DISTINCT d."Document_Object_ID" FROM "Document_Subsets" ds JOIN "Document_Subset_Members" dsm ON ds."Document_Subset_ID" = dsm."Document_Subset_ID" JOIN "Documents_in_Collections" dic ON dsm."Related_Document_Object_ID" = dic."Document_Object_ID" JOIN "Collections" c ON dic."Collection_ID" = c."Collection_ID" JOIN "Document_Objects" d ON dsm."Document_Object_ID" = d."Document_Object_ID" WHERE ds."Document_Subset_Name" = 'Best for 2000' AND c."Collection_Name" = 'Best'
SELECT DISTINCT doc.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Objects doc ON dsm.Document_Object_ID = doc.Document_Object_ID JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID WHERE ds.Document_Subset_Name = 'Best for 2000'
SELECT DISTINCT d."Document_Object_ID" FROM "Documents_in_Collections" dic JOIN "Documents" d ON dic."Document_Object_ID" = d."Document_Object_ID" JOIN "Collections" c ON dic."Collection_ID" = c."Collection_ID" LEFT JOIN "Document_Subset_Members" dsm ON d."Document_Object_ID" = dsm."Document_Object_ID" WHERE c."Collection_Name" = 'Best' AND dsm."Document_Subset_ID" IS NULL AND NOT EXISTS ( SELECT 1 FROM "Document_Subset_Members" dsm2 JOIN "Document_Subsets" ds ON dsm2."Document_Subset_ID" = ds."Document_Subset_ID" WHERE dsm2."Document_Object_ID" = d."Document_Object_ID" AND ds."Document_Subset_Name" = 'Best for 2000' )
SELECT DISTINCT d."Document_Object_ID" FROM "Documents_in_Collections" dic JOIN "Collections" c ON dic."Collection_ID" = c."Collection_ID" JOIN "Document_Objects" d ON dic."Document_Object_ID" = d."Document_Object_ID" WHERE c."Collection_Name" = 'Best' AND NOT EXISTS ( SELECT 1 FROM "Document_Subset_Members" dsm JOIN "Document_Subsets" ds ON dsm."Document_Subset_ID" = ds."Document_Subset_ID" WHERE dsm."Document_Object_ID" = d."Document_Object_ID" AND ds."Document_Subset_Name" = 'Best for 2000' )
SELECT DISTINCT d."Document_Object_ID" FROM "Document_Objects" d JOIN "Document_Subset_Members" dsm ON d."Document_Object_ID" = dsm."Related_Document_Object_ID" JOIN "Document_Subsets" ds ON dsm."Document_Subset_ID" = ds."Document_Subset_ID" WHERE ds."Document_Subset_Name" = 'Best for 2000' UNION SELECT doc."Document_Object_ID" FROM "Documents_in_Collections" doc JOIN "Collections" col ON doc."Collection_ID" = col."Collection_ID" WHERE col."Collection_Name" = 'Best'
SELECT DISTINCT doc.Document_Object_ID FROM Document_Objects doc WHERE doc.Document_Object_ID IN ( SELECT Related_Document_Object_ID FROM Document_Subset_Members JOIN Document_Subsets ON Document_Subset_ID = Document_Subsets.Document_Subset_ID WHERE Document_Subsets.Document_Subset_Name = 'Best for 2000' ) OR doc.Document_Object_ID IN ( SELECT Document_Object_ID FROM Documents_in_Collections JOIN Collections ON Collection_ID = Collections.Collection_ID WHERE Collections.Collection_Name = 'Best' )
SELECT c.Collection_Name FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Related_Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Best'
SELECT c.Collection_Name FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Related_Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Best'
SELECT COUNT(DISTINCT c.Collection_ID) FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Related_Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Best'
SELECT COUNT(DISTINCT c.Collection_ID) FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Related_Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Best'
SELECT cs."Collection_Subset_Name" FROM "Collection_Subset_Members" csm JOIN "Collections" c ON csm."Collection_ID" = c."Collection_ID" WHERE c."Collection_Name" = 'Best in' AND csm."Collection_Subset_ID" IN ( SELECT "Collection_Subset_ID" FROM "Collection_Subset_Members" WHERE "Collection_ID" = c."Collection_ID" )
SELECT cs."Collection_Subset_Name" FROM "Collection_Subset_Members" csm JOIN "Collections" c ON csm."Related_Collection_ID" = c."Collection_ID" JOIN "Collection_Subsets" cs ON csm."Collection_Subset_ID" = cs."Collection_Subset_ID" WHERE c."Collection_Name" = 'Best'
SELECT COUNT(*) FROM songs WHERE name LIKE '%Love%'
SELECT name FROM songs ORDER BY name ASC
SELECT s.name, s.language FROM songs s
SELECT MAX("voice_sound_quality") AS max_voice_quality, MIN("voice_sound_quality") AS min_voice_quality FROM "performance_score"
SELECT p.name, ps.voice_sound_quality, ps.rhythm_tempo, ps.stage_presence FROM performance_score ps JOIN participants p ON ps.participant_id = p.id WHERE p.name = 'Freeway'
SELECT s.id, s.language, s.original_artist FROM songs s WHERE s.name != 'Love'
SELECT s.name, s.original_artist FROM songs s WHERE s.english_translation = 'All the streets of love'
SELECT DISTINCT stage_presence FROM performance_score JOIN songs ON performance_score.songs_id = songs.id WHERE songs.language = 'English'
SELECT p.id, p.name FROM participants p WHERE p.id IN ( SELECT DISTINCT participant_id FROM performance_score GROUP BY participant_id HAVING COUNT(songs_id) >= 2 )
SELECT p.id, p.name, p.popularity, COUNT(ps.songs_id) AS song_count FROM participants p LEFT JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id, p.name, p.popularity ORDER BY song_count DESC
SELECT p.id, p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id WHERE ps.voice_sound_quality = 5 OR ps.rhythm_tempo = 5
SELECT p."voice_sound_quality" FROM "performance_score" JOIN "songs" ON "performance_score"."songs_id" = "songs"."id" WHERE "songs"."name" = 'The Balkan Girls' AND "songs"."language" = 'English'
SELECT s.id, s.name FROM songs s WHERE s.id IN ( SELECT p.songs_id FROM performance_score p GROUP BY p.songs_id ORDER BY COUNT(DISTINCT p.participant_id) DESC LIMIT 1 )
SELECT COUNT(*) FROM performance_score WHERE stage_presence < 7 OR stage_presence > 9
SELECT COUNT(s.id) AS unperformed_songs FROM songs s LEFT JOIN performance_score ps ON s.id = ps.songs_id WHERE ps.songs_id IS NULL
SELECT s.language, AVG(ps.rhythm_tempo) AS avg_rhythm_score FROM songs s JOIN performance_score ps ON s.id = ps.songs_id GROUP BY s.language
SELECT DISTINCT p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id JOIN songs s ON ps.songs_id = s.id WHERE s.language = 'English'
SELECT p.name, p.popularity FROM participants p WHERE EXISTS ( SELECT 1 FROM performance_score ps JOIN songs s ON ps.songs_id = s.id WHERE ps.participant_id = p.id AND s.language = 'Croatian' ) AND EXISTS ( SELECT 1 FROM performance_score ps2 JOIN songs s2 ON ps2.songs_id = s2.id WHERE ps2.participant_id = p.id AND s2.language = 'English' )
SELECT DISTINCT s.name FROM songs s WHERE s.name LIKE '%Is%'
SELECT s.original_artist FROM performance_score ps JOIN songs s ON ps.songs_id = s.id WHERE ps.rhythm_tempo > 5 ORDER BY MAX(ps.voice_sound_quality) DESC GROUP BY s.original_artist
SELECT COUNT(DISTINCT city_code) FROM City
SELECT COUNT(DISTINCT city_code) FROM City
SELECT DISTINCT state FROM City
SELECT DISTINCT state FROM City
SELECT COUNT(DISTINCT country) FROM City
SELECT COUNT(DISTINCT country) FROM City
SELECT c.city_code, c.city_name, c.state, c.country FROM City c
SELECT c.city_code, c.city_name, c.state, c.country FROM City c
SELECT latitude, longitude FROM City WHERE city_name = 'Baltimore'
SELECT latitude, longitude FROM City WHERE city_name = 'Baltimore'
SELECT c.city_name FROM City c WHERE c.state = 'PA'
SELECT city_name FROM City WHERE state = 'PA'
SELECT COUNT(*) FROM City WHERE country = 'Canada'
SELECT COUNT(*) FROM City WHERE country = 'Canada'
SELECT c.city_name, s.Fname || ' ' || s.LName AS student_name FROM City c JOIN Student s ON c.city_code = s.city_code WHERE c.country = 'USA' ORDER BY c.latitude ASC
SELECT city_name FROM City WHERE country = 'USA' ORDER BY latitude
SELECT state, COUNT(*) AS num_cities FROM City GROUP BY state ORDER BY state
SELECT state, COUNT(DISTINCT city_code) AS num_cities FROM City GROUP BY state ORDER BY state
SELECT country, COUNT(*) AS num_cities FROM City GROUP BY country ORDER BY country
SELECT country, COUNT(DISTINCT city_code) AS num_cities FROM City GROUP BY country ORDER BY country
SELECT state FROM City GROUP BY state HAVING COUNT(*) >= 2
SELECT DISTINCT state FROM City GROUP BY state HAVING COUNT(*) >= 2
SELECT state, COUNT(*) AS city_count FROM City GROUP BY state ORDER BY city_count DESC LIMIT 1
SELECT state, COUNT(*) as city_count FROM City GROUP BY state ORDER BY city_count DESC LIMIT 1
SELECT country, COUNT(*) as city_count FROM City GROUP BY country ORDER BY city_count ASC LIMIT 1
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country ORDER BY city_count ASC LIMIT 1
SELECT S.Fname, S.LName FROM Student S JOIN City C ON S.city_code = C.city_code WHERE C.state = 'MD'
SELECT LName || ', ' || Fname AS full_name FROM Student JOIN City ON Student.city_code = City.city_code WHERE City.state = 'MD'
SELECT COUNT(*) FROM Student WHERE city_code IN (SELECT city_code FROM City WHERE country = 'China')
SELECT COUNT(*) FROM Student WHERE city_code IN (SELECT city_code FROM City WHERE country = 'China')
SELECT S.Fname, S.Major FROM Student S JOIN City C ON S.city_code = C.city_code WHERE C.city_name = 'Baltimore'
SELECT Fname, Major FROM Student WHERE city_code = (SELECT city_code FROM City WHERE city_name = 'Baltimore')
SELECT c.country, COUNT(DISTINCT s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country ORDER BY student_count DESC
SELECT c.country, COUNT(DISTINCT s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country ORDER BY student_count DESC
SELECT c.city_code, COUNT(s.StuID) AS student_count FROM City c LEFT JOIN Student s ON c.city_code = s.city_code GROUP BY c.city_code ORDER BY c.city_code
SELECT c.city_code, c.city_name, COUNT(s.StuID) AS student_count FROM City c LEFT JOIN Student s ON c.city_code = s.city_code GROUP BY c.city_code, c.city_name ORDER BY student_count DESC
SELECT c.state, COUNT(*) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.state ORDER BY student_count DESC LIMIT 1
SELECT c.state FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.state ORDER BY COUNT(s.StuID) DESC LIMIT 1
SELECT c.country, COUNT(DISTINCT s.StuID) AS student_count FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.country ORDER BY student_count ASC LIMIT 1
SELECT c.country FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.country ORDER BY COUNT(s.StuID) ASC LIMIT 1
SELECT DISTINCT c.city_name FROM City c WHERE c.city_code IN ( SELECT DISTINCT city_code FROM Student GROUP BY city_code HAVING COUNT(*) >= 3 )
SELECT c.city_name FROM City c WHERE c.city_code IN ( SELECT DISTINCT city_code FROM Student GROUP BY city_code HAVING COUNT(*) >= 3 )
SELECT DISTINCT c.state FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.state HAVING COUNT(s.StuID) > 5
SELECT state FROM City WHERE city_code IN ( SELECT city_code FROM Student GROUP BY city_code HAVING COUNT(*) > 5 )
SELECT StuID FROM Student WHERE city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE Sex = 'F' AND city_code IN (SELECT city_code FROM City WHERE state = 'PA')
SELECT StuID FROM Student WHERE Sex = 'F' AND city_code IN ( SELECT city_code FROM City WHERE state = 'PA' )
SELECT StuID FROM Student WHERE Sex = 'M' AND city_code NOT IN ( SELECT city_code FROM City WHERE country = 'USA' )
SELECT StuID FROM Student WHERE Sex = 'M' AND city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT d.distance FROM Direct_distance d WHERE (d.city1_code = 'BAL' AND d.city2_code = 'CHI') OR (d.city1_code = 'CHI' AND d.city2_code = 'BAL')
SELECT d.distance FROM Direct_distance d WHERE (d.city1_code = 'BAL' AND d.city2_code = 'CHI') OR (d.city1_code = 'CHI' AND d.city2_code = 'BAL')
SELECT d.distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code AND c1.city_name = 'Boston' JOIN City c2 ON d.city2_code = c2.city_code AND c2.city_name = 'Newark'
SELECT d.distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code AND c1.city_name = 'Boston' JOIN City c2 ON d.city2_code = c2.city_code AND c2.city_name = 'Newark'
SELECT MIN(distance) AS min_distance, MAX(distance) AS max_distance, AVG(distance) AS avg_distance FROM Direct_distance
SELECT AVG(distance) AS average_distance, MIN(distance) AS minimum_distance, MAX(distance) AS maximum_distance FROM Direct_distance
SELECT city1_code, city2_code FROM Direct_distance ORDER BY distance DESC LIMIT 1
SELECT city1_code, city2_code FROM Direct_distance WHERE distance = (SELECT MAX(distance) FROM Direct_distance)
SELECT c1.city_code AS city1_code, c2.city_code AS city2_code FROM Direct_distance dd JOIN City c1 ON dd.city1_code = c1.city_code JOIN City c2 ON dd.city2_code = c2.city_code WHERE dd.distance > ( SELECT AVG(distance) FROM Direct_distance )
SELECT c.city_code FROM City c WHERE c.city_code IN ( SELECT city1_code FROM Direct_distance WHERE distance > (SELECT AVG(distance) FROM Direct_distance) ) OR c.city_code IN ( SELECT city2_code FROM Direct_distance WHERE distance > (SELECT AVG(distance) FROM Direct_distance) )
SELECT DISTINCT city1_code, city2_code FROM Direct_distance WHERE distance < 1000
SELECT DISTINCT city1_code FROM Direct_distance WHERE distance < 1000
SELECT SUM(d.distance) FROM Direct_distance d WHERE d.city1_code = 'BAL' OR d.city2_code = 'BAL'
SELECT SUM(d.distance) FROM Direct_distance d WHERE d.city1_code = 'BAL' OR d.city2_code = 'BAL'
SELECT AVG(d.distance) AS avg_distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_name = 'Boston' OR c2.city_name = 'Boston'
SELECT AVG(d.distance) AS avg_distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_name = 'Boston' OR c2.city_name = 'Boston'
SELECT c.city_name FROM City c JOIN Direct_distance dd ON c.city_code = dd.city1_code OR c.city_code = dd.city2_code WHERE dd.city1_code = (SELECT city_code FROM City WHERE city_name = 'Chicago') OR dd.city2_code = (SELECT city_code FROM City WHERE city_name = 'Chicago') ORDER BY dd.distance ASC LIMIT 1
SELECT c1.city_name FROM City c1 JOIN Direct_distance dd ON c1.city_code = dd.city1_code WHERE dd.city2_code = ( SELECT city_code FROM City WHERE city_name = 'Chicago' LIMIT 1 ) ORDER BY dd.distance ASC LIMIT 1
SELECT c1.city_name FROM City c1 JOIN Direct_distance dd ON c1.city_code = dd.city1_code WHERE dd.city2_code = ( SELECT city_code FROM City WHERE city_name = 'Boston' ) ORDER BY dd.distance DESC LIMIT 1
SELECT c.city_name FROM City c JOIN Direct_distance dd ON c.city_code = dd.city1_code WHERE dd.city2_code = ( SELECT city2_code FROM Direct_distance WHERE city1_code = ( SELECT city_code FROM City WHERE city_name = 'Boston' ) ORDER BY distance DESC LIMIT 1 )
SELECT c1.city_code AS city_code, SUM(d.distance) AS total_distance_to_other_cities FROM City c1 LEFT JOIN Direct_distance d ON c1.city_code = d.city1_code GROUP BY c1.city_code ORDER BY c1.city_code
SELECT c.city_code, c.city_name, SUM(dd.distance) AS total_distance FROM City c LEFT JOIN Direct_distance dd ON c.city_code = dd.city1_code GROUP BY c.city_code, c.city_name UNION SELECT c.city_code, c.city_name, SUM(dd.distance) AS total_distance FROM City c LEFT JOIN Direct_distance dd ON c.city_code = dd.city2_code GROUP BY c.city_code, c.city_name ORDER BY c.city_code
SELECT c1.city_name, AVG( CASE WHEN d.distance IS NOT NULL THEN d.distance ELSE 0 END ) AS avg_distance_to_other_cities FROM City c1 LEFT JOIN Direct_distance d ON c1.city_code = d.city1_code GROUP BY c1.city_name
SELECT c1.city_name AS city_name, AVG(d.distance) AS average_distance FROM City c1 LEFT JOIN Direct_distance d ON c1.city_code = d.city1_code GROUP BY c1.city_name
SELECT d.distance FROM Direct_distance d JOIN Student s1 ON d.city1_code = s1.city_code JOIN Student s2 ON d.city2_code = s2.city_code WHERE s1.Fname = 'Linda' AND s1.LName = 'Smith' AND s2.Fname = 'Tracy' AND s2.LName = 'Kim'
SELECT d.distance FROM Direct_distance d JOIN Student s1 ON d.city1_code = s1.city_code JOIN Student s2 ON d.city2_code = s2.city_code WHERE s1.LName = 'Smith' AND s1.Fname = 'Linda' AND s2.LName = 'Kim' AND s2.Fname = 'Tracy'
SELECT s.Fname, s.LName FROM Student s WHERE s.city_code IN ( SELECT d.city1_code FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code WHERE c2.city_name = 'Linda Smith' ORDER BY d.distance DESC LIMIT 1 ) ORDER BY s.Fname, s.LName LIMIT 1
SELECT s.Fname || ' ' || s.LName AS full_name FROM Student s WHERE s.Fname = 'Linda' AND s.LName = 'Smith' ORDER BY (SELECT d.distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_code = (SELECT city_code FROM Student WHERE StuID = s.StuID) AND c2.city_code = (SELECT city_code FROM Student WHERE Fname = 'Linda' AND LName = 'Smith') ) DESC LIMIT 1
SELECT c.state FROM Student s JOIN City c ON s.city_code = c.city_code WHERE s.Fname = 'Linda'
SELECT c.state FROM Student s JOIN City c ON s.city_code = c.city_code WHERE s.Fname = 'Linda'
SELECT s.sid, s.name, s.rating, s.age FROM Sailors s WHERE s.age > 30
SELECT s.sid, s.name, s.rating, s.age FROM Sailors s WHERE s.age > 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT Boats.bid, Boats.name, Boats.color FROM Boats JOIN Reserves ON Boats.bid = Reserves.bid WHERE Reserves.sid = 1
SELECT DISTINCT bid FROM Reserves WHERE sid = 1
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid = 102
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid = 102
SELECT DISTINCT bid FROM Reserves
SELECT DISTINCT bid FROM Reserves
SELECT name FROM Sailors WHERE name LIKE '%e%'
SELECT name FROM Sailors WHERE name LIKE '%e%'
SELECT sid FROM Sailors WHERE age > ALL (SELECT age FROM Sailors)
SELECT sid FROM Sailors WHERE age != (SELECT MIN(age) FROM Sailors)
SELECT DISTINCT s.name FROM Sailors s WHERE s.age > (SELECT MAX(s2.age) FROM Sailors s2 WHERE s2.rating > 7)
SELECT DISTINCT s1.name FROM Sailors s1 WHERE s1.age > ( SELECT s2.age FROM Sailors s2 JOIN Reserves r ON s2.sid = r.sid WHERE s2.rating > 7 GROUP BY s2.sid HAVING COUNT(DISTINCT r.bid) > 0 LIMIT 1 )
SELECT DISTINCT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid
SELECT DISTINCT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid GROUP BY s.sid, s.name HAVING COUNT(r.bid) >= 1
SELECT s.sid, s.name FROM Sailors s WHERE s.sid IN ( SELECT sid FROM Reserves GROUP BY sid HAVING COUNT(bid) > 1 )
SELECT DISTINCT s.name FROM Sailors s WHERE s.sid IN ( SELECT sid FROM Reserves GROUP BY sid HAVING COUNT(DISTINCT bid) >= 2 )
SELECT DISTINCT s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.sid, s.name FROM Sailors s WHERE s.sid IN ( SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue') )
SELECT s.sid, s.name FROM Sailors s WHERE s.sid IN ( SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue') )
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT s.sid, s.name FROM Sailors s WHERE s.sid NOT IN ( SELECT DISTINCT sid FROM Reserves )
SELECT s.sid, s.name FROM Sailors s WHERE s.sid NOT IN ( SELECT DISTINCT sid FROM Reserves )
SELECT sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT s.sid, s.name, s.rating, s.age FROM Sailors s WHERE s.sid NOT IN ( SELECT DISTINCT sid FROM Reserves )
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid = 103
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE r.bid = 103
SELECT s.name FROM Sailors s WHERE s.rating > (SELECT rating FROM Sailors WHERE name = 'Luis')
SELECT s.name FROM Sailors s WHERE s.rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT s.name FROM Sailors s WHERE s.rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT s.name FROM Sailors s WHERE s.rating > ALL ( SELECT rating FROM Sailors WHERE name = 'Luis' )
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE s.rating > 2
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE s.rating >= 3
SELECT name, age FROM Sailors ORDER BY age DESC LIMIT 1
SELECT name, age FROM Sailors ORDER BY age DESC LIMIT 1
SELECT COUNT(*) FROM Sailors
SELECT COUNT(*) FROM Sailors
SELECT AVG(age) FROM Sailors WHERE rating = 7
SELECT AVG(age) FROM Sailors WHERE rating = 7
SELECT COUNT(*) FROM Sailors WHERE name LIKE 'D%'
SELECT COUNT(*) FROM Sailors WHERE name LIKE 'D%'
SELECT AVG(rating) AS avg_rating, MAX(age) AS max_age FROM Sailors
SELECT AVG(rating) AS average_rating, MAX(age) AS largest_age FROM Sailors
SELECT bid, COUNT(*) AS number_of_reservations FROM Reserves GROUP BY bid
SELECT bid, COUNT(*) AS reservation_count FROM Reserves GROUP BY bid
SELECT bid, COUNT(*) AS reservation_count FROM Reserves WHERE bid > 50 GROUP BY bid
SELECT bid, COUNT(*) AS reservation_count FROM Reserves WHERE bid > 50 GROUP BY bid
SELECT bid, COUNT(*) AS reservation_count FROM Reserves GROUP BY bid HAVING COUNT(*) > 1
SELECT bid, COUNT(*) AS reservation_count FROM Reserves GROUP BY bid HAVING COUNT(*) > 1
SELECT bid, COUNT(*) AS reservation_count FROM Reserves WHERE sid > 1 GROUP BY bid
SELECT bid, COUNT(*) AS reservation_count FROM Reserves WHERE sid > 1 GROUP BY bid
SELECT rating, AVG(age) as average_age FROM Sailors WHERE sid IN (SELECT sid FROM Reserves WHERE bid IN (SELECT bid FROM Boats WHERE color = 'red')) GROUP BY rating
SELECT rating, AVG(age) AS average_age FROM Sailors WHERE sid IN ( SELECT sid FROM Reserves JOIN Boats ON Reserves.bid = Boats.bid WHERE Boats.color = 'red' ) GROUP BY rating
SELECT name, rating, age FROM Sailors ORDER BY rating DESC, age DESC
SELECT name, rating, age FROM Sailors ORDER BY rating DESC, age DESC
SELECT COUNT(*) FROM Boats
SELECT COUNT(*) FROM Boats
SELECT COUNT(*) FROM Boats WHERE color = 'red'
SELECT COUNT(*) FROM Boats WHERE color = 'red'
SELECT DISTINCT Boats.name FROM Boats JOIN Reserves ON Boats.bid = Reserves.bid JOIN Sailors ON Reserves.sid = Sailors.sid WHERE Sailors.age BETWEEN 20 AND 30
SELECT DISTINCT Boats.name FROM Boats JOIN Reserves ON Boats.bid = Reserves.bid JOIN Sailors ON Reserves.sid = Sailors.sid WHERE Sailors.age BETWEEN 20 AND 30
SELECT s.name FROM Sailors s WHERE s.rating > ( SELECT MAX(rating) FROM Sailors s2 JOIN Reserves r ON s2.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' )
SELECT s.name FROM Sailors s WHERE s.rating > ( SELECT MAX(rating) FROM Sailors s2 JOIN Reserves r ON s2.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' )
SELECT MAX(rating) FROM Sailors
SELECT MAX(rating) FROM Sailors
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.name = 'Melon'
SELECT DISTINCT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.name = 'Melon'
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT Model FROM headphone ORDER BY Price DESC LIMIT 1
SELECT "Model" FROM "headphone" ORDER BY "Price" DESC LIMIT 1
SELECT DISTINCT Model FROM headphone ORDER BY Model ASC
SELECT DISTINCT "Model" FROM "headphone" ORDER BY "Model" ASC
SELECT "Class", COUNT(*) AS count FROM "headphone" GROUP BY "Class" ORDER BY count DESC LIMIT 1
SELECT "Class", COUNT(*) AS headphone_count FROM "headphone" GROUP BY "Class" ORDER BY headphone_count DESC LIMIT 1
SELECT h."Class" FROM "headphone" h JOIN "stock" s ON h."Headphone_ID" = s."Headphone_ID" GROUP BY h."Class" HAVING COUNT(s."Store_ID") > 2
SELECT h."Class" FROM "headphone" h WHERE NOT EXISTS ( SELECT 1 FROM "stock" s JOIN "headphone" h2 ON s."Headphone_ID" = h2."Headphone_ID" WHERE h2."Class" = h."Class" GROUP BY h2."Class" HAVING COUNT(*) > 2 ) AND EXISTS ( SELECT 1 FROM "stock" s JOIN "headphone" h2 ON s."Headphone_ID" = h2."Headphone_ID" WHERE h2."Class" = h."Class" )
SELECT h.Class, COUNT(*) AS number_of_headphones FROM headphone h WHERE h.Price > 200 GROUP BY h.Class
SELECT "Class", COUNT(*) AS headphone_count FROM "headphone" WHERE "Price" > 200 GROUP BY "Class"
SELECT COUNT(DISTINCT "Earpads") FROM "headphone"
SELECT COUNT(DISTINCT "Earpads") FROM "headphone"
SELECT "Earpads", COUNT(*) AS usage_count FROM "stock" JOIN "headphone" ON "stock"."Headphone_ID" = "headphone"."Headphone_ID" GROUP BY "Earpads" ORDER BY usage_count DESC LIMIT 2
SELECT "Earpads", COUNT(*) AS total_headphones FROM "headphone" GROUP BY "Earpads" ORDER BY total_headphones DESC LIMIT 2
SELECT h.Model, h.Class, h.Construction FROM headphone h ORDER BY h.Price ASC LIMIT 1
SELECT "Model", "Class", "Construction" FROM "headphone" ORDER BY "Price" ASC LIMIT 1
SELECT "Construction", AVG("Price") AS avg_price FROM "headphone" GROUP BY "Construction"
SELECT Construction, AVG(Price) AS Average_Price FROM headphone GROUP BY Construction
SELECT DISTINCT h.Class FROM headphone h WHERE EXISTS ( SELECT 1 FROM headphone h2 WHERE h2.Class = h.Class AND h2.Earpads = 'Bowls' ) AND EXISTS ( SELECT 1 FROM headphone h3 WHERE h3.Class = h.Class AND h3.Earpads = 'Comfort Pads' )
SELECT DISTINCT h."Class" FROM "headphone" h WHERE h."Earpads" IN ('Bowls', 'Comfort Pads') GROUP BY h."Class" HAVING COUNT(DISTINCT CASE WHEN h."Earpads" = 'Bowls' THEN 1 END) > 0 AND COUNT(DISTINCT CASE WHEN h."Earpads" = 'Comfort Pads' THEN 1 END) > 0
SELECT h."Headphone_ID", h."Model" FROM "headphone" h WHERE h."Construction" != 'plastic' AND h."Earpads" NOT IN ( SELECT s."Headphone_ID" FROM "stock" s JOIN "headphone" h2 ON s."Headphone_ID" = h2."Headphone_ID" WHERE h2."Construction" = 'plastic' )
SELECT DISTINCT "Earpads" FROM "headphone" WHERE "Construction" != 'plastic'
SELECT "Model" FROM "headphone" WHERE "Price" < (SELECT AVG("Price") FROM "headphone")
SELECT h."Model" FROM "headphone" h WHERE h."Price" < (SELECT AVG("Price") FROM "headphone")
SELECT s.Name, s.Date_Opened FROM store s ORDER BY s.Date_Opened ASC
SELECT s.Name FROM store s ORDER BY s.Date_Opened
SELECT s.Name, s.Parking FROM store s WHERE s.Neighborhood = 'Tarzana'
SELECT s.Name, s.Parking FROM store s WHERE s.Neighborhood = 'Tarzana'
SELECT COUNT(DISTINCT Neighborhood) FROM store
SELECT COUNT(DISTINCT Neighborhood) FROM store
SELECT Neighborhood, COUNT(*) AS number_of_stores FROM store GROUP BY Neighborhood
SELECT s.Neighborhood, COUNT(DISTINCT s.Store_ID) AS number_of_stores FROM store s GROUP BY s.Neighborhood
SELECT s.Store_ID, st.Quantity, st.Store_ID AS store_id, st.Headphone_ID, h.Model, st.Quantity AS total_quantity FROM stock st JOIN store s ON st.Store_ID = s.Store_ID JOIN headphone h ON st.Headphone_ID = h.Headphone_ID GROUP BY st.Store_ID ORDER BY SUM(st.Quantity) DESC LIMIT 1
SELECT s.Name, SUM(st.Quantity) AS total_quantity FROM store s JOIN stock st ON s.Store_ID = st.Store_ID GROUP BY s.Name
SELECT s.Name FROM store s WHERE s.Store_ID NOT IN ( SELECT DISTINCT Store_ID FROM stock )
SELECT s.Name FROM store s WHERE s.Store_ID NOT IN ( SELECT DISTINCT Store_ID FROM stock WHERE Quantity > 0 )
SELECT h."Headphone_ID", h."Model" FROM "headphone" h WHERE h."Headphone_ID" NOT IN ( SELECT "Headphone_ID" FROM "stock" )
SELECT h."Headphone_ID", h."Model" FROM "headphone" h WHERE NOT EXISTS ( SELECT 1 FROM "stock" s WHERE s."Headphone_ID" = h."Headphone_ID" )
SELECT h.Model FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Model ORDER BY SUM(s.Quantity) DESC LIMIT 1
SELECT "headphone"."Model" FROM "headphone" JOIN "stock" ON "headphone"."Headphone_ID" = "stock"."Headphone_ID" GROUP BY "headphone"."Headphone_ID", "headphone"."Model" ORDER BY SUM("stock"."Quantity") DESC LIMIT 1
SELECT SUM(s.Quantity) FROM stock s JOIN store st ON s.Store_ID = st.Store_ID WHERE st.Name = 'Woodman'
SELECT SUM(s.Quantity) FROM stock s JOIN store st ON s.Store_ID = st.Store_ID WHERE st.Name = 'Woodman'
SELECT s.Neighborhood FROM store s WHERE s.Store_ID NOT IN ( SELECT DISTINCT stock.Store_ID FROM stock WHERE stock.Headphone_ID IS NOT NULL )
SELECT s.Neighborhood FROM store s WHERE s.Store_ID NOT IN ( SELECT DISTINCT stock.Store_ID FROM stock WHERE stock.Quantity > 0 )
SELECT COUNT(DISTINCT "Conference_ID") FROM "conference"
SELECT COUNT(DISTINCT "Conference_ID") FROM "conference"
SELECT DISTINCT "Conference_Name" FROM "conference"
SELECT DISTINCT "Conference_Name" FROM "conference"
SELECT "Conference_Name", "Year", "Location" FROM "conference"
SELECT "Conference_Name", "Year", "Location" FROM "conference"
SELECT "Conference_Name", COUNT(*) AS "Number_of_Times" FROM "conference" GROUP BY "Conference_Name" ORDER BY "Conference_Name"
SELECT "Conference_Name", COUNT(*) AS occurrence_count FROM "conference" GROUP BY "Conference_Name"
SELECT Year, COUNT(*) AS number_of_conferences FROM conference GROUP BY Year ORDER BY Year
SELECT COUNT(DISTINCT "Year") AS number_of_conference_years FROM "conference"
SELECT Year, COUNT(*) as conference_count FROM conference GROUP BY Year ORDER BY conference_count ASC LIMIT 1
SELECT Year, COUNT(*) AS conference_count FROM conference GROUP BY Year ORDER BY conference_count ASC LIMIT 1
SELECT Location FROM conference GROUP BY Location HAVING COUNT(*) >= 2
SELECT Location FROM conference GROUP BY Location HAVING COUNT(*) >= 2
SELECT Institution_Name, Location, Founded FROM institution
SELECT i.Institution_Name, i.Location, i.Founded FROM institution i
SELECT COUNT(*) FROM institution WHERE Founded BETWEEN 1850 AND 1900
SELECT COUNT(*) FROM institution WHERE Founded BETWEEN 1850 AND 1900
SELECT "Institution_Name", "Location" FROM "institution" ORDER BY "Founded" DESC LIMIT 1
SELECT Institution_Name, Location FROM institution ORDER BY Founded DESC LIMIT 1
SELECT i.Institution_Name, COUNT(s.staff_ID) AS number_of_staff FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800 GROUP BY i.Institution_Name
SELECT i.Institution_ID, s.name FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800
SELECT i.Institution_Name FROM institution i WHERE NOT EXISTS ( SELECT 1 FROM staff s WHERE s.Institution_ID = i.Institution_ID )
SELECT i.Institution_Name FROM institution i LEFT JOIN conference_participation cp ON i.Institution_ID = ( SELECT staff.Institution_ID FROM staff WHERE staff.staff_ID = cp.staff_ID ) WHERE cp.staff_ID IS NULL
SELECT s.name FROM staff s WHERE s.Age > (SELECT AVG(Age) FROM staff)
SELECT s.name FROM staff s WHERE s.Age > (SELECT AVG(Age) FROM staff)
SELECT MIN(Age) AS min_age, MAX(Age) AS max_age FROM staff WHERE Nationality = 'United States'
SELECT MIN(Age) AS min_age, MAX(Age) AS max_age FROM staff
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID WHERE s.Nationality = 'Canada'
SELECT DISTINCT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID WHERE s.Nationality = 'Canada'
SELECT s.name FROM staff s WHERE EXISTS ( SELECT 1 FROM conference_participation cp1 WHERE cp1.staff_ID = s.staff_ID AND cp1.role = 'speaker' ) AND EXISTS ( SELECT 1 FROM conference_participation cp2 WHERE cp2.staff_ID = s.staff_ID AND cp2.role = 'sponsor' )
SELECT s.name FROM staff s WHERE EXISTS ( SELECT 1 FROM conference_participation cp1 WHERE cp1.staff_ID = s.staff_ID AND cp1.role = 'speaker' ) AND EXISTS ( SELECT 1 FROM conference_participation cp2 WHERE cp2.staff_ID = s.staff_ID AND cp2.role = 'sponsor' )
SELECT DISTINCT s.name FROM staff s WHERE EXISTS ( SELECT 1 FROM conference_participation cp1 JOIN conference c ON cp1.Conference_ID = c.Conference_ID WHERE cp1.staff_ID = s.staff_ID AND c.Conference_Name = 'ACL' ) AND EXISTS ( SELECT 1 FROM conference_participation cp2 JOIN conference c ON cp2.Conference_ID = c.Conference_ID WHERE cp2.staff_ID = s.staff_ID AND c.Conference_Name = 'Naacl' )
SELECT s.name FROM staff s WHERE EXISTS ( SELECT 1 FROM conference_participation cp1 JOIN conference c ON cp1.Conference_ID = c.Conference_ID WHERE cp1.staff_ID = s.staff_ID AND c.Conference_Name = 'ACL' ) AND EXISTS ( SELECT 1 FROM conference_participation cp2 JOIN conference c ON cp2.Conference_ID = c.Conference_ID WHERE cp2.staff_ID = s.staff_ID AND c.Conference_Name = 'NACCL' )
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS number_of_participants FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name, c.Year ORDER BY c.Year, c.Conference_Name
SELECT c.Conference_ID, c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS number_of_participants FROM conference c LEFT JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name, c.Year ORDER BY c.Year, c.Conference_ID
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name ORDER BY COUNT(cp.staff_ID) DESC LIMIT 2
SELECT c.Conference_Name FROM conference_participation cp JOIN conference c ON cp.Conference_ID = c.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name ORDER BY COUNT(DISTINCT cp.staff_ID) DESC LIMIT 2
SELECT s.name, s.Nationality FROM staff s WHERE s.staff_ID NOT IN ( SELECT staff_ID FROM conference_participation WHERE Conference_ID IN ( SELECT Conference_ID FROM conference WHERE Conference_Name = 'ACL' ) )
SELECT s.name, s.Nationality FROM staff s WHERE s.staff_ID NOT IN ( SELECT staff_ID FROM conference_participation WHERE Conference_ID IN ( SELECT Conference_ID FROM conference WHERE Conference_Name = 'ACL' ) )
SELECT i.Institution_Name, i.Location FROM institution i WHERE i.Institution_ID NOT IN ( SELECT DISTINCT cp.staff_ID FROM conference_participation cp JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year = 2004 )
SELECT i.Institution_Name, i.Location FROM institution i WHERE Institution_ID NOT IN ( SELECT DISTINCT staff_ID FROM conference_participation WHERE Conference_ID IN ( SELECT Conference_ID FROM conference WHERE Year = 2004 ) )
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT pilot_name FROM PilotSkills WHERE age < (SELECT AVG(age) FROM PilotSkills) ORDER BY age ASC
SELECT pilot_name, age FROM PilotSkills WHERE age < (SELECT AVG(age) FROM PilotSkills) ORDER BY age ASC
SELECT pilot_name, plane_name, age FROM PilotSkills WHERE age < 30
SELECT "pilot_name", "plane_name", "age" FROM "PilotSkills" WHERE "age" < 30
SELECT "pilot_name" FROM "PilotSkills" WHERE "plane_name" = 'Piper Cub' AND "age" < 35
SELECT "pilot_name" FROM "PilotSkills" WHERE "age" < 35 AND "plane_name" = 'Piper Cub'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT COUNT(DISTINCT location) FROM Hangar WHERE plane_name IN (SELECT plane_name FROM PilotSkills)
SELECT COUNT(DISTINCT location) FROM Hangar
SELECT PilotSkills.plane_name FROM PilotSkills WHERE pilot_name = 'Jones' AND age = 32
SELECT "plane_name" FROM "PilotSkills" WHERE "pilot_name" = 'Jones' AND "age" = 32
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT COUNT(*) AS b52_count FROM PilotSkills WHERE plane_name = 'B-52 Bomber' AND age < 35
SELECT COUNT(DISTINCT p.pilot_name) FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age < 35 AND h.plane_name = 'B-52 Bomber'
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' ORDER BY age ASC LIMIT 1
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' ORDER BY age ASC LIMIT 1
SELECT plane_name FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT plane_name FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT plane_name FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) ASC LIMIT 1
SELECT plane_name FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(DISTINCT "pilot_name") FROM "PilotSkills" WHERE "plane_name" IN ( SELECT "plane_name" FROM "Hangar" WHERE "location" = 'Chicago' )
SELECT COUNT(DISTINCT pilot_name) FROM PilotSkills WHERE plane_name IN ( SELECT plane_name FROM Hangar WHERE location = 'Chicago' )
SELECT "plane_name" FROM "PilotSkills" WHERE "pilot_name" = 'Smith' AND "age" = 41
SELECT DISTINCT h.plane_name FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name WHERE ps.pilot_name = 'Smith' AND ps.age = 41
SELECT COUNT(DISTINCT plane_name) FROM PilotSkills
SELECT COUNT(DISTINCT plane_name) FROM PilotSkills
SELECT COUNT(DISTINCT "plane_name") FROM "PilotSkills" WHERE "pilot_name" = 'Smith'
SELECT COUNT(*) FROM PilotSkills WHERE pilot_name = 'Smith'
SELECT COUNT(DISTINCT p.plane_name) FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age > 40
SELECT COUNT(DISTINCT "plane_name") FROM "PilotSkills" WHERE "age" > 40
SELECT pilot_name, age FROM PilotSkills WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM PilotSkills WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM PilotSkills ORDER BY age DESC
SELECT pilot_name FROM PilotSkills ORDER BY age DESC
SELECT h.location FROM Hangar h ORDER BY h.plane_name
SELECT h.location, h.plane_name FROM Hangar h ORDER BY h.plane_name
SELECT DISTINCT plane_name FROM PilotSkills ORDER BY plane_name ASC
SELECT DISTINCT plane_name FROM PilotSkills ORDER BY plane_name ASC
SELECT COUNT(*) FROM PilotSkills WHERE age > 40 OR age < 30
SELECT COUNT(*) FROM PilotSkills WHERE age > 40 OR age < 30
SELECT pilot_name, age FROM PilotSkills WHERE (plane_name = 'Piper Cub' AND age > 35) OR (plane_name = 'F-14 Fighter' AND age < 30)
SELECT pilot_name, age FROM PilotSkills WHERE (plane_name = 'Piper Cub' AND age > 35) OR (plane_name = 'F-14 Fighter' AND age < 30)
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND pilot_name NOT IN ( SELECT pilot_name FROM PilotSkills WHERE plane_name = 'B-52 Bomber' )
SELECT "pilot_name" FROM "PilotSkills" WHERE "plane_name" = 'Piper Cub' AND "pilot_name" NOT IN ( SELECT "pilot_name" FROM "PilotSkills" WHERE "plane_name" = 'B-52 Bomber' )
SELECT DISTINCT p.pilot_name FROM PilotSkills p WHERE p.plane_name IN ('Piper Cub', 'B-52 Bomber')
SELECT DISTINCT a.pilot_name FROM PilotSkills a JOIN PilotSkills b ON a.pilot_name = b.pilot_name WHERE a.plane_name = 'Piper Cub' AND b.plane_name = 'B-52 Bomber'
SELECT AVG(age) AS average_age, MIN(age) AS smallest_age FROM PilotSkills
SELECT AVG(age) AS average_age, MIN(age) AS minimum_age FROM PilotSkills
SELECT DISTINCT a.pilot_name FROM PilotSkills a JOIN Hangar b ON a.plane_name = b.plane_name WHERE b.location IN ('Austin', 'Boston') GROUP BY a.pilot_name HAVING COUNT(DISTINCT b.location) = 2
SELECT DISTINCT "PilotSkills"."pilot_name" FROM "PilotSkills" JOIN "Hangar" ON "PilotSkills"."plane_name" = "Hangar"."plane_name" WHERE "Hangar"."location" IN ('Austin', 'Boston')
SELECT DISTINCT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'F-14 Fighter')
SELECT DISTINCT "pilot_name" FROM "PilotSkills" WHERE "plane_name" IN ('Piper Cub', 'F-14 Fighter')
SELECT AVG("age") AS average_age, "plane_name" FROM "PilotSkills" GROUP BY "plane_name"
SELECT plane_name, AVG(age) AS average_age FROM PilotSkills GROUP BY plane_name
SELECT COUNT(DISTINCT "plane_name") AS number_of_planes, "location" FROM "Hangar" GROUP BY "location"
SELECT plane_name, COUNT(*) AS entry_count FROM PilotSkills GROUP BY plane_name
SELECT ps.pilot_name, ps.age, h.plane_name FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name WHERE ps.age = ( SELECT MAX(age) FROM PilotSkills ps2 WHERE ps2.plane_name = h.plane_name ) ORDER BY h.plane_name
SELECT h.plane_name, MAX(ps.age) AS oldest_pilot_age, ( SELECT GROUP_CONCAT(ps.pilot_name, ', ') FROM PilotSkills ps WHERE ps.plane_name = h.plane_name AND ps.age = ( SELECT MAX(ps2.age) FROM PilotSkills ps2 WHERE ps2.plane_name = h.plane_name ) ) AS oldest_pilots FROM Hangar h LEFT JOIN PilotSkills ps ON h.plane_name = ps.plane_name GROUP BY h.plane_name ORDER BY h.plane_name
SELECT ps.pilot_name, ps.age, h.location FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name GROUP BY ps.plane_name HAVING ps.age = (SELECT MAX(age) FROM PilotSkills WHERE plane_name = ps.plane_name) ORDER BY h.location
SELECT h.plane_name, MAX(ps.age) AS oldest_pilot_age FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name GROUP BY h.plane_name ORDER BY h.plane_name
SELECT pilot_name, MAX(age) AS max_age FROM PilotSkills GROUP BY pilot_name
SELECT pilot_name, MAX(age) as max_age FROM PilotSkills GROUP BY pilot_name
SELECT h.location AS city, COUNT(DISTINCT ps.pilot_name) AS number_of_pilots, ROUND(AVG(ps.age), 2) AS average_age FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name GROUP BY h.location ORDER BY h.location
SELECT h.location AS hangar_location, COUNT(DISTINCT ps.pilot_name) AS number_of_pilots, ROUND(AVG(ps.age), 2) AS average_age FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name GROUP BY h.location ORDER BY h.location
SELECT COUNT(DISTINCT pilot_name) AS number_of_pilots FROM PilotSkills WHERE age < 35 GROUP BY plane_name HAVING AVG(age) < 35
SELECT h.plane_name, COUNT(ps.pilot_name) AS num_pilots FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name GROUP BY h.plane_name HAVING AVG(ps.age) < 35 ORDER BY h.plane_name
SELECT h.location FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name WHERE ps.age = (SELECT MIN(age) FROM PilotSkills)
SELECT h.location FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name WHERE ps.age = (SELECT MIN(age) FROM PilotSkills)
SELECT PilotSkills.pilot_name, PilotSkills.age FROM PilotSkills JOIN Hangar ON PilotSkills.plane_name = Hangar.plane_name WHERE Hangar.location = 'Austin'
SELECT PilotSkills.pilot_name, PilotSkills.age FROM PilotSkills JOIN Hangar ON PilotSkills.plane_name = Hangar.plane_name WHERE Hangar.location = 'Austin'
SELECT DISTINCT ps.pilot_name FROM PilotSkills ps WHERE ps.age > ( SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub' ) ORDER BY ps.pilot_name
SELECT ps.pilot_name FROM PilotSkills ps WHERE ps.age > ( SELECT MAX(age) FROM PilotSkills WHERE plane_name = 'Piper Cub' ) ORDER BY ps.pilot_name ASC
SELECT COUNT(*) AS number_of_pilots FROM PilotSkills WHERE age < (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT COUNT(*) AS num_pilots FROM PilotSkills WHERE age < (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT DISTINCT plane_name FROM PilotSkills WHERE plane_name LIKE '%Bomber%'
SELECT DISTINCT "plane_name" FROM "PilotSkills" WHERE "plane_name" LIKE '%Bomber%'
SELECT COUNT(DISTINCT ps1.pilot_name) AS number_of_pilots FROM PilotSkills ps1 WHERE EXISTS ( SELECT 1 FROM PilotSkills ps2 JOIN Hangar h ON ps2.plane_name = h.plane_name WHERE ps2.plane_name = 'Piper Cub' AND ps1.age > ps2.age )
SELECT COUNT(*) AS num_pilots FROM PilotSkills WHERE age > (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub')
SELECT Name FROM district ORDER BY Area_km DESC LIMIT 1
SELECT "Area_km", "Government_website" FROM "district" ORDER BY "Population" ASC LIMIT 1
SELECT d.Name, d.Population FROM district d WHERE d.Area_km > (SELECT AVG(Area_km) FROM district)
SELECT MAX(Area_km) AS biggest_area, AVG(Area_km) AS average_area FROM district
SELECT SUM(d.Population) FROM district d WHERE d.Area_km IN ( SELECT d2.Area_km FROM district d2 ORDER BY d2.Area_km DESC LIMIT 3 )
SELECT d.District_ID, d.Name, d.Government_website FROM district d ORDER BY d.Population DESC
SELECT d.Name FROM district d WHERE d.Government_website LIKE '%gov%'
SELECT "District_ID", "Name" FROM "district" WHERE "Population" > 4000 OR "Area_km" > 3000
SELECT s.Name AS "Spokesman_Name", s.Speach_title AS "Speech_Title" FROM spokesman s
SELECT AVG(spokesman.Points) AS avg_points, AVG(spokesman.Age) AS avg_age FROM spokesman WHERE spokesman.Rank_position = 1
SELECT s.Name, s.Points FROM spokesman s WHERE s.Age < 40
SELECT Name, Age FROM spokesman ORDER BY Age DESC LIMIT 1
SELECT s.Spokesman_ID, s.Name, s.Points FROM spokesman s WHERE s.Points < (SELECT AVG(Point) FROM spokesman)
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID, d.Name ORDER BY COUNT(sd.Spokesman_ID) DESC LIMIT 1
SELECT s.Name FROM spokesman s JOIN spokesman_district sd ON s.Spokesman_ID = sd.Spokesman_ID WHERE sd.Start_year < '2004'
SELECT d.Name AS district_name, COUNT(s.Spokesman_ID) AS number_of_spokesmen FROM district d LEFT JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID, d.Name ORDER BY d.Name
SELECT d.Name FROM district d WHERE EXISTS ( SELECT 1 FROM spokesman_district s1 JOIN spokesman sp1 ON s1.Spokesman_ID = sp1.Spokesman_ID WHERE s1.District_ID = d.District_ID AND sp1.Rank_position = 1 ) AND EXISTS ( SELECT 1 FROM spokesman_district s2 JOIN spokesman sp2 ON s2.Spokesman_ID = sp2.Spokesman_ID WHERE s2.District_ID = d.District_ID AND sp2.Rank_position = 2 )
SELECT d.Name FROM district d WHERE d.District_ID IN ( SELECT s.District_ID FROM spokesman_district s GROUP BY s.District_ID HAVING COUNT(s.Spokesman_ID) > 1 )
SELECT COUNT(d.District_ID) AS no_spokesmen_districts FROM district d LEFT JOIN spokesman_district s ON d.District_ID = s.District_ID WHERE s.Spokesman_ID IS NULL
SELECT s.Name FROM spokesman s WHERE s.Spokesman_ID NOT IN ( SELECT Spokesman_ID FROM spokesman_district )
SELECT SUM(d.Population) AS total_population, AVG(d.Population) AS average_population FROM district d WHERE EXISTS ( SELECT 1 FROM spokesman_district s WHERE s.District_ID = d.District_ID )
SELECT title FROM Sculptures ORDER BY year DESC LIMIT 1
SELECT title FROM Sculptures ORDER BY year DESC LIMIT 1
SELECT title, location FROM Paintings ORDER BY year ASC LIMIT 1
SELECT title, location FROM Paintings ORDER BY year ASC LIMIT 1
SELECT a.fname || ' ' || a.lname AS artist_name FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location = 'gallery 226'
SELECT a.fname || ' ' || a.lname AS artist_name, s.title FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location = 'gallery 226'
SELECT title, location FROM Paintings
SELECT title, location FROM Paintings
SELECT title, location FROM Sculptures
SELECT s.title AS sculpture_name, s.location FROM Sculptures s
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT "fname", "lname" FROM "Artists" WHERE "birthYear" > 1850
SELECT lname || ' ' || fname AS full_name FROM Artists WHERE birthYear > 1850
SELECT a.fname || ' ' || a.lname AS artist_name, s.year FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location != 'gallery 226'
SELECT a.fname || ' ' || a.lname AS artist_name, s.year AS date_created FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location != 'gallery 226'
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year < 1900
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year < 1900
SELECT DISTINCT a.birthYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year > 1920
SELECT DISTINCT a.birthYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year > 1920
SELECT lname, fname FROM Artists ORDER BY (deathYear - birthYear) DESC LIMIT 1
SELECT CONCAT(lname, ', ', fname) AS full_name FROM Artists ORDER BY (deathYear - birthYear) DESC LIMIT 1
SELECT MAX(birthYear) - MIN(COALESCE(deathYear, birthYear + 1)) AS shortest_life_age, artistID, lname, fname FROM Artists WHERE deathYear IS NOT NULL GROUP BY artistID, lname, fname ORDER BY shortest_life_age ASC LIMIT 1
SELECT fname || ' ' || lname AS artist_name, birthYear, deathYear, deathYear - birthYear AS age FROM Artists WHERE deathYear IS NOT NULL AND (deathYear - birthYear) = (SELECT MIN(deathYear - birthYear) FROM Artists WHERE deathYear IS NOT NULL)
SELECT Artists.fname, Artists.birthYear, Artists.deathYear, (Artists.deathYear - Artists.birthYear) AS age FROM Artists WHERE (deathYear - birthYear) = (SELECT MAX(deathYear - birthYear) FROM Artists)
SELECT fname, (MAX(deathYear) - MIN(birthYear)) AS age FROM Artists WHERE deathYear = (SELECT MAX(deathYear) FROM Artists)
SELECT COUNT(paintingID) FROM Paintings WHERE location = 'gallery 240'
SELECT COUNT(paintingID) FROM Paintings WHERE location = 'gallery 240'
SELECT COUNT(paintingID) FROM Paintings WHERE painterID IN ( SELECT artistID FROM Artists WHERE deathYear IS NOT NULL AND birthYear IS NOT NULL ORDER BY deathYear - birthYear DESC LIMIT 1 )
SELECT COUNT(p.paintingID) AS painting_count FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE a.artistID = ( SELECT artistID FROM Artists WHERE deathYear IS NOT NULL ORDER BY deathYear - birthYear DESC LIMIT 1 )
SELECT Artists.fname || ' ' || Artists.lname AS artist_name, Paintings.title, Paintings.year FROM Artists JOIN Paintings ON Artists.artistID = Paintings.painterID WHERE Artists.fname = 'Mary'
SELECT Artists.fname || ' ' || Artists.lname AS artist_name, Paintings.title, Paintings.year FROM Artists JOIN Paintings ON Artists.artistID = Paintings.painterID WHERE Artists.fname = 'Mary'
SELECT width_mm FROM Paintings WHERE painterID IN ( SELECT artistID FROM Artists WHERE birthYear < 1850 )
SELECT width_mm FROM Paintings WHERE painterID IN ( SELECT artistID FROM Artists WHERE birthYear < 1850 )
SELECT location, medium FROM Paintings JOIN Artists ON Paintings.painterID = Artists.artistID WHERE Artists.fname = 'Pablo'
SELECT location, medium FROM Paintings JOIN Artists ON Paintings.painterID = Artists.artistID WHERE Artists.fname = 'Pablo'
SELECT DISTINCT a.fname, a.lname FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID ) AND EXISTS ( SELECT 1 FROM Sculptures s WHERE s.sculptorID = a.artistID )
SELECT a.lname || ' ' || a.fname AS full_name FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID ) AND EXISTS ( SELECT 1 FROM Sculptures s WHERE s.sculptorID = a.artistID )
SELECT DISTINCT a.fname, a.lname FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID AND p.medium = 'oil' AND p.mediumOn LIKE '%painting%' ) AND EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID AND p.medium = 'lithographic' )
SELECT a.fname, a.lname FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID AND p.medium = 'oil' ) AND EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID AND p.medium = 'lithographic' )
SELECT a.birthYear FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.year = 1884 AND p.medium = 'canvas'
SELECT Artists.birthYear FROM Artists JOIN Paintings ON Artists.artistID = Paintings.painterID WHERE Paintings.year = 1884
SELECT DISTINCT fname FROM Artists WHERE artistID IN ( SELECT DISTINCT painterID FROM Paintings WHERE medium = 'oil' AND location = 'gallery 241' )
SELECT DISTINCT a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.location = 'gallery 241'
SELECT medium AS medium_type, COUNT(*) AS work_count FROM Paintings WHERE medium IS NOT NULL GROUP BY medium UNION SELECT medium AS medium_type, COUNT(*) AS work_count FROM Sculptures WHERE medium IS NOT NULL GROUP BY medium ORDER BY medium_type
SELECT CASE WHEN medium IS NOT NULL THEN medium ELSE 'Sculpture' -- Assuming sculptures don't have a medium column (based on schema) END AS medium, COUNT(*) AS work_count FROM ( SELECT medium FROM Paintings UNION ALL SELECT medium FROM Sculptures WHERE medium IS NOT NULL ) GROUP BY medium ORDER BY work_count DESC
SELECT medium, AVG(height_mm) AS average_height_mm FROM Paintings GROUP BY medium
SELECT medium, AVG(height_mm) AS average_height_mm FROM Paintings GROUP BY medium
SELECT DISTINCT location, COUNT(paintingID) AS painting_count FROM Paintings WHERE year < 1900 GROUP BY location ORDER BY location
SELECT COUNT(DISTINCT location) AS num_locations FROM Paintings WHERE year < 1900
SELECT title FROM Paintings WHERE year > 1910 AND medium = 'oil'
SELECT a.fname || ' ' || a.lname AS artist_name, p.title FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.medium = 'oil' AND p.year > 1910
SELECT DISTINCT painterID FROM Paintings WHERE medium = 'oil' AND location = 'gallery 240'
SELECT DISTINCT a.artistID FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.location = 'gallery 240'
SELECT DISTINCT p.title FROM Paintings p WHERE p.height_mm > ( SELECT MAX(height_mm) FROM Paintings WHERE medium = 'canvas' )
SELECT DISTINCT p.title FROM Paintings p WHERE p.height_mm > ( SELECT MAX(height_mm) FROM Paintings WHERE medium = 'canvas' )
SELECT DISTINCT p1.paintingID FROM Paintings p1 WHERE p1.year < ( SELECT MAX(p2.year) FROM Paintings p2 WHERE p2.location = 'gallery 240' )
SELECT DISTINCT p1.paintingID FROM Paintings p1 WHERE p1.location = '240' AND p1.year < ( SELECT MAX(p2.year) FROM Paintings p2 WHERE p2.location = '240' )
SELECT paintingID FROM Paintings ORDER BY year ASC LIMIT 1
SELECT paintingID FROM Paintings ORDER BY year ASC LIMIT 1
SELECT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.title LIKE '%female%' LIMIT 1
SELECT CONCAT(a.fname, ' ', a.lname) AS full_name FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.title LIKE '%female%'
SELECT DISTINCT title FROM Paintings ORDER BY title ASC
SELECT DISTINCT title FROM Paintings ORDER BY title ASC
SELECT DISTINCT title FROM Paintings ORDER BY width_mm - height_mm DESC
SELECT title FROM Paintings ORDER BY height_mm ASC
SELECT p.title AS painting_title, a.fname || ' ' || a.lname AS painter_name, s.title AS sculpture_title, a2.fname || ' ' || a2.lname AS sculptor_name FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.year BETWEEN 1900 AND 1950 UNION SELECT s.title AS sculpture_title, a2.fname || ' ' || a2.lname AS sculptor_name FROM Sculptures s JOIN Artists a2 ON s.sculptorID = a2.artistID WHERE s.year BETWEEN 1900 AND 1950 ORDER BY painting_title, sculpture_title
SELECT p.title AS painting_title, a.fname || ' ' || a.lname AS painter_name, s.title AS sculpture_title, a2.fname || ' ' || a2.lname AS sculptor_name FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.year BETWEEN 1900 AND 1950 UNION SELECT s.title AS sculpture_title, a2.fname || ' ' || a2.lname AS sculptor_name FROM Sculptures s JOIN Artists a2 ON s.sculptorID = a2.artistID WHERE s.year BETWEEN 1900 AND 1950 ORDER BY painting_title, sculpture_title
SELECT title FROM Paintings WHERE painterID = 222 UNION SELECT title FROM Sculptures WHERE sculptorID = 222
SELECT title FROM Paintings WHERE painterID = 222 UNION SELECT title FROM Sculptures WHERE sculptorID = 222
SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID ORDER BY COUNT(*) DESC LIMIT 1
SELECT artistID FROM Artists WHERE artistID IN ( SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID ORDER BY COUNT(*) DESC LIMIT 1 ) LIMIT 1
SELECT Artists.fname FROM Artists WHERE Artists.artistID IN ( SELECT Sculptures.sculptorID FROM Sculptures GROUP BY Sculptures.sculptorID ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT Artists.fname FROM Artists WHERE Artists.artistID IN ( SELECT Sculptor.sculptorID FROM Sculptures AS Sculptor GROUP BY Sculptor.sculptorID ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT p.title, a.fname || ' ' || a.lname AS artist_name FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.width_mm < 600 OR p.height_mm > 800
SELECT title FROM Paintings WHERE width_mm < 600 OR height_mm > 800
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT DISTINCT location FROM Paintings WHERE medium = 'on panel' OR medium = 'on canvas'
SELECT DISTINCT location FROM Paintings WHERE mediumOn IN ('on panels', 'on canvas')
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT AVG(height_mm) AS avg_height_mm, AVG(width_mm) AS avg_width_mm FROM Paintings WHERE medium = 'oil' AND location = 'gallery 241'
SELECT AVG(height_mm) AS avg_height_mm, AVG(width_mm) AS avg_width_mm FROM Paintings WHERE medium = 'oil' AND location = 'gallery 241'
SELECT paintingID, MAX(height_mm) FROM Paintings WHERE year < 1900
SELECT paintingID, height_mm FROM Paintings WHERE year < 1900 ORDER BY height_mm DESC LIMIT 1
SELECT year, MAX(height_mm) AS max_height_mm, MAX(width_mm) AS max_width_mm FROM Paintings GROUP BY year
SELECT year, MAX(height_mm) AS max_height_mm, MAX(width_mm) AS max_width_mm FROM Paintings GROUP BY year
SELECT a.lname || ', ' || a.fname AS painter_name, AVG(p.height_mm) AS avg_height_mm, AVG(p.width_mm) AS avg_width_mm FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.lname, a.fname ORDER BY a.lname, a.fname
SELECT a.lname || ', ' || a.fname AS painter_name, AVG(p.height_mm) AS avg_height_mm, AVG(p.width_mm) AS avg_width_mm FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.lname, a.fname ORDER BY a.lname, a.fname
SELECT Artists.fname, COUNT(Paintings.paintingID) AS num_paintings FROM Artists JOIN Paintings ON Artists.artistID = Paintings.painterID GROUP BY Artists.artistID, Artists.fname HAVING COUNT(Paintings.paintingID) >= 2
SELECT a.fname, COUNT(p.paintingID) AS total_paintings FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.fname HAVING COUNT(p.paintingID) >= 2 ORDER BY a.fname
SELECT a.artistID, a.deathYear FROM Artists a WHERE ( SELECT COUNT(*) FROM Paintings p WHERE p.painterID = a.artistID ) <= 3
SELECT a.artistID, a.lname, a.fname, a.deathYear FROM Artists a WHERE a.artistID IN ( SELECT painterID FROM Paintings GROUP BY painterID HAVING COUNT(paintingID) < 4 ) AND a.deathYear IS NOT NULL
SELECT MAX(deathYear) AS death_year FROM Artists WHERE artistID IN ( SELECT sculptorID FROM Sculptures GROUP BY sculptorID ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT Artists.deathYear FROM Artists WHERE Artists.artistID IN ( SELECT SculptorID FROM Sculptures GROUP BY SculptorID ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT p.paintingID, p.height_mm FROM Paintings p WHERE p.width_mm = (SELECT MAX(width_mm) FROM Paintings WHERE location = '240')
SELECT paintingID, height_mm FROM Paintings WHERE location = '240' ORDER BY width_mm DESC LIMIT 1
SELECT p1.paintingID FROM Paintings p1 WHERE p1.year < ALL ( SELECT p2.year FROM Paintings p2 WHERE p2.location = '240' )
SELECT p.paintingID FROM Paintings p WHERE p.location = '240' AND p.year < (SELECT MIN(year) FROM Paintings WHERE location = '240')
SELECT p1.paintingID FROM Paintings p1 WHERE p1.height_mm > ALL ( SELECT p2.height_mm FROM Paintings p2 WHERE p2.year > 1900 )
WITH longest_after_1900 AS ( SELECT MAX(height_mm) AS max_height FROM Paintings WHERE year > 1900 ) SELECT paintingID FROM Paintings WHERE height_mm > (SELECT max_height FROM longest_after_1900) AND year > 1900
SELECT a.artistID, a.lname, a.fname, COUNT(p.paintingID) AS painting_count FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' GROUP BY a.artistID, a.lname, a.fname ORDER BY painting_count DESC LIMIT 3
SELECT Artists.artistID, Artists.lname, Artists.fname, COUNT(Paintings.paintingID) AS painting_count FROM Artists JOIN Paintings ON Artists.artistID = Paintings.painterID WHERE Paintings.medium = 'oil' GROUP BY Artists.artistID, Artists.lname, Artists.fname ORDER BY painting_count DESC LIMIT 1
SELECT p.paintingID, p.location, p.title FROM Paintings p WHERE p.medium = 'oil' ORDER BY p.year
SELECT p.paintingID, p.title, p.location FROM Paintings p WHERE p.medium = 'oil' ORDER BY p.year ASC
SELECT year, location, title FROM Paintings WHERE height_mm > 1000 ORDER BY title
SELECT p.year, p.location, a.lname || ', ' || a.fname AS name FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.height_mm > 1000 ORDER BY p.title ASC
SELECT a.fname, a.lname FROM Artists a WHERE a.artistID IN ( SELECT DISTINCT painterID FROM Paintings ) AND a.artistID NOT IN ( SELECT DISTINCT sculptorID FROM Sculptures )
SELECT a.fname, a.lname FROM Artists a WHERE a.artistID NOT IN ( SELECT DISTINCT sculptorID FROM Sculptures ) AND EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID )
SELECT location FROM Paintings WHERE year < 1885 AND mediumOn != 'canvas' GROUP BY location HAVING COUNT(*) = (SELECT COUNT(*) FROM Paintings WHERE location = Paintings.location AND year < 1885)
SELECT location FROM Paintings WHERE year < 1885 AND mediumOn != 'canvas'
SELECT COUNT(*) FROM race
SELECT COUNT(*) AS race_count FROM race
SELECT r.Winning_driver, r.Winning_team FROM race r ORDER BY r.Winning_team ASC
SELECT r.Winning_driver, r.Winning_team FROM race r ORDER BY r.Winning_team ASC
SELECT r.Race_Name, d.Driver_Name FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE r.Pole_Position != 'Junior Strous' AND r.Winning_driver = d.Driver_Name
SELECT r.Race_Name, r.Winning_driver FROM race r WHERE r.Winning_driver != ( SELECT d.Driver_Name FROM driver d JOIN race r2 ON d.Driver_ID = r2.Driver_ID WHERE r2.Pole_Position = 'Junior Strous' AND r2.Race_Name = r.Race_Name )
SELECT d.Constructor FROM driver d ORDER BY d.Age ASC
SELECT DISTINCT Constructor FROM driver ORDER BY Age ASC
SELECT DISTINCT Entrant FROM driver WHERE Age >= 20
SELECT DISTINCT Entrant FROM driver WHERE Age >= 20
SELECT MIN(Age) AS min_age, MAX(Age) AS max_age FROM driver
SELECT MIN(Age) AS min_age, MAX(Age) AS max_age FROM driver
SELECT COUNT(DISTINCT "Engine") FROM "driver" WHERE "Age" > 30 OR "Age" < 20
SELECT COUNT(DISTINCT "Engine") AS engine_count FROM "driver" WHERE "Age" > 30 OR "Age" < 20
SELECT "Driver_Name" FROM "driver" ORDER BY "Driver_Name" DESC
SELECT "Driver_Name" FROM "driver" ORDER BY "Driver_Name" DESC
SELECT d.Driver_Name, r.Race_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID
SELECT d.Driver_Name, r.Race_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID
SELECT Driver_Name, COUNT(r.Road) AS race_count FROM driver d LEFT JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Driver_Name ORDER BY race_count DESC
SELECT Driver_ID, COUNT(*) AS race_count FROM race GROUP BY Driver_ID ORDER BY Driver_ID
SELECT d."Age" FROM "driver" d JOIN "race" r ON d."Driver_ID" = r."Driver_ID" GROUP BY d."Driver_ID", d."Age" ORDER BY COUNT(r."Road") DESC LIMIT 1
SELECT d.Age FROM driver d JOIN ( SELECT Driver_ID, COUNT(*) as race_count FROM race GROUP BY Driver_ID ORDER BY race_count DESC LIMIT 1 ) r ON d.Driver_ID = r.Driver_ID
SELECT d.Driver_Name, d.Age FROM driver d WHERE d.Driver_ID IN ( SELECT DISTINCT Driver_ID FROM race GROUP BY Driver_ID HAVING COUNT(*) >= 2 )
SELECT d.Driver_Name, d.Age FROM driver d WHERE d.Driver_ID IN ( SELECT Driver_ID FROM race GROUP BY Driver_ID HAVING COUNT(*) >= 2 )
SELECT DISTINCT r.Race_Name FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE d.Age >= 26
SELECT DISTINCT r.Race_Name FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE d.Age >= 26
SELECT "Driver_Name" FROM "driver" WHERE "Constructor" != 'Bugatti'
SELECT "Driver_Name" FROM "driver" WHERE "Constructor" != 'Bugatti'
SELECT Constructor, COUNT(*) AS driver_count FROM driver GROUP BY Constructor ORDER BY driver_count DESC
SELECT "Constructor", COUNT(*) AS "Number_of_Drivers" FROM "driver" GROUP BY "Constructor" ORDER BY "Constructor"
SELECT "Engine", COUNT(*) AS engine_count FROM "driver" GROUP BY "Engine" ORDER BY engine_count DESC LIMIT 1
SELECT Engine, COUNT(*) as count FROM driver GROUP BY Engine ORDER BY count DESC LIMIT 1
SELECT "Engine" FROM "driver" GROUP BY "Engine" HAVING COUNT(*) >= 2
SELECT "Engine" FROM "driver" GROUP BY "Engine" HAVING COUNT(*) >= 2
SELECT "Driver_Name" FROM "driver" WHERE "Driver_ID" NOT IN ( SELECT DISTINCT "Driver_ID" FROM "race" )
SELECT d.Driver_Name FROM driver d WHERE d.Driver_ID NOT IN (SELECT DISTINCT Driver_ID FROM race)
SELECT DISTINCT d.Constructor FROM driver d WHERE d.Driver_ID IN ( SELECT r.Driver_ID FROM race r JOIN driver dr ON r.Driver_ID = dr.Driver_ID WHERE dr.Age < 20 ) AND d.Driver_ID IN ( SELECT r.Driver_ID FROM race r JOIN driver dr ON r.Driver_ID = dr.Driver_ID WHERE dr.Age > 30 )
SELECT DISTINCT d.Constructor FROM driver d WHERE d.Driver_ID IN ( SELECT r.Driver_ID FROM race r JOIN driver dr ON r.Driver_ID = dr.Driver_ID WHERE dr.Age < 20 ) AND d.Driver_ID IN ( SELECT r.Driver_ID FROM race r JOIN driver dr ON r.Driver_ID = dr.Driver_ID WHERE dr.Age > 30 )
SELECT "Winning_team" FROM "race" GROUP BY "Winning_team" HAVING COUNT(*) > 1
SELECT "Winning_team" FROM "race" GROUP BY "Winning_team" HAVING COUNT(*) > 1
SELECT d1.Driver_Name FROM driver d1 WHERE d1.Driver_ID IN ( SELECT r.Driver_ID FROM race r WHERE r.Pole_Position = 'James Hinchcliffe' ) AND d1.Driver_ID IN ( SELECT r.Driver_ID FROM race r WHERE r.Pole_Position = 'Carl Skerlong' )
SELECT d1.Driver_Name FROM driver d1 WHERE d1.Driver_ID IN ( SELECT r.Driver_ID FROM race r WHERE r.Pole_Position = 'James Hinchcliffe' ) AND d1.Driver_ID IN ( SELECT r.Driver_ID FROM race r WHERE r.Pole_Position = 'Carl Skerlong' )
SELECT d.Driver_Name FROM driver d WHERE NOT EXISTS ( SELECT 1 FROM race r WHERE r.Pole_Position = 'James Hinchcliffe' AND r.Driver_ID = d.Driver_ID )
SELECT d.Driver_Name FROM driver d WHERE d.Driver_ID NOT IN ( SELECT r.Driver_ID FROM race r WHERE r.Pole_Position = 'James Hinchcliffe' )
SELECT COUNT(*) FROM languages
SELECT COUNT(*) AS language_count FROM languages
SELECT name FROM languages ORDER BY name ASC
SELECT name FROM languages ORDER BY name ASC
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id WHERE l.name LIKE '%ish'
SELECT DISTINCT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id WHERE l.name LIKE '%ish'
SELECT countries.name FROM countries ORDER BY countries.overall_score DESC
SELECT countries.name FROM countries ORDER BY countries.overall_score DESC
SELECT AVG("justice_score") FROM "countries"
SELECT AVG("justice_score") FROM "countries"
SELECT MIN(health_score) AS min_health_score, MAX(health_score) AS max_health_score FROM countries WHERE name != 'Norway'
SELECT MAX(health_score), MIN(health_score) FROM countries WHERE name != 'Norway'
SELECT COUNT(DISTINCT language_id) FROM official_languages
SELECT COUNT(DISTINCT language_id) FROM official_languages
SELECT countries.name FROM countries ORDER BY education_score DESC
SELECT countries.name FROM countries ORDER BY education_score DESC
SELECT name FROM countries ORDER BY politics_score DESC LIMIT 1
SELECT countries.name FROM countries ORDER BY countries.politics_score DESC LIMIT 1
SELECT c.name AS country_name, l.name AS language_name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id
SELECT c.name AS country_name, l.name AS language_name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id
SELECT l.name AS language, COUNT(DISTINCT o.country_id) AS country_count FROM languages l JOIN official_languages o ON l.id = o.language_id GROUP BY l.id, l.name ORDER BY country_count DESC
SELECT l.name AS language_name, COUNT(c.id) AS country_count FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.id, l.name ORDER BY country_count DESC
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name ORDER BY COUNT(DISTINCT ol.country_id) DESC LIMIT 1
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT l.name AS language_name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name HAVING COUNT(DISTINCT ol.country_id) >= 2
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name HAVING COUNT(DISTINCT ol.country_id) >= 2
SELECT AVG(countries.overall_score) FROM countries JOIN official_languages ON countries.id = official_languages.country_id JOIN languages ON official_languages.language_id = languages.id WHERE languages.name = 'English'
SELECT AVG(countries.overall_score) FROM countries JOIN official_languages ON countries.id = official_languages.country_id JOIN languages ON official_languages.language_id = languages.id WHERE languages.name = 'English'
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name ORDER BY COUNT(*) DESC LIMIT 3
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name ORDER BY COUNT(DISTINCT ol.country_id) DESC LIMIT 3
SELECT l.name AS language, AVG(c.overall_score) AS avg_overall_score FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.id, l.name ORDER BY avg_overall_score DESC
SELECT l.name AS language_name, AVG(c.overall_score) AS avg_overall_score FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.id, l.name ORDER BY avg_overall_score DESC
SELECT countries.name FROM countries JOIN official_languages ON countries.id = official_languages.country_id GROUP BY countries.id, countries.name ORDER BY COUNT(official_languages.language_id) DESC LIMIT 1
SELECT countries.id, countries.name, COUNT(official_languages.language_id) AS language_count FROM countries LEFT JOIN official_languages ON countries.id = official_languages.country_id GROUP BY countries.id, countries.name HAVING language_count > 0 ORDER BY language_count DESC LIMIT 1
SELECT l.name FROM languages l LEFT JOIN official_languages ol ON l.id = ol.language_id WHERE ol.language_id IS NULL
SELECT l.name FROM languages l LEFT JOIN official_languages ol ON l.id = ol.language_id WHERE ol.language_id IS NULL
SELECT c.name FROM countries c LEFT JOIN official_languages ol ON c.id = ol.country_id WHERE ol.country_id IS NULL
SELECT c.name FROM countries c LEFT JOIN official_languages ol ON c.id = ol.country_id WHERE ol.country_id IS NULL
SELECT DISTINCT l.name FROM languages l JOIN official_languages ol1 ON l.id = ol1.language_id JOIN countries c1 ON ol1.country_id = c1.id AND c1.overall_score > 95 JOIN official_languages ol2 ON l.id = ol2.language_id JOIN countries c2 ON ol2.country_id = c2.id AND c2.overall_score < 90
SELECT DISTINCT l.name FROM languages l WHERE l.id IN ( SELECT ol.language_id FROM official_languages ol JOIN countries c ON ol.country_id = c.id WHERE c.overall_score > 95 ) AND l.id IN ( SELECT ol.language_id FROM official_languages ol JOIN countries c ON ol.country_id = c.id WHERE c.overall_score < 90 )
SELECT DISTINCT country, town_city FROM Addresses ORDER BY country, town_city
SELECT a.country, a.town_city FROM Addresses a
SELECT c."county_state_province" AS state, COUNT(p."property_id") AS property_count FROM Properties p JOIN Addresses a ON p."property_address_id" = a."address_id" GROUP BY c."county_state_province" ORDER BY property_count DESC
SELECT p.property_id, a.county_state_province AS state_or_province FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id
SELECT f.feature_description FROM Features f WHERE f.feature_name = 'rooftop'
SELECT f.feature_description FROM Features f WHERE f.feature_name = 'rooftop'
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id ORDER BY COUNT(DISTINCT pf.property_id) DESC LIMIT 1
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id ORDER BY COUNT(pf.property_id) DESC LIMIT 1
SELECT MIN(room_count) AS min_rooms FROM Properties WHERE room_count IS NOT NULL
SELECT MIN(room_count) FROM Rooms
SELECT COUNT(DISTINCT p.property_id) FROM Properties p WHERE p.garage_yn = 'Y' OR p.parking_lots = '1'
SELECT COUNT(DISTINCT p.property_id) FROM Properties p WHERE p.garage_yn = 'Y' OR p.parking_lots = '1'
SELECT DISTINCT u.age_category_code, r.age_category_description FROM Users u JOIN Ref_Age_Categories r ON u.age_category_code = r.age_category_code WHERE u.other_user_details LIKE '%Mother%' OR u.first_name LIKE '%Mother%' OR u.last_name LIKE '%Mother%'
SELECT DISTINCT u.age_category_code, r.age_category_description FROM Users u JOIN Ref_Age_Categories r ON u.age_category_code = r.age_category_code WHERE u.first_name LIKE '%Mother%' OR u.middle_name LIKE '%Mother%' OR u.last_name LIKE '%Mother%' OR u.other_user_details LIKE '%Mother%'
SELECT u.first_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id GROUP BY u.user_id, u.first_name ORDER BY COUNT(p.property_id) DESC LIMIT 1
SELECT u.first_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id GROUP BY u.user_id, u.first_name ORDER BY COUNT(p.property_id) DESC LIMIT 1
SELECT AVG(Properties.room_count) FROM Properties JOIN Property_Features ON Properties.property_id = Property_Features.property_id JOIN Features ON Property_Features.feature_id = Features.feature_id WHERE Features.feature_name = 'Garden'
SELECT AVG(room_count) FROM Properties WHERE property_id IN ( SELECT property_id FROM Property_Features WHERE feature_id IN ( SELECT feature_id FROM Features WHERE feature_name = 'Garden' ) )
SELECT DISTINCT a.town_city FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id JOIN Addresses a ON p.property_address_id = a.address_id WHERE f.feature_name = 'Swimming Pool'
SELECT DISTINCT a.town_city FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id JOIN Addresses a ON p.property_address_id = a.address_id WHERE f.feature_name = 'Swimming Pool'
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price ASC LIMIT 1
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price ASC LIMIT 1
SELECT AVG(room_count) AS average_rooms FROM Properties WHERE room_count IS NOT NULL
SELECT AVG(room_count) AS average_room_count FROM Properties WHERE room_count IS NOT NULL
SELECT COUNT(DISTINCT "room_size") AS kinds_of_room_sizes FROM Rooms WHERE "room_size" IS NOT NULL
SELECT COUNT(DISTINCT room_size) FROM Rooms
SELECT u.user_id, us.search_string FROM Users u JOIN User_Searches us ON u.user_id = us.user_id WHERE us.user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) >= 2 ) ORDER BY u.user_id, us.search_seq
SELECT u.user_id, u.first_name, u.last_name, s.search_seq FROM Users u JOIN User_Searches s ON u.user_id = s.user_id GROUP BY u.user_id, u.first_name, u.last_name HAVING COUNT(s.search_seq) >= 2 ORDER BY u.user_id, s.search_seq
SELECT MAX(search_datetime) FROM User_Searches
SELECT MAX(search_datetime) FROM User_Searches
SELECT user_id, search_seq, search_datetime, search_string FROM User_Searches ORDER BY search_string DESC
SELECT s.search_string, s.search_datetime FROM User_Searches s ORDER BY s.search_string DESC
SELECT DISTINCT a.zip_postcode FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id WHERE p.owner_user_id NOT IN ( SELECT u.user_id FROM Users u JOIN ( SELECT owner_user_id, COUNT(*) as property_count FROM Properties GROUP BY owner_user_id HAVING COUNT(*) <= 2 ) cnt ON u.user_id = cnt.owner_user_id )
SELECT DISTINCT a.zip_postcode FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id WHERE p.owner_user_id NOT IN ( SELECT owner_user_id FROM Properties GROUP BY owner_user_id HAVING COUNT(*) <= 2 )
SELECT u.user_id, uc.user_category_description AS user_category FROM Users u JOIN User_Searches us ON u.user_id = us.user_id GROUP BY u.user_id, uc.user_category_description HAVING COUNT(us.search_seq) = 1 JOIN Ref_User_Categories uc ON u.user_category_code = uc.user_category_code
SELECT u.user_id, u.user_category_code FROM Users u WHERE u.user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) = 1 )
SELECT u.age_category_code, r.age_category_description FROM Users u JOIN Ref_Age_Categories r ON u.age_category_code = r.age_category_code WHERE u.user_id IN ( SELECT user_id FROM User_Searches ORDER BY search_datetime ASC LIMIT 1 )
SELECT u.age_category_code, Ref_Age_Categories.age_category_description FROM Users u JOIN Ref_Age_Categories ON u.age_category_code = Ref_Age_Categories.age_category_code JOIN User_Searches us ON u.user_id = us.user_id WHERE us.search_datetime = (SELECT MIN(search_datetime) FROM User_Searches)
SELECT u.login_name, u.first_name FROM Users u JOIN Ref_Age_Categories a ON u.age_category_code = a.age_category_code WHERE a.age_category_description LIKE '%senior%' ORDER BY u.first_name
SELECT u.login_name FROM Users u JOIN Ref_Age_Categories a ON u.age_category_code = a.age_category_code WHERE a.age_category_description LIKE '%senior%' ORDER BY u.first_name
SELECT COUNT(*) AS total_searches FROM User_Searches JOIN Users ON User_Searches.user_id = Users.user_id WHERE Users.is_buyer = 'Y'
SELECT COUNT(*) AS total_buyer_searches FROM User_Searches JOIN Users ON User_Searches.user_id = Users.user_id WHERE Users.is_buyer = 'Y'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT Users.first_name, Users.middle_name, Users.last_name, Users.login_name FROM Users WHERE Users.is_seller = '1'
SELECT u.first_name, u.middle_name, u.last_name, u.login_name FROM Users u WHERE u.is_seller = 'Y'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id JOIN Ref_Age_Categories ac ON u.age_category_code = ac.age_category_code WHERE ac.age_category_description = 'Senior Citizen'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id JOIN Ref_Age_Categories ac ON u.age_category_code = ac.age_category_code WHERE ac.age_category_description LIKE '%senior%'
SELECT COUNT(DISTINCT p.property_id) AS property_count FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id GROUP BY p.property_id HAVING COUNT(pf.feature_id) >= 2
SELECT COUNT(DISTINCT "property_id") FROM "Property_Features" GROUP BY "property_id" HAVING COUNT(*) >= 2
SELECT p.property_id, COUNT(pp.photo_seq) AS photo_count FROM Properties p LEFT JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY p.property_id ORDER BY p.property_id
SELECT property_id, COUNT(photo_seq) AS photo_count FROM Property_Photos GROUP BY property_id ORDER BY property_id
SELECT u.user_id, COUNT(DISTINCT pp.property_id) AS property_count, SUM(COUNT(pp2.photo_seq)) AS total_photos FROM Users u LEFT JOIN Properties p ON u.user_id = p.owner_user_id LEFT JOIN Property_Photos pp ON p.property_id = pp.property_id LEFT JOIN Property_Photos pp2 ON p.property_id = pp2.property_id GROUP BY u.user_id ORDER BY u.user_id
SELECT p.owner_user_id AS user_id, COUNT(DISTINCT pp.property_id) AS photo_count FROM Properties p JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY p.owner_user_id ORDER BY p.owner_user_id
SELECT SUM(price_max) FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id JOIN Ref_Age_Categories a ON u.age_category_code = a.age_category_code WHERE u.user_category_code IN ( SELECT user_category_code FROM Ref_User_Categories WHERE user_category_description LIKE '%single mother%' OR user_category_description LIKE '%student%' )
SELECT SUM(Properties.price_max) FROM Properties JOIN Users ON Properties.owner_user_id = Users.user_id JOIN Ref_Age_Categories ON Users.age_category_code = Ref_Age_Categories.age_category_code WHERE Users.user_category_code IN ( SELECT user_category_code FROM Ref_User_Categories WHERE user_category_description IN ('Single Mother', 'Student') )
SELECT uph.datestamp, p.property_name FROM User_Property_History uph JOIN Properties p ON uph.property_id = p.property_id ORDER BY uph.datestamp ASC
SELECT uph.datestamp, p.property_name FROM User_Property_History uph JOIN Properties p ON uph.property_id = p.property_id ORDER BY uph.datestamp ASC
SELECT rpt.property_type_code, rpt.property_type_description FROM Ref_Property_Types rpt WHERE rpt.property_type_code IN ( SELECT p.property_type_code FROM Properties p GROUP BY p.property_type_code ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT Ref_Property_Types.property_type_description FROM Ref_Property_Types WHERE property_type_code IN ( SELECT property_type_code FROM Properties GROUP BY property_type_code ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT Ref_Age_Categories.age_category_description FROM Ref_Age_Categories WHERE age_category_code = 'Over 60'
SELECT a.age_category_description FROM Ref_Age_Categories a WHERE a.age_category_code = 'Over 60'
SELECT room_size, COUNT(*) AS room_count FROM Rooms GROUP BY room_size ORDER BY room_count DESC
SELECT room_size, COUNT(*) AS room_count FROM Rooms GROUP BY room_size ORDER BY room_count DESC
SELECT country FROM Addresses JOIN Users ON Addresses.address_id = Users.user_address_id WHERE Users.first_name = 'Robbie'
SELECT country FROM Addresses WHERE address_id = (SELECT user_address_id FROM Users WHERE first_name = 'Robbie')
SELECT u.first_name, u.middle_name, u.last_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Addresses a ON p.property_address_id = a.address_id WHERE u.user_address_id = a.address_id
SELECT u.first_name || ' ' || u.middle_name || ' ' || u.last_name AS full_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id WHERE p.property_address_id = u.user_address_id
SELECT u.user_id, us.search_string FROM Users u LEFT JOIN User_Property_History uph ON u.user_id = uph.user_id WHERE uph.property_id IS NULL AND u.user_id IN ( SELECT DISTINCT user_id FROM Users WHERE user_id NOT IN ( SELECT DISTINCT owner_user_id FROM Properties ) ) AND EXISTS ( SELECT 1 FROM User_Searches us WHERE us.user_id = u.user_id )
SELECT u.user_id, us.search_string FROM Users u LEFT JOIN User_Property_History uph ON u.user_id = uph.user_id WHERE uph.property_id IS NULL AND EXISTS ( SELECT 1 FROM User_Searches us WHERE us.user_id = u.user_id )
SELECT u.user_id, u.last_name FROM Users u WHERE u.user_id IN ( SELECT user_id FROM Properties GROUP BY user_id HAVING COUNT(*) >= 2 ) AND u.user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) <= 2 )
SELECT u.user_id, u.last_name FROM Users u JOIN User_Property_History uph ON u.user_id = uph.user_id GROUP BY u.user_id, u.last_name HAVING COUNT(DISTINCT uph.property_id) >= 2 AND ( SELECT COUNT(*) FROM User_Searches us WHERE us.user_id = u.user_id ) <= 2
SELECT COUNT(*) FROM bike WHERE weight > 780
SELECT bike.product_name, bike.weight FROM bike ORDER BY bike.price ASC
SELECT heat, name, nation FROM cyclist
SELECT MIN(weight) AS min_weight, MAX(weight) AS max_weight FROM bike
SELECT AVG(price) FROM bike WHERE material = 'Carbon CC'
SELECT c.name, c.result FROM cyclist c WHERE c.nation != 'Russia'
SELECT DISTINCT b.id, b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id WHERE cob.purchase_year > 2015
SELECT b.id, b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id GROUP BY b.id, b.product_name HAVING COUNT(cob.cyclist_id) >= 4
SELECT c.id, c.name FROM cyclist c JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id GROUP BY c.id, c.name ORDER BY COUNT(cob.bike_id) DESC LIMIT 1
SELECT DISTINCT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id JOIN cyclist c ON cob.cyclist_id = c.id WHERE c.nation IN ('Russia', 'Great Britain')
SELECT COUNT(DISTINCT "heat") FROM "cyclist"
SELECT COUNT(c.id) AS cyclists_without_recent_bike FROM cyclist c WHERE c.id NOT IN ( SELECT cyclist_id FROM cyclists_own_bikes WHERE purchase_year > 2015 )
SELECT DISTINCT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id JOIN cyclist c ON cob.cyclist_id = c.id WHERE c.result < '00:04:21.558'
SELECT b.product_name, b.price FROM bike b JOIN cyclists_own_bikes cob1 ON b.id = cob1.bike_id JOIN cyclist c1 ON cob1.cyclist_id = c1.id AND c1.name = 'Bradley Wiggins' JOIN cyclists_own_bikes cob2 ON b.id = cob2.bike_id JOIN cyclist c2 ON cob2.cyclist_id = c2.id AND c2.name = 'Antonio Tauler'
SELECT c.name, c.nation, c.result FROM cyclist c WHERE c.id NOT IN ( SELECT cyclist_id FROM cyclists_own_bikes WHERE bike_id IN ( SELECT id FROM bike WHERE material = 'racing' ) )
SELECT b.product_name FROM bike b WHERE b.material LIKE '%fiber%'
SELECT c.id AS cyclist_id, COUNT(cob.bike_id) AS number_of_bikes FROM cyclist c JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id GROUP BY c.id ORDER BY c.id
SELECT goods.Flavor, goods.Price FROM goods WHERE goods.Food = 'cake' ORDER BY goods.Price DESC LIMIT 1
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'cake' ORDER BY g.Price DESC LIMIT 1
SELECT goods.Id, goods.Flavor, goods.Price FROM goods WHERE goods.Food = 'cookie' ORDER BY goods.Price ASC LIMIT 1
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'cookie' ORDER BY g.Price ASC LIMIT 1
SELECT DISTINCT "Item" FROM "items" WHERE "Item" IN (SELECT "Id" FROM "goods" WHERE "Flavor" = 'apple')
SELECT "Id" FROM "goods" WHERE "Flavor" = 'apple'
SELECT "Id" FROM "goods" WHERE "Price" < 3
SELECT "Id" FROM "goods" WHERE "Price" < 3
SELECT DISTINCT r.CustomerId FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'cake' AND g.Flavor = 'lemon'
SELECT DISTINCT r.CustomerId FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'lemon' AND g.Food = 'cake'
SELECT g.Food, COUNT(DISTINCT r.CustomerId) AS customer_count FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber GROUP BY g.Food ORDER BY g.Food
SELECT g.Food, COUNT(DISTINCT r.CustomerId) AS customer_count FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber GROUP BY g.Food ORDER BY customer_count DESC
SELECT DISTINCT r.CustomerId AS customer_id FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt WHERE i.Item IN ( SELECT Id FROM goods WHERE Food = 'bakery' ) GROUP BY r.CustomerId HAVING COUNT(i.Receipt) >= 15
SELECT DISTINCT r.CustomerId FROM receipts r GROUP BY r.CustomerId HAVING COUNT(r.ReceiptNumber) >= 15
SELECT DISTINCT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId WHERE r.ReceiptNumber IN ( SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'bakery' GROUP BY r.ReceiptNumber HAVING COUNT(*) > 10 )
SELECT DISTINCT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId WHERE r.ReceiptNumber IN ( SELECT r2.ReceiptNumber FROM receipts r2 JOIN items i ON r2.ReceiptNumber = i.Receipt WHERE i.Item IN ( SELECT g.Id FROM goods g WHERE g.Food = 'bakery' ) GROUP BY r2.ReceiptNumber HAVING COUNT(i.Receipt) > 10 )
SELECT COUNT(DISTINCT "Flavor") FROM "goods" WHERE "Food" = 'Cake'
SELECT COUNT(DISTINCT Flavor) AS cake_types FROM goods WHERE Food = 'cake'
SELECT DISTINCT Flavor FROM goods WHERE Food = 'Croissant'
SELECT DISTINCT g.Flavor FROM goods g WHERE g.Food = 'croissant'
SELECT DISTINCT i.Item FROM items i JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId = 15
SELECT DISTINCT i.Item FROM items i JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId = 15
SELECT g.Food, AVG(g.Price) AS average_price, MAX(g.Price) AS max_price, MIN(g.Price) AS min_price FROM goods g GROUP BY g.Food
SELECT Food, AVG(Price) AS average_price, MIN(Price) AS minimum_price, MAX(Price) AS maximum_price FROM goods GROUP BY Food
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt WHERE i.Item IN ( SELECT "Id" FROM goods WHERE "Flavor" = 'Cake' ) AND i.Item IN ( SELECT "Id" FROM goods WHERE "Flavor" = 'Cookie' )
SELECT r.ReceiptNumber FROM receipts r WHERE EXISTS ( SELECT 1 FROM items i1 JOIN goods g1 ON i1.Item = g1.Id WHERE i1.Receipt = r.ReceiptNumber AND g1.Food = 'cake' ) AND EXISTS ( SELECT 1 FROM items i2 JOIN goods g2 ON i2.Item = g2.Id WHERE i2.Receipt = r.ReceiptNumber AND g2.Food = 'cookie' )
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.CustomerId IN ( SELECT c.Id FROM customers c WHERE c.LastName = 'LOGAN' ) AND g.Food = 'Croissant'
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.CustomerId IN ( SELECT c.Id FROM customers c WHERE c.LastName = 'Logan' ) AND g.Food = 'croissant'
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price = (SELECT MAX(Price) FROM goods) LIMIT 1
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price = (SELECT MAX(Price) FROM goods WHERE Id IN (SELECT Item FROM items)) GROUP BY r.ReceiptNumber, r.Date HAVING COUNT(DISTINCT g.Id) = 1
SELECT i.Item, COUNT(*) AS count FROM items i JOIN goods g ON i.Item = g.Id GROUP BY i.Item ORDER BY count ASC LIMIT 1
SELECT i.Item, COUNT(*) AS purchase_count FROM items i JOIN goods g ON i.Item = g.Id GROUP BY i.Item ORDER BY purchase_count ASC LIMIT 1
SELECT "Food", COUNT(DISTINCT "Id") AS goods_count FROM "goods" GROUP BY "Food" ORDER BY "Food"
SELECT "Food", COUNT(*) AS "NumberOfGoods" FROM "goods" GROUP BY "Food" ORDER BY "Food"
SELECT "Food", AVG("Price") AS "AveragePrice" FROM "goods" GROUP BY "Food"
SELECT "Food", AVG("Price") AS average_price FROM "goods" GROUP BY "Food"
SELECT g.Id FROM goods g WHERE g.Flavor = 'Apricot' AND g.Price < 5
SELECT "Id" FROM "goods" WHERE "Flavor" = 'Apricot' AND "Price" < 5
SELECT g.Flavor FROM goods g WHERE g.Food = 'cake' AND g.Price > 10
SELECT DISTINCT g.Flavor FROM goods g WHERE g.Food = 'cake' AND g.Price > 10
SELECT DISTINCT g.Id, g.Price FROM goods g WHERE g.Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT g.Id, g.Price FROM goods g WHERE g.Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT g.Id FROM goods g WHERE g.Price < (SELECT MIN(Price) FROM goods WHERE Flavor = 'Tart')
SELECT DISTINCT g.Id FROM goods g WHERE g.Price < (SELECT MIN(Price) FROM goods WHERE Flavor = 'Tart')
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT DISTINCT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 15
SELECT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 15 AND EXISTS ( SELECT 1 FROM receipts r2 JOIN items i2 ON r2.ReceiptNumber = i2.Receipt WHERE r2.ReceiptNumber = r.ReceiptNumber AND r2.CustomerId IN ( SELECT DISTINCT CustomerId FROM receipts JOIN items ON receipts.ReceiptNumber = items.Receipt JOIN goods ON items.Item = goods.Id WHERE goods.Price > 15 ) )
SELECT DISTINCT Item FROM items WHERE Item LIKE '%APP'
SELECT "Id" FROM "goods" WHERE "Id" LIKE '%APP%'
SELECT g.Id, g.Price FROM goods g WHERE g.Id = '70'
SELECT goods.Id, goods.Price FROM goods WHERE Id = '70'
SELECT "LastName" FROM "customers" ORDER BY "LastName" ASC
SELECT DISTINCT "LastName" FROM "customers" ORDER BY "LastName" ASC
SELECT "Id" FROM "goods" ORDER BY "Id"
SELECT DISTINCT Item FROM items
SELECT r.ReceiptNumber FROM receipts r WHERE EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE i.Receipt = r.ReceiptNumber AND g.Flavor = 'apple' AND g.Food = 'pie' ) OR r.CustomerId = 12
SELECT DISTINCT r.ReceiptNumber FROM receipts r WHERE EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE i.Receipt = r.ReceiptNumber AND g.Flavor = 'apple' ) OR r.CustomerId = 12
WITH latest_date AS ( SELECT MAX(Date) AS max_date FROM receipts ) SELECT r.ReceiptNumber, r.Date FROM receipts r CROSS JOIN latest_date ld WHERE r.Date = ld.max_date
SELECT receipts.ReceiptNumber, receipts.Date FROM receipts ORDER BY receipts.Date DESC LIMIT 1
SELECT r.ReceiptNumber FROM receipts r WHERE r.Date = (SELECT MIN(Date) FROM receipts) OR EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE i.Receipt = r.ReceiptNumber AND g.Price > 10 )
SELECT DISTINCT r.ReceiptNumber FROM receipts r WHERE EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE i.Receipt = r.ReceiptNumber AND g.Price > 10 ) OR r.Date = (SELECT MIN(Date) FROM receipts)
SELECT g.Id FROM goods g WHERE g.Food IN ('Cookie', 'Cake') AND g.Price BETWEEN 3 AND 7
SELECT "Id" FROM "goods" WHERE "Food" IN ('Cookies', 'Cakes') AND "Price" BETWEEN 3 AND 7
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT c.FirstName || ' ' || c.LastName AS FullName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT AVG(g.Price) FROM goods g WHERE g.Flavor IN ('blackberry', 'blueberry')
SELECT AVG(g.Price) FROM goods g WHERE g.Flavor IN ('blackberry', 'blueberry')
SELECT MIN(Price) AS cheapest_price FROM goods WHERE Flavor = 'cheese'
SELECT g.Id, g.Flavor, g.Food, g.Price FROM goods g WHERE g.Flavor = 'cheese' ORDER BY g.Price ASC LIMIT 1
SELECT Flavor, MAX(Price) AS highest_price, MIN(Price) AS lowest_price, AVG(Price) AS average_price FROM goods GROUP BY Flavor ORDER BY Flavor
SELECT Flavor, MAX(Price) AS max_price, MIN(Price) AS min_price, AVG(Price) AS avg_price FROM goods GROUP BY Flavor ORDER BY Flavor
SELECT Food, MIN(Price) AS lowest_price, MAX(Price) AS highest_price FROM goods GROUP BY Food ORDER BY Food
SELECT Food, MIN(Price) AS min_price, MAX(Price) AS max_price FROM goods GROUP BY Food ORDER BY Food
SELECT Date, COUNT(*) AS receipt_count FROM receipts GROUP BY Date ORDER BY receipt_count DESC LIMIT 3
SELECT "Date", COUNT(*) AS receipt_count FROM receipts GROUP BY "Date" ORDER BY receipt_count DESC LIMIT 3
SELECT r.CustomerId, COUNT(r.ReceiptNumber) AS NumberOfReceipts FROM receipts r GROUP BY r.CustomerId ORDER BY NumberOfReceipts DESC LIMIT 1
SELECT r.CustomerId, COUNT(i.Receipt) AS purchases FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt GROUP BY r.CustomerId ORDER BY purchases DESC LIMIT 1
SELECT r.Date, COUNT(DISTINCT r.CustomerId) AS distinct_customers_count FROM receipts r GROUP BY r.Date ORDER BY r.Date
SELECT receipts.Date, COUNT(DISTINCT receipts.CustomerId) AS customer_count FROM receipts GROUP BY receipts.Date ORDER BY receipts.Date
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'Tart'
SELECT c.FirstName || ' ' || c.LastName AS FullName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'Tarts'
SELECT g.Id FROM goods g WHERE g.Food = 'Cookies' AND g.Price < (SELECT MIN(g2.Price) FROM goods g2 WHERE g2.Food = 'Croissant')
SELECT g.Id FROM goods g WHERE g.Food = 'cookie' AND g.Price < (SELECT MIN(g2.Price) FROM goods g2 WHERE g2.Food = 'croissant')
SELECT g.Id FROM goods g WHERE g.Food = 'Cake' AND g.Price >= ( SELECT AVG(Price) FROM goods WHERE Food = 'Tart' )
SELECT g.Id FROM goods g WHERE g.Food = 'Tart' GROUP BY g.Id HAVING AVG(g.Price) <= (SELECT AVG(Price) FROM goods WHERE Food = 'Cake')
SELECT "Id" FROM goods WHERE "Price" > (SELECT AVG("Price") * 2 FROM goods)
SELECT g.Id FROM goods g WHERE g.Price > 2 * ( SELECT AVG(Price) FROM goods )
SELECT g.Id, g.Flavor, g.Food FROM goods g ORDER BY g.Price DESC
SELECT goods.Id, goods.Flavor, goods.Food FROM goods ORDER BY goods.Price DESC
SELECT g.Id, g.Flavor FROM goods g JOIN items i ON g.Id = i.Item WHERE i.Item IN ( SELECT Item FROM items JOIN goods ON items.Item = goods.Id WHERE goods.Food = 'Cakes' ) ORDER BY g.Flavor
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'cake' ORDER BY g.Flavor
SELECT g.Id, g.Flavor, g.Food, g.Price FROM goods g WHERE g.Flavor = 'chocolate' AND g.Id IN ( SELECT i.Item FROM items i JOIN receipts r ON TRUE GROUP BY i.Item HAVING COUNT(i.Receipt) <= 10 )
SELECT g.Id, g.Flavor, g.Food, g.Price FROM goods g WHERE g.Flavor = 'chocolate' AND g.Id IN ( SELECT i.Item FROM items i JOIN receipts r ON TRUE GROUP BY i.Item HAVING COUNT(DISTINCT r.ReceiptNumber) <= 10 )
SELECT g.Flavor FROM goods g WHERE g.Food = 'Cake' AND g.Flavor NOT IN ( SELECT g2.Flavor FROM goods g2 WHERE g2.Food = 'Tart' )
SELECT g.Flavor FROM goods g WHERE g.Food = 'Cake' AND NOT EXISTS ( SELECT 1 FROM goods g2 WHERE g2.Flavor = g.Flavor AND g2.Food = 'Tart' )
SELECT g.Id, g.Flavor, g.Food, COUNT(i.Receipt) AS popularity FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id, g.Flavor, g.Food ORDER BY popularity DESC LIMIT 3
SELECT i.Item, COUNT(*) AS purchase_count FROM items i JOIN goods g ON i.Item = g.Id GROUP BY i.Item ORDER BY purchase_count DESC LIMIT 3
SELECT DISTINCT r.CustomerId FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.ReceiptNumber IN ( SELECT ReceiptNumber FROM receipts JOIN items ON receipts.ReceiptNumber = items.Receipt JOIN goods ON items.Item = goods.Id GROUP BY ReceiptNumber HAVING SUM(goods.Price) > 150 )
SELECT DISTINCT r.CustomerId FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.ReceiptNumber IN ( SELECT ReceiptNumber FROM receipts JOIN items ON receipts.ReceiptNumber = items.Receipt JOIN goods ON items.Item = goods.Id GROUP BY ReceiptNumber HAVING SUM(goods.Price) > 150 )
SELECT DISTINCT r.CustomerId AS customer_id FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY r.CustomerId, g.Id HAVING AVG(g.Price) > 5
SELECT DISTINCT r.CustomerId AS customer_id FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.CustomerId IN ( SELECT CustomerId FROM receipts JOIN items ON receipts.ReceiptNumber = items.Receipt JOIN goods ON items.Item = goods.Id GROUP BY CustomerId HAVING SUM(goods.Price) / COUNT(DISTINCT goods.Id) > 5 )
SELECT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.Date IN ( SELECT receipts.Date FROM receipts JOIN items ON receipts.ReceiptNumber = items.Receipt JOIN goods ON items.Item = goods.Id GROUP BY receipts.Date HAVING SUM(goods.Price) > 100 ) GROUP BY r.Date HAVING SUM(g.Price) > 100
SELECT DISTINCT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.Date IN ( SELECT r2.Date FROM receipts r2 JOIN items i2 ON r2.ReceiptNumber = i2.Receipt JOIN goods g2 ON i2.Item = g2.Id GROUP BY r2.Date HAVING SUM(g2.Price) > 100 )
SELECT COUNT(*) AS total_drivers FROM driver
SELECT COUNT(*) AS total_drivers FROM driver
SELECT Make, COUNT(*) AS num_drivers FROM driver WHERE Points > '150' GROUP BY Make
SELECT d.Make, COUNT(*) AS driver_count FROM driver d WHERE d.Points > '150' GROUP BY d.Make
SELECT d.Make, AVG(d.Age) AS average_age FROM driver d GROUP BY d.Make
SELECT d.Make, AVG(d.Age) AS average_age FROM driver d GROUP BY d.Make
SELECT AVG(Laps) FROM driver WHERE Age < 20
SELECT AVG(d.Laps) FROM driver d WHERE d.Age < 20
SELECT t.Manager, t.Sponsor, t.Car_Owner FROM team t ORDER BY t.Car_Owner
SELECT t.Team_ID, t.Manager, t.Sponsor, t.Car_Owner FROM team t ORDER BY t.Car_Owner
SELECT t.Make FROM team t GROUP BY t.Make HAVING COUNT(DISTINCT t.Team_ID) > 1
SELECT t.Make FROM team t GROUP BY t.Make HAVING COUNT(DISTINCT t.Team_ID) > 1
SELECT DISTINCT t.Make FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID WHERE t.Car_Owner = 'Buddy Arrington'
SELECT t.Make FROM team t WHERE t.Car_Owner = 'Buddy Arrington'
SELECT MAX("Points") AS max_points, MIN("Points") AS min_points FROM "driver"
SELECT MAX("Points") AS highest_points, MIN("Points") AS lowest_points FROM "driver"
SELECT COUNT(*) FROM driver WHERE Points < '150'
SELECT COUNT(*) FROM driver WHERE Points < '150'
SELECT "Driver" FROM "driver" ORDER BY "Age" ASC
SELECT "Driver", "Age" FROM "driver" ORDER BY "Age" ASC
SELECT d.Driver FROM driver d ORDER BY d.Points DESC
SELECT d.Driver_ID, d.Driver, d.Points FROM driver d ORDER BY d.Points DESC
SELECT d.Driver, c.Country FROM driver d JOIN country c ON d.Country = c.Country_Id
SELECT d.Driver, c.Country FROM driver d JOIN country c ON d.Country = c.Country_Id
SELECT MAX(d.Points) FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID JOIN country c ON d.Country = c.Country_Id WHERE c.Capital = 'Dublin'
SELECT MAX(d.Points) FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID JOIN country c ON d.Country = c.Country_Id WHERE c.Capital = 'Dublin'
SELECT AVG(d.Age) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c."Official_native_language" = 'English'
SELECT AVG(d.Age) FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c."Official_native_language" = 'English'
SELECT DISTINCT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country WHERE d.Points > 150
SELECT DISTINCT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country WHERE d.Points > '150'
SELECT c.Capital FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN country c ON d.Country = c.Country_Id WHERE d.Points = (SELECT MAX(Points) FROM driver)
SELECT c.Capital FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN country c ON d.Country = c.Country_Id WHERE d.Points = (SELECT MAX(Point) FROM driver)
SELECT Make, COUNT(*) AS Number_of_Drivers FROM driver GROUP BY Make ORDER BY Make
SELECT t.Make, COUNT(d.Driver_ID) AS driver_count FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Make ORDER BY t.Make
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make ORDER BY driver_count DESC LIMIT 1
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make ORDER BY driver_count DESC LIMIT 1
SELECT DISTINCT d.Make FROM driver d GROUP BY d.Make HAVING COUNT(*) >= 3
SELECT t.Make FROM team t WHERE t.Team_ID IN ( SELECT td.Team_ID FROM team_driver td JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY td.Team_ID HAVING COUNT(d.Driver_ID) >= 3 )
SELECT t.Team FROM team t LEFT JOIN team_driver td ON t.Team_ID = td.Team_ID WHERE td.Team_ID IS NULL
SELECT t.Team_ID, t.Team FROM team t LEFT JOIN team_driver td ON t.Team_ID = td.Team_ID WHERE td.Team_ID IS NULL
SELECT c.Country FROM country c WHERE EXISTS ( SELECT 1 FROM driver d1 JOIN team_driver td1 ON d1.Driver_ID = td1.Driver_ID WHERE d1.Make = 'Dodge' AND d1.Country = c.Country_Id ) AND EXISTS ( SELECT 1 FROM driver d2 JOIN team_driver td2 ON d2.Driver_ID = td2.Driver_ID WHERE d2.Make = 'Chevrolet' AND d2.Country = c.Country_Id )
SELECT c.Country FROM country c WHERE EXISTS ( SELECT 1 FROM driver d1 JOIN team_driver td1 ON d1.Driver_ID = td1.Driver_ID WHERE d1.Make = 'Dodge' AND d1.Country = c.Country_Id ) AND EXISTS ( SELECT 1 FROM driver d2 JOIN team_driver td2 ON d2.Driver_ID = td2.Driver_ID WHERE d2.Make = 'Chevrolet' AND d2.Country = c.Country_Id )
SELECT SUM(Points) AS total_points, AVG(CAST(Points AS REAL)) AS average_points FROM driver
SELECT SUM(Points) AS total_points, AVG(Points) AS average_points FROM driver
SELECT c.Country_Id, c.Country FROM country c WHERE NOT EXISTS ( SELECT 1 FROM driver d WHERE d.Country = c.Country_Id )
SELECT c.Country_Id, c.Country FROM country c LEFT JOIN team_driver td ON c.Country_Id NOT IN ( SELECT DISTINCT driver.Country FROM driver WHERE driver.Driver_ID IN ( SELECT Driver_ID FROM team_driver ) ) WHERE td.Driver_ID IS NULL
SELECT t.Manager, t.Sponsor FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID GROUP BY t.Team_ID ORDER BY COUNT(td.Driver_ID) DESC LIMIT 1
SELECT t.Manager, t.Sponsor FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID WHERE (SELECT COUNT(*) FROM team_driver td2 WHERE td2.Team_ID = t.Team_ID) = (SELECT MAX(count) FROM (SELECT COUNT(*) as count FROM team_driver GROUP BY Team_ID) as subquery)
SELECT t.Manager, t.Car_Owner FROM team t WHERE t.Team_ID IN ( SELECT td.Team_ID FROM team_driver td GROUP BY td.Team_ID HAVING COUNT(td.Driver_ID) >= 2 )
SELECT t.Manager, t.Car_Owner FROM team t WHERE t.Team_ID IN ( SELECT td.Team_ID FROM team_driver td GROUP BY td.Team_ID HAVING COUNT(td.Driver_ID) >= 2 )
SELECT COUNT(*) FROM institution
SELECT COUNT(*) FROM institution
SELECT Name FROM institution ORDER BY Name ASC
SELECT Name FROM institution ORDER BY Name ASC
SELECT Name FROM institution ORDER BY Founded ASC
SELECT Name FROM institution ORDER BY Founded ASC
SELECT DISTINCT City, Province FROM institution
SELECT City, Province FROM institution
SELECT MIN(Enrollment) AS min_enrollment, MAX(Enrollment) AS max_enrollment FROM institution
SELECT MAX(Enrollment), MIN(Enrollment) FROM institution
SELECT DISTINCT Affiliation FROM institution WHERE City != 'Vancouver'
SELECT DISTINCT i.Affiliation FROM institution i WHERE i.City != 'Vancouver'
SELECT Stadium, Capacity FROM institution ORDER BY Capacity DESC
SELECT Stadium FROM institution ORDER BY Capacity DESC
SELECT Stadium FROM institution WHERE Enrollment = (SELECT MAX(Enrollment) FROM institution)
SELECT Stadium FROM institution WHERE Enrollment = (SELECT MAX(Enrollment) FROM institution)
SELECT i.Name, c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT i.Name, c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT c.Nickname FROM Championship c JOIN institution i ON c.Institution_ID = i.Institution_ID WHERE i.Enrollment = (SELECT MIN(Enrollment) FROM institution)
SELECT c.Nickname FROM Championship c JOIN institution i ON c.Institution_ID = i.Institution_ID WHERE i.Enrollment = (SELECT MIN(Enrollment) FROM institution)
SELECT institution.Name FROM institution JOIN Championship ON institution.Institution_ID = Championship.Institution_ID ORDER BY Championship.Number_of_Championships DESC
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY c.Number_of_Championships DESC
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID WHERE c.Number_of_Championships >= 1
SELECT SUM("Number_of_Championships") FROM "Championship" JOIN "institution" ON "Championship"."Institution_ID" = "institution"."Institution_ID" WHERE "institution"."Affiliation" = 'public'
SELECT SUM("Number_of_Championships") FROM "Championship" WHERE "Institution_ID" IN ( SELECT "Institution_ID" FROM "institution" WHERE "Affiliation" = 'Public' )
SELECT "Affiliation", COUNT(*) AS "Number_of_Institutions" FROM "institution" GROUP BY "Affiliation" ORDER BY "Number_of_Institutions" DESC
SELECT "Affiliation", COUNT(*) AS "Number_of_Institutions" FROM "institution" GROUP BY "Affiliation" ORDER BY "Affiliation"
SELECT Affiliation, COUNT(*) AS count FROM institution GROUP BY Affiliation ORDER BY count DESC LIMIT 1
SELECT Affiliation, COUNT(*) AS common_type_count FROM institution GROUP BY Affiliation ORDER BY common_type_count DESC LIMIT 1
SELECT DISTINCT YEAR(Founded) AS Year FROM institution GROUP BY YEAR(Founded) HAVING COUNT(*) > 1
SELECT founded, COUNT(*) AS number_of_institutions FROM institution GROUP BY founded HAVING COUNT(*) > 1 ORDER BY founded
SELECT i.Name, c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY i.Capacity DESC
SELECT i.Name, c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY i.Capacity DESC
SELECT SUM("Enrollment") FROM "institution" WHERE "City" IN ('Vancouver', 'Calgary')
SELECT "Enrollment" FROM "institution" WHERE "City" IN ('Vancouver', 'Calgary')
SELECT DISTINCT Province FROM institution WHERE Institution_ID IN ( SELECT Institution_ID FROM institution WHERE Founded < 1920 ) AND Institution_ID IN ( SELECT Institution_ID FROM institution WHERE Founded > 1950 )
SELECT DISTINCT Province FROM institution WHERE Institution_ID IN ( SELECT Institution_ID FROM institution WHERE Founded < 1920 ) AND Institution_ID IN ( SELECT Institution_ID FROM institution WHERE Founded > 1950 )
SELECT COUNT(DISTINCT Province) FROM institution
SELECT COUNT(DISTINCT Province) FROM institution
SELECT Code, Location, Capacity FROM Warehouses
SELECT Code, Location, Capacity FROM Warehouses
SELECT DISTINCT B.Contents FROM Boxes B JOIN Warehouses W ON B.Warehouse = W.Code WHERE W.Location = 'New York'
SELECT DISTINCT B.Contents FROM Boxes B JOIN Warehouses W ON B.Warehouse = W.Code WHERE W.Location = 'New York'
SELECT Contents FROM Boxes WHERE Value > 150
SELECT Contents FROM Boxes WHERE Value > 150
SELECT Warehouses.Code, AVG(Boxes.Value) AS average_value FROM Warehouses LEFT JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT Warehouses.Code, AVG(Boxes.Value) AS average_value FROM Warehouses LEFT JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT AVG(Value) AS average_value, SUM(Value) AS total_value FROM Boxes
SELECT AVG(Value) AS average_value, SUM(Value) AS total_value FROM Boxes
SELECT AVG(Capacity) AS average_capacity, SUM(Capacity) AS total_capacity FROM Warehouses
SELECT SUM(Capacity) AS total_capacity, AVG(Capacity) AS average_capacity FROM Warehouses
SELECT Contents, AVG(Value) AS average_value, MAX(Value) AS maximum_value FROM Boxes GROUP BY Contents
SELECT Contents, AVG(Value) AS average_value, MAX(Value) AS maximum_value FROM Boxes GROUP BY Contents
SELECT Contents, SUM(Value) AS TotalValue FROM Boxes GROUP BY Contents ORDER BY TotalValue DESC LIMIT 1
SELECT Contents FROM Boxes WHERE Value = (SELECT MAX(Value) FROM Boxes)
SELECT AVG("Value") FROM "Boxes"
SELECT AVG("Value") FROM "Boxes"
SELECT DISTINCT Contents FROM Boxes
SELECT DISTINCT "Contents" FROM "Boxes"
SELECT COUNT(DISTINCT Contents) FROM Boxes
SELECT COUNT(DISTINCT "Contents") FROM "Boxes"
SELECT DISTINCT Location FROM Warehouses
SELECT DISTINCT Location FROM Warehouses
SELECT "Code" FROM "Boxes" WHERE "Warehouse" IN ( SELECT "Code" FROM "Warehouses" WHERE "Location" IN ('Chicago', 'New York') )
SELECT DISTINCT B.Code FROM Boxes B JOIN Warehouses W ON B.Warehouse = W.Code WHERE W.Location IN ('Chicago', 'New York')
SELECT SUM(b."Value") FROM "Boxes" b JOIN "Warehouses" w ON b."Warehouse" = w."Code" WHERE w."Location" IN ('Chicago', 'New York')
SELECT SUM(Boxes.Value) FROM Boxes WHERE Warehouse IN ( SELECT Code FROM Warehouses WHERE Location IN ('Chicago', 'New York') )
SELECT DISTINCT B.Contents FROM Boxes B JOIN Warehouses W ON B.Warehouse = W.Code WHERE W.Location IN ('Chicago', 'New York')
SELECT b1.Contents FROM Boxes b1 JOIN Boxes b2 ON b1.Contents = b2.Contents JOIN Warehouses w1 ON b1.Warehouse = w1.Code AND w1.Location = 'Chicago' JOIN Warehouses w2 ON b2.Warehouse = w2.Code AND w2.Location = 'New York' WHERE b1.Code != b2.Code
SELECT DISTINCT B.Contents FROM Boxes B WHERE B.Warehouse NOT IN ( SELECT W.Code FROM Warehouses W WHERE W.Location = 'New York' )
SELECT DISTINCT b.Contents FROM Boxes b WHERE b.Warehouse NOT IN ( SELECT w.Code FROM Warehouses w WHERE w.Location = 'New York' )
SELECT w.Location FROM Warehouses w WHERE w.Code IN ( SELECT DISTINCT b.Warehouse FROM Boxes b WHERE b.Contents = 'Rocks' ) AND w.Code NOT IN ( SELECT b.Warehouse FROM Boxes b WHERE b.Contents = 'Scissors' )
SELECT w.Location FROM Warehouses w WHERE w.Code IN ( SELECT b.Warehouse FROM Boxes b WHERE b.Contents = 'Rocks' ) AND w.Code NOT IN ( SELECT b.Warehouse FROM Boxes b WHERE b.Contents = 'Scissors' )
SELECT DISTINCT w.Code, w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents IN ('Rocks', 'Scissors')
SELECT DISTINCT w.Code FROM Warehouses w WHERE w.Code IN ( SELECT DISTINCT Warehouse FROM Boxes WHERE Contents IN ('Rocks', 'Scissors') )
SELECT w.Location FROM Warehouses w WHERE w.Code IN ( SELECT DISTINCT Warehouse FROM Boxes WHERE Contents IN ('Rocks', 'Scissors') )
SELECT DISTINCT w.Location FROM Warehouses w WHERE w.Code IN ( SELECT b.Warehouse FROM Boxes b WHERE b.Contents IN ('Rocks', 'Scissors') )
SELECT "Code", "Contents" FROM "Boxes" ORDER BY "Value" DESC
SELECT "Code", "Contents" FROM "Boxes" ORDER BY "Value" DESC
SELECT Code, Contents FROM Boxes ORDER BY Value ASC LIMIT 1
SELECT Code, Contents FROM Boxes ORDER BY Value ASC LIMIT 1
SELECT DISTINCT B.Contents FROM Boxes B WHERE B.Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT Contents FROM Boxes WHERE Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT "Contents" FROM "Boxes" ORDER BY "Contents"
SELECT DISTINCT "Contents" FROM "Boxes" ORDER BY "Contents" ASC
SELECT b.Code FROM Boxes b WHERE b.Value > ( SELECT MAX(Value) FROM Boxes WHERE Contents = 'Rocks' )
SELECT b1.Code FROM Boxes b1 WHERE b1.Value > ( SELECT MAX(b2.Value) FROM Boxes b2 WHERE b2.Contents LIKE '%Rocks%' )
SELECT b.Code, b.Contents FROM Boxes b WHERE b.Value > ( SELECT MAX(b2.Value) FROM Boxes b2 WHERE b2.Contents = 'Scissors' )
SELECT b.Code, b.Contents FROM Boxes b WHERE b.Value > ( SELECT MAX(b2.Value) FROM Boxes b2 WHERE b2.Contents LIKE '%scissors%' )
SELECT SUM(Boxes.Value) FROM Boxes WHERE Warehouse = ( SELECT Warehouses.Code FROM Warehouses ORDER BY Capacity DESC LIMIT 1 )
SELECT SUM(Boxes.Value) FROM Boxes WHERE Warehouse = ( SELECT Warehouses.Code FROM Warehouses ORDER BY Capacity DESC LIMIT 1 )
SELECT w.Code, AVG(b.Value) AS avg_value FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code HAVING AVG(b.Value) > 150
SELECT Warehouses.Code, AVG(Boxes.Value) AS average_value FROM Warehouses JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code HAVING AVG(Boxes.Value) > 150
SELECT Contents, SUM(Value) AS TotalValue, COUNT(*) AS NumberOfBoxes FROM Boxes GROUP BY Contents ORDER BY Contents
SELECT Contents, SUM(Value) AS TotalValue, COUNT(*) AS NumberOfBoxes FROM Boxes GROUP BY Contents ORDER BY Contents
SELECT w.Location, SUM(w.Capacity) AS total_capacity, AVG(w.Capacity) AS average_capacity, MAX(w.Capacity) AS maximum_capacity FROM Warehouses w GROUP BY w.Location
SELECT w.Location, SUM(w.Capacity) AS total_capacity, AVG(w.Capacity) AS average_capacity, MAX(w.Capacity) AS maximum_capacity FROM Warehouses w GROUP BY w.Location ORDER BY w.Location
SELECT SUM(Capacity) FROM Warehouses
SELECT SUM(Capacity) FROM Warehouses
SELECT w.Location, MAX(b.Value) AS max_value FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code GROUP BY w.Location
SELECT w.Location, MAX(b.Value) AS max_value FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Location
SELECT Warehouses.Code, COUNT(Boxes.Code) AS number_of_boxes FROM Warehouses LEFT JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT Warehouses.Code, COUNT(Boxes.Code) AS NumberOfBoxes FROM Warehouses LEFT JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT COUNT(DISTINCT Location) FROM Warehouses WHERE Code IN (SELECT Warehouse FROM Boxes WHERE Contents = 'Rocks')
SELECT COUNT(DISTINCT Warehouse) FROM Boxes WHERE Contents = 'Rocks'
SELECT Boxes.Code, Warehouses.Location AS "City" FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code
SELECT Boxes.Code, Warehouses.Location FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code
SELECT "Code" FROM "Boxes" WHERE "Warehouse" IN ( SELECT "Code" FROM "Warehouses" WHERE "Location" = 'Chicago' )
SELECT "Code" FROM "Boxes" WHERE "Warehouse" IN ( SELECT "Code" FROM "Warehouses" WHERE "Location" = 'Chicago' )
SELECT Warehouses.Code, COUNT(Boxes.Code) AS number_of_boxes FROM Warehouses LEFT JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT Warehouses.Code, COUNT(Boxes.Code) AS BoxCount FROM Warehouses LEFT JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT Warehouses.Code, COUNT(DISTINCT Boxes.Contents) AS distinct_content_types FROM Warehouses LEFT JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT Warehouses.Code, COUNT(DISTINCT Boxes.Contents) AS num_contents_types FROM Warehouses LEFT JOIN Boxes ON Warehouses.Code = Boxes.Warehouse GROUP BY Warehouses.Code
SELECT w."Code" FROM "Warehouses" w WHERE w."Capacity" < ( SELECT COUNT(*) FROM "Boxes" WHERE "Warehouse" = w."Code" )
SELECT w."Code" FROM "Warehouses" w WHERE EXISTS ( SELECT 1 FROM "Boxes" b WHERE b."Warehouse" = w."Code" GROUP BY b."Warehouse" HAVING COUNT(*) > w."Capacity" )
SELECT SUM(Boxes.Value) FROM Boxes WHERE Warehouse NOT IN (SELECT Code FROM Warehouses WHERE Location = 'Chicago')
SELECT SUM(Boxes.Value) FROM Boxes WHERE Warehouse IN ( SELECT Code FROM Warehouses WHERE Location != 'Chicago' )
SELECT u."University_Name", u."City", u."State" FROM "university" u ORDER BY u."University_Name" ASC
SELECT u.University_Name, u.City, u.State FROM university u ORDER BY u.University_Name ASC
SELECT COUNT(DISTINCT u.University_ID) FROM university u WHERE u.State IN ('Illinois', 'Ohio')
SELECT COUNT(DISTINCT u.University_ID) FROM university u WHERE u.State IN ('Illinois', 'Ohio')
SELECT MAX(Enrollment) AS max_enrollment, AVG(Enrollment) AS avg_enrollment, MIN(Enrollment) AS min_enrollment FROM university
SELECT MAX(Enrollment) AS max_enrollment, AVG(Enrollment) AS avg_enrollment, MIN(Enrollment) AS min_enrollment FROM university
SELECT u."Team_Name" FROM "university" u WHERE u."Enrollment" > (SELECT AVG("Enrollment") FROM "university")
SELECT u.University_Name, u.Team_Name FROM university u WHERE u.Enrollment > ( SELECT AVG(Enrollment) FROM university )
SELECT DISTINCT "Home_Conference" FROM "university"
SELECT DISTINCT "Home_Conference" FROM "university"
SELECT "Home_Conference", COUNT(*) AS "Number_of_Universities" FROM "university" GROUP BY "Home_Conference" ORDER BY "Home_Conference"
SELECT Home_Conference, COUNT(University_ID) AS university_count FROM university GROUP BY Home_Conference ORDER BY university_count DESC
SELECT State, COUNT(*) as University_Count FROM university GROUP BY State ORDER BY University_Count DESC LIMIT 1
SELECT State, COUNT(*) as University_Count FROM university GROUP BY State ORDER BY University_Count DESC LIMIT 1
SELECT DISTINCT u."Home_Conference" FROM "university" u WHERE u."Enrollment" > 2000
SELECT DISTINCT u."Home_Conference" FROM university u JOIN overall_ranking o ON u."University_ID" = o."University_ID" WHERE u."Enrollment" > 2000
SELECT u."Home_Conference" FROM university u GROUP BY u."Home_Conference" ORDER BY SUM(u."Enrollment") ASC LIMIT 1
SELECT u.Home_Conference, MIN(u.Enrollment) AS min_enrollment FROM university u GROUP BY u.Home_Conference ORDER BY min_enrollment ASC LIMIT 1
SELECT m.Major_Name, m.Major_Code FROM major m ORDER BY m.Major_Code
SELECT m.Major_Name, m.Major_Code FROM major m ORDER BY m.Major_Code
SELECT m.Major_Name, mr.Rank FROM major_ranking mr JOIN major m ON mr.Major_ID = m.Major_ID JOIN university u ON mr.University_ID = u.University_ID WHERE u.University_Name = 'Augustana College'
SELECT u.University_Name, m.Major_Name, mr.Rank FROM major_ranking mr JOIN major m ON mr.Major_ID = m.Major_ID JOIN university u ON mr.University_ID = u.University_ID WHERE u.University_Name = 'Augustana College'
SELECT u.University_Name, u.City, u.State FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank = 1
SELECT u.University_Name, u.City, u.State FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank = 1
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID WHERE mr.Rank = 1 GROUP BY u.University_ID, u.University_Name ORDER BY COUNT(mr.Major_ID) DESC LIMIT 1
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID WHERE mr.Rank = 1 GROUP BY u.University_ID ORDER BY COUNT(mr.Major_ID) DESC LIMIT 1
SELECT u."University_Name" FROM "university" u WHERE NOT EXISTS ( SELECT 1 FROM "major_ranking" mr WHERE mr."University_ID" = u."University_ID" AND mr."Rank" = 1 )
SELECT u.University_Name FROM university u WHERE NOT EXISTS ( SELECT 1 FROM major_ranking mr WHERE mr.University_ID = u.University_ID AND mr.Rank = 1 )
SELECT u."University_Name" FROM "university" u JOIN "major_ranking" mr1 ON u."University_ID" = mr1."University_ID" JOIN "major" m1 ON mr1."Major_ID" = m1."Major_ID" AND m1."Major_Name" = 'Accounting' JOIN "major_ranking" mr2 ON u."University_ID" = mr2."University_ID" JOIN "major" m2 ON mr2."Major_ID" = m2."Major_ID" AND m2."Major_Name" = 'Urban Education'
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name IN ('Accounting', 'Urban Education') GROUP BY u.University_ID, u.University_Name HAVING COUNT(DISTINCT m.Major_Name) = 2
SELECT u.University_Name, o.Rank FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.State = 'Wisconsin'
SELECT u.University_Name, o.Rank FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.State = 'Wisconsin'
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" WHERE o."Research_point" = (SELECT MAX("Research_point") FROM "overall_ranking")
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" WHERE o."Research_point" = (SELECT MAX("Research_point") FROM "overall_ranking")
SELECT u."University_Name" FROM "university" u JOIN "overall_ranking" o ON u."University_ID" = o."University_ID" ORDER BY o."Reputation_point" ASC
SELECT u.University_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID ORDER BY o.Reputation_point ASC
SELECT u."University_Name" FROM "major_ranking" mr JOIN "major" m ON mr."Major_ID" = m."Major_ID" JOIN "university" u ON mr."University_ID" = u."University_ID" WHERE m."Major_Name" = 'Accounting' AND mr."Rank" <= 3
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank <= 3
SELECT SUM(u.Enrollment) FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Rank <= 5
SELECT SUM(u.Enrollment) FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Rank <= 5
SELECT u.University_Name, o.Citation_point FROM overall_ranking o JOIN university u ON o.University_ID = u.University_ID WHERE o.Reputation_point >= ( SELECT o2.Reputation_point FROM overall_ranking o2 ORDER BY o2.Reputation_point DESC LIMIT 1 OFFSET 2 ) ORDER BY o.Reputation_point DESC LIMIT 3
SELECT u.University_Name, o.Citation_point FROM overall_ranking o JOIN university u ON o.University_ID = u.University_ID ORDER BY o.Reputation_point DESC LIMIT 3
SELECT DISTINCT u.State FROM university u WHERE u.Enrollment < 3000 GROUP BY u.State HAVING COUNT(u.University_ID) > 2
SELECT DISTINCT u.State FROM university u GROUP BY u.State HAVING COUNT(*) > 2 AND MIN(u.Enrollment) < 3000
SELECT Title FROM Movies WHERE Rating IS NULL
SELECT m.Title FROM Movies m WHERE m.Rating IS NULL
SELECT DISTINCT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE m.Rating = 'G'
SELECT DISTINCT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE m.Rating = 'G'
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name = 'Odeon'
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name = 'Odeon'
SELECT m.Title, mt.Name FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT m.Title AS MovieName, mt.Name AS TheaterName FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT COUNT(DISTINCT "Code") FROM "Movies" WHERE "Rating" = 'G'
SELECT COUNT(DISTINCT "Code") FROM "Movies" WHERE "Rating" = 'G'
SELECT COUNT(DISTINCT "Movie") FROM "MovieTheaters"
SELECT COUNT(DISTINCT "MovieTheaters"."Movie") AS movie_count FROM "MovieTheaters" WHERE "Movie" IS NOT NULL
SELECT COUNT(DISTINCT "Movie") FROM "MovieTheaters" WHERE "Movie" IS NOT NULL
SELECT COUNT(DISTINCT "Movie") FROM "MovieTheaters"
SELECT COUNT(DISTINCT "Code") FROM "MovieTheaters"
SELECT COUNT(DISTINCT "Code") FROM "MovieTheaters"
SELECT m.Rating FROM Movies m WHERE m.Title LIKE '%Citizen%'
SELECT m.Rating FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE m.Title LIKE '%Citizen%'
SELECT DISTINCT MovieTheaters.Name FROM MovieTheaters JOIN Movies ON MovieTheaters.Movie = Movies.Code WHERE Movies.Rating IN ('G', 'PG')
SELECT DISTINCT MovieTheaters.Name FROM MovieTheaters JOIN Movies ON MovieTheaters.Movie = Movies.Code WHERE Movies.Rating IN ('G', 'PG')
SELECT DISTINCT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Code IN ( SELECT Code FROM MovieTheaters WHERE Name = 'Odeon' OR Name = 'Imperial' )
SELECT DISTINCT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name IN ('Odeon', 'Imperial')
SELECT m.Title FROM Movies m WHERE m.Code IN ( SELECT MovieTheaters.Movie FROM MovieTheaters WHERE Name IN ('Odeon', 'Imperial') ) GROUP BY m.Title HAVING COUNT(DISTINCT Name) = 2
SELECT m.Title FROM Movies m JOIN MovieTheaters mt1 ON m.Code = mt1.Movie JOIN MovieTheaters mt2 ON m.Code = mt2.Movie WHERE mt1.Code = (SELECT Code FROM MovieTheaters WHERE Name = 'Odeon') AND mt2.Code = (SELECT Code FROM MovieTheaters WHERE Name = 'Imperial')
SELECT DISTINCT m.Title FROM Movies m WHERE m.Code NOT IN ( SELECT Movie FROM MovieTheaters WHERE Name = 'Odeon' )
SELECT m.Title FROM Movies m WHERE m.Code NOT IN ( SELECT Movie FROM MovieTheaters WHERE Name = 'Odeon' )
SELECT "Title" FROM "Movies" ORDER BY "Title" ASC
SELECT "Title" FROM "Movies" ORDER BY "Title" ASC
SELECT Title FROM Movies ORDER BY Rating
SELECT "Title" FROM "Movies" ORDER BY "Rating" ASC
SELECT Name FROM MovieTheaters GROUP BY Name ORDER BY COUNT(DISTINCT Movie) DESC LIMIT 1
SELECT Name FROM MovieTheaters GROUP BY Name ORDER BY COUNT(DISTINCT Movie) DESC LIMIT 1
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie GROUP BY m.Title ORDER BY COUNT(mt.Code) DESC LIMIT 1
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie GROUP BY m.Title ORDER BY COUNT(mt.Code) DESC LIMIT 1
SELECT Rating, COUNT(*) AS NumberOfMovies FROM Movies GROUP BY Rating
SELECT "Rating", COUNT(*) AS "NumberOfMovies" FROM "Movies" GROUP BY "Rating"
SELECT COUNT(*) FROM Movies WHERE Rating IS NOT NULL
SELECT COUNT(*) FROM Movies WHERE Rating IS NOT NULL
SELECT DISTINCT Name FROM MovieTheaters WHERE Movie IS NOT NULL
SELECT DISTINCT MovieTheaters.Name FROM MovieTheaters WHERE MovieTheaters.Movie IS NOT NULL
SELECT mt.Name FROM MovieTheaters mt LEFT JOIN Movies m ON mt.Movie = m.Code WHERE m.Code IS NULL
SELECT mt.Name FROM MovieTheaters mt LEFT JOIN Movies m ON mt.Movie = m.Code WHERE m.Code IS NULL
SELECT DISTINCT MovieTheaters.Name FROM MovieTheaters JOIN Movies ON MovieTheaters.Movie = Movies.Code WHERE Movies.Rating = 'G'
SELECT DISTINCT MovieTheaters.Name FROM MovieTheaters JOIN Movies ON MovieTheaters.Movie = Movies.Code WHERE Movies.Rating = 'G'
SELECT Title FROM Movies
SELECT DISTINCT Title FROM Movies
SELECT DISTINCT Rating FROM Movies
SELECT DISTINCT Rating FROM Movies
SELECT m.Code, m.Title FROM Movies m WHERE m.Rating IS NULL
SELECT m.Code, m.Title FROM Movies m WHERE m.Rating IS NULL OR m.Rating = ''
SELECT "Title" FROM "Movies" WHERE "Code" NOT IN ( SELECT "Movie" FROM "MovieTheaters" )
SELECT "Title" FROM "Movies" WHERE "Code" NOT IN ( SELECT "Movie" FROM "MovieTheaters" )
SELECT c.Name AS RecipientName, p.Weight AS PackageWeight FROM Package p JOIN Client c ON p.Recipient = c.AccountNumber WHERE p.Weight = (SELECT MAX(Weight) FROM Package)
SELECT c.Name FROM Client c JOIN Package p ON c.AccountNumber = p.Recipient WHERE p.Weight = (SELECT MAX(Weight) FROM Package)
SELECT SUM(Weight) FROM Package WHERE Sender = ( SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong' )
SELECT SUM(Weight) FROM Package WHERE Sender IN ( SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong' )
SELECT Position FROM Employee WHERE Name = 'Amy Wong'
SELECT Position FROM Employee WHERE Name = 'Amy Wong'
SELECT Name, Position, Salary FROM Employee WHERE Name = 'Turanga Leela'
SELECT e."Salary", e."Position" FROM "Employee" e WHERE e."Name" = 'Turanga Leela'
SELECT AVG(Salary) AS average_salary FROM Employee WHERE Position LIKE '%intern%'
SELECT AVG(Salary) FROM Employee WHERE Position = 'Intern'
SELECT hc.Level FROM Has_Clearance hc JOIN Employee e ON hc.Employee = e.EmployeeID WHERE e.Name = 'Physician'
SELECT hc.Level FROM Has_Clearance hc JOIN Employee e ON hc.Employee = e.EmployeeID WHERE e.Position = 'physician'
SELECT PackageNumber FROM Package WHERE Sender IN ( SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong' )
SELECT COUNT(Package.PackageNumber) FROM Package JOIN Client ON Package.Sender = Client.AccountNumber WHERE Client.Name = 'Leo Wong'
SELECT p.PackageNumber FROM Package p JOIN Client c ON p.Recipient = c.AccountNumber WHERE c.Name = 'Leo Wong'
SELECT p.PackageNumber FROM Package p JOIN Client c ON p.Recipient = c.AccountNumber WHERE c.Name = 'Leo Wong'
SELECT p.PackageNumber, p.Contents, p.Weight, c.Name AS client_name, p.Sender = c.AccountNumber AS is_sender FROM Package p JOIN Client c ON p.Sender = c.AccountNumber OR p.Recipient = c.AccountNumber WHERE p.Sender IN ( SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong' ) OR p.Recipient IN ( SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong' )
SELECT DISTINCT Package.PackageNumber FROM Package JOIN Client ON Package.Sender = Client.AccountNumber OR Package.Recipient = Client.AccountNumber JOIN Employee ON Client.AccountNumber IN ( SELECT Sender FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong') UNION SELECT Recipient FROM Package WHERE Recipient = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong') ) WHERE (Package.Sender = (SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong') OR Package.Recipient = (SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong'))
SELECT COUNT(Package.PackageNumber) FROM Package JOIN Client AS recipient ON Package.Recipient = recipient.AccountNumber WHERE recipient.Name = 'Leo Wong' AND Package.Sender IN ( SELECT Client.AccountNumber FROM Client JOIN Employee ON Client.AccountNumber = Employee.EmployeeID WHERE Employee.Name = 'Ogden Wernstrom' )
SELECT COUNT(Package.PackageNumber) FROM Package JOIN Client AS sender ON Package.Sender = sender.AccountNumber JOIN Client AS recipient ON Package.Recipient = recipient.AccountNumber JOIN Employee ON sender.AccountNumber = Employee.EmployeeID WHERE sender.Name = 'Ogden Wernstrom' AND recipient.Name = 'Leo Wong'
SELECT p.Contents FROM Package p JOIN Client c ON p.Sender = c.AccountNumber WHERE c.Name = 'John Zoidfarb'
SELECT p.Contents FROM Package p JOIN Client c ON p.Sender = c.AccountNumber WHERE c.Name = 'John Zoidfarb'
SELECT p.PackageNumber, p.Weight FROM Package p JOIN Client c ON p.Sender = c.AccountNumber OR p.Recipient = c.AccountNumber WHERE c.Name LIKE '%John%' ORDER BY p.Weight DESC LIMIT 1
SELECT p.PackageNumber, p.Weight FROM Package p JOIN Client c ON p.Sender = c.AccountNumber WHERE c.Name LIKE 'John%' ORDER BY p.Weight DESC LIMIT 1
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT c.Name AS client_name, COUNT(p.PackageNumber) AS package_count FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber, c.Name ORDER BY package_count DESC LIMIT 1
SELECT c.Name, COUNT(p.PackageNumber) AS total_packages FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber, c.Name ORDER BY total_packages DESC LIMIT 1
SELECT c.Name AS client_name, COUNT(p.PackageNumber) AS package_count FROM Client c LEFT JOIN Package p ON c.AccountNumber = p.Recipient GROUP BY c.AccountNumber, c.Name ORDER BY package_count ASC LIMIT 1
SELECT Recipient, MIN(COUNT(PackageNumber)) AS smallest_number_of_packages FROM Package GROUP BY Recipient
SELECT c.Name FROM Client c WHERE c.AccountNumber IN ( SELECT DISTINCT Sender FROM Package GROUP BY Sender HAVING COUNT(*) > 1 )
SELECT c.Name FROM Client c WHERE c.AccountNumber IN ( SELECT DISTINCT Sender FROM Package GROUP BY Sender HAVING COUNT(*) > 1 )
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT Name, Coordinates FROM Planet ORDER BY Name ASC
SELECT Planet.Name, Planet.Coordinates FROM Planet ORDER BY Planet.Name ASC
SELECT ShipmentID FROM Shipment WHERE Manager = ( SELECT EmployeeID FROM Employee WHERE Name = 'Phillip J. Fry' )
SELECT Shipment.ShipmentID FROM Shipment JOIN Employee ON Shipment.Manager = Employee.EmployeeID WHERE Employee.Name = 'Phillip J Fry'
SELECT Date FROM Shipment
SELECT Date FROM Shipment
SELECT Shipment.ShipmentID FROM Shipment JOIN Planet ON Shipment.Planet = Planet.PlanetID WHERE Planet.Name = 'Mars'
SELECT Shipment.ShipmentID FROM Shipment JOIN Planet ON Shipment.Planet = Planet.PlanetID WHERE Planet.Name = 'Mars'
SELECT s.ShipmentID FROM Shipment s JOIN Employee e ON s.Manager = e.EmployeeID WHERE s.Planet = ( SELECT PlanetID FROM Planet WHERE Name = 'Mars' ) AND e.Name = 'Turanga Leela'
SELECT s.ShipmentID FROM Shipment s JOIN Employee e ON s.Manager = e.EmployeeID WHERE s.Planet IN ( SELECT p.PlanetID FROM Planet p WHERE p.Name = 'Mars' ) AND e.Name = 'Turanga Leela'
SELECT Shipment.ShipmentID FROM Shipment WHERE Planet.Name = 'Mars' OR Manager IN ( SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela' )
SELECT ShipmentID FROM Shipment WHERE Planet IN ( SELECT PlanetID FROM Planet WHERE Name = 'Mars' ) AND Manager = ( SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela' )
SELECT p.Name AS planet_name, COUNT(s.ShipmentID) AS total_shipments FROM Planet p LEFT JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name ORDER BY p.Name
SELECT Planet.Name, COUNT(Shipment.ShipmentID) AS ShipmentCount FROM Planet LEFT JOIN Shipment ON Planet.PlanetID = Shipment.Planet GROUP BY Planet.Name
SELECT Planet.Name FROM Planet JOIN Shipment ON Planet.PlanetID = Shipment.Planet GROUP BY Planet.PlanetID ORDER BY COUNT(Shipment.ShipmentID) DESC LIMIT 1
SELECT Planet.Name FROM Planet JOIN Shipment ON Planet.PlanetID = Shipment.Planet GROUP BY Planet.PlanetID, Planet.Name ORDER BY COUNT(Shipment.ShipmentID) DESC LIMIT 1
SELECT e.Name AS manager_name, COUNT(s.ShipmentID) AS shipment_count FROM Employee e JOIN Shipment s ON e.EmployeeID = s.Manager GROUP BY e.EmployeeID, e.Name ORDER BY e.EmployeeID
SELECT COUNT(*) AS shipment_count, e.Name AS manager_name FROM Shipment s JOIN Employee e ON s.Manager = e.EmployeeID GROUP BY e.EmployeeID, e.Name ORDER BY e.EmployeeID
SELECT SUM(p.Weight) FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID WHERE pl.Name = 'Mars'
SELECT SUM(p.Weight) FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID WHERE pl.Name = 'Mars'
SELECT p.Name AS PlanetName, SUM(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALESCE(COALE
SELECT p.Name AS planet_name, SUM(COALESCE(pkg.Weight, 0)) AS total_package_weight FROM Planet p LEFT JOIN Shipment s ON p.PlanetID = s.Planet LEFT JOIN Package pkg ON s.ShipmentID = pkg.Shipment GROUP BY p.PlanetID, p.Name ORDER BY p.Name
SELECT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pa ON s.ShipmentID = pa.Shipment WHERE p.PlanetID IN ( SELECT s.Planet FROM Shipment s JOIN Package pa ON s.ShipmentID = pa.Shipment GROUP BY s.Planet HAVING SUM(pa.Weight) > 30 )
SELECT p.Name FROM Planet p WHERE p.PlanetID IN ( SELECT s.Planet FROM Shipment s JOIN Package pa ON s.ShipmentID = pa.Shipment WHERE s.Planet IN ( SELECT DISTINCT Planet FROM Shipment JOIN Package ON Shipment.ShipmentID = Package.Shipment GROUP BY Shipment.Planet HAVING SUM(Package.Weight) > 30 ) )
SELECT Package.PackageNumber FROM Package JOIN Shipment ON Package.Shipment = Shipment.ShipmentID JOIN Planet ON Shipment.Planet = Planet.PlanetID JOIN Employee ON Shipment.Manager = Employee.EmployeeID WHERE Planet.Name = 'Omicron Persei 8' AND Employee.Name = 'Zapp Brannigan'
SELECT COUNT(p.PackageNumber) FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID JOIN Client c ON p.Sender = c.AccountNumber WHERE pl.Name = 'Omicron Persei 8' AND c.Name = 'Zapp Brannigan'
SELECT p.PackageNumber FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID WHERE pl.Name = 'Omicron Persei 8' OR p.Sender IN ( SELECT c.AccountNumber FROM Client c JOIN Employee e ON c.AccountNumber = e.EmployeeID WHERE e.Name = 'Zapp Brannigan' )
SELECT COUNT(DISTINCT P.PackageNumber) FROM Package P JOIN Shipment S ON P.Shipment = S.ShipmentID JOIN Planet PL ON S.Planet = PL.PlanetID WHERE PL.Name = 'Omicron Persei 8' OR P.Sender IN (SELECT AccountNumber FROM Client WHERE Name = 'Zapp Brannigan')
SELECT "PackageNumber", "Weight" FROM "Package" WHERE "Weight" BETWEEN 10 AND 30
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT e.Name FROM Employee e WHERE NOT EXISTS ( SELECT 1 FROM Has_Clearance hc JOIN Planet p ON hc.Planet = p.PlanetID WHERE hc.Employee = e.EmployeeID AND p.Name = 'Mars' )
SELECT e.Name FROM Employee e WHERE NOT EXISTS ( SELECT 1 FROM Has_Clearance hc JOIN Planet p ON hc.Planet = p.PlanetID WHERE hc.Employee = e.EmployeeID AND p.Name = 'Mars' )
SELECT e.Name FROM Employee e JOIN Has_Clearance hc ON e.EmployeeID = hc.Employee JOIN Planet p ON hc.Planet = p.PlanetID WHERE p.Name = 'Omega III'
SELECT e.Name FROM Employee e JOIN Has_Clearance hc ON e.EmployeeID = hc.Employee JOIN Planet p ON hc.Planet = p.PlanetID WHERE p.Name = 'Omega III'
SELECT p.Name FROM Planet p WHERE EXISTS ( SELECT 1 FROM Has_Clearance hc WHERE hc.Planet = p.PlanetID GROUP BY hc.Planet HAVING COUNT(DISTINCT hc.Employee) = 1 )
SELECT p.Name FROM Planet p WHERE EXISTS ( SELECT 1 FROM Has_Clearance hc WHERE hc.Planet = p.PlanetID AND hc.Employee IN ( SELECT EmployeeID FROM Employee LIMIT 1 ) )
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT COUNT(EmployeeID) AS employee_count FROM Employee WHERE EmployeeID NOT IN ( SELECT Employee FROM Has_Clearance WHERE Planet IN ( SELECT PlanetID FROM Planet WHERE Name = 'Mars' ) )
SELECT COUNT(e.EmployeeID) AS employee_count FROM Employee e WHERE NOT EXISTS ( SELECT 1 FROM Has_Clearance hc JOIN Planet p ON hc.Planet = p.PlanetID WHERE hc.Employee = e.EmployeeID AND p.Name = 'Mars' )
SELECT COUNT(*) AS total_games FROM game
SELECT COUNT(*) AS total_games FROM game
SELECT "Title", "Developers" FROM "game" ORDER BY "Units_sold_Millions" DESC
SELECT "Title", "Developers" FROM "game" ORDER BY "Units_sold_Millions" DESC
SELECT AVG(game.Units_sold_Millions) FROM game WHERE game.Developers != 'Nintendo'
SELECT AVG(game.Units_sold_Millions) FROM game WHERE game.Developers != 'Nintendo'
SELECT "Platform_name", "Market_district" FROM "platform"
SELECT "Platform_name", "Market_district" FROM "platform"
SELECT "Platform_ID", "Platform_name" FROM "platform" WHERE "Download_rank" = 1
SELECT "Platform_ID", "Platform_name" FROM "platform" WHERE "Download_rank" = 1
SELECT MIN("Rank_of_the_year") AS min_rank, MAX("Rank_of_the_year") AS max_rank FROM "player"
SELECT MAX("Rank_of_the_year") AS max_rank, MIN("Rank_of_the_year") AS min_rank FROM "player"
SELECT COUNT(*) FROM player WHERE "Rank_of_the_year" < 3
SELECT COUNT(DISTINCT p.Player_ID) FROM player p WHERE p.Rank_of_the_year <= 3
SELECT DISTINCT p.Player_name FROM player p ORDER BY p.Player_name ASC
SELECT DISTINCT p.Player_name FROM player p ORDER BY p.Player_name ASC
SELECT p.Player_name, p.College, p.Rank_of_the_year FROM player p ORDER BY p.Rank_of_the_year DESC
SELECT p.Player_name, p.College FROM player p ORDER BY p.Rank_of_the_year DESC
SELECT p.Player_name, p.Rank_of_the_year FROM player p JOIN game_player gp ON p.Player_ID = gp.Player_ID JOIN game g ON gp.Game_ID = g.Game_ID WHERE g.Title = 'Super Mario World'
SELECT p.Player_name, p.Rank_of_the_year FROM player p JOIN game_player gp ON p.Player_ID = gp.Player_ID JOIN game g ON gp.Game_ID = g.Game_ID WHERE g.Title = 'Super Mario World'
SELECT DISTINCT g.Developers FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn'
SELECT DISTINCT g.Developers FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn'
SELECT AVG(g.Units_sold_Millions) FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard'
SELECT AVG(g.Units_sold_Millions) FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard'
SELECT g.Title, p.Platform_name FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID
SELECT g.Title, p.Platform_name FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID
SELECT g.Title FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT DISTINCT g.Title FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT g.Franchise, COUNT(g.Game_ID) AS number_of_games FROM game g GROUP BY g.Franchise ORDER BY number_of_games DESC
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise ORDER BY game_count DESC LIMIT 1
SELECT Franchise, COUNT(*) as game_count FROM game GROUP BY Franchise ORDER BY game_count DESC LIMIT 1
SELECT DISTINCT "Franchise" FROM "game" GROUP BY "Franchise" HAVING COUNT("Game_ID") >= 2
SELECT g.Franchise FROM game g GROUP BY g.Franchise HAVING COUNT(g.Game_ID) >= 2
SELECT p.Player_name FROM player p WHERE Player_ID NOT IN ( SELECT DISTINCT Player_ID FROM game_player )
SELECT p.Player_name FROM player p WHERE Player_ID NOT IN ( SELECT DISTINCT Player_ID FROM game_player )
SELECT DISTINCT g.Title FROM game g JOIN game_player gp1 ON g.Game_ID = gp1.Game_ID JOIN player p1 ON gp1.Player_ID = p1.Player_ID AND p1.College = 'Oklahoma' JOIN game_player gp2 ON g.Game_ID = gp2.Game_ID JOIN player p2 ON gp2.Player_ID = p2.Player_ID AND p2.College = 'Auburn'
SELECT DISTINCT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College IN ('Oklahoma', 'Auburn')
SELECT DISTINCT Franchise FROM game
SELECT DISTINCT "Franchise" FROM "game"
SELECT g.Title FROM game g WHERE g.Game_ID NOT IN ( SELECT gp.Game_ID FROM game_player gp JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard' )
SELECT g.Title FROM game g WHERE g.Game_ID NOT IN ( SELECT gp.Game_ID FROM game_player gp JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard' )
SELECT Name FROM press ORDER BY Year_Profits_billion DESC
SELECT "Name" FROM "press" ORDER BY "Year_Profits_billion" DESC
SELECT p.Name FROM press p WHERE p.Year_Profits_billion > 15 OR p.Month_Profits_billion > 1
SELECT Name FROM press WHERE Year_Profits_billion > 15 OR Month_Profits_billion > 1
SELECT AVG("Year_Profits_billion") AS average_year_profit, MAX("Year_Profits_billion") AS max_year_profit FROM "press"
SELECT p.Press_ID, p.Name AS Press_Name, AVG(p.Year_Profits_billion) AS Avg_Yearly_Profit, MAX(p.Year_Profits_billion) AS Max_Yearly_Profit FROM press p GROUP BY p.Press_ID, p.Name
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press ORDER BY Month_Profits_billion DESC LIMIT 1
SELECT Name FROM press WHERE Month_Profits_billion = (SELECT MAX(Month_Profits_billion) FROM press) OR Month_Profits_billion = (SELECT MIN(Month_Profits_billion) FROM press)
SELECT Name FROM press WHERE Month_Profits_billion = (SELECT MAX(Month_Profits_billion) FROM press) OR Month_Profits_billion = (SELECT MIN(Month_Profits_billion) FROM press)
SELECT COUNT(*) FROM author WHERE Age < 30
SELECT COUNT(*) FROM author WHERE Age < 30
SELECT Gender, AVG(Age) AS average_age FROM author GROUP BY Gender
SELECT Gender, AVG(Age) AS average_age FROM author GROUP BY Gender
SELECT Gender, COUNT(*) AS number_of_authors FROM author WHERE Age > 30 GROUP BY Gender
SELECT Gender, COUNT(*) AS author_count FROM author WHERE Age > 30 GROUP BY Gender
SELECT Title FROM book ORDER BY Release_date DESC
SELECT "Title" FROM "book" ORDER BY "Release_date" DESC
SELECT "Book_Series", COUNT(*) AS "Number_of_Books" FROM "book" GROUP BY "Book_Series" ORDER BY "Book_Series"
SELECT "Book_Series", COUNT(*) AS "Number_of_Books" FROM "book" GROUP BY "Book_Series" ORDER BY "Book_Series"
SELECT b.Title, b.Release_date FROM book b ORDER BY CASE WHEN b.Sale_Amount LIKE '%million%' THEN CAST(REPLACE(b.Sale_Amount, 'million', '') AS INTEGER) * 1000000 WHEN b.Sale_Amount LIKE '%billion%' THEN CAST(REPLACE(b.Sale_Amount, 'billion', '') AS INTEGER) * 1000000000 ELSE CAST(b.Sale_Amount AS INTEGER) END DESC LIMIT 5
SELECT b.Title, b.Release_date FROM book b ORDER BY CASE WHEN b.Sale_Amount LIKE '%M%' THEN CAST(REPLACE(b.Sale_Amount, 'M', '') AS INTEGER) * 1000000 WHEN b.Sale_Amount LIKE '%K%' THEN CAST(REPLACE(b.Sale_Amount, 'K', '') AS INTEGER) * 1000 ELSE CAST(b.Sale_Amount AS INTEGER) END DESC LIMIT 5
SELECT b.Book_Series FROM book b GROUP BY b.Book_Series HAVING MAX(CASE WHEN b.Sale_Amount > '1000' THEN 1 ELSE 0 END) = 1 AND MAX(CASE WHEN b.Sale_Amount < '500' THEN 1 ELSE 0 END) = 1
SELECT DISTINCT b.Book_Series FROM book b WHERE b.Book_Series IN ( SELECT b1.Book_Series FROM book b1 WHERE b1.Sale_Amount > '1000' ) AND b.Book_Series IN ( SELECT b2.Book_Series FROM book b2 WHERE b2.Sale_Amount < '500' )
SELECT DISTINCT a.Name FROM author a WHERE EXISTS ( SELECT 1 FROM book b1 WHERE b1.Author_ID = a.Author_ID AND b1.Book_Series = 'MM' ) AND EXISTS ( SELECT 1 FROM book b2 WHERE b2.Author_ID = a.Author_ID AND b2.Book_Series = 'LT' )
SELECT DISTINCT a.Name FROM author a WHERE EXISTS ( SELECT 1 FROM book b1 WHERE b1.Author_ID = a.Author_ID AND b1.Book_Series = 'MM' ) AND EXISTS ( SELECT 1 FROM book b2 WHERE b2.Author_ID = a.Author_ID AND b2.Book_Series = 'LT' )
SELECT a.Name, a.Age FROM author a LEFT JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_ID IS NULL
SELECT a.Name FROM author a WHERE a.Author_ID NOT IN ( SELECT DISTINCT b.Author_ID FROM book b )
SELECT a.Name FROM author a WHERE a.Author_ID IN ( SELECT author_id FROM book GROUP BY author_id HAVING COUNT(*) > 1 )
SELECT DISTINCT a.Name FROM author a WHERE a.Author_ID IN ( SELECT DISTINCT Author_ID FROM book GROUP BY Author_ID HAVING COUNT(Book_ID) > 1 )
SELECT b.Title, a.Name AS Author_Name, p.Name AS Publisher_Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY b.Sale_Amount DESC LIMIT 3
SELECT b.Title, a.Name AS Author_Name, p.Name AS Press_Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY b.Sale_Amount DESC LIMIT 3
SELECT p.Name, SUM(b.Sale_Amount) AS total_sale_amount FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Name
SELECT p.Name AS Press_Name, SUM(b.Sale_Amount) AS Total_Sale_Amount FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_Name
SELECT p.Name AS Press_Name, COUNT(b.Book_ID) AS Book_Count FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE b.Sale_Amount > '1000' GROUP BY p.Name
SELECT p.Name AS press_name, COUNT(b.Book_ID) AS book_count FROM press p JOIN book b ON p.Press_ID = b.Press_ID WHERE b.Sale_Amount > '1000' GROUP BY p.Press_ID, p.Name HAVING COUNT(b.Book_ID) > 0
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Sale_Amount = (SELECT MAX(Sale_Amount) FROM book)
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Sale_Amount = (SELECT MAX(Sale_Amount) FROM book)
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID, a.Name, a.Gender ORDER BY COUNT(b.Book_ID) DESC LIMIT 1
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID ORDER BY COUNT(b.Book_ID) DESC LIMIT 1
SELECT a.Name FROM author a WHERE a.Author_ID NOT IN ( SELECT DISTINCT b.Author_ID FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE p.Name = 'Accor' )
SELECT a.Name FROM author a WHERE a.Author_ID NOT IN ( SELECT DISTINCT b.Author_ID FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE p.Name = 'Accor' )
SELECT p.Name AS press_name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name, p.Year_Profits_billion HAVING COUNT(b.Book_ID) > 2
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID HAVING COUNT(b.Book_ID) > 2
SELECT COUNT(DISTINCT author_name) FROM Authors
SELECT DISTINCT author_name FROM Authors
SELECT author_name, other_details FROM Authors
SELECT "other_details" FROM "Authors" WHERE "author_name" = 'Addison Denesik'
SELECT COUNT(*) AS document_count FROM Documents
SELECT author_name FROM Documents WHERE document_id = 4
SELECT a.author_name FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE d.document_name = 'Travel to Brazil'
SELECT COUNT(DISTINCT d.document_id) FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE a.author_name = 'Era Kerluke'
SELECT d.document_name, d.document_description FROM Documents d
SELECT d.document_id, d.document_name FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE a.author_name = 'Bianka Cummings'
SELECT a.author_name, a.other_details FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE d.document_name = 'Travel to China'
SELECT author_name, COUNT(document_id) AS num_documents FROM Documents GROUP BY author_name
SELECT author_name FROM Documents GROUP BY author_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT author_name FROM Documents GROUP BY author_name HAVING COUNT(document_id) >= 2
SELECT COUNT(DISTINCT "process_id") AS total_business_processes FROM "Business_Processes"
SELECT bp.process_id AS next_process_id, bp.process_name, bp.process_description FROM Business_Processes bp WHERE bp.process_id = 9
SELECT bp.process_name FROM Business_Processes bp WHERE bp.process_id = (SELECT next_process_id FROM Business_Processes WHERE process_id = 9)
SELECT COUNT(DISTINCT "process_outcome_code") AS number_of_process_outcomes FROM "Process_Outcomes"
SELECT "process_outcome_code", "process_outcome_description" FROM "Process_Outcomes"
SELECT "process_outcome_description" FROM "Process_Outcomes" WHERE "process_outcome_code" = 'working'
SELECT COUNT(DISTINCT "process_status_code") AS number_of_process_status FROM "Process_Status"
SELECT "process_status_code", "process_status_description" FROM "Process_Status"
SELECT p.process_status_description FROM Process_Status p WHERE p.process_status_code = 'ct'
SELECT COUNT(DISTINCT staff_id) FROM Staff
SELECT "staff_id", "staff_details" FROM "Staff"
SELECT s.staff_details FROM Staff s WHERE s.staff_id = 100
SELECT COUNT(DISTINCT "staff_role_code") AS number_of_staff_roles FROM "Ref_Staff_Roles"
SELECT "staff_role_code", "staff_role_description" FROM "Ref_Staff_Roles"
SELECT s.staff_details FROM Staff s JOIN Staff_in_Processes sp ON s.staff_id = sp.staff_id JOIN Ref_Staff_Roles r ON sp.staff_role_code = r.staff_role_code WHERE r.staff_role_code = 'HR' AND r.staff_role_description IS NOT NULL LIMIT 1
SELECT COUNT(DISTINCT dp.document_id) FROM Documents_Processes dp
SELECT DISTINCT dp.process_id FROM Documents_Processes dp JOIN Documents d ON dp.document_id = d.document_id
SELECT DISTINCT d.document_id FROM Documents d LEFT JOIN Documents_Processes dp ON d.document_id = dp.document_id WHERE dp.document_id IS NULL
SELECT "process_id" FROM "Business_Processes" WHERE "process_id" NOT IN ( SELECT DISTINCT "process_id" FROM "Documents_Processes" )
SELECT p.process_outcome_description, ps.process_status_description FROM Documents_Processes dp JOIN Process_Outcomes p ON dp.process_outcome_code = p.process_outcome_code JOIN Process_Status ps ON dp.process_status_code = ps.process_status_code WHERE dp.document_id = 0
SELECT b.process_name FROM Documents d JOIN Documents_Processes dp ON d.document_id = dp.document_id JOIN Business_Processes b ON dp.process_id = b.process_id WHERE d.document_name = 'Travel to Brazil'
SELECT bp.process_id, COUNT(dp.document_id) AS document_count FROM Business_Processes bp LEFT JOIN Documents_Processes dp ON bp.process_id = dp.process_id GROUP BY bp.process_id
SELECT COUNT(DISTINCT s.staff_id) FROM Staff_in_Processes sip JOIN Staff s ON sip.staff_id = s.staff_id WHERE sip.document_id = 0 AND sip.process_id = 9
SELECT s.staff_id, COUNT(dp.document_id) AS document_process_count FROM Staff s LEFT JOIN Staff_in_Processes sip ON s.staff_id = sip.staff_id LEFT JOIN Documents_Processes dp ON sip.document_id = dp.document_id AND sip.process_id = dp.process_id GROUP BY s.staff_id
SELECT s.staff_role_code, COUNT(dp.document_id) AS document_process_count FROM Staff_in_Processes sip JOIN Ref_Staff_Roles rsr ON sip.staff_role_code = rsr.staff_role_code GROUP BY s.staff_role_code
SELECT COUNT(DISTINCT staff_role_code) FROM Staff_in_Processes WHERE staff_id = 3
SELECT COUNT(DISTINCT agency_id) AS total_agencies FROM Agencies
SELECT COUNT(DISTINCT agency_id) AS total_agencies FROM Agencies
SELECT agency_id, agency_details FROM Agencies
SELECT agency_id, agency_details FROM Agencies
SELECT COUNT(DISTINCT client_id) AS number_of_clients FROM Clients
SELECT COUNT(DISTINCT client_id) AS total_clients FROM Clients
SELECT client_id, client_details FROM Clients
SELECT client_id, client_details FROM Clients
SELECT agency_id, COUNT(client_id) AS number_of_clients FROM Clients GROUP BY agency_id ORDER BY agency_id
SELECT agency_id, COUNT(client_id) AS number_of_clients FROM Clients GROUP BY agency_id ORDER BY agency_id
SELECT agency_id, agency_details FROM Agencies WHERE agency_id IN ( SELECT agency_id FROM Clients GROUP BY agency_id ORDER BY COUNT(client_id) DESC LIMIT 1 )
SELECT agency_id, agency_details FROM Agencies ORDER BY ( SELECT COUNT(*) FROM Clients WHERE Clients.agency_id = Agencies.agency_id ) DESC LIMIT 1
SELECT a.agency_id, a.agency_details FROM Agencies a WHERE a.agency_id IN ( SELECT c.agency_id FROM Clients c GROUP BY c.agency_id HAVING COUNT(c.client_id) >= 2 )
SELECT a.agency_id, a.agency_details FROM Agencies a WHERE a.agency_id IN ( SELECT c.agency_id FROM Clients c GROUP BY c.agency_id HAVING COUNT(c.client_id) >= 2 )
SELECT a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id WHERE c.client_details LIKE '%Mac%'
SELECT a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id WHERE c.client_details LIKE '%Mac%'
SELECT c.client_id, c.sic_code, c.client_details, a.agency_id, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT sic_code, COUNT(client_id) AS client_count FROM Clients GROUP BY sic_code ORDER BY sic_code
SELECT sic_code, COUNT(client_id) AS client_count FROM Clients GROUP BY sic_code
SELECT client_id, client_details FROM Clients WHERE sic_code = 'Bad'
SELECT c.client_id, c.sic_code, c.client_details FROM Clients c WHERE c.sic_code = 'Bad'
SELECT a.agency_id, a.agency_details FROM Agencies a WHERE EXISTS ( SELECT 1 FROM Clients c WHERE c.agency_id = a.agency_id )
SELECT a.agency_id, a.agency_details FROM Agencies a WHERE EXISTS ( SELECT 1 FROM Clients c WHERE c.agency_id = a.agency_id )
SELECT a.agency_id FROM Agencies a WHERE a.agency_id NOT IN ( SELECT DISTINCT c.agency_id FROM Clients c )
SELECT a.agency_id FROM Agencies a LEFT JOIN Clients c ON a.agency_id = c.agency_id WHERE c.client_id IS NULL
SELECT COUNT(*) AS total_invoices FROM Invoices
SELECT COUNT(*) AS total_invoices FROM Invoices
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id
SELECT invoice_id, invoice_status, invoice_details FROM Invoices
SELECT c.client_id, COUNT(i.invoice_id) AS invoice_count FROM Clients c LEFT JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id
SELECT client_id, COUNT(invoice_id) AS invoice_count FROM Invoices GROUP BY client_id ORDER BY client_id
SELECT client_id, client_details FROM Clients ORDER BY ( SELECT COUNT(*) FROM Invoices WHERE Invoices.client_id = Clients.client_id ) DESC LIMIT 1
SELECT client_id, client_details FROM Clients WHERE client_id IN ( SELECT client_id FROM Invoices GROUP BY client_id ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT DISTINCT c.client_id FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id HAVING COUNT(i.invoice_id) >= 2
SELECT DISTINCT c.client_id FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id HAVING COUNT(i.invoice_id) >= 2
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status ORDER BY invoice_count DESC
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status ORDER BY invoice_count DESC LIMIT 1
SELECT invoice_status, COUNT(*) as invoice_count FROM Invoices GROUP BY invoice_status ORDER BY invoice_count DESC LIMIT 1
SELECT i.invoice_id, i.invoice_status AS "invoice_status_code", i.invoice_details, c.client_id, c.client_details, c.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id JOIN Agencies a ON c.agency_id = a.agency_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details, c.client_id, c.client_details, c.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id JOIN Agencies a ON c.agency_id = a.agency_id
SELECT DISTINCT "meeting_type", "purpose_of_meeting" FROM "Meetings"
SELECT DISTINCT "meeting_type", "other_details" FROM "Meetings"
SELECT "meeting_outcome", "purpose_of_meeting" FROM "Meetings"
SELECT DISTINCT "meeting_outcome", "purpose_of_meeting" FROM "Meetings"
SELECT p.payment_id, p.payment_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id WHERE i.invoice_status = 'Working'
SELECT p.payment_id, p.payment_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id WHERE i.invoice_status = 'Working'
SELECT i.invoice_id, i.invoice_status FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id WHERE p.payment_id IS NULL
SELECT i.invoice_id, i.invoice_status FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id WHERE p.payment_id IS NULL
SELECT COUNT(*) AS total_payments FROM Payments
SELECT COUNT(*) AS total_payments FROM Payments
SELECT p.payment_id, i.invoice_id, i.invoice_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id
SELECT p.payment_id, p.invoice_id, p.payment_details FROM Payments p
SELECT DISTINCT i.invoice_id, i.invoice_status FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id
SELECT DISTINCT i.invoice_id, i.invoice_status FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id
SELECT i.invoice_id, COUNT(p.payment_id) AS payment_count FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id
SELECT invoice_id, COUNT(payment_id) AS payment_count FROM Payments GROUP BY invoice_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id, i.invoice_status, i.invoice_details ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT COUNT(DISTINCT staff_id) AS total_staff_count FROM Staff
SELECT COUNT(DISTINCT staff_id) AS total_staff_count FROM Staff
SELECT a.agency_id, COUNT(s.staff_id) AS number_of_staff FROM Agencies a LEFT JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id
SELECT a.agency_id, COUNT(s.staff_id) AS number_of_staff FROM Agencies a LEFT JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN ( SELECT agency_id, COUNT(staff_id) AS staff_count FROM Staff GROUP BY agency_id ORDER BY staff_count DESC LIMIT 1 ) s ON a.agency_id = s.agency_id
SELECT agency_id, agency_details FROM Agencies ORDER BY ( SELECT COUNT(DISTINCT staff_id) FROM Staff WHERE Staff.agency_id = Agencies.agency_id ) DESC LIMIT 1
SELECT "meeting_outcome", COUNT(*) AS "number_of_meetings" FROM "Meetings" GROUP BY "meeting_outcome" ORDER BY "number_of_meetings" DESC
SELECT "meeting_outcome", COUNT(*) AS meeting_count FROM "Meetings" GROUP BY "meeting_outcome" ORDER BY "meeting_count" DESC
SELECT c.client_id, COUNT(m.meeting_id) AS number_of_meetings FROM Clients c LEFT JOIN Meetings m ON c.client_id = m.client_id GROUP BY c.client_id ORDER BY c.client_id
SELECT client_id, COUNT(*) AS meeting_count FROM Meetings GROUP BY client_id ORDER BY client_id
SELECT m.meeting_type, c.client_id, COUNT(m.meeting_id) AS number_of_meetings FROM Meetings m JOIN Clients c ON m.client_id = c.client_id GROUP BY m.meeting_type, c.client_id ORDER BY c.client_id, m.meeting_type
SELECT meeting_type, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_type
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id ORDER BY m.meeting_id
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT m.meeting_id, COUNT(sm.staff_id) AS number_of_staff FROM Meetings m JOIN Staff_in_Meetings sm ON m.meeting_id = sm.meeting_id GROUP BY m.meeting_id
SELECT m.meeting_id, COUNT(DISTINCT s.staff_id) AS staff_count FROM Meetings m JOIN Staff_in_Meetings sim ON m.meeting_id = sim.meeting_id JOIN Staff s ON sim.staff_id = s.staff_id GROUP BY m.meeting_id ORDER BY m.meeting_id
SELECT s.staff_id, COUNT(m.meeting_id) AS meeting_count FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id JOIN Meetings m ON sim.meeting_id = m.meeting_id GROUP BY s.staff_id HAVING COUNT(m.meeting_id) = (SELECT MIN(meeting_count) FROM (SELECT COUNT(m.meeting_id) AS meeting_count FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id JOIN Meetings m ON sim.meeting_id = m.meeting_id GROUP BY s.staff_id) WHERE meeting_count > 0)
SELECT staff_id FROM Staff WHERE staff_id IN ( SELECT staff_id FROM Staff_in_Meetings GROUP BY staff_id HAVING COUNT(*) = (SELECT MIN(count) FROM (SELECT COUNT(*) AS count FROM Staff_in_Meetings GROUP BY staff_id) AS subquery) AND COUNT(*) > 0 ) LIMIT 1
SELECT COUNT(DISTINCT s.staff_id) FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id JOIN Meetings m ON sim.meeting_id = m.meeting_id
SELECT COUNT(DISTINCT staff_id) FROM Staff_in_Meetings JOIN Staff ON Staff_in_Meetings.staff_id = Staff.staff_id
SELECT s.staff_id FROM Staff s WHERE s.staff_id NOT IN ( SELECT DISTINCT staff_id FROM Staff_in_Meetings )
SELECT COUNT(DISTINCT s.staff_id) AS staff_without_meetings FROM Staff s LEFT JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id WHERE sim.meeting_id IS NULL
SELECT DISTINCT c.client_id, c.client_details FROM Clients c WHERE c.client_id IN ( SELECT DISTINCT client_id FROM Meetings UNION SELECT DISTINCT client_id FROM Invoices )
SELECT DISTINCT c.client_id, c.client_details FROM Clients c WHERE c.client_id IN ( SELECT DISTINCT client_id FROM Meetings UNION SELECT DISTINCT client_id FROM Invoices )
SELECT s.staff_id, s.staff_details FROM Staff s WHERE s.staff_id IN ( SELECT DISTINCT sm.staff_id FROM Staff_in_Meetings sm JOIN Meetings m ON sm.meeting_id = m.meeting_id WHERE m.meeting_id IN ( SELECT DISTINCT meeting_id FROM Staff_in_Meetings JOIN Meetings ON Staff_in_Meetings.meeting_id = Meetings.meeting_id WHERE Meetings.purpose_of_meeting LIKE '%s%' ) ) AND s.staff_details LIKE '%s%'
SELECT s.staff_id, s.staff_details FROM Staff s WHERE s.staff_id IN ( SELECT DISTINCT sm.staff_id FROM Staff_in_Meetings sm JOIN Meetings m ON sm.meeting_id = m.meeting_id WHERE sm.staff_id IN ( SELECT DISTINCT s2.staff_id FROM Staff s2 WHERE s2.staff_details LIKE '%s%' ) )
SELECT c.client_id, c.sic_code, c.agency_id FROM Clients c WHERE c.client_id IN ( SELECT DISTINCT m.client_id FROM Meetings m WHERE m.client_id IN ( SELECT DISTINCT i.client_id FROM Invoices i WHERE i.invoice_id IS NOT NULL ) ) AND c.client_id IN ( SELECT DISTINCT meeting_id FROM Staff_in_Meetings GROUP BY meeting_id HAVING COUNT(*) = 1 )
SELECT c.client_id, c.sic_code, c.agency_id FROM Clients c WHERE c.client_id IN ( SELECT DISTINCT m.client_id FROM Meetings m WHERE m.client_id IN ( SELECT DISTINCT i.client_id FROM Invoices i WHERE i.invoice_status != 'Cancelled' ) ) AND c.client_id IN ( SELECT DISTINCT meeting_id FROM Staff_in_Meetings JOIN Meetings ON Staff_in_Meetings.meeting_id = Meetings.meeting_id GROUP BY meeting_id HAVING COUNT(*) = 1 )
SELECT m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id JOIN Staff_in_Meetings sim ON m.meeting_id = sim.meeting_id JOIN Staff s ON sim.staff_id = s.staff_id
SELECT m.meeting_id, m.start_date_time, m.end_date_time, c.client_id, c.client_details, s.staff_id, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id JOIN Staff_in_Meetings sim ON m.meeting_id = sim.meeting_id JOIN Staff s ON sim.staff_id = s.staff_id
