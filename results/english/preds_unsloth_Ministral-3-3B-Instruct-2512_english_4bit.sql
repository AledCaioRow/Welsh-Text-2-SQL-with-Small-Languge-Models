SELECT COUNT(*) FROM club
SELECT COUNT(*) FROM club
SELECT Name FROM club ORDER BY Name ASC
SELECT Name FROM club ORDER BY Name
SELECT "Manager", "Captain" FROM "club"
SELECT "Manager", "Captain" FROM "club"
SELECT c.Name FROM club c WHERE c.Manufacturer != 'Nike'
SELECT c.Name FROM club c WHERE c.Manufacturer IS NULL OR c.Manufacturer != 'Nike'
SELECT p.Name FROM player p ORDER BY p.Wins_count ASC
SELECT p.Name FROM player p ORDER BY p.Wins_count ASC
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE p.Earnings = (SELECT MAX(Earnings) FROM player)
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE p.Earnings = (SELECT MAX(Earnings) FROM player)
SELECT DISTINCT p.Country FROM player p WHERE p.Earnings > 1200000
SELECT DISTINCT p.Country FROM player p WHERE p.Earnings > 1200000
SELECT p.Country FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE p.Wins_count > 2 AND p.Earnings = (SELECT MAX(Earnings) FROM player WHERE Wins_count > 2)
SELECT p.Country FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE p.Wins_count > 2 GROUP BY p.Player_ID, p.Country ORDER BY MAX(p.Earnings) DESC LIMIT 1
SELECT p.Name AS Player_Name, c.Name AS Club_Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT p.Name AS Player_Name, c.Name AS Club_Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID WHERE p.Wins_count > 2 GROUP BY c.Club_ID, c.Name HAVING COUNT(p.Player_ID) > 0
SELECT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID WHERE p.Wins_count > 2 GROUP BY c.Club_ID, c.Name HAVING COUNT(p.Player_ID) > 0
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT c.Name, ROUND(AVG(p.Earnings), 2) AS avg_earnings FROM club c JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID, c.Name ORDER BY avg_earnings DESC
SELECT c.Name, ROUND(AVG(p.Earnings), 2) AS avg_earnings FROM club c LEFT JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID, c.Name ORDER BY avg_earnings DESC
SELECT c.Manufacturer, COUNT(DISTINCT p.Club_ID) AS Club_Count FROM club c LEFT JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Manufacturer
SELECT c.Manager AS Manufacturer, COUNT(*) AS ClubCount FROM club c GROUP BY c.Manager
SELECT Manufacturer, COUNT(*) AS Manufacturer_Count FROM club GROUP BY Manufacturer ORDER BY Manufacturer_Count DESC LIMIT 1
SELECT Manufacturer, COUNT(*) as manufacturer_count FROM club GROUP BY Manufacturer ORDER BY manufacturer_count DESC LIMIT 1
SELECT c.Manager AS Manufacturer FROM club c JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Manager HAVING COUNT(DISTINCT p.Club_ID) > 1
SELECT Manufacturer FROM club WHERE Club_ID IN ( SELECT Club_ID FROM player GROUP BY Club_ID HAVING COUNT(DISTINCT Manufacturer) > 1 )
SELECT p.Country FROM player p GROUP BY p.Country HAVING COUNT(p.Player_ID) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(Player_ID) > 1
SELECT "Name" FROM "club" WHERE "Club_ID" NOT IN (SELECT DISTINCT "Club_ID" FROM "player")
SELECT c.Name FROM club c WHERE NOT EXISTS (SELECT 1 FROM player p WHERE p.Club_ID = c.Club_ID)
SELECT p.Country FROM player p WHERE p.Earnings > 1400000 OR p.Earnings < 1100000
SELECT p.Country FROM player p WHERE EXISTS ( SELECT 1 FROM player p2 WHERE p2.Club_ID = p.Club_ID AND p2.Earnings > 1400000 ) AND EXISTS ( SELECT 1 FROM player p3 WHERE p3.Club_ID = p.Club_ID AND p3.Earnings < 1100000 )
SELECT COUNT(DISTINCT player.Country) FROM player
SELECT DISTINCT Country FROM player
SELECT p.Earnings FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE p.Country IN ('Australia', 'Zimbabwe')
SELECT p.Earnings FROM player p WHERE p.Country IN ('Australia', 'Zimbabwe')
SELECT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c WHERE c.customer_id IN ( SELECT customer_id FROM Orders GROUP BY customer_id HAVING COUNT(*) > 2 ) AND c.customer_id IN ( SELECT customer_id FROM Order_Items oi GROUP BY customer_id HAVING COUNT(DISTINCT oi.product_id) >= 3 )
SELECT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.customer_id, c.customer_first_name, c.customer_last_name HAVING COUNT(DISTINCT o.order_id) > 2 AND COUNT(DISTINCT oi.order_item_id) >= 3
SELECT o.order_id, o.order_status_code, COUNT(oi.product_id) AS product_count FROM Orders o LEFT JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code ORDER BY o.order_id
SELECT o.order_id, o.order_status_code, COUNT(oi.product_id) AS product_count FROM Orders o LEFT JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code ORDER BY o.order_id
SELECT DISTINCT o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id HAVING COUNT(oi.order_item_id) > 1 OR o.date_order_placed = (SELECT MIN(date_order_placed) FROM Orders)
WITH earliest_order AS ( SELECT MIN("date_order_placed") AS earliest_date FROM "Orders" ), multi_item_orders AS ( SELECT "order_id", "date_order_placed" FROM "Order_Items" GROUP BY "order_id" HAVING COUNT("order_id") > 1 ) SELECT COALESCE(e.earliest_date, 'No orders found') AS earliest_order_date, m.order_id, m.date_order_placed AS multi_item_order_dates FROM earliest_order e CROSS JOIN multi_item_orders m ORDER BY m.date_order_placed
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id WHERE o.order_id IS NULL
SELECT customer_first_name, customer_middle_initial, customer_last_name FROM Customers WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM Orders)
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p WHERE NOT EXISTS ( SELECT 1 FROM Order_Items oi WHERE oi.product_id = p.product_id GROUP BY oi.product_id HAVING COUNT(DISTINCT oi.order_id) < 2 )
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name, p.product_price, p.product_color HAVING COUNT(DISTINCT oi.order_id) < 2
SELECT o.order_id, o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.date_order_placed HAVING COUNT(oi.order_item_id) >= 2
SELECT o.order_id, o.date_order_placed FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id HAVING COUNT(DISTINCT oi.product_id) >= 2
SELECT p.product_id, p.product_name, p.product_price FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name, p.product_price ORDER BY COUNT(oi.order_item_id) DESC LIMIT 1
SELECT p.product_id, p.product_name, p.product_price, (SELECT COUNT(*) FROM Order_Items oi WHERE oi.product_id = p.product_id) AS order_count FROM Products p ORDER BY order_count DESC LIMIT 100
SELECT o.order_id, SUM(oi.product_price) AS sum_product_prices FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id ORDER BY sum_product_prices ASC LIMIT 1
SELECT o.order_id, SUM(oi.product_price) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id ORDER BY total_cost ASC LIMIT 1
SELECT payment_method_code, COUNT(*) as payment_count FROM Customer_Payment_Methods JOIN Orders ON Customer_Payment_Methods.customer_id = Orders.customer_id GROUP BY payment_method_code ORDER BY payment_count DESC LIMIT 1
SELECT payment_method_code, COUNT(*) as customer_count FROM Customer_Payment_Methods cpm JOIN Customers c ON cpm.customer_id = c.customer_id GROUP BY payment_method_code ORDER BY customer_count DESC LIMIT 1
SELECT c.gender_code, COUNT(DISTINCT o.order_id) AS number_of_products_buying FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id LEFT JOIN Order_Items oi ON o.order_id = oi.order_id LEFT JOIN Products p ON oi.product_id = p.product_id GROUP BY c.gender_code ORDER BY c.gender_code
SELECT c.gender_code, COUNT(DISTINCT o.order_id) AS total_orders, COUNT(DISTINCT oi.product_id) AS total_products FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id LEFT JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS total_orders FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code ORDER BY total_orders DESC
SELECT c.gender_code, COUNT(o.order_id) AS total_orders FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code ORDER BY total_orders DESC
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, GROUP_CONCAT(DISTINCT pm.payment_method_code ORDER BY pm.payment_method_code SEPARATOR ', ') AS payment_methods FROM Customers c LEFT JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id GROUP BY c.customer_id, c.customer_first_name, c.customer_middle_initial, c.customer_last_name
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, GROUP_CONCAT(DISTINCT pm.payment_method_code ORDER BY pm.payment_method_code SEPARATOR ', ') AS payment_methods FROM Customers c LEFT JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id GROUP BY c.customer_id
SELECT i.invoice_number, i.invoice_status_code, i.invoice_date, s.shipment_date FROM Invoices i LEFT JOIN Shipments s ON i.invoice_number = s.invoice_number LEFT JOIN Orders o ON s.order_id = o.order_id LEFT JOIN Order_Items oi ON o.order_id = oi.order_id LEFT JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id
SELECT i.invoice_number, i.invoice_status_code, i.invoice_date, s.shipment_date FROM Invoices i LEFT JOIN Shippments s ON i.invoice_number = s.invoice_number LEFT JOIN Orders o ON s.order_id = o.order_id LEFT JOIN Order_Items oi ON o.order_id = oi.order_id LEFT JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id
SELECT p.product_name, s.shipment_date FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Ships s ON si.shipment_id = s.shipment_id JOIN Orders o ON s.order_id = o.order_id JOIN Customers c ON o.customer_id = c.customer_id
SELECT p.product_name, s.shipment_date FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id JOIN Shipments s ON o.order_id = s.order_id JOIN Shipment_Items si ON s.shipment_id = si.shipment_id GROUP BY p.product_name, s.shipment_date ORDER BY s.shipment_date
SELECT o.order_status_code AS order_status, si.shipment_tracking_number, oi.order_item_status_code AS item_status FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Ships s ON si.shipment_id = s.shipment_id WHERE o.order_status_code IS NOT NULL AND s.shipment_tracking_number IS NOT NULL
SELECT o.order_id, oi.order_item_id, oi.product_id, si.shipment_tracking_number, o.order_status_code, si.shipment_id FROM Order_Items oi JOIN Orders o ON oi.order_id = o.order_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Ships s ON si.shipment_id = s.shipment_id WHERE o.order_status_code = 'shipped' AND si.shipment_id IN ( SELECT shipment_id FROM Shipment_Items WHERE shipment_id IN ( SELECT shipment_id FROM Shipment_Items JOIN Orders o2 ON si.shipment_id = o2.order_id WHERE o2.order_status_code = 'shipped' ) )
SELECT p.product_name, p.product_color FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Shippings s ON si.shipment_id = s.shipment_id
SELECT p.product_name, p.product_color FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Ships s ON si.shipment_id = s.shipment_id JOIN Orders o ON s.order_id = o.order_id
SELECT DISTINCT p.product_name, p.product_price, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders ord ON oi.order_id = ord.order_id JOIN Customers cust ON ord.customer_id = cust.customer_id WHERE cust.gender_code = 'F' AND cust.customer_last_name IS NOT NULL
SELECT p.product_name, p.product_price, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders ord ON oi.order_id = ord.order_id JOIN Customers cust ON ord.customer_id = cust.customer_id WHERE cust.gender_code = 'F' AND cust.customer_id IN ( SELECT customer_id FROM Orders WHERE order_status_code IN ('completed', 'shipped', 'delivered') AND date_order_placed > '2023-01-01' )
SELECT i.invoice_status_code FROM Invoices i JOIN Shipment_Items si ON i.invoice_number = si.shipment_id JOIN Shipsments s ON si.shipment_id = s.shipment_id JOIN Orders o ON s.order_id = o.order_id WHERE s.shipment_id IS NULL
SELECT i.invoice_status_code FROM Invoices i JOIN Orders o ON i.invoice_number = o.invoice_number JOIN Shipment_Items si ON o.order_id = si.order_id WHERE NOT EXISTS ( SELECT 1 FROM Shipment s WHERE s.order_id = o.order_id )
SELECT o.order_id, o.date_order_placed, SUM(oi.product_price) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.date_order_placed ORDER BY o.order_id
SELECT o.order_id, o.date_order_placed, SUM( SUM( p.product_price * COALESCE(oi.quantity, 1) ) FROM Shipment_Items si JOIN Order_Items oi ON si.order_item_id = oi.order_item_id JOIN Products p ON oi.product_id = p.product_id JOIN Shippings s ON si.shipment_id = s.shipment_id JOIN Orders o ON s.order_id = o.order_id ) AS total_amount_paid FROM Orders o GROUP BY o.order_id, o.date_order_placed
SELECT COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id
SELECT COUNT(DISTINCT c.customer_id) AS unique_customers_ordered FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id
SELECT COUNT(DISTINCT "order_item_status_code") FROM "Order_Items"
SELECT COUNT(DISTINCT "order_item_status_code") AS distinct_item_status_count FROM "Order_Items"
SELECT COUNT(DISTINCT payment_method_code) FROM Customer_Payment_Methods
SELECT COUNT(DISTINCT payment_method_code) AS distinct_payment_methods FROM Customer_Payment_Methods
SELECT c.login_name, c.login_password FROM Customers c WHERE c.phone_number LIKE '+%12%'
SELECT c.login_name, c.login_password FROM Customers c WHERE c.phone_number LIKE '+12%'
SELECT DISTINCT p.product_size FROM Products p WHERE p.product_name LIKE '%Dell%'
SELECT DISTINCT p.product_size FROM Products p WHERE p.product_name LIKE '%Dell%'
SELECT p.product_id, p.product_name, p.product_price, p.product_size FROM Products p WHERE p.product_price > (SELECT AVG(product_price) FROM Products)
SELECT p.product_id, p.product_name, p.product_price, p.product_size FROM Products p WHERE p.product_price > (SELECT AVG(product_price) FROM Products)
SELECT COUNT(DISTINCT p.product_id) FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id WHERE oi.order_item_id IS NULL
SELECT COUNT(DISTINCT p.product_id) AS unordered_products FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id WHERE oi.order_item_id IS NULL
SELECT COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c LEFT JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id WHERE pm.customer_id IS NULL
SELECT COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c LEFT JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id WHERE pm.customer_id IS NULL
SELECT DISTINCT o.order_status_code, o.date_order_placed FROM Orders o ORDER BY o.order_status_code, o.date_order_placed
SELECT o.order_status_code, o.date_order_placed FROM Orders o
SELECT c.address_line_1, c.town_city, c.county, c.country FROM Customers c WHERE c.country = 'USA'
SELECT customer_last_name, customer_first_name, address_line_1, town_city, county, country FROM Customers WHERE country = 'United States'
SELECT c.customer_first_name, p.product_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
SELECT c.customer_first_name AS first_name, p.product_name AS product_name, oi.product_id AS product_id FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.customer_id, c.customer_first_name, p.product_name, oi.product_id ORDER BY c.customer_first_name, p.product_name
SELECT COUNT(DISTINCT oi.order_item_id) AS shipped_item_count FROM Order_Items oi JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id
SELECT COUNT(DISTINCT p.product_id) AS shipped_product_count FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Ships s ON si.shipment_id = s.shipment_id
SELECT AVG(product_price) AS average_product_price FROM Products
SELECT AVG(product_price) AS average_product_price FROM Products
SELECT AVG(p.product_price) AS average_product_price FROM Order_Items oi JOIN Products p ON oi.product_id = p.product_id
SELECT AVG(p.product_price) AS average_product_price FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Orders o ON oi.order_id = o.order_id WHERE o.order_id IN ( SELECT order_id FROM Shipment_Items JOIN Shipment s ON Shipment_Items.shipment_id = s.shipment_id JOIN Orders o ON s.order_id = o.order_id WHERE s.shipment_date IS NOT NULL )
SELECT c.email_address, c.town_city, c.county FROM Customers c JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id GROUP BY c.customer_id, c.email_address, c.town_city, c.county HAVING COUNT(DISTINCT pm.payment_method_code) = ( SELECT MIN(COUNT(DISTINCT payment_method_code)) FROM Customer_Payment_Methods pm2 JOIN Customers c2 ON pm2.customer_id = c2.customer_id GROUP BY c2.customer_id )
SELECT c.email_address, c.town_city, c.county FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id GROUP BY c.customer_id, c.email_address, c.town_city, c.county HAVING COUNT(DISTINCT o.order_id) = ( SELECT COUNT(DISTINCT order_id) FROM Orders GROUP BY gender_code ORDER BY COUNT(DISTINCT order_id) ASC LIMIT 1 )
SELECT o.date_order_placed FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id GROUP BY o.order_id, o.date_order_placed HAVING COUNT(pm.payment_method_code) >= 2
SELECT o.date_order_placed FROM Orders o JOIN Customer_Payment_Methods cpm ON o.customer_id = cpm.customer_id GROUP BY o.order_id, o.customer_id HAVING COUNT(cpm.payment_method_code) >= 2
SELECT "order_status_code" FROM "Orders" WHERE "order_status_code" IN ( SELECT DISTINCT "order_status_code" FROM "Orders" ORDER BY COUNT(*) DESC LIMIT 1 ) ORDER BY COUNT(*) ASC LIMIT 1
SELECT order_status_code FROM Orders GROUP BY order_status_code ORDER BY COUNT(order_status_code) ASC LIMIT 1
SELECT p.product_id, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_description HAVING COUNT(oi.order_item_id) > 3
SELECT p.product_id, p.product_description FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_description HAVING COUNT(oi.order_item_id) > 3
SELECT i.invoice_number, i.invoice_date FROM Invoices i JOIN Shipment_Items si ON i.invoice_number = si.shipment_id JOIN Ships s ON si.shipment_id = s.shipment_id GROUP BY i.invoice_number, i.invoice_date HAVING COUNT(s.shipment_id) >= 2
SELECT i.invoice_number, i.invoice_date FROM Invoices i JOIN Shipment_Items si ON i.invoice_number = s.invoice_number JOIN Ships s ON s.invoice_number = i.invoice_number GROUP BY i.invoice_number, i.invoice_date HAVING COUNT(DISTINCT s.shipment_id) >= 2
SELECT shipment_tracking_number, shipment_date FROM Shipments
SELECT shipment_tracking_number, shipment_date FROM Shipments
SELECT p.product_color, p.product_size, p.product_description FROM Products p WHERE p.product_price < (SELECT MAX(p2.product_price) FROM Products p2)
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT d.Name FROM director d JOIN program p ON d.Director_ID = p.Director_ID WHERE d.Age > (SELECT AVG(Age) FROM director)
SELECT Name FROM director WHERE Age = (SELECT MAX(Age) FROM director)
SELECT COUNT(DISTINCT Channel_ID) FROM channel WHERE Internet LIKE '%bbc%'
SELECT COUNT(DISTINCT Digital_Terrestrial_Channel) FROM channel
SELECT Title FROM program ORDER BY Start_Year DESC
SELECT d.Name, COUNT(p.Program_ID) AS Program_Count FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID, d.Name ORDER BY Program_Count DESC LIMIT 1
SELECT d.Name, d.Age FROM director d JOIN director_admin da ON d.Director_ID = da.Director_ID JOIN program p ON da.Channel_ID = p.Channel_ID AND d.Director_ID = p.Director_ID GROUP BY d.Director_ID, d.Name, d.Age HAVING COUNT(p.Program_ID) = (SELECT MAX(COUNT(program.Program_ID)) FROM director_admin da JOIN program p ON da.Channel_ID = p.Channel_ID AND da.Director_ID = p.Director_ID)
SELECT Title FROM program WHERE Start_Year = (SELECT MAX(Start_Year) FROM program)
SELECT c.Name, c.Internet FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID, c.Name, c.Internet HAVING COUNT(p.Program_ID) > 1
SELECT c.Name, COUNT(p.Program_ID) AS Program_Count FROM channel c LEFT JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Name
SELECT COUNT(DISTINCT Channel_ID) FROM channel WHERE Channel_ID NOT IN ( SELECT DISTINCT Channel_ID FROM program )
SELECT d.Name FROM director d JOIN program p ON d.Director_ID = p.Director_ID WHERE p.Title = 'Dracula'
SELECT c.Name, c.Internet FROM channel c JOIN director_admin da ON c.Channel_ID = da.Channel_ID JOIN director d ON da.Director_ID = d.Director_ID GROUP BY c.Channel_ID, c.Name, c.Internet HAVING COUNT(d.Director_ID) = (SELECT MAX(COUNT(d2.Director_ID)) FROM director_admin da2 JOIN director d2 ON da2.Director_ID = d2.Director_ID GROUP BY da2.Director_ID)
SELECT d.Name FROM director d WHERE d.Age BETWEEN 30 AND 60
SELECT c.Name FROM channel c JOIN director_admin da ON c.Channel_ID = da.Channel_ID JOIN director d ON da.Director_ID = d.Director_ID WHERE EXISTS ( SELECT 1 FROM director_admin da2 JOIN director d2 ON da2.Director_ID = d2.Director_ID WHERE d2.Age < 40 AND da2.Director_ID = da.Director_ID ) AND EXISTS ( SELECT 1 FROM director_admin da3 JOIN director d3 ON da3.Director_ID = d3.Director_ID WHERE d3.Age > 60 AND da3.Director_ID = da.Director_ID )
SELECT c.Channel_ID, c.Name FROM channel c WHERE NOT EXISTS ( SELECT 1 FROM director_admin da JOIN director d ON da.Director_ID = d.Director_ID WHERE d.Name = 'Hank Baskett' AND da.Channel_ID = c.Channel_ID )
SELECT COUNT(Radio_ID) FROM radio
SELECT Transmitter FROM radio ORDER BY ERP_kW ASC
SELECT tv_show_name, Original_Airdate FROM tv_show
SELECT Station_name FROM city_channel WHERE Affiliation != 'ABC'
SELECT Transmitter FROM radio WHERE ERP_kW NOT IN ('150', '30')
SELECT Transmitter FROM radio WHERE ERP_kW IN ( SELECT MAX(ERP_kW) FROM radio )
SELECT AVG(ERP_kW) AS average_erp FROM radio
SELECT c.Affiliation, COUNT(c.ID) AS City_Channel_Count FROM city_channel c GROUP BY c.Affiliation ORDER BY City_Channel_Count DESC
SELECT Affiliation, COUNT(*) as Affiliation_Count FROM city_channel GROUP BY Affiliation ORDER BY Affiliation_Count DESC LIMIT 1
SELECT c.Affiliation FROM city_channel c WHERE c.ID IN ( SELECT City_channel_ID FROM city_channel_radio GROUP BY City_channel_ID HAVING COUNT(DISTINCT Radio_ID) > 3 ) OR c.ID IN ( SELECT City_channel_ID FROM city_channel_tv_show GROUP BY City_channel_ID HAVING COUNT(DISTINCT tv_show_ID) > 3 ) GROUP BY c.ID, c.Affiliation HAVING COUNT(DISTINCT c.ID) > 1
SELECT c.City, cc.Station_name FROM city_channel c JOIN city_channel_radio cc ON c.ID = cc.City_channel_ID ORDER BY cc.Station_name ASC
SELECT DISTINCT r.Transmitter, c.City FROM city_channel_radio cr JOIN city_channel c ON cr.City_channel_ID = c.ID JOIN radio r ON cr.Radio_ID = r.Radio_ID
SELECT r.Transmitter AS Radio_Transmitter, c.Station_name AS Channel_Station FROM radio r JOIN city_channel_radio cr ON r.Radio_ID = cr.Radio_ID JOIN city_channel c ON cr.City_channel_ID = c.ID ORDER BY r.ERP_kW DESC
SELECT r.Transmitter, COUNT(DISTINCT cci.City_channel_ID) AS city_channel_count FROM radio r LEFT JOIN city_channel_radio cci ON r.Radio_ID = cci.Radio_ID GROUP BY r.Radio_ID, r.Transmitter
SELECT DISTINCT r.Transmitter FROM radio r LEFT JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID WHERE ccr.City_channel_ID IS NULL
SELECT v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle) AND v.Power > 6000
SELECT v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Power > 6000 ORDER BY v.Top_Speed DESC LIMIT 1
SELECT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID WHERE d.Citizenship = 'United States'
SELECT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID WHERE d.Citizenship = 'United States'
SELECT v.Driver_ID, COUNT(vd.Vehicle_ID) AS max_vehicles FROM driver v JOIN vehicle_driver vd ON v.Driver_ID = vd.Driver_ID GROUP BY v.Driver_ID HAVING COUNT(vd.Vehicle_ID) = (SELECT MAX(COUNT(vd2.Vehicle_ID)) FROM driver v2 JOIN vehicle_driver vd2 ON v2.Driver_ID = vd2.Driver_ID)
SELECT d.Driver_ID, COUNT(vd.Vehicle_ID) AS Vehicle_Count FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID GROUP BY d.Driver_ID ORDER BY Vehicle_Count DESC LIMIT 1
SELECT MAX(v.Power) AS MaximumPower, AVG(v.Power) AS AveragePower FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID JOIN driver d ON d.Driver_ID = vd.Driver_ID WHERE d.Builder = 'Zhuzhou'
SELECT MAX("Power") AS MaxPower, AVG("Power") AS AvgPower FROM "vehicle" WHERE "Builder" = 'Zhuzhou'
SELECT v.Vehicle_ID FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID JOIN driver d ON vd.Driver_ID = d.Driver_ID GROUP BY v.Vehicle_ID HAVING COUNT(vd.Driver_ID) = (SELECT MIN(COUNT(*) AS min_count) FROM vehicle_driver vd2)
SELECT v.Vehicle_ID FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID HAVING COUNT(vd.Driver_ID) = (SELECT MIN(COUNT(*) FROM vehicle_driver))
SELECT v.Top_Speed, v.Power FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Build_Year = '1996'
SELECT v.Top_Speed, v.Power FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Build_Year = '1996'
SELECT v.Vehicle_ID, v.Model, v.Build_Year, v.Builder FROM vehicle v
SELECT v.Vehicle_ID, v.Model, v.Build_Year, v.Builder FROM vehicle v
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Build_Year = '2012'
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Build_Year = '2012'
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d WHERE d.Racing_Series = 'NASCAR'
SELECT COUNT(DISTINCT d.Driver_ID) FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID WHERE d.Racing_Series = 'NASCAR'
SELECT AVG(Top_Speed) AS AverageTopSpeed FROM vehicle
SELECT AVG(Top_Speed) FROM vehicle
SELECT DISTINCT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT v.Model FROM vehicle v WHERE v.Total_Production > '100' OR v.Top_Speed > 150
SELECT v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Total_Production > '100' OR v.Top_Speed > 150
SELECT v.Model, v.Build_Year FROM vehicle v WHERE v.Model LIKE '%DJ%'
SELECT v.Model, v.Build_Year FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Model LIKE '%DJ%'
SELECT v.Model FROM vehicle v LEFT JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE vd.Driver_ID IS NULL
SELECT v.Model FROM vehicle v LEFT JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE vd.Driver_ID IS NULL
SELECT v.Vehicle_ID, v.Model FROM vehicle v WHERE v.Vehicle_ID IN ( SELECT vd.Vehicle_ID FROM vehicle_driver vd GROUP BY vd.Vehicle_ID HAVING COUNT(DISTINCT vd.Driver_ID) >= 2 ) OR v.Builder = 'Ziyang'
SELECT v.Vehicle_ID, v.Model FROM vehicle v WHERE v.Vehicle_ID IN ( SELECT vd.Vehicle_ID FROM vehicle_driver vd GROUP BY vd.Vehicle_ID HAVING COUNT(DISTINCT vd.Driver_ID) = 2 ) OR v.Builder = 'Ziyang'
SELECT v.Vehicle_ID, v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID, v.Model HAVING COUNT(vd.Driver_ID) > 2 OR EXISTS (SELECT 1 FROM driver d WHERE d.Name = 'Jeff Gordon' AND d.Driver_ID = vd.Driver_ID)
SELECT v.Vehicle_ID, v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID JOIN driver d ON vd.Driver_ID = d.Driver_ID WHERE d.Name = 'Jeff Gordon' OR (SELECT COUNT(*) FROM vehicle_driver vd2 WHERE vd2.Vehicle_ID = v.Vehicle_ID) > 2
SELECT COUNT(*) FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT COUNT(*) FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT d.Name FROM driver d ORDER BY d.Name ASC
SELECT d.Name FROM driver d ORDER BY d.Name
SELECT d.Racing_Series, COUNT(*) AS Number_of_Drivers FROM driver d LEFT JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID GROUP BY d.Racing_Series
SELECT d.Racing_Series, COUNT(*) AS Driver_Count FROM driver d LEFT JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID GROUP BY d.Racing_Series
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Model = 'DJ1'
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON v.Vehicle_ID = vd.Vehicle_ID WHERE v.Model = 'DJ1'
SELECT COUNT(*) FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM vehicle_driver)
SELECT COUNT(*) FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM vehicle_driver)
SELECT COUNT(*) FROM Exams
SELECT COUNT(*) FROM Exams
SELECT DISTINCT Exams.Subject_Code FROM Exams ORDER BY Exams.Subject_Code ASC
SELECT DISTINCT e.Subject_Code FROM Exams e JOIN Questions_in_Exams qie ON e.Exam_ID = qie.Exam_ID
SELECT e.Exam_Name, e.Exam_Date FROM Exams e WHERE e.Subject_Code != 'Database'
SELECT Exams.Exam_ID, Exams.Exam_Date, Exams.Exam_Name FROM Exams WHERE Exams.Subject_Code != 'Database'
SELECT Exams.Exam_Date FROM Exams WHERE Exams.Subject_Code LIKE '%data%' ORDER BY Exams.Exam_Date DESC
SELECT Exams.Exam_Date FROM Exams WHERE Exams.Subject_Code LIKE '%data%' ORDER BY Exams.Exam_Date DESC
SELECT q.Type_of_Question_Code, COUNT(*) AS Question_Count FROM Questions q GROUP BY q.Type_of_Question_Code ORDER BY q.Type_of_Question_Code
SELECT "Type_of_Question_Code", COUNT(*) AS occurrence_count FROM "Questions" GROUP BY "Type_of_Question_Code"
SELECT DISTINCT s.Student_Answer_Text FROM Student_Answers sa JOIN Students s ON sa.Student_ID = s.Student_ID WHERE sa.Comments = 'Normal'
SELECT DISTINCT s.Student_Answer_Text FROM Student_Answers sa JOIN Students s ON sa.Student_ID = s.Student_ID WHERE sa.Comments = 'Normal'
SELECT COUNT(DISTINCT Comments) FROM Student_Answers
SELECT COUNT(DISTINCT Comments) FROM Student_Answers WHERE Comments IS NOT NULL
SELECT s.Student_ID, s.Last_Name, s.First_Name, COUNT(SA.Student_Answer_Text) AS Answer_Count FROM Students s LEFT JOIN Student_Answers SA ON s.Student_ID = SA.Student_ID GROUP BY s.Student_ID, s.Last_Name, s.First_Name ORDER BY Answer_Count DESC
SELECT Student_Answer_Text, COUNT(*) as frequency FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY frequency DESC
SELECT s.First_Name, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID ORDER BY s.First_Name, sa.Date_of_Answer
SELECT s.First_Name, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID ORDER BY sa.Student_Answer_ID
SELECT s.Email_Adress, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID WHERE sa.Date_of_Answer IS NOT NULL ORDER BY sa.Date_of_Answer DESC
SELECT s.Email_Adress, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID ORDER BY sa.Date_of_Answer DESC
SELECT "Assessment", COUNT(*) AS assessment_count FROM "Student_Assessments" GROUP BY "Assessment" ORDER BY assessment_count ASC LIMIT 1
SELECT "Assessment", COUNT(*) AS frequency FROM "Student_Assessments" GROUP BY "Assessment" ORDER BY frequency ASC LIMIT 1
SELECT s.First_Name FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID GROUP BY s.Student_ID, s.First_Name HAVING COUNT(sa.Student_Answer_ID) >= 2 ORDER BY s.First_Name
SELECT s.First_Name FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID GROUP BY s.Student_ID, s.First_Name HAVING COUNT(sa.Student_Answer_ID) >= 2
SELECT Valid_Answer_Text, COUNT(*) AS Answer_Count FROM Valid_Answers JOIN Student_Assessments ON Valid_Answers.Valid_Answer_ID = Student_Assessments.Valid_Answer_ID GROUP BY Valid_Answer_Text ORDER BY Answer_Count DESC LIMIT 1
SELECT va.Valid_Answer_Text, COUNT(*) AS frequency FROM Valid_Answers va JOIN Student_Assessments sa ON va.Valid_Answer_ID = sa.Valid_Answer_ID GROUP BY va.Valid_Answer_Text, va.Valid_Answer_ID ORDER BY frequency DESC LIMIT 1
SELECT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT Gender_MFU AS Gender, COUNT(*) AS Number_of_Students FROM Students GROUP BY Gender_MFU
SELECT "Gender_MFU" AS "Gender_Code", COUNT(*) AS "Student_Count" FROM "Students" GROUP BY "Gender_MFU"
SELECT Last_Name FROM Students WHERE Gender_MFU IN ('F', 'M') ORDER BY Student_ID DESC
SELECT Last_Name FROM Students WHERE Gender_MFU IN ('F', 'M')
SELECT s.First_Name FROM Students s LEFT JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID WHERE sa.Student_ID IS NULL
SELECT s.First_Name FROM Students s WHERE NOT EXISTS ( SELECT 1 FROM Student_Answers sa WHERE sa.Student_ID = s.Student_ID )
SELECT s.Student_ID, sa.Student_Answer_Text FROM Student_Answers sa JOIN Students s ON sa.Student_ID = s.Student_ID WHERE sa.Comments IN ('Normal', 'Absent')
SELECT s.First_Name, s.Last_Name, sa.Student_Answer_Text FROM Student_Answers sa JOIN Students s ON sa.Student_ID = s.Student_ID WHERE sa.Comments IN ('Normal', 'Absent')
SELECT "Type_of_Question_Code" FROM "Questions" WHERE "Question_ID" IN ( SELECT "Question_ID" FROM "Questions_in_Exams" GROUP BY "Question_ID" HAVING COUNT(DISTINCT "Exam_ID") >= 3 ) GROUP BY "Type_of_Question_Code" HAVING COUNT(DISTINCT "Question_ID") >= 3
SELECT "Type_of_Question_Code" FROM "Questions" WHERE "Question_ID" IN ( SELECT DISTINCT "Question_ID" FROM "Questions_in_Exams" GROUP BY "Question_ID" HAVING COUNT("Question_ID") >= 3 )
SELECT Student_ID, First_Name, Middle_Name, Last_Name, Gender_MFU, Student_Address, Email_Adress, Cell_Mobile_Phone, Home_Phone FROM Students
SELECT s.Student_ID, s.First_Name, s.Middle_Name, s.Last_Name, s.Gender_MFU, s.Student_Address, s.Email_Adress, s.Cell_Mobile_Phone, s.Home_Phone FROM Students s
SELECT COUNT(DISTINCT customer_address) AS total_addresses FROM Customers
SELECT COUNT(DISTINCT customer_address) AS address_count FROM Customers
SELECT a.address_id, a.address_details FROM Addresses a
SELECT a.address_id, a.address_details FROM Addresses a
SELECT COUNT(*) FROM Products
SELECT COUNT(*) FROM Products
SELECT product_id, product_type_code, product_name FROM Products
SELECT product_id, product_type_code, product_name FROM Products
SELECT p.product_price FROM Products p WHERE p.product_name = 'Monitor'
SELECT p.product_price FROM Products p WHERE p.product_name LIKE '%Monitor%'
SELECT MIN(product_price) AS min_price, AVG(product_price) AS avg_price, MAX(product_price) AS max_price FROM Products
SELECT MIN(product_price) AS min_price, AVG(product_price) AS avg_price, MAX(product_price) AS max_price FROM Products
SELECT AVG(p.product_price) AS average_price FROM Products p WHERE p.product_type_code = 'Clothes'
SELECT AVG(p.product_price) AS average_price FROM Products p WHERE p.product_type_code IN ('Clothes', 'Clothing')
SELECT COUNT(*) FROM Products WHERE product_type_code = 'hardware'
SELECT COUNT(*) FROM Products WHERE product_type_code = 'Hardware'
SELECT p.product_name, p.product_price FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name, p.product_price HAVING AVG(p.product_price) > (SELECT AVG(product_price) FROM Products)
SELECT p.product_name FROM Products p WHERE p.product_price > (SELECT AVG(product_price) FROM Products)
SELECT p.product_name FROM Products p JOIN Customer_Orders co ON p.product_id = co.order_id JOIN Order_Items oi ON p.product_id = oi.product_id WHERE p.product_type_code IN ('hardware') AND p.product_price > ( SELECT AVG(product_price) FROM Products WHERE product_type_code = 'hardware' ) GROUP BY p.product_id, p.product_name
SELECT p.product_name FROM Products p JOIN Customer_Orders co ON p.product_id = co.order_id JOIN Order_Items oi ON p.product_id = oi.product_id WHERE p.product_type_code = 'Hardware' AND p.product_price > (SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Hardware')
SELECT p.product_name FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Customer_Orders co ON oi.order_id = co.order_id JOIN Customers c ON co.customer_id = c.customer_id WHERE p.product_type_code = 'Clothes' GROUP BY p.product_id, p.product_name HAVING SUM(oi.order_quantity::NUMBER) * p.product_price = (SELECT MAX(p2.product_price) FROM Products p2 WHERE p2.product_type_code = 'Clothes')
SELECT p.product_name FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id WHERE p.product_type_code = 'Clothes' GROUP BY p.product_id, p.product_name HAVING SUM(oi.order_quantity::NUMBER) > 0 ORDER BY p.product_price DESC LIMIT 1
SELECT p.product_id, p.product_name FROM Products p JOIN Customer_Orders co ON p.product_id = co.product_id JOIN Order_Items oi ON p.product_id = oi.product_id WHERE p.product_type_code = 'Hardware' GROUP BY p.product_id, p.product_name HAVING MIN(p.product_price) = (SELECT MIN(p2.product_price) FROM Products p2 WHERE p2.product_type_code = 'Hardware')
SELECT p.product_id, p.product_name FROM Products p WHERE p.product_type_code = 'Hardware' AND p.product_price = (SELECT MIN(product_price) FROM Products WHERE product_type_code = 'Hardware')
SELECT product_name FROM Products ORDER BY product_price DESC
SELECT p.product_name, p.product_price FROM Products p ORDER BY p.product_price DESC
SELECT product_id, product_type_code, product_name, product_price FROM Products WHERE product_type_code IN ('hardware', 'hardware_type') -- Adjust if specific hardware types exist ORDER BY product_price ASC
SELECT p.product_name FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Customer_Orders co ON oi.order_id = co.order_id JOIN Customers c ON co.customer_id = c.customer_id WHERE p.product_type_code = 'Hardware' ORDER BY p.product_price ASC
SELECT p.product_type_code, COUNT(p.product_id) AS product_count FROM Products p GROUP BY p.product_type_code ORDER BY product_count DESC
SELECT p.product_type_code, COUNT(p.product_id) AS product_count FROM Products p GROUP BY p.product_type_code ORDER BY product_count DESC
SELECT p.product_type_code, AVG(p.product_price) AS average_price FROM Products p GROUP BY p.product_type_code
SELECT p.product_type_code, AVG(p.product_price) AS average_price FROM Products p GROUP BY p.product_type_code ORDER BY average_price DESC
SELECT DISTINCT p.product_type_code FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_type_code HAVING COUNT(DISTINCT p.product_id) >= 2
SELECT DISTINCT p.product_type_code FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_type_code HAVING COUNT(DISTINCT p.product_id) >= 2
SELECT p.product_type_code, COUNT(*) as product_count FROM Products p GROUP BY p.product_type_code ORDER BY product_count DESC LIMIT 1
SELECT product_type_code, COUNT(*) as frequency FROM Products GROUP BY product_type_code ORDER BY frequency DESC LIMIT 1
SELECT COUNT(*) FROM Customers
SELECT COUNT(*) FROM Customers
SELECT customer_id, customer_name FROM Customers
SELECT customer_id, customer_name FROM Customers
SELECT customer_address, customer_phone, customer_email FROM Customers WHERE customer_name = 'Jeromy'
SELECT customer_address, customer_phone, customer_email FROM Customers WHERE customer_name = 'Jeromy'
SELECT c.payment_method_code, COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c GROUP BY c.payment_method_code ORDER BY customer_count DESC
SELECT c.payment_method_code, COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c GROUP BY c.payment_method_code ORDER BY customer_count DESC
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customers GROUP BY payment_method_code ORDER BY customer_count DESC LIMIT 1
SELECT payment_method_code, COUNT(*) as frequency FROM Customers GROUP BY payment_method_code ORDER BY frequency DESC LIMIT 1
SELECT c.customer_name, COUNT(DISTINCT c.payment_method_code) AS payment_method_count FROM Customers c GROUP BY c.customer_name, c.payment_method_code HAVING COUNT(DISTINCT c.payment_method_code) = (SELECT MIN(COUNT(DISTINCT payment_method_code)) FROM Customers) ORDER BY payment_method_count
SELECT c.customer_name FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id JOIN Order_Items oi ON co.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.customer_id, c.customer_name HAVING COUNT(DISTINCT c.payment_method_code) = ( SELECT MIN(count) FROM ( SELECT COUNT(DISTINCT payment_method_code) AS count FROM Customers ) AS min_counts ) AND c.payment_method_code NOT IN ( SELECT payment_method_code FROM Customers GROUP BY payment_method_code ORDER BY COUNT(payment_method_code) ASC LIMIT 1 )
SELECT c.payment_method_code, c.customer_number FROM Customers c WHERE c.customer_name = 'Jeromy'
SELECT "payment_method_code", "customer_number" FROM "Customers" WHERE "customer_name" = 'Jeromy'
SELECT DISTINCT payment_method_code FROM Customers
SELECT DISTINCT payment_method_code FROM Customers
SELECT p.product_id, p.product_type_code FROM Products p ORDER BY p.product_name
SELECT p.product_id, p.product_type_code FROM Products p ORDER BY p.product_name ASC
SELECT p.product_type_code FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_type_code ORDER BY COUNT(p.product_id) ASC LIMIT 1
SELECT DISTINCT p.product_type_code FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_type_code HAVING COUNT(DISTINCT oi.order_id) = (SELECT MIN(COUNT(DISTINCT order_id)) FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_type_code)
SELECT COUNT(DISTINCT customer_id) AS total_orders FROM Customer_Orders
SELECT COUNT(DISTINCT customer_id) AS total_orders FROM Customer_Orders
SELECT o.order_id, o.order_date, o.order_status_code FROM Customer_Orders o JOIN Customers c ON o.customer_id = c.customer_id WHERE c.customer_name = 'Jeromy'
SELECT o.order_id, o.order_date, o.order_status_code FROM Customer_Orders o JOIN Customers c ON o.customer_id = c.customer_id WHERE c.customer_name = 'Jeromy'
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count FROM Customers c LEFT JOIN Customer_Orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name ORDER BY order_count DESC
SELECT c.customer_id, c.customer_name, COUNT(co.order_id) AS order_count FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name ORDER BY order_count DESC
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name, c.customer_phone, c.customer_email ORDER BY COUNT(co.order_id) DESC LIMIT 1
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id JOIN Order_Items oi ON co.customer_id = oi.order_id GROUP BY c.customer_id, c.customer_name, c.customer_phone, c.customer_email ORDER BY COUNT(oi.order_item_id) DESC LIMIT 1
SELECT "order_status_code", COUNT(*) AS "order_count" FROM "Customer_Orders" GROUP BY "order_status_code" ORDER BY "order_count" DESC
SELECT order_status_code, COUNT(*) AS order_count FROM Customer_Orders GROUP BY order_status_code ORDER BY order_count DESC
SELECT order_status_code, COUNT(*) as order_count FROM Customer_Orders GROUP BY order_status_code ORDER BY order_count DESC LIMIT 1
SELECT order_status_code, COUNT(*) as order_count FROM Customer_Orders GROUP BY order_status_code ORDER BY order_count DESC LIMIT 1
SELECT COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id WHERE co.customer_id IS NULL
SELECT COUNT(DISTINCT c.customer_id) AS unordered_customers FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id WHERE co.customer_id IS NULL
SELECT p.product_name FROM Products p WHERE p.product_id NOT IN ( SELECT oi.product_id FROM Order_Items oi JOIN Customer_Orders co ON oi.order_id = co.order_id JOIN Customers c ON co.customer_id = c.customer_id )
SELECT p.product_name FROM Products p LEFT JOIN Order_Items oi ON p.product_id = oi.product_id WHERE oi.order_item_id IS NULL
SELECT COUNT(DISTINCT p.product_id) AS product_count FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT p.product_id) AS total_monitor_products_ordered FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id WHERE p.product_type_code = 'Monitor' GROUP BY p.product_id
SELECT COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id JOIN Order_Items oi ON co.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id JOIN Order_Items oi ON co.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE p.product_type_code = 'Monitor'
SELECT COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id
SELECT COUNT(DISTINCT c.customer_id) AS distinct_customer_count FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id
SELECT DISTINCT c.customer_id FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id WHERE co.customer_id IS NULL
SELECT c.customer_id FROM Customers c LEFT JOIN Customer_Orders co ON c.customer_id = co.customer_id WHERE co.customer_id IS NULL
SELECT o.order_id, o.order_date FROM Customer_Orders o WHERE o.order_id IN ( SELECT order_id FROM Order_Items WHERE order_quantity > '6' ) OR o.order_id IN ( SELECT oi.order_id FROM Order_Items oi JOIN (SELECT COUNT(*) as total_count FROM Order_Items WHERE order_id = oi.order_id) c ON c.total_count > 3 )
SELECT DISTINCT o.order_id, o.order_date FROM Order_Items oi JOIN Customer_Orders o ON oi.order_id = o.order_id WHERE oi.order_quantity > '6' OR (SELECT COUNT(*) FROM Order_Items oi2 WHERE oi2.order_id = oi.order_id) > 3
SELECT COUNT(*) FROM building
SELECT COUNT(*) FROM building
SELECT "Name" FROM "building" ORDER BY "Number_of_Stories" ASC
SELECT "Name" FROM "building" ORDER BY "Number_of_Stories" ASC
SELECT "Address" FROM "building" ORDER BY "Completed_Year" DESC
SELECT "Address" FROM "building" ORDER BY "Completed_Year" DESC
SELECT MAX("Number_of_Stories") FROM "building" WHERE "Completed_Year" != 1980
SELECT MAX("Number_of_Stories") FROM "building" WHERE "Completed_Year" != 1980
SELECT AVG(Population) AS AveragePopulation FROM region
SELECT AVG(Population) FROM region
SELECT "Name" FROM "region" ORDER BY "Name" ASC
SELECT "Name" FROM "region" ORDER BY "Name" ASC
SELECT "Capital" FROM "region" WHERE "Area" > 10000
SELECT "Capital" FROM "region" WHERE "Area" > 10000
SELECT "Capital" FROM "region" WHERE "Population" = (SELECT MAX("Population") FROM "region")
SELECT "Capital" FROM "region" WHERE "Population" = (SELECT MAX("Population") FROM "region")
SELECT "region".Name FROM "region" ORDER BY "Area" DESC LIMIT 5
SELECT r.Name FROM region r ORDER BY r.Area DESC LIMIT 5
SELECT b.Name AS Building_Name, r.Name AS Region_Name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT b.Name AS Building_Name, r.Name AS Region_Name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT r.Name FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID, r.Name HAVING COUNT(b.Building_ID) > 1
SELECT r.Name FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID, r.Name HAVING COUNT(b.Building_ID) > 1
SELECT "Capital" FROM "region" JOIN ( SELECT "Region_ID", COUNT(*) AS Building_Count FROM "building" GROUP BY "Region_ID" ORDER BY Building_Count DESC LIMIT 1 ) AS MaxBuildings ON "region"."Region_ID" = MaxBuildings."Region_ID"
SELECT r.Name, r.Capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID, r.Name, r.Capital HAVING COUNT(b.Building_ID) = (SELECT MAX(COUNT(building.Building_ID)) FROM region JOIN building ON region.Region_ID = building.Region_ID)
SELECT b.Address, r.Capital FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT b.Address, r.Name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT SUM(Number_of_Stories) AS TotalStories FROM building WHERE Region_ID IN (SELECT Region_ID FROM region WHERE Name = 'Abruzzo')
SELECT b.Number_of_Stories FROM building b JOIN region r ON b.Region_ID = r.Region_ID WHERE r.Name = 'Abruzzo'
SELECT "Completed_Year", COUNT("Building_ID") AS "Number_of_Buildings" FROM "building" GROUP BY "Completed_Year" ORDER BY "Completed_Year"
SELECT "Completed_Year", COUNT(*) AS "Number_of_Buildings" FROM "building" GROUP BY "Completed_Year"
SELECT r.Completed_Year AS Year, COUNT(b.Building_ID) AS NumberOfBuildings FROM building b JOIN region r ON b.Region_ID = r.Region_ID GROUP BY r.Completed_Year ORDER BY NumberOfBuildings DESC LIMIT 1
SELECT MAX(Completed_Year) AS YearWithMostBuildings FROM building
SELECT "region".Name FROM "region" WHERE "region".Region_ID NOT IN ( SELECT DISTINCT "building".Region_ID FROM "building" )
SELECT "Region_ID", "Name" FROM "region" WHERE NOT EXISTS ( SELECT 1 FROM "building" WHERE "Region_ID" = "region"."Region_ID" )
SELECT DISTINCT b.Completed_Year FROM building b WHERE b.Number_of_Stories > 20 OR b.Number_of_Stories < 15
SELECT DISTINCT Completed_Year FROM building WHERE Number_of_Stories > 20 OR Number_of_Stories < 15
SELECT DISTINCT "Address" FROM "building"
SELECT DISTINCT "Address" FROM "building"
SELECT "Completed_Year" FROM "building" ORDER BY "Number_of_Stories" DESC
SELECT "Completed_Year" FROM "building" ORDER BY "Number_of_Stories" DESC
SELECT Channel_Details FROM Channels ORDER BY Channel_Details ASC
SELECT Channel_Details FROM Channels ORDER BY Channel_Details ASC
SELECT COUNT(DISTINCT "Service_ID") FROM "Services"
SELECT COUNT(DISTINCT "Service_ID") FROM "Services"
SELECT "Analytical_Layer_Type_Code", COUNT(*) AS Count FROM "Analytical_Layer" GROUP BY "Analytical_Layer_Type_Code" ORDER BY Count DESC LIMIT 1
SELECT Analytical_Layer_Type_Code, COUNT(*) AS Frequency FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code ORDER BY Frequency DESC LIMIT 1
SELECT s."Service_ID", s."Service_Details" FROM "Customers_and_Services" cas JOIN "Customers" c ON cas."Customer_ID" = c."Customer_ID" JOIN "Services" s ON cas."Service_ID" = s."Service_ID" WHERE c."Customer_Details" LIKE '%Hardy Kutch%'
SELECT s.Service_Details FROM Customers_and_Services cas JOIN Customers c ON cas.Customer_ID = c.Customer_ID JOIN Services s ON cas.Service_ID = s.Service_ID WHERE c.Customer_Details = 'Hardy Kutch'
SELECT s."Service_ID", s."Service_Details" FROM "Services" s JOIN ( SELECT "Service_ID", COUNT(*) as usage_count FROM "Customers_and_Services" GROUP BY "Service_ID" HAVING COUNT(*) > 3 ) AS service_counts ON s."Service_ID" = service_counts."Service_ID"
SELECT s."Service_ID", s."Service_Details" FROM "Services" s JOIN ( SELECT "Service_ID", COUNT(*) as usage_count FROM "Customers_and_Services" GROUP BY "Service_ID" HAVING COUNT(*) > 3 ) AS frequent_services ON s."Service_ID" = frequent_services."Service_ID"
SELECT c.Customer_ID, c.Customer_Details, (SELECT COUNT(*) FROM Customers_and_Services cas JOIN Customer_Interactions ci ON cas.Customer_ID = ci.Customer_ID WHERE cas.Customer_ID = c.Customer_ID) AS total_service_uses FROM Customers c ORDER BY total_service_uses DESC LIMIT 1
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID GROUP BY c.Customer_ID, c.Customer_Details HAVING COUNT(cas.Service_ID) = (SELECT MAX(count) FROM ( SELECT COUNT(*) AS count FROM Customers_and_Services GROUP BY Customer_ID ))
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID JOIN Services s ON cas.Service_ID = s.Service_ID GROUP BY c.Customer_ID, c.Customer_Details HAVING COUNT(DISTINCT s.Service_ID) = (SELECT MAX(COUNT(DISTINCT Service_ID)) FROM Customers_and_Services)
SELECT c.Customer_ID, c.Customer_Details, (SELECT COUNT(DISTINCT s.Service_ID) FROM Customers_and_Services cas JOIN Services s ON cas.Service_ID = s.Service_ID WHERE cas.Customer_ID = c.Customer_ID) AS Service_Count FROM Customers c ORDER BY Service_Count DESC LIMIT 1
SELECT c.Customer_ID, c.Customer_Details FROM Customers c LEFT JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID WHERE cas.Customer_ID IS NULL
SELECT c.Customer_ID, c.Customer_Details FROM Customers c LEFT JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID WHERE cas.Customer_ID IS NULL
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID JOIN Services s ON cas.Service_ID = s.Service_ID JOIN ( SELECT s.Service_ID, COUNT(*) as usage_count FROM Customers_and_Services cas JOIN Services s ON cas.Service_ID = s.Service_ID GROUP BY s.Service_ID ORDER BY usage_count ASC LIMIT 1 ) min_usage ON s.Service_ID = min_usage.Service_ID JOIN Customer_Interactions ci ON cas.Customer_ID = ci.Customer_ID AND s.Service_ID = ci.Service_ID
SELECT c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID JOIN Services s ON cas.Service_ID = s.Service_ID JOIN ( SELECT s.Service_ID, COUNT(*) as usage_count FROM Customers_and_Services cas JOIN Services s ON cas.Service_ID = s.Service_ID GROUP BY s.Service_ID ) min_usage ON s.Service_ID = min_usage.Service_ID WHERE usage_count = (SELECT MIN(usage_count) FROM min_usage)
SELECT COUNT(DISTINCT "Customers_and_Services_ID") FROM "Customers_and_Services"
SELECT COUNT(DISTINCT c.Customer_ID) AS total_customers, COUNT(DISTINCT s.Service_ID) AS total_services FROM Customers c LEFT JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID LEFT JOIN Services s ON cas.Service_ID = s.Service_ID
SELECT c.Customer_ID, c.Customer_Details FROM Customers c WHERE c.Customer_Details LIKE '%Kutch%'
SELECT c.Customer_ID, c.Customer_Details FROM Customers c WHERE c.Customer_Details LIKE '%Kutch%'
SELECT s."Service_ID", s."Service_Details" FROM "Services" s JOIN "Customers_and_Services" cas ON s."Service_ID" = cas."Service_ID" JOIN "Customers" c ON cas."Customer_ID" = c."Customer_ID" WHERE c."Customer_Details" LIKE '%Hardy Kutch%' UNION SELECT s."Service_ID", s."Service_Details" FROM "Customer_Interactions" ci JOIN "Services" s ON ci."Service_ID" = s."Service_ID" WHERE ci."Status_Code" = 'good'
SELECT s."Service_ID", s."Service_Details" FROM "Services" s WHERE s."Service_ID" IN ( SELECT c."Service_ID" FROM "Customers_and_Services" c WHERE c."Customer_ID" IN ( SELECT c."Customer_ID" FROM "Customers" c WHERE c."Customer_Details" LIKE '%Hardy Kutch%' ) ) OR EXISTS ( SELECT 1 FROM "Customer_Interactions" ci JOIN "Services" s ON ci."Service_ID" = s."Service_ID" WHERE ci."Status_Code" = 'good' AND ci."Customer_ID" IN ( SELECT c."Customer_ID" FROM "Customers" c WHERE c."Customer_Details" LIKE '%Hardy Kutch%' ) )
SELECT s."Service_ID", s."Service_Details" FROM Services s JOIN Customers_and_Services cas ON s."Service_ID" = cas."Service_ID" JOIN Customers c ON c."Customer_ID" = cas."Customer_ID" JOIN Customer_Interactions ci ON c."Customer_ID" = ci."Customer_ID" JOIN Integration_Platform ip ON ci."Customer_Interaction_ID" = ip."Customer_Interaction_ID" WHERE c."Customer_Details" LIKE '%Hardy Kutch%' AND ci."Status_Code" = 'bad'
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID JOIN Customers c ON cas.Customer_ID = c.Customer_ID JOIN Customer_Interactions ci ON c.Customer_ID = ci.Customer_ID WHERE c.Customer_Details LIKE '%Hardy Kutch%' AND ci.Status_Code = 'bad' AND ci.Service_ID = s.Service_ID
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customer_Interactions ci ON s.Service_ID = ci.Service_ID JOIN Channels c ON ci.Channel_ID = c.Channel_ID WHERE c.Channel_Details LIKE '%15 ij%' OR c.Channel_Details = '15 ij'
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customer_Interactions ci ON s.Service_ID = ci.Service_ID JOIN Channels c ON ci.Channel_ID = c.Channel_ID AND c.Channel_Details = '15 ij' JOIN Customers_and_Services cas ON ci.Customer_ID = cas.Customer_ID AND ci.Service_ID = cas.Service_ID
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID JOIN Customer_Interactions ci ON cas.Customer_ID = ci.Customer_ID JOIN Channels ch ON ci.Channel_ID = ch.Channel_ID WHERE ci.Status_Code = 'Stuck' AND ci.Services_and_Channels_Details LIKE '%bad%'
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON c.Customer_ID = ci.Customer_ID JOIN Channels ch ON ci.Channel_ID = ch.Channel_ID JOIN Services s ON ci.Service_ID = s.Service_ID WHERE ci.Status_Code = 'Stuck' AND ci.Services_and_Channels_Details LIKE '%bad%'
SELECT COUNT(*) FROM Integration_Platform WHERE Integration_Platform_Details LIKE '%successful%'
SELECT COUNT(Integration_Platform_ID) FROM Integration_Platform WHERE Integration_Platform_Details LIKE '%Success%'
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID JOIN Customer_Interactions ci ON cas.Customer_ID = ci.Customer_ID JOIN Integration_Platform ip ON ci.Customer_Interaction_ID = ip.Customer_Interaction_ID WHERE ip.Integration_Platform_Details LIKE '%failed%' OR ip.Integration_Platform_Details LIKE '%error%' OR ip.Integration_Platform_Details LIKE '%failure%'
SELECT c.Customer_ID, c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON c.Customer_ID = ci.Customer_ID JOIN Integration_Platform ip ON ci.Customer_Interaction_ID = ip.Customer_Interaction_ID WHERE ip.Integration_Platform_Details = 'Fail'
SELECT s."Service_ID", s."Service_Details" FROM "Services" s WHERE NOT EXISTS ( SELECT 1 FROM "Customers_and_Services" cas WHERE cas."Service_ID" = s."Service_ID" )
SELECT s.Service_Details FROM Services s LEFT JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID LEFT JOIN Customers c ON cas.Customer_ID = c.Customer_ID WHERE cas.Customer_ID IS NULL
SELECT al.Analytical_Layer_Type_Code, COUNT(al.Analytical_ID) AS Usage_Count FROM Analytical_Layer al GROUP BY al.Analytical_Layer_Type_Code ORDER BY Usage_Count DESC
SELECT al.Analytical_Layer_Type_Code, COUNT(al.Analytical_ID) AS Usage_Count FROM Analytical_Layer al GROUP BY al.Analytical_Layer_Type_Code ORDER BY Usage_Count DESC
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID JOIN Customer_Interactions ci ON cas.Customer_ID = ci.Customer_ID AND ci.Service_ID = s.Service_ID WHERE ci.Status_Code = 'unsatisfied'
SELECT s.Service_ID, s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID JOIN Customer_Interactions ci ON cas.Customer_ID = ci.Customer_ID AND ci.Service_ID = s.Service_ID WHERE ci.Status_Code = 'unsatisfied'
SELECT COUNT(*) FROM Vehicles
SELECT COUNT(*) FROM Vehicles
SELECT name FROM Vehicles ORDER BY Model_year DESC
SELECT v.name, v.Model_year FROM Vehicles v ORDER BY v.Model_year DESC
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles"
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles"
SELECT v.name, v.Type_of_powertrain, v.Annual_fuel_cost FROM Vehicles v WHERE v.Model_year IN (2013, 2014)
SELECT v.name, v.Type_of_powertrain, v.Annual_fuel_cost FROM Vehicles v WHERE v.Model_year IN (2013, 2014)
SELECT DISTINCT "Type_of_powertrain" FROM "Vehicles" WHERE "Model_year" IN (2013, 2014)
SELECT DISTINCT v.Type_of_powertrain FROM Vehicles v WHERE v.Model_year IN (2013, 2014) GROUP BY v.Type_of_powertrain HAVING COUNT(DISTINCT v.id) > 1
SELECT "Type_of_powertrain", COUNT(*) AS "Number_of_Vehicles" FROM "Vehicles" GROUP BY "Type_of_powertrain" ORDER BY "Number_of_Vehicles" DESC
SELECT v.Type_of_powertrain, COUNT(v.id) AS vehicle_count FROM Vehicles v GROUP BY v.Type_of_powertrain ORDER BY vehicle_count DESC
SELECT "Type_of_powertrain", COUNT(*) AS vehicle_count FROM "Vehicles" GROUP BY "Type_of_powertrain" ORDER BY vehicle_count DESC LIMIT 1
SELECT "Type_of_powertrain", COUNT(*) AS count FROM "Vehicles" GROUP BY "Type_of_powertrain" ORDER BY count DESC LIMIT 1
SELECT v.id, v.name, v.Model_year, v.Type_of_powertrain, v.Cost_per_25_miles, v.Annual_fuel_cost, MIN(v.Annual_fuel_cost) OVER (PARTITION BY v.id) AS min_annual_fuel_cost, MAX(v.Annual_fuel_cost) OVER (PARTITION BY v.id) AS max_annual_fuel_cost, AVG(v.Annual_fuel_cost) OVER (PARTITION BY v.id) AS avg_annual_fuel_cost FROM Vehicles v
SELECT MIN(V.Annual_fuel_cost), MAX(V.Annual_fuel_cost), AVG(V.Annual_fuel_cost) FROM Vehicles V
SELECT v.name, v.Model_year FROM Vehicles v WHERE v.City_fuel_economy_rate <= v.Highway_fuel_economy_rate
SELECT v.name, v.Model_year FROM Vehicles v WHERE v.City_fuel_economy_rate <= v.Highway_fuel_economy_rate
SELECT v.Type_of_powertrain, AVG(v.Annual_fuel_cost) AS avg_annual_fuel_cost FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.Type_of_powertrain HAVING COUNT(v.id) >= 2 ORDER BY avg_annual_fuel_cost DESC
SELECT v.Type_of_powertrain, AVG(v.Annual_fuel_cost) AS average_annual_fuel_cost FROM Vehicles v GROUP BY v.Type_of_powertrain HAVING COUNT(v.id) >= 2 ORDER BY v.Type_of_powertrain
SELECT name, age, membership_credit FROM Customers
SELECT name, age, membership_credit FROM Customers
SELECT name, age FROM Customers WHERE membership_credit = (SELECT MAX(membership_credit) FROM Customers)
SELECT c.name, c.age FROM Customers c JOIN Renting_history rh ON c.id = rh.customer_id JOIN Discount d ON d.id = rh.discount_id JOIN Vehicles v ON v.id = rh.vehicles_id WHERE d.membership_credit = ( SELECT MAX(membership_credit) FROM Discount )
SELECT AVG(Customers.age) FROM Customers WHERE Customers.age > (SELECT AVG(Customers.age) FROM Customers)
SELECT AVG(Customers.age) FROM Customers WHERE Customers.id IN ( SELECT customer_id FROM Renting_history GROUP BY customer_id HAVING SUM(1) > 0 ) AND Customers.membership_credit > (SELECT AVG(membership_credit) FROM Customers)
SELECT id, name, membership_credit FROM Discount
SELECT id, name, membership_credit FROM Discount
SELECT v.name AS vehicle_name, SUM(r.total_hours) AS total_renting_hours FROM Vehicles v LEFT JOIN Renting_history r ON v.id = r.vehicles_id GROUP BY v.id, v.name ORDER BY total_renting_hours DESC
SELECT v.name AS vehicle_name, SUM(rh.total_hours) AS total_rental_hours FROM Vehicles v LEFT JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id, v.name ORDER BY total_rental_hours DESC
SELECT v.name FROM Vehicles v WHERE NOT EXISTS ( SELECT 1 FROM Renting_history rh WHERE rh.vehicles_id = v.id )
SELECT v.name FROM Vehicles v WHERE NOT EXISTS ( SELECT 1 FROM Renting_history rh WHERE rh.vehicles_id = v.id )
SELECT c.name FROM Customers c JOIN Renting_history rh ON c.id = rh.customer_id GROUP BY c.id, c.name HAVING COUNT(rh.id) >= 2
SELECT c.name FROM Customers c JOIN Renting_history rh ON c.id = rh.customer_id GROUP BY c.id, c.name HAVING COUNT(rh.id) >= 2
SELECT v.name, v.Model_year FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id, v.name, v.Model_year HAVING COUNT(rh.id) = (SELECT MAX(rh2.total_hours) FROM Renting_history rh2 GROUP BY rh2.vehicles_id)
SELECT v.name, v.Model_year FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id, v.name, v.Model_year HAVING COUNT(rh.id) = (SELECT MAX(total_hours) FROM Renting_history)
SELECT v.name FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id, v.name ORDER BY SUM(rh.total_hours) DESC
SELECT v.name FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id, v.name ORDER BY SUM(rh.total_hours) DESC
SELECT d.name FROM Discount d JOIN Renting_history rh ON d.id = rh.discount_id GROUP BY d.id, d.name HAVING COUNT(rh.id) = (SELECT MAX(COUNT(*) FROM Renting_history rh2 GROUP BY rh2.discount_id))
SELECT d.name FROM Discount d JOIN Renting_history rh ON d.id = rh.discount_id GROUP BY d.id, d.name HAVING COUNT(rh.id) = (SELECT MAX(COUNT(*) FROM Renting_history rh2 JOIN Discount d2 ON rh2.discount_id = d2.id GROUP BY d2.id))
SELECT v.name, v.Type_of_powertrain FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id WHERE rh.total_hours > 30
SELECT v.name, v.Type_of_powertrain FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id WHERE EXISTS ( SELECT 1 FROM Renting_history rh2 WHERE rh2.vehicles_id = v.id AND rh2.total_hours > 30 )
SELECT v.Type_of_powertrain, AVG(v.City_fuel_economy_rate) AS avg_city_fuel_rate, AVG(v.Highway_fuel_economy_rate) AS avg_highway_fuel_rate FROM Vehicles v GROUP BY v.Type_of_powertrain
SELECT v.Type_of_powertrain, AVG(v.City_fuel_economy_rate) AS avg_city_fuel_economy, AVG(v.Highway_fuel_economy_rate) AS avg_highway_fuel_economy FROM Vehicles v GROUP BY v.Type_of_powertrain
SELECT AVG(amount_of_loan) AS average_loan_amount FROM Student_Loans
SELECT AVG(amount_of_loan) AS average_loan_amount FROM Student_Loans
SELECT s.student_id, s.bio_data FROM Students s LEFT JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id HAVING COUNT(c.class_id) >= 2 UNION SELECT s.student_id, s.bio_data FROM Students s LEFT JOIN Detention d ON s.student_id = d.student_id GROUP BY s.student_id HAVING COUNT(d.detention_id) < 2 UNION SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_id IN ( SELECT c.student_id FROM Classes c GROUP BY c.student_id HAVING COUNT(c.class_id) >= 2 ) OR s.student_id IN ( SELECT d.student_id FROM Detention d GROUP BY d.student_id HAVING COUNT(d.detention_id) < 2 )
SELECT s.student_id, s.bio_data FROM Students s WHERE ( SELECT COUNT(*) FROM Classes c WHERE c.student_id = s.student_id ) >= 2 OR ( SELECT COUNT(*) FROM Detention d WHERE d.student_id = s.student_id ) < 2
SELECT t.teacher_details FROM Teachers t WHERE EXISTS ( SELECT 1 FROM Classes c WHERE c.teacher_id = t.teacher_id AND c.class_details LIKE '%data%' AND NOT EXISTS ( SELECT 1 FROM Classes c2 WHERE c2.teacher_id = t.teacher_id AND c2.class_details LIKE 'net%' ) )
SELECT t.teacher_details FROM Teachers t WHERE t.teacher_id IN ( SELECT c.teacher_id FROM Classes c WHERE c.class_details LIKE '%data%' AND NOT EXISTS ( SELECT 1 FROM Classes c2 WHERE c2.teacher_id = t.teacher_id AND c2.class_details LIKE 'net%' ) )
SELECT s.student_id, s.bio_data FROM Students s WHERE NOT EXISTS ( SELECT 1 FROM Detention d WHERE d.student_id = s.student_id ) AND NOT EXISTS ( SELECT 1 FROM Student_Loans l WHERE l.student_id = s.student_id )
SELECT s.student_id, s.bio_data FROM Students s WHERE NOT EXISTS ( SELECT 1 FROM Detention d WHERE d.student_id = s.student_id ) AND NOT EXISTS ( SELECT 1 FROM Student_Loans l WHERE l.student_id = s.student_id )
SELECT s.student_id, sl.amount_of_loan, sl.date_of_loan FROM Student_Loans sl JOIN Students s ON sl.student_id = s.student_id JOIN Achievements a ON s.student_id = a.student_id GROUP BY s.student_id, sl.student_id, sl.amount_of_loan, sl.date_of_loan HAVING COUNT(a.achievement_id) >= 2
SELECT s.student_id, sl.amount_of_loan, sl.date_of_loan FROM Students_Addresses sa JOIN Students s ON sa.student_id = s.student_id JOIN Student_Events se ON s.student_id = se.student_id JOIN Achievements a ON se.student_id = a.student_id JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE a.achievement_id IN ( SELECT achievement_id FROM Achievements GROUP BY achievement_id HAVING COUNT(*) > 1 ) GROUP BY s.student_id, sl.student_id HAVING COUNT(a.achievement_id) >= 2
SELECT t.teacher_id, t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id GROUP BY t.teacher_id, t.teacher_details HAVING COUNT(c.class_id) = (SELECT MAX(class_count) FROM ( SELECT COUNT(*) AS class_count FROM Classes GROUP BY teacher_id ))
SELECT t.teacher_id, t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id GROUP BY t.teacher_id, t.teacher_details HAVING COUNT(c.class_id) = (SELECT MAX(class_count) FROM ( SELECT COUNT(*) AS class_count FROM Classes GROUP BY teacher_id ))
SELECT DISTINCT d.detention_summary AS detention_summary FROM Detention d JOIN Ref_Detention_Type dt ON d.detention_type_code = dt.event_type_code
SELECT DISTINCT d.detention_summary AS detention_summary FROM Detention d JOIN Ref_Detention_Type dt ON d.detention_type_code = dt.event_type_code
SELECT s.student_id, s.bio_data, s.student_details, aa.address_type_description FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Ref_Address_Types aa ON sa.address_type_code = aa.address_type_code GROUP BY s.student_id, s.bio_data, s.student_details, aa.address_type_description
SELECT s.student_id, s.bio_data, s.student_details, aa.address_type_description FROM Students s LEFT JOIN Students_Addresses sa ON s.student_id = sa.student_id LEFT JOIN Ref_Address_Types aa ON sa.address_type_code = aa.address_type_code GROUP BY s.student_id, s.bio_data, s.student_details, aa.address_type_description ORDER BY s.student_id
SELECT s.student_id, s.bio_data, a.address_details FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Addresses a ON sa.address_id = a.address_id WHERE sa.date_to IS NULL OR sa.date_to > CURRENT_TIMESTAMP
SELECT s.student_id, s.bio_data, a.address_details FROM Students s LEFT JOIN Students_Addresses sa ON s.student_id = sa.student_id LEFT JOIN Addresses a ON sa.address_id = a.address_id WHERE sa.student_id IS NOT NULL OR a.address_details IS NOT NULL
SELECT s.student_id, s.bio_data, t.date_of_transcript FROM Students s LEFT JOIN Transcripts t ON s.student_id = t.student_id
SELECT s.student_id, s.bio_data, t.date_of_transcript FROM Students s LEFT JOIN Transcripts t ON s.student_id = t.student_id
WITH common_behaviour AS ( SELECT behaviour_monitoring_details, COUNT(*) AS count FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY count DESC LIMIT 1 ) SELECT s.student_id, s.bio_data, s.student_details, b.behaviour_monitoring_details FROM Students s JOIN Behaviour_Monitoring b ON s.student_id = b.student_id JOIN common_behaviour cb ON b.behaviour_monitoring_details = cb.behaviour_monitoring_details GROUP BY s.student_id, s.bio_data, s.student_details, b.behaviour_monitoring_details ORDER BY s.student_id
SELECT behaviour_monitoring_details, COUNT(*) as count FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY count DESC LIMIT 1
SELECT s.student_id, s.bio_data, s.student_details FROM Students s JOIN Transcripts t ON s.student_id = t.student_id JOIN ( SELECT student_id, COUNT(*) as count FROM Behaviour_Monitoring GROUP BY student_id HAVING COUNT(*) = ( SELECT COUNT(DISTINCT student_id) FROM Behaviour_Monitoring ) ) b ON s.student_id = b.student_id WHERE s.student_id IN ( SELECT student_id FROM Behaviour_Monitoring GROUP BY student_id HAVING COUNT(*) = 3 )
SELECT s.student_id, s.bio_data, s.student_details FROM Students s JOIN Transcripts t ON s.student_id = t.student_id JOIN Behaviour_Monitoring b ON s.student_id = b.student_id GROUP BY s.student_id HAVING COUNT(DISTINCT b.behaviour_monitoring_details) = 3 AND COUNT(*) = ( SELECT COUNT(DISTINCT b.behaviour_monitoring_details) FROM Behaviour_Monitoring b JOIN Students s ON b.student_id = s.student_id GROUP BY b.student_id ORDER BY COUNT(DISTINCT b.behaviour_monitoring_details) DESC LIMIT 1 )
SELECT s.student_id, s.bio_data FROM Students s JOIN Transcripts t ON s.student_id = t.student_id JOIN Behaviour_Monitoring b ON s.student_id = b.student_id GROUP BY s.student_id, s.bio_data HAVING COUNT(DISTINCT b.behaviour_monitoring_details) = 1 AND ( SELECT COUNT(*) FROM Behaviour_Monitoring b2 WHERE b2.student_id = s.student_id GROUP BY b2.student_id HAVING COUNT(DISTINCT b2.behaviour_monitoring_details) > 1 ) = 0
SELECT s.student_id, s.bio_data FROM Students s JOIN ( SELECT student_id, COUNT(*) as count FROM Behaviour_Monitoring GROUP BY student_id ORDER BY count DESC LIMIT 1 ) b ON s.student_id = b.student_id
SELECT s.student_id, s.bio_data, se.event_date FROM Students s JOIN Student_Events se ON s.student_id = se.student_id
SELECT s.student_id, s.bio_data, se.event_date FROM Students s JOIN Student_Events se ON s.student_id = se.student_id
SELECT r.event_type_description, COUNT(DISTINCT s.student_id) AS student_count FROM Ref_Event_Types r JOIN Student_Events se ON r.event_type_code = se.event_type_code GROUP BY r.event_type_code, r.event_type_description ORDER BY student_count DESC LIMIT 1
SELECT r.event_type_code, r.event_type_description, COUNT(DISTINCT s.student_id) AS student_count FROM Ref_Event_Types r JOIN Student_Events se ON r.event_type_code = se.event_type_code GROUP BY r.event_type_code, r.event_type_description ORDER BY student_count DESC LIMIT 1
SELECT a.achievement_details, ra.achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type ra ON a.achievement_type_code = ra.achievement_type_code
SELECT a.achievement_details, ra.achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type ra ON a.achievement_type_code = ra.achievement_type_code JOIN Students s ON a.student_id = s.student_id
SELECT COUNT(DISTINCT t.teacher_id) AS teacher_count FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Students s ON c.student_id = s.student_id LEFT JOIN Achievements a ON s.student_id = a.student_id WHERE a.achievement_id IS NULL
SELECT COUNT(DISTINCT t.teacher_id) AS teacher_count FROM Teachers t WHERE NOT EXISTS ( SELECT 1 FROM Achievements a WHERE a.student_id IN ( SELECT s.student_id FROM Students s JOIN Classes c ON s.student_id = c.student_id WHERE c.teacher_id = t.teacher_id ) )
SELECT "date_of_transcript", "transcript_details" FROM "Transcripts"
SELECT t.transcript_id, t.date_of_transcript, t.transcript_details FROM Transcripts t JOIN Students s ON t.student_id = s.student_id
SELECT a.achievement_type_code, a.achievement_details, a.date_achievement FROM Achievements a
SELECT a.achievement_type_code, a.achievement_details, a.date_achievement FROM Achievements a
SELECT detention.datetime_detention_start, detention.datetime_detention_end FROM Detention JOIN Students ON Detention.student_id = Students.student_id
SELECT detention.detention_id, detention.datetime_detention_start, detention.datetime_detention_end FROM Detention detention ORDER BY detention.student_id, detention.datetime_detention_start
SELECT s.student_id, s.bio_data, s.student_details FROM Students s WHERE s.student_details LIKE '%Suite%' OR s.bio_data LIKE '%Suite%'
SELECT s.student_id, s.bio_data FROM Students s WHERE s.student_details LIKE '%Suite%'
SELECT t.teacher_id, t.teacher_details, s.student_id, s.bio_data, s.student_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Students s ON c.student_id = s.student_id
SELECT t.teacher_details, s.bio_data, s.student_details FROM Classes c JOIN Teachers t ON c.teacher_id = t.teacher_id JOIN Students s ON c.student_id = s.student_id GROUP BY t.teacher_id, s.student_id
WITH max_courses AS ( SELECT teacher_id, COUNT(*) AS course_count FROM Classes GROUP BY teacher_id ORDER BY course_count DESC LIMIT 1 ), teacher_ids AS ( SELECT teacher_id FROM max_courses ) SELECT MAX(course_count) AS max_courses, (SELECT teacher_id FROM teacher_ids) AS teacher_id FROM max_courses
SELECT t.teacher_id, COUNT(c.class_id) AS course_count FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id GROUP BY t.teacher_id ORDER BY course_count DESC LIMIT 1
WITH max_courses AS ( SELECT MAX(COUNT(DISTINCT c.student_id)) AS max_student_count FROM Classes c GROUP BY c.student_id ), student_with_max_courses AS ( SELECT s.student_id FROM Students s JOIN max_courses mc ON s.student_id = ( SELECT student_id FROM Classes c GROUP BY c.student_id ORDER BY COUNT(DISTINCT c.student_id) DESC LIMIT 1 ) ) SELECT (SELECT max_student_count FROM max_courses) AS max_courses_taken, (SELECT student_id FROM student_with_max_courses) AS student_id_with_max_courses
SELECT s.student_id, COUNT(c.class_id) AS course_count FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id ORDER BY course_count DESC LIMIT 1
SELECT s.student_id, s.bio_data, s.student_details FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id HAVING COUNT(c.class_id) = 2
SELECT s.student_id, s.bio_data, s.student_details FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id HAVING COUNT(c.class_id) = 2
SELECT r.detention_type_code, r.detention_type_description FROM Ref_Detention_Type r JOIN Detention d ON r.detention_type_code = d.detention_type_code GROUP BY r.detention_type_code, r.detention_type_description ORDER BY COUNT(d.detention_id) ASC LIMIT 1
SELECT "detention_type_code", "detention_type_description" FROM "Ref_Detention_Type" ORDER BY COUNT("detention_type_code") ASC LIMIT 1
SELECT s.student_id, s.bio_data, s.student_details, sl.amount_of_loan FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan > ( SELECT AVG(amount_of_loan) FROM Student_Loans )
SELECT s.student_id, s.bio_data, s.student_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan > (SELECT AVG(amount_of_loan) FROM Student_Loans)
SELECT MIN(date_of_loan) AS earliest_loan_date FROM Student_Loans
SELECT MIN("date_of_loan") AS earliest_loan_date FROM "Student_Loans"
SELECT s.student_id, s.bio_data FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan = (SELECT MIN(amount_of_loan) FROM Student_Loans)
SELECT s.student_id, s.bio_data FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan = (SELECT MIN(amount_of_loan) FROM Student_Loans)
SELECT t.date_of_transcript FROM Transcripts t JOIN Student_Loans s ON t.student_id = s.student_id WHERE s.amount_of_loan = (SELECT MAX(amount_of_loan) FROM Student_Loans)
SELECT t.date_of_transcript FROM Transcripts t JOIN Student_Loans s ON t.student_id = s.student_id WHERE s.amount_of_loan = (SELECT MAX(amount_of_loan) FROM Student_Loans)
SELECT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Transcripts tr ON c.student_id = tr.student_id WHERE tr.student_id IN ( SELECT s.student_id FROM Students s JOIN Transcripts tr ON s.student_id = tr.student_id GROUP BY s.student_id ORDER BY MIN(tr.date_of_transcript) ASC LIMIT 1 )
SELECT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Transcripts tr ON c.student_id = tr.student_id JOIN Students s ON tr.student_id = s.student_id WHERE tr.date_of_transcript = (SELECT MIN(date_of_transcript) FROM Transcripts) GROUP BY t.teacher_id, t.teacher_details
SELECT s.student_id, SUM(sl.amount_of_loan) AS total_loan_amount FROM Students s LEFT JOIN Student_Loans sl ON s.student_id = sl.student_id GROUP BY s.student_id
SELECT s.student_id, SUM(sl.amount_of_loan) AS total_loan_amount FROM Students s LEFT JOIN Student_Loans sl ON s.student_id = sl.student_id GROUP BY s.student_id
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS course_count FROM Students s LEFT JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data ORDER BY s.student_id
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS number_of_courses FROM Students s LEFT JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data ORDER BY s.student_id
SELECT COUNT(DISTINCT s.student_id) AS student_count FROM Students s JOIN Detention d ON s.student_id = d.student_id
SELECT COUNT(DISTINCT s.student_id) AS student_count FROM Students s JOIN Detention d ON s.student_id = d.student_id
SELECT "address_type_code", "address_type_description" FROM "Ref_Address_Types" JOIN ( SELECT "address_type_code", COUNT(*) as count FROM "Students_Addresses" GROUP BY "address_type_code" ORDER BY count DESC LIMIT 1 ) AS common_address ON "Ref_Address_Types"."address_type_code" = common_address."address_type_code"
SELECT "address_type_code", "address_type_description" FROM "Ref_Address_Types" JOIN ( SELECT "address_type_code", COUNT(*) as count FROM "Students_Addresses" GROUP BY "address_type_code" ORDER BY count DESC LIMIT 1 ) AS common_address ON "Ref_Address_Types"."address_type_code" = common_address."address_type_code"
SELECT s.student_id, s.bio_data FROM Students s WHERE NOT EXISTS ( SELECT 1 FROM Student_Loans sl WHERE sl.student_id = s.student_id ) AND EXISTS ( SELECT 1 FROM Student_Events se WHERE se.student_id = s.student_id )
SELECT s.student_id, s.bio_data FROM Students s WHERE NOT EXISTS ( SELECT 1 FROM Student_Loans l WHERE l.student_id = s.student_id ) AND EXISTS ( SELECT 1 FROM Student_Events e WHERE e.student_id = s.student_id )
SELECT s.student_id, sa.date_from AS start_time, sa.date_to AS end_time FROM Students_Addresses sa JOIN Students s ON sa.student_id = s.student_id JOIN Transcripts t ON s.student_id = t.student_id WHERE t.student_id IN ( SELECT student_id FROM Transcripts GROUP BY student_id HAVING COUNT(*) = 2 ) ORDER BY s.student_id, sa.date_from
SELECT s.student_id, sa.date_from, sa.date_to FROM Students s JOIN Transcripts t ON s.student_id = t.student_id JOIN Students_Addresses sa ON s.student_id = sa.student_id WHERE t.student_id IN (SELECT student_id FROM Transcripts GROUP BY student_id HAVING COUNT(*) = 2) AND sa.date_to IS NULL OR sa.date_to > (SELECT MAX(sa.date_to) FROM Students_Addresses sa2 WHERE sa2.student_id = s.student_id)
SELECT datetime_detention_start AS detention_start_time FROM Detention ORDER BY student_id, datetime_detention_start
SELECT datetime_detention_start AS detention_start_date FROM Detention
SELECT a.Name FROM Author_Book ab JOIN Author a ON ab.Author = a.idAuthor
SELECT DISTINCT Author.Name FROM Author_Book AB JOIN Author A ON AB.Author = A.idAuthor
SELECT Name, Address FROM Client
SELECT "Name", "Address" FROM "Client"
SELECT Title, ISBN, SalePrice FROM Book
SELECT Title, ISBN, SalePrice FROM Book
SELECT COUNT(DISTINCT ISBN) FROM Book
SELECT COUNT(*) FROM Book
SELECT COUNT(DISTINCT idAuthor) FROM Author
SELECT COUNT(DISTINCT Author) AS NumberOfAuthors FROM Author_Book
SELECT COUNT(*) FROM Client
SELECT COUNT(*) FROM Client
SELECT Name, Address FROM Client ORDER BY Name
SELECT Name, Address FROM Client ORDER BY Name
SELECT b.Title, a.Name FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor
SELECT b.Title, a.Name FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor
SELECT o.IdOrder, c.Name FROM Orders o JOIN Client c ON o.IdClient = c.IdClient
SELECT o.IdOrder, c.Name FROM Orders o JOIN Client c ON o.IdClient = c.IdClient
SELECT a.Name, COUNT(DISTINCT b.ISBN) AS BookCount FROM Author a LEFT JOIN Author_Book ab ON a.idAuthor = ab.Author LEFT JOIN Book b ON ab.ISBN = b.ISBN GROUP BY a.idAuthor, a.Name
SELECT a.Name AS AuthorName, COUNT(DISTINCT b.ISBN) AS BookCount FROM Author a LEFT JOIN Author_Book ab ON a.idAuthor = ab.Author LEFT JOIN Book b ON ab.ISBN = b.ISBN GROUP BY a.idAuthor, a.Name ORDER BY BookCount DESC
SELECT b.ISBN, SUM(bo.amount) AS order_count FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN
SELECT b.ISBN, SUM(bo.amount) AS total_orders FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY total_orders DESC
SELECT b.ISBN, SUM(bo.amount) AS totalAmountOrdered FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN
SELECT b.ISBN, SUM(bo.amount) AS total_amount_ordered FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY total_amount_ordered DESC
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT Title FROM Book JOIN Books_Order ON Book.ISBN = Books_Order.ISBN GROUP BY Book.ISBN, Title HAVING SUM(Books_Order.amount) = (SELECT MAX(amount) FROM Books_Order)
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdClient GROUP BY b.ISBN HAVING SUM(bo.amount) = (SELECT MAX(SUM(amount)) FROM Books_Order)
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Client c ON o.IdClient = c.IdClient GROUP BY b.ISBN, b.Title, b.PurchasePrice HAVING SUM(bo.amount) = (SELECT MAX(SUM(bo2.amount)) FROM Books_Order bo2 JOIN Orders o2 ON bo2.IdOrder = o2.IdOrder JOIN Client c2 ON o2.IdClient = c2.IdClient)
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdOrder
SELECT DISTINCT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdClient WHERE o.DateExped > (SELECT MAX(DateExped) FROM Orders)
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name HAVING COUNT(o.IdOrder) >= 1
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient
SELECT c.Name, COUNT(o.IdOrder) AS NumOrders FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name ORDER BY NumOrders DESC
SELECT c.Name AS ClientName, SUM(bo.amount) AS TotalOrders FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient LEFT JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.Name ORDER BY TotalOrders DESC
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name HAVING COUNT(o.IdOrder) = (SELECT MAX(COUNT(o2.IdOrder)) FROM Client c2 JOIN Orders o2 ON c2.IdClient = o2.IdClient)
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name HAVING COUNT(o.IdOrder) = (SELECT MAX(COUNT(o2.IdOrder)) FROM Client c2 JOIN Orders o2 ON c2.IdClient = o2.IdClient)
SELECT c.Name, SUM(bo.amount) AS TotalAmount FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient LEFT JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.IdClient, c.Name
SELECT c.Name AS ClientName, SUM(bo.amount) AS TotalBooksOrdered FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient LEFT JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.IdClient, c.Name ORDER BY TotalBooksOrdered DESC
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN GROUP BY c.IdClient, c.Name HAVING SUM(bo.amount) = (SELECT MAX(total_amount) FROM ( SELECT SUM(bo.amount) AS total_amount FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN GROUP BY c.IdClient ))
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN GROUP BY c.IdClient, c.Name HAVING SUM(bo.amount) = (SELECT MAX(SUM(bo2.amount)) FROM Client c2 JOIN Orders o2 ON c2.IdClient = o2.IdClient JOIN Books_Order bo2 ON o2.IdOrder = bo2.IdOrder JOIN Book b2 ON bo2.ISBN = b2.ISBN)
SELECT b.Title FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN WHERE bo.ISBN IS NULL
SELECT b.Title FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN WHERE bo.ISBN IS NULL
SELECT c.Name FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient WHERE o.IdOrder IS NULL
SELECT c.Name FROM Client c WHERE NOT EXISTS ( SELECT 1 FROM Orders o WHERE o.IdClient = c.IdClient )
SELECT MAX(SalePrice), MIN(SalePrice) FROM Book
SELECT MAX(SalePrice), MIN(SalePrice) FROM Book
SELECT AVG(PurchasePrice) AS AveragePurchasePrice, AVG(SalePrice) AS AverageSalePrice FROM Book
SELECT AVG(PurchasePrice) AS avgPurchasePrice, AVG(SalePrice) AS avgSalePrice FROM Book
SELECT MAX(SalePrice - PurchasePrice) FROM Book
SELECT MAX(SalePrice - PurchasePrice) FROM Book
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE b.SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE b.SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book WHERE SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE b.SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book WHERE PurchasePrice = (SELECT MAX(PurchasePrice) FROM Book)
SELECT Title FROM Book WHERE PurchasePrice = (SELECT MAX(PurchasePrice) FROM Book)
SELECT AVG("SalePrice") FROM "Book" WHERE "Author" IN (SELECT "idAuthor" FROM "Author_Book" JOIN "Author" ON "Author_Book"."Author" = "Author"."idAuthor" WHERE "Name" = 'George Orwell')
SELECT AVG("SalePrice") AS AverageSalePrice FROM "Book" JOIN "Author_Book" ON "Book"."ISBN" = "Author_Book"."ISBN" JOIN "Author" ON "Author_Book"."Author" = "Author"."idAuthor" WHERE "Author"."Name" = 'George Orwell'
SELECT b.SalePrice FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato'
SELECT b.SalePrice FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato'
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'George Orwell' AND b.SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book JOIN Author_Book ON Book.ISBN = Author_Book.ISBN JOIN Author ON Author_Book.Author = Author.idAuthor WHERE Author.Name = 'George Orwell' AND Book.SalePrice = (SELECT MIN(SalePrice) FROM Book WHERE Author.Name = 'George Orwell')
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato' AND b.SalePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato' AND b.SalePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT Author.Name FROM Author_Book AB JOIN Book B ON AB.Author = B.Author AND AB.ISBN = B.ISBN WHERE B.Title = 'Pride and Prejudice'
SELECT Author.Name FROM Book JOIN Author_Book ON Book.Author = Author_Book.Author JOIN Author ON Author.idAuthor = Author_Book.Author WHERE Title = 'Pride and Prejudice'
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name LIKE '%Plato%'
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name LIKE '%Plato%'
SELECT COUNT(DISTINCT b.ISBN) AS num_orders FROM Books_Order bo JOIN Orders o ON bo.IdOrder = o.IdOrder JOIN Book b ON bo.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT SUM(amount) AS total_orders FROM Books_Order, Book WHERE Book.Title = 'Pride and Prejudice'
SELECT DISTINCT o.IdOrder FROM Books_Order bo JOIN Book b ON bo.ISBN = b.ISBN JOIN Orders o ON bo.IdOrder = o.IdOrder WHERE b.Title IN ('Pride and Prejudice', 'The Little Prince')
SELECT DISTINCT o.IdOrder FROM Books_Order bo JOIN Book b ON bo.ISBN = b.ISBN JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE b.Title IN ('Pride and Prejudice', 'The Little Prince') JOIN Orders o ON bo.IdOrder = o.IdOrder
SELECT b.ISBN FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdClient JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name IN ('Peter Doe', 'James Smith') GROUP BY b.ISBN HAVING COUNT(DISTINCT o.IdClient) = 2
SELECT b.ISBN FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdClient JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name IN ('Peter Doe', 'James Smith') AND EXISTS ( SELECT 1 FROM Books_Order bo2 JOIN Orders o2 ON bo2.IdOrder = o2.IdClient JOIN Client c2 ON o2.IdClient = c2.IdClient WHERE c2.Name = 'Peter Doe' AND bo.ISBN = (SELECT ISBN FROM Books_Order bo3 WHERE bo3.IdOrder = o2.IdOrder) AND EXISTS ( SELECT 1 FROM Books_Order bo4 JOIN Orders o4 ON bo4.IdOrder = o4.IdClient JOIN Client c4 ON o4.IdOrder = c4.IdClient WHERE c4.Name = 'James Smith' AND bo.ISBN = (SELECT ISBN FROM Books_Order bo5 WHERE bo5.IdOrder = o4.IdOrder) ) )
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdClient JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name = 'Peter Doe' AND NOT EXISTS ( SELECT 1 FROM Orders o2 JOIN Client c2 ON o2.IdClient = c2.IdClient WHERE o2.IdClient = ( SELECT c.IdClient FROM Client c WHERE c.Name = 'James Smith' ) AND EXISTS ( SELECT 1 FROM Books_Order bo2 JOIN Book b2 ON bo2.ISBN = b2.ISBN WHERE bo2.IdOrder = o2.IdOrder ) )
SELECT b.Title FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN JOIN Orders o ON bo.IdOrder = o.IdClient JOIN Client c ON o.IdClient = c.IdClient WHERE c.Name = 'Peter Doe' AND NOT EXISTS ( SELECT 1 FROM Books_Order bo2 JOIN Orders o2 ON bo2.IdOrder = o2.IdClient JOIN Client c2 ON o2.IdClient = c2.IdClient WHERE c2.Name = 'James Smith' AND bo.ISBN = bo2.ISBN )
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE b.Title = 'Pride and Prejudice'
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE b.Title = 'Pride and Prejudice'
SELECT COUNT(*) FROM book
SELECT Title FROM book ORDER BY Title ASC
SELECT Title FROM book ORDER BY Pages DESC
SELECT "Type", "Release" FROM "book"
SELECT b.Title, MAX(b.Chapters) AS MaxChapters, MIN(b.Chapters) AS MinChapters FROM book b
SELECT Title FROM book WHERE Type != 'Poet'
SELECT AVG(Rating) FROM review
SELECT b.Title, r.Rating FROM book b LEFT JOIN review r ON b.Book_ID = r.Book_ID
SELECT b.Title, r.Rating FROM book b JOIN review r ON b.Book_ID = r.Book_ID WHERE b.Chapters = (SELECT MAX(Chapters) FROM book) ORDER BY b.Book_ID DESC
SELECT r.Rank FROM review r JOIN book b ON r.Book_ID = b.Book_ID WHERE b.Pages = (SELECT MIN(Pages) FROM book)
SELECT b.Title FROM book b JOIN review r ON b.Book_ID = r.Book_ID WHERE r.Rank = (SELECT MAX(Rank) FROM review)
SELECT AVG(Readers_in_Million) FROM review WHERE Book_ID IN (SELECT Book_ID FROM book WHERE Type = 'Novel')
SELECT "Type", COUNT(*) AS "Number_of_Books" FROM "book" GROUP BY "Type"
SELECT Type, COUNT(*) AS Count FROM book GROUP BY Type ORDER BY Count DESC LIMIT 1
SELECT DISTINCT b.Type FROM book b JOIN review r ON b.Book_ID = r.Book_ID GROUP BY b.Type HAVING COUNT(b.Book_ID) >= 3
SELECT b.Title FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Rating ASC
SELECT b.Title, b.Audio, r.Readers_in_Million FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Readers_in_Million DESC
SELECT COUNT(*) FROM book WHERE Book_ID NOT IN (SELECT DISTINCT Book_ID FROM review)
SELECT DISTINCT b.Type FROM book b WHERE b.Chapters > 75 OR b.Chapters < 50
SELECT COUNT(DISTINCT "Type") FROM "book"
SELECT b.Title, b.Type FROM book b LEFT JOIN review r ON b.Book_ID = r.Book_ID WHERE r.Review_ID IS NULL
SELECT COUNT(*) FROM customer
SELECT COUNT(*) FROM customer
SELECT c.Name FROM customer c ORDER BY c.Level_of_Membership ASC
SELECT Name FROM customer ORDER BY Level_of_Membership ASC
SELECT "Nationality", "Card_Credit" FROM "customer"
SELECT c.Nationality, c.Card_Credit FROM customer c
SELECT c.Name FROM customer c WHERE c.Nationality IN ('England', 'Australia')
SELECT c.Name FROM customer c WHERE c.Nationality IN ('England', 'Australia')
SELECT AVG(customer.Card_Credit) AS Average_Card_Credit FROM customer WHERE Level_of_Membership > 1
SELECT AVG(customer.Card_Credit) AS average_card_credit FROM customer WHERE customer.Level_of_Membership > 1
SELECT c.Card_Credit FROM customer c WHERE c.Level_of_Membership = (SELECT MAX(Level_of_Membership) FROM customer)
SELECT c.Card_Credit FROM customer c WHERE c.Level_of_Membership = (SELECT MAX(Level_of_Membership) FROM customer)
SELECT c.Nationality, COUNT(*) AS Customer_Count FROM customer c GROUP BY c.Nationality ORDER BY Customer_Count DESC
SELECT c.Nationality, COUNT(c.Customer_ID) AS Customer_Count FROM customer c GROUP BY c.Nationality ORDER BY Customer_Count DESC
SELECT Nationality, COUNT(*) AS Customer_Count FROM customer GROUP BY Nationality ORDER BY Customer_Count DESC LIMIT 1
SELECT "Nationality", COUNT(*) AS Customer_Count FROM "customer" GROUP BY "Nationality" ORDER BY Customer_Count DESC LIMIT 1
SELECT DISTINCT c.Nationality FROM customer c WHERE c.Card_Credit < 50 OR c.Card_Credit > 75 GROUP BY c.Nationality HAVING COUNT(DISTINCT c.Customer_ID) > 0
SELECT Nationality FROM customer WHERE Card_Credit > 50 AND Card_Credit < 75 GROUP BY Nationality HAVING COUNT(*) > 0
SELECT c.Name, co.Dish_Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID
SELECT c.Name, co.Dish_Name FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID
SELECT c.Name AS Customer_Name, co.Dish_Name AS Dish_Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, co.Dish_Name ORDER BY SUM(co.Quantity) DESC
SELECT c.Name, co.Dish_Name FROM customer_order co JOIN customer c ON co.Customer_ID = c.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name, SUM(co.Quantity) AS TotalQuantities FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name
SELECT c.Name, SUM(co.Quantity) AS TotalQuantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name ORDER BY TotalQuantity DESC
SELECT c.Customer_ID, c.Name, c.Nationality, c.Card_Credit, c.Level_of_Membership, (SELECT SUM(quantity) FROM customer_order co WHERE co.Customer_ID = c.Customer_ID) AS total_quantity FROM customer c WHERE (SELECT SUM(quantity) FROM customer_order co WHERE co.Customer_ID = c.Customer_ID) > 1
SELECT c.Name FROM customer c WHERE EXISTS ( SELECT 1 FROM customer_order co WHERE co.Customer_ID = c.Customer_ID GROUP BY co.Customer_ID HAVING SUM(co.Quantity) > 1 )
SELECT DISTINCT branch.Manager FROM branch
SELECT DISTINCT b.Manager FROM branch b
SELECT c.Name FROM customer c LEFT JOIN customer_order co ON c.Customer_ID = co.Customer_ID WHERE co.Customer_ID IS NULL
SELECT c.Name FROM customer c WHERE NOT EXISTS ( SELECT 1 FROM customer_order co WHERE co.Customer_ID = c.Customer_ID )
SELECT COUNT(*) FROM member
SELECT Name FROM member ORDER BY Age ASC
SELECT "Name", "Nationality" FROM "member"
SELECT m.Name FROM member m WHERE m.Nationality != 'England'
SELECT m.Name FROM member m WHERE m.Age IN (19, 20)
SELECT m.Name FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID WHERE m.Age = (SELECT MIN(Age) FROM member) AND EXISTS (SELECT 1 FROM club_leader WHERE Member_ID = m.Member_ID)
SELECT "Nationality", COUNT(*) AS Member_Count FROM "member" GROUP BY "Nationality"
SELECT Nationality, COUNT(*) AS Member_Count FROM member GROUP BY Nationality ORDER BY Member_Count DESC LIMIT 1
SELECT DISTINCT m.Nationality FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID GROUP BY m.Nationality HAVING COUNT(m.Member_ID) >= 2
SELECT c.Club_Name, m.Name FROM club_leader cl JOIN club c ON cl.Club_ID = c.Club_ID JOIN member m ON cl.Member_ID = m.Member_ID ORDER BY c.Club_Name
SELECT m.Name FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID JOIN club c ON cl.Club_ID = c.Club_ID WHERE c.Overall_Ranking > 100
SELECT m.Name FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID JOIN club c ON cl.Club_ID = c.Club_ID WHERE cl.Year_Join < '2018'
SELECT m.Name FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID JOIN club c ON cl.Club_ID = c.Club_ID WHERE c.Club_Name = 'Houston'
SELECT m.Name FROM member m LEFT JOIN club_leader cl ON m.Member_ID = cl.Member_ID WHERE cl.Club_ID IS NULL
SELECT m.Nationality FROM member m WHERE m.Age > 22 OR m.Age < 19 GROUP BY m.Nationality HAVING COUNT(DISTINCT m.Member_ID) > 1
SELECT AVG(m.Age) FROM member m JOIN club_leader cl ON m.Member_ID = cl.Member_ID
SELECT c.Club_Name FROM club c WHERE c.Club_Name LIKE '%state%'
SELECT c.Collection_Name, cs.Collection_Subset_Name FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID JOIN Collection_Subsets cs ON cs.Collection_Subset_ID = csm.Collection_Subset_ID
SELECT "Collection_Subset_Name" FROM "Collection_Subsets"
SELECT "Collecrtion_Subset_Details" FROM "Collection_Subsets" WHERE "Collection_Subset_Name" = 'Top collection'
SELECT c.Collection_Description FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID JOIN Collection_Subsets cs ON cs.Collection_Subset_ID = csm.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Top collection'
SELECT ds.Document_Subset_Name FROM Document_Subset_Members dm JOIN Document_Objects do ON dm.Document_Object_ID = do.Document_Object_ID JOIN Document_Subsets ds ON dm.Related_Document_Object_ID = do.Document_Object_ID AND dm.Document_Subset_ID = ds.Document_Subset_ID WHERE dm.Related_Document_Object_ID IS NOT NULL
SELECT "Document_Subset_Name" FROM "Document_Subsets"
SELECT ds.Document_Subset_Details FROM Document_Subsets ds WHERE ds.Document_Subset_Name = 'Best for 2000'
SELECT ds.Document_Subset_Details FROM Document_Subsets ds WHERE ds.Document_Subset_Name = 'Best for 2000'
SELECT DISTINCT Document_Object_ID FROM Document_Objects
SELECT DISTINCT "Document_Object_ID" FROM "Document_Objects"
SELECT d.Document_Object_ID FROM Document_Objects d WHERE d.Owner = 'Marlin' AND EXISTS ( SELECT 1 FROM Documents_in_Collections doc_col WHERE doc_col.Document_Object_ID = d.Document_Object_ID AND doc_col.Collection_ID IN ( SELECT Parent_Collection_ID FROM Collections WHERE Collection_ID = ( SELECT Collection_ID FROM Documents_in_Collections doc_col WHERE doc_col.Document_Object_ID = d.Document_Object_ID LIMIT 1 ) ) )
SELECT DISTINCT Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin'
SELECT Owner FROM Document_Objects WHERE Description = 'Braeden Collection'
SELECT DISTINCT DO.Owner FROM Document_Objects DO JOIN Documents_in_Collections DOC ON DOC.Document_Object_ID = DO.Document_Object_ID JOIN Collections COL ON DOC.Collection_ID = COL.Collection_ID WHERE COL.Collection_Name = 'Braeden Collection' AND COL.Parent_Collection_ID IS NULL
SELECT d.Owner FROM Document_Objects d JOIN Documents_in_Collections doc ON d.Document_Object_ID = doc.Document_Object_ID WHERE d.Parent_Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin' )
SELECT DO.Owner FROM Document_Objects DO WHERE DO.Parent_Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin' ) AND DO.Parent_Document_Object_ID IS NOT NULL
SELECT DISTINCT COALESCE(d.description, 'No description available') AS document_description FROM Document_Objects d WHERE d.Parent_Document_Object_ID IS NULL UNION ALL SELECT COALESCE(c.Collection_Description, 'No collection description available') AS document_description FROM Collections c WHERE c.Parent_Collection_ID IS NULL
SELECT DISTINCT DO.Description FROM Document_Objects DO WHERE DO.Parent_Document_Object_ID IS NULL
SELECT COUNT(DISTINCT Document_Object_ID) FROM Document_Objects WHERE Owner = 'Marlin'
SELECT COUNT(DISTINCT Document_Object_ID) FROM Document_Objects WHERE Owner = 'Marlin'
SELECT DISTINCT Document_Object_ID FROM Document_Objects WHERE Document_Object_ID NOT IN ( SELECT Parent_Document_Object_ID FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL ) AND Parent_Document_Object_ID IS NULL
SELECT DISTINCT Document_Object_ID FROM Document_Objects WHERE Parent_Document_Object_ID IS NULL AND Document_Object_ID NOT IN ( SELECT Parent_Document_Object_ID FROM Document_Objects )
SELECT d.Document_Object_ID AS Parent_Document_ID, COUNT(do.Document_Object_ID) AS Child_Document_Count FROM Document_Objects d LEFT JOIN Document_Objects do ON d.Document_Object_ID = do.Parent_Document_Object_ID GROUP BY d.Document_Object_ID ORDER BY Parent_Document_ID
SELECT d.Document_Object_ID AS Parent_Document_ID, COUNT(do.Document_Object_ID) AS Child_Document_Count FROM Document_Objects AS d LEFT JOIN Document_Objects AS do ON d.Document_Object_ID = do.Parent_Document_Object_ID GROUP BY d.Document_Object_ID
SELECT "Collection_Name" FROM "Collections"
SELECT "Collection_Name" FROM "Collections"
SELECT c.Collection_Description FROM Collections c WHERE c.Collection_Name = 'Best'
SELECT c.Collection_Description FROM Collections c WHERE c.Collection_Name = 'Best'
SELECT c.Collection_Name FROM Collections c WHERE c.Parent_Collection_ID IN ( SELECT csr.Related_Collection_ID FROM Collection_Subset_Members csr WHERE csr.Collection_Subset_Name = 'Nice' )
SELECT c.Collection_Name FROM Collections c WHERE c.Parent_Collection_ID IN ( SELECT csr.Related_Collection_ID FROM Collection_Subset_Members csr WHERE csr.Collection_Subset_Name = 'Nice' )
SELECT c.Collection_Name FROM Collections c LEFT JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID WHERE csm.Related_Collection_ID IS NULL AND csm.Collection_Subset_ID IS NOT NULL
SELECT c.Collection_Name FROM Collections c WHERE c.Parent_Collection_ID IS NULL AND NOT EXISTS ( SELECT 1 FROM Collections c2 WHERE c2.Parent_Collection_ID = c.Collection_ID )
SELECT D.Document_Object_ID FROM Document_Objects D WHERE D.Document_Object_ID IN ( SELECT Related_Document_Object_ID FROM Document_Subset_Members GROUP BY Related_Document_Object_ID HAVING COUNT(Document_Subset_ID) > 1 )
SELECT DISTINCT DO.Document_Object_ID FROM Document_Objects DO WHERE DO.Parent_Document_Object_ID IS NOT NULL AND (SELECT COUNT(*) FROM Document_Objects DO2 WHERE DO2.Parent_Document_Object_ID = DO.Document_Object_ID AND DO2.Document_Object_ID != DO.Document_Object_ID) > 1
SELECT COUNT(DISTINCT c.Collection_ID) AS child_collection_count FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID WHERE c.Parent_Collection_ID = (SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best') AND c.Collection_ID != (SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best')
SELECT COUNT(DISTINCT c.Collection_ID) AS child_collection_count FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID WHERE c.Collection_Name = 'Best' AND c.Parent_Collection_ID IS NULL
SELECT DISTINCT d.Document_Object_ID FROM Document_Objects d WHERE d.Owner = 'Ransom' JOIN Document_Subset_Members dsm ON d.Document_Object_ID = dsm.Document_Object_ID JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID
SELECT DISTINCT Document_Object_ID FROM Document_Objects WHERE Owner = 'Ransom'
SELECT cs.Collection_Subset_ID, cs.Collection_Subset_Name, COUNT(DISTINCT c.Collection_ID) AS Collection_Count FROM Collection_Subsets cs LEFT JOIN Collection_Subset_Members csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID LEFT JOIN Collections c ON csm.Related_Collection_ID = c.Collection_ID GROUP BY cs.Collection_Subset_ID, cs.Collection_Subset_Name ORDER BY cs.Collection_Subset_ID
SELECT cs.Collection_Subset_ID, cs.Collection_Subset_Name, COUNT(DISTINCT c.Collection_ID) AS Collection_Count FROM Collection_Subsets cs LEFT JOIN Collection_Subset_Members csm ON cs.Collection_Subset_ID = csm.Collection_Subset_ID LEFT JOIN Collections c ON csm.Related_Collection_ID = c.Collection_ID GROUP BY cs.Collection_Subset_ID, cs.Collection_Subset_Name ORDER BY cs.Collection_Subset_ID
SELECT d.Document_Object_ID, COUNT(do.Document_Object_ID) AS child_count FROM Document_Objects do LEFT JOIN Document_Objects d ON do.Parent_Document_Object_ID = d.Document_Object_ID GROUP BY d.Document_Object_ID ORDER BY child_count DESC LIMIT 1
SELECT d.Document_Object_ID, COUNT(do.Document_Object_ID) AS child_count FROM Document_Objects do LEFT JOIN Document_Objects d ON d.Parent_Document_Object_ID = do.Document_Object_ID GROUP BY d.Document_Object_ID
SELECT d.Document_Object_ID, COUNT(d2.Document_Object_ID) AS related_document_count FROM Document_Objects d LEFT JOIN Document_Subset_Members ds ON d.Document_Object_ID = ds.Document_Object_ID LEFT JOIN Document_Subset_Members ds2 ON d.Document_Object_ID = ds2.Related_Document_Object_ID LEFT JOIN Document_Subset_Members ds3 ON ds2.Document_Object_ID = ds3.Document_Object_ID LEFT JOIN Document_Subset_Members ds4 ON ds3.Document_Object_ID = ds4.Related_Document_Object_ID LEFT JOIN Document_Subset_Members ds5 ON ds4.Document_Object_ID = ds5.Document_Object_ID LEFT JOIN Document_Subset_Members ds6 ON ds5.Document_Object_ID = ds6.Related_Document_Object_ID LEFT JOIN Document_Subset_Members ds7 ON ds6.Document_Object_ID = ds7.Document_Object_ID LEFT JOIN Document_Subset_Members ds8 ON ds7.Document_Object_ID = ds8.Related
SELECT DISTINCT do.Document_Object_ID FROM Document_Objects do JOIN Documents_in_Collections dic ON do.Document_Object_ID = dic.Document_Object_ID GROUP BY do.Document_Object_ID ORDER BY COUNT(dic.Document_Object_ID) ASC LIMIT 1
SELECT d.Document_Object_ID, COUNT(d2.Document_Object_ID) AS related_document_count FROM Document_Objects d LEFT JOIN Document_Subset_Members ds ON d.Document_Object_ID = ds.Document_Object_ID LEFT JOIN Document_Subset_Members ds2 ON d.Document_Object_ID = ds2.Related_Document_Object_ID LEFT JOIN Document_Objects d2 ON ds2.Document_Object_ID = d2.Document_Object_ID GROUP BY d.Document_Object_ID HAVING COUNT(d2.Document_Object_ID) BETWEEN 2 AND 4 UNION SELECT d.Document_Object_ID, COUNT(d2.Document_Object_ID) AS related_document_count FROM Document_Objects d LEFT JOIN Document_Subset_Members ds ON d.Document_Object_ID = ds.Document_Object_ID LEFT JOIN Document_Subset_Members ds2 ON d.Document_Object_ID = ds2.Related_Document_Object_ID LEFT JOIN Document_Objects d2 ON ds2.Document_Object_ID = d2.Document_Object_ID GROUP
SELECT d.Document_Object_ID, COUNT(do.Related_Document_Object_ID) AS related_item_count FROM Document_Objects do LEFT JOIN Document_Subset_Members ds ON do.Document_Object_ID = ds.Document_Object_ID LEFT JOIN Document_Subset_Members ds2 ON do.Document_Object_ID = ds2.Related_Document_Object_ID WHERE ds.Document_Subset_ID IS NOT NULL AND ds2.Document_Subset_ID IS NOT NULL AND ds.Document_Subset_ID != ds2.Document_Subset_ID GROUP BY d.Document_Object_ID HAVING COUNT(do.Related_Document_Object_ID) BETWEEN 2 AND 4 ORDER BY related_item_count DESC
SELECT DISTINCT DO.Owner FROM Document_Objects DO JOIN Document_Subset_Members DSM ON DO.Document_Object_ID = DSM.Document_Object_ID JOIN Document_Subsets DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID JOIN Document_Subset_Members DSM2 ON DS.Document_Subset_ID = DSM2.Document_Subset_ID JOIN Document_Objects DO2 ON DSM2.Related_Document_Object_ID = DO2.Document_Object_ID WHERE DO2.Owner = 'Braeden'
SELECT DISTINCT DO.Owner FROM Document_Objects DO JOIN Document_Subset_Members DSM ON DO.Document_Object_ID = DSM.Document_Object_ID JOIN Document_Subsets DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID JOIN Document_Subset_Members DSM2 ON DS.Document_Subset_ID = DSM2.Document_Subset_ID JOIN Document_Objects DO2 ON DSM2.Related_Document_Object_ID = DO2.Document_Object_ID JOIN Document_Objects DO3 ON DO2.Parent_Document_Object_ID = DO3.Document_Object_ID WHERE DO3.Owner = 'Braeden'
SELECT DISTINCT ds.Document_Subset_Name FROM Document_Subset_Members dsm JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID JOIN Document_Subset_Members dsm2 ON dsm.Related_Document_Object_ID = dsm2.Document_Object_ID JOIN Document_Subsets ds ON dsm2.Document_Subset_ID = ds.Document_Subset_ID WHERE do.Owner = 'Braeden'
SELECT DISTINCT ds.Document_Subset_Name FROM Document_Subset_Members dsm JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID JOIN Documents_in_Collections dic ON do.Document_Object_ID = dic.Document_Object_ID JOIN Collections c ON dic.Collection_ID = c.Collection_ID JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID WHERE do.Owner = 'Braeden'
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, (SELECT COUNT(DISTINCT doc.Document_Object_ID) FROM Document_Objects doc JOIN Document_Subset_Members dsm ON doc.Document_Object_ID = dsm.Document_Object_ID WHERE dsm.Related_Document_Object_ID IS NULL AND dsm.Document_Subset_ID = ds.Document_Subset_ID) AS Document_Count FROM Document_Subsets ds WHERE ds.Document_Subset_ID IN ( SELECT Document_Subset_ID FROM Document_Subset_Members WHERE Related_Document_Object_ID IS NULL )
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT do.Document_Object_ID) AS Document_Count FROM Document_Subsets ds LEFT JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID LEFT JOIN Document_Objects do ON dsm.Related_Document_Object_ID = do.Document_Object_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY ds.Document_Subset_ID
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT do.Document_Object_ID) AS Document_Count FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID JOIN Documents_in_Collections dic ON do.Document_Object_ID = dic.Document_Object_ID JOIN Collections c ON dic.Collection_ID = c.Collection_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY Document_Count DESC
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(do.Document_Object_ID) AS Document_Count FROM Document_Subset_Members dm JOIN Document_Subsets ds ON dm.Document_Subset_ID = ds.Document_Subset_ID JOIN Document_Objects do ON dm.Document_Object_ID = do.Document_Object_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY Document_Count DESC LIMIT 1
SELECT DISTINCT DO.Document_Object_ID FROM Document_Subset_Members DSM JOIN Document_Objects DO ON DSM.Document_Object_ID = DO.Document_Object_ID WHERE DSM.Document_Subset_ID IN ( SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000' )
SELECT DISTINCT DO.Document_Object_ID FROM Document_Subset_Members DSM JOIN Document_Objects DO ON DSM.Document_Object_ID = DO.Document_Object_ID WHERE DSM.Document_Subset_ID IN ( SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000' )
SELECT ds.Document_Subset_Name, do.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID WHERE dsm.Related_Document_Object_ID = do.Document_Object_ID
SELECT dso.Document_Object_ID, dsm.Document_Subset_ID, ds.Document_Subset_Name FROM Document_Objects dso JOIN Document_Subset_Members dsm ON dso.Document_Object_ID = dsm.Document_Object_ID JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID WHERE dso.Document_Object_ID IN ( SELECT Document_Object_ID FROM Documents_in_Collections WHERE Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Objects WHERE Document_Object_ID = ? ) )
SELECT c.Collection_Name FROM Documents_in_Collections dc JOIN Collections c ON dc.Collection_ID = c.Collection_ID JOIN Document_Objects do ON dc.Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Ransom '
SELECT c.Collection_Name FROM Documents_in_Collections di JOIN Document_Objects do ON di.Document_Object_ID = do.Document_Object_ID JOIN Collections c ON di.Collection_ID = c.Collection_ID WHERE do.Owner = 'Ransom'
SELECT d.Document_Object_ID, COUNT(DISTINCT dc.Collection_ID) AS Collection_Count FROM Documents_in_Collections dc JOIN Document_Objects d ON dc.Document_Object_ID = d.Document_Object_ID GROUP BY d.Document_Object_ID ORDER BY d.Document_Object_ID
SELECT d.Document_Object_ID, COUNT(DISTINCT dc.Collection_ID) AS Collection_Count FROM Document_Objects d LEFT JOIN Documents_in_Collections dc ON d.Document_Object_ID = dc.Document_Object_ID GROUP BY d.Document_Object_ID
SELECT COUNT(DISTINCT Document_Object_ID) AS Document_Count FROM Documents_in_Collections WHERE Collection_Name = 'Best'
SELECT COUNT(DISTINCT Document_Object_ID) FROM Documents_in_Collections WHERE Collection_Name = 'Best'
SELECT DISTINCT Document_Object_ID FROM Documents_in_Collections WHERE Collection_ID IN ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best' )
SELECT COUNT(DISTINCT Document_Object_ID) AS Document_Object_Count FROM Documents_in_Collections WHERE Collection_ID IN ( SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best' )
SELECT c.Collection_ID, c.Collection_Name, COUNT(d.Document_Object_ID) AS Document_Count FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID GROUP BY c.Collection_ID, c.Collection_Name ORDER BY Document_Count DESC LIMIT 1
SELECT c.Collection_ID, c.Collection_Name, COUNT(d.Document_Object_ID) AS Document_Count FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID WHERE c.Collection_Name = 'Best' GROUP BY c.Collection_ID, c.Collection_Name ORDER BY Document_Count DESC LIMIT 1
SELECT DISTINCT d.Document_Object_ID FROM Document_Subset_Members ds JOIN Document_Subsets dss ON ds.Document_Subset_ID = dss.Document_Subset_ID JOIN Document_Objects do ON ds.Document_Object_ID = do.Document_Object_ID WHERE dss.Document_Subset_Name = 'Best for 2000' AND EXISTS ( SELECT 1 FROM Collections c JOIN Collections c2 ON c.Parent_Collection_ID = c2.Collection_ID JOIN Documents_in_Collections dic ON c2.Collection_ID = dic.Collection_ID WHERE c.Collection_Name = 'Best' AND dic.Document_Object_ID = do.Document_Object_ID )
SELECT DISTINCT d.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON dsm.Document_Subset_ID = ds.Document_Subset_ID WHERE ds.Document_Subset_Name = 'Best for 2000'
SELECT DISTINCT d.Document_Object_ID FROM Documents_in_Collections dc JOIN Collections c ON dc.Collection_ID = c.Collection_ID JOIN Document_Objects d ON dc.Document_Object_ID = d.Document_Object_ID WHERE c.Collection_Name = 'Best' AND NOT EXISTS ( SELECT 1 FROM Document_Subset_Members ds JOIN Document_Objects d2 ON ds.Document_Object_ID = d2.Document_Object_ID WHERE d2.Document_Object_ID = d.Document_Object_ID AND ds.Document_Subset_ID IN ( SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name = 'Best' ) AND d2.Document_Subset_ID = ( SELECT Document_Subset_ID FROM Document_Subset_Members WHERE Document_Object_ID = d.Document_Object_ID ) )
SELECT DISTINCT DO.Document_Object_ID FROM Document_Objects DO JOIN Documents_in_Collections DOC ON DO.Document_Object_ID = DOC.Document_Object_ID JOIN Collections COL ON DOC.Collection_ID = COL.Collection_ID WHERE COL.Collection_Name = 'Best' AND NOT EXISTS ( SELECT 1 FROM Document_Subset_Members DSM JOIN Document_Objects DO2 ON DSM.Related_Document_Object_ID = DO2.Document_Object_ID WHERE DO.Document_Object_ID = DO2.Document_Object_ID AND DSM.Document_Subset_ID = ( SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000' ) )
SELECT DISTINCT Document_Object_ID FROM Document_Subset_Members JOIN Document_Subsets ON Document_Subset_Members.Document_Subset_ID = Document_Subsets.Document_Subset_ID WHERE Document_Subsets.Document_Subset_Name = 'Best for 2000' UNION SELECT DISTINCT Document_Object_ID FROM Documents_in_Collections JOIN Collections ON Documents_in_Collections.Collection_ID = Collections.Collection_ID WHERE Collections.Collection_Name = 'Best'
SELECT DISTINCT DO.Document_Object_ID FROM Document_Subset_Members DSM JOIN Document_Subsets DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID JOIN Document_Objects DO ON DSM.Document_Object_ID = DO.Document_Object_ID WHERE DS.Document_Subset_Name = 'Best for 2000' UNION SELECT DISTINCT DOC.Document_Object_ID FROM Documents_in_Collections DOC JOIN Collections COL ON DOC.Collection_ID = COL.Collection_ID WHERE COL.Collection_Name = 'Best' UNION SELECT DISTINCT DO.Document_Object_ID FROM Document_Objects DO JOIN Documents_in_Collections DOC ON DO.Document_Object_ID = DOC.Document_Object_ID JOIN Collections COL ON DOC.Collection_ID = COL.Collection_ID WHERE COL.Collection_Name = 'Best'
SELECT c.Collection_Name FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID JOIN Collection_Subsets cs ON cs.Collection_Subset_ID = csm.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Best'
SELECT c.Collection_Name FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID JOIN Collection_Subsets cs ON cs.Collection_Subset_ID = csm.Collection_Subset_ID WHERE cs.Collection_Subset_Name = 'Best'
SELECT COUNT(DISTINCT c.Collection_ID) FROM Collections c JOIN Collection_Subset_Members csm ON c.Collection_ID = csm.Collection_ID WHERE EXISTS ( SELECT 1 FROM Collection_Subsets cs WHERE cs.Collection_Subset_ID = csm.Collection_Subset_ID AND cs.Collection_Subset_Name = 'Best' )
SELECT COUNT(DISTINCT c.Collection_ID) AS collection_count FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT csc.Collecrtion_Subset_Name FROM Collection_Subset_Members csm JOIN Collection_Subsets cs ON csm.Collection_Subset_ID = cs.Collection_Subset_ID JOIN Collections c ON csm.Related_Collection_ID = c.Collection_ID JOIN Collections csc ON csc.Parent_Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT csc.Collecrtion_Subset_ID, csc.Document_Subset_Name, csc.Document_Subset_Details FROM Collection_Subset_Members csc JOIN Collections c ON csc.Related_Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT COUNT(*) FROM songs WHERE name LIKE '%Love%'
SELECT s.name FROM songs s ORDER BY s.name ASC
SELECT s.name, s.language FROM songs s
SELECT MAX(voice_sound_quality) AS max_voice_sound_quality, MIN(voice_sound_quality) AS min_voice_sound_quality FROM performance_score
SELECT ps.voice_sound_quality, ps.rhythm_tempo, ps.stage_presence FROM performance_score ps JOIN participants p ON ps.participant_id = p.id WHERE p.name = 'Freeway'
SELECT s.id, s.language, s.original_artist FROM songs s WHERE s.name != 'Love'
SELECT s.original_artist, s.name FROM songs s JOIN performance_score ps ON s.id = ps.songs_id WHERE s.english_translation = 'All the streets of love'
SELECT DISTINCT p.performance_score.stage_presence FROM performance_score p JOIN songs s ON p.songs_id = s.id WHERE s.language = 'English'
SELECT p.id, p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id, p.name HAVING COUNT(ps.songs_id) >= 2
SELECT p.id, p.name, p.popularity FROM participants p JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id, p.name, p.popularity ORDER BY COUNT(ps.songs_id) DESC
SELECT p.id, p.name FROM participants p WHERE EXISTS ( SELECT 1 FROM performance_score ps WHERE ps.participant_id = p.id AND (ps.voice_sound_quality = 5 OR ps.rhythm_tempo = 5) )
SELECT ps.voice_sound_quality FROM performance_score ps JOIN songs s ON ps.songs_id = s.id WHERE s.name = 'The Balkan Girls' AND s.language = 'English'
SELECT s.id, s.name FROM songs s JOIN performance_score ps ON s.id = ps.songs_id GROUP BY s.id, s.name HAVING COUNT(ps.participant_id) = ( SELECT MAX(COUNT(ps2.participant_id)) FROM performance_score ps2 JOIN songs s2 ON ps2.songs_id = s2.id )
SELECT COUNT(*) FROM performance_score WHERE stage_presence < 7 OR stage_presence > 9
SELECT COUNT(DISTINCT s.id) FROM songs s LEFT JOIN performance_score ps ON s.id = ps.songs_id WHERE ps.songs_id IS NULL
SELECT s.language, AVG(p.rhythm_tempo) AS average_rhythm_score FROM songs s LEFT JOIN performance_score p ON s.id = p.songs_id GROUP BY s.language
SELECT DISTINCT p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id JOIN songs s ON ps.songs_id = s.id WHERE s.language = 'English'
SELECT p.name, p.popularity FROM participants p WHERE EXISTS ( SELECT 1 FROM performance_score ps1 WHERE ps1.songs_id IN ( SELECT s.id FROM songs s WHERE s.language = 'Croatian' ) ) AND EXISTS ( SELECT 1 FROM performance_score ps2 JOIN songs s2 ON ps2.songs_id = s2.id WHERE ps2.participant_id = p.id AND s2.language = 'English' )
SELECT s.name FROM songs s WHERE s.english_translation LIKE '%Is%'
SELECT p.original_artist FROM performance_score ps JOIN songs s ON ps.songs_id = s.id JOIN participants p ON s.original_artist = p.name WHERE ps.rhythm_tempo > 5 GROUP BY s.original_artist, ps.voice_sound_quality ORDER BY ps.voice_sound_quality DESC
SELECT COUNT(*) FROM City
SELECT COUNT(*) FROM City
SELECT DISTINCT "state" FROM "City"
SELECT DISTINCT "state" FROM "City"
SELECT COUNT(DISTINCT "country") AS country_count FROM "City"
SELECT COUNT(DISTINCT Country) AS country_count FROM City
SELECT city_code, city_name, state, country FROM City
SELECT city_code, city_name, state, country FROM City
SELECT "latitude", "longitude" FROM "City" WHERE "city_name" = 'Baltimore'
SELECT "latitude", "longitude" FROM "City" WHERE "city_name" = 'Baltimore'
SELECT c.city_name FROM City c WHERE c.state = 'PA'
SELECT city_name FROM City WHERE state = 'PA'
SELECT COUNT(DISTINCT city_code) FROM City WHERE country = 'Canada'
SELECT COUNT(*) FROM City WHERE country = 'Canada'
SELECT c.city_name FROM City c WHERE c.country = 'USA' ORDER BY c.latitude
SELECT c.city_name FROM City c WHERE c.country = 'USA' ORDER BY c.latitude
SELECT c.state, COUNT(*) AS city_count FROM City c GROUP BY c.state
SELECT c.state, COUNT(DISTINCT c.city_code) AS city_count FROM City c GROUP BY c.state
SELECT c.country, COUNT(DISTINCT c.city_code) AS city_count FROM City c GROUP BY c.country
SELECT c.country, COUNT(*) AS city_count FROM City c GROUP BY c.country
SELECT DISTINCT c.state FROM City c JOIN Direct_distance dd ON c.city_code = dd.city1_code OR c.city_code = dd.city2_code GROUP BY c.state HAVING COUNT(DISTINCT c.city_code) >= 2
SELECT DISTINCT c.state FROM City c JOIN Direct_distance dd ON c.city_code = dd.city1_code OR c.city_code = dd.city2_code GROUP BY c.state HAVING COUNT(DISTINCT c.city_code) >= 2
SELECT c.state, COUNT(*) AS city_count FROM City c GROUP BY c.state ORDER BY city_count DESC LIMIT 1
SELECT c.state FROM City c JOIN ( SELECT city_code, COUNT(*) as city_count FROM City GROUP BY city_code ) cct ON c.city_code = cct.city_code WHERE cct.city_count = (SELECT MAX(city_count) FROM cct) GROUP BY c.state
SELECT c.country, COUNT(*) AS city_count FROM City c GROUP BY c.country ORDER BY city_count ASC LIMIT 1
SELECT "country" FROM "City" GROUP BY "country" HAVING COUNT(*) = (SELECT MIN(COUNT(*)) FROM "City" GROUP BY "country")
SELECT Fname, LName FROM Student WHERE city_code IN ( SELECT city_code FROM City WHERE state = 'MD' )
SELECT CONCAT(S.LName, ' ', S.Fname) AS FullName FROM Student S JOIN City C ON S.city_code = C.city_code WHERE C.state = 'MD'
SELECT COUNT(*) FROM Student s JOIN City c ON s.city_code = c.city_code AND c.country = 'China'
SELECT COUNT(*) FROM Student WHERE EXISTS ( SELECT 1 FROM City WHERE city_code IN (SELECT city_code FROM Student WHERE country = 'China') )
SELECT Fname, Major FROM Student WHERE city_code = 'BALT'
SELECT Fname, Major FROM Student WHERE city_code IN (SELECT city_code FROM City WHERE city_name = 'Baltimore')
SELECT c.country, COUNT(*) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country
SELECT c.country, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country
SELECT c.city_name, COUNT(s.StuID) AS student_count FROM City c LEFT JOIN Student s ON c.city_code = s.city_code GROUP BY c.city_name
SELECT c.city_name, COUNT(s.StuID) AS student_count FROM City c LEFT JOIN Student s ON c.city_code = s.city_code GROUP BY c.city_name ORDER BY student_count DESC
SELECT c.state, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.state ORDER BY student_count DESC LIMIT 1
SELECT c.state FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.state ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.country, COUNT(s.StuID) AS student_count FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.country ORDER BY student_count ASC LIMIT 1
SELECT c.country FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country HAVING COUNT(s.StuID) = (SELECT MIN(COUNT(StuID)) FROM Student s2 JOIN City c2 ON s2.city_code = c2.city_code GROUP BY c2.country)
SELECT c.city_name FROM City c JOIN Student s ON c.city_code = s.city_code GROUP BY c.city_code, c.city_name HAVING COUNT(s.StuID) >= 3
SELECT DISTINCT c.city_name FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.city_code, c.city_name HAVING COUNT(s.StuID) >= 3
SELECT DISTINCT c.state FROM Student s JOIN City c ON s.city_code = c.city_code WHERE s.StuID IN ( SELECT StuID FROM Student GROUP BY city_code HAVING COUNT(StuID) > 5 )
SELECT DISTINCT c.state FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.state HAVING COUNT(s.StuID) > 5
SELECT StuID FROM Student WHERE City.city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE City.city_code NOT IN (SELECT city_code FROM City WHERE country != 'USA')
SELECT StuID FROM Student WHERE Sex = 'F' AND city_code IN ( SELECT city_code FROM City WHERE state = 'PA' )
SELECT "StuID" FROM "Student" WHERE "Sex" = 'F' AND "city_code" IN ( SELECT "city_code" FROM "City" WHERE "state" = 'PA' )
SELECT StuID FROM Student WHERE Sex = 'M' AND country != 'USA'
SELECT s.StuID FROM Student s JOIN City c ON s.city_code = c.city_code WHERE s.Sex = 'M' AND c.country != 'USA'
SELECT distance FROM Direct_distance WHERE city1_code = 'BAL' AND city2_code = 'CHI'
SELECT distance FROM Direct_distance WHERE city1_code = 'BAL' AND city2_code = 'CHI'
SELECT distance FROM Direct_distance WHERE city1_code = 'BOS' AND city2_code = 'NJK' OR city1_code = 'NJK' AND city2_code = 'BOS'
SELECT distance FROM Direct_distance WHERE city1_code = 'Boston' AND city2_code = 'Newark' OR city1_code = 'Newark' AND city2_code = 'Boston'
SELECT AVG(d.distance) AS average_distance, MIN(d.distance) AS min_distance, MAX(d.distance) AS max_distance FROM Direct_distance d
SELECT AVG(d.distance) AS average_distance, MIN(d.distance) AS minimum_distance, MAX(d.distance) AS maximum_distance FROM Direct_distance d
SELECT c1.city_code AS city1, c2.city_code AS city2 FROM City c1 JOIN Direct_distance d ON c1.city_code = d.city1_code JOIN City c2 ON c2.city_code = d.city2_code WHERE d.distance = (SELECT MAX(distance) FROM Direct_distance) ORDER BY c1.city_code, c2.city_code LIMIT 2
SELECT DISTINCT c.city_code FROM City c JOIN Direct_distance d ON c.city_code = d.city1_code OR c.city_code = d.city2_code GROUP BY c.city_code HAVING SUM(CASE WHEN d.city1_code = c.city_code THEN d.distance ELSE 0 END) + SUM(CASE WHEN d.city2_code = c.city_code THEN d.distance ELSE 0 END) = ( SELECT MAX(SUM(d.distance)) FROM Direct_distance d GROUP BY d.city1_code, d.city2_code )
SELECT c1.city_code FROM City c1 JOIN Direct_distance d ON c1.city_code = d.city1_code JOIN City c2 ON d.city2_code = c2.city_code WHERE d.distance > (SELECT AVG(distance) FROM Direct_distance) UNION SELECT c2.city_code FROM City c2 JOIN Direct_distance d ON c2.city_code = d.city2_code JOIN City c1 ON d.city1_code = c1.city_code WHERE d.distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT DISTINCT c.city_code FROM City c JOIN Direct_distance d ON c.city_code = d.city1_code OR c.city_code = d.city2_code WHERE d.distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT DISTINCT c1.city_code FROM City c1 JOIN Direct_distance dd ON c1.city_code = dd.city1_code JOIN City c2 ON dd.city2_code = c2.city_code WHERE dd.distance < 1000 UNION SELECT DISTINCT c2.city_code FROM City c2 JOIN Direct_distance dd ON c2.city_code = dd.city2_code JOIN City c1 ON dd.city1_code = c1.city_code WHERE dd.distance < 1000
SELECT DISTINCT c.city_code FROM City c JOIN Direct_distance d ON c.city_code = d.city1_code OR c.city_code = d.city2_code WHERE EXISTS ( SELECT 1 FROM Direct_distance dd WHERE dd.city1_code = c.city_code AND dd.distance < 1000 OR dd.city2_code = c.city_code AND dd.distance < 1000 )
SELECT SUM(d.distance) AS total_distance FROM Direct_distance d JOIN City c1 ON d.city1_code = 'BAL' JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_code = 'BAL' AND c2.city_code != 'BAL'
SELECT SUM(d.distance) AS total_distance FROM Direct_distance d JOIN City c1 ON d.city1_code = 'BAL' JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_code = 'BAL' AND c2.city_code != 'BAL'
SELECT AVG(d.distance) AS avg_distance FROM Direct_distance d JOIN City c1 ON d.city1_code = 'Boston' JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_code = 'Boston' AND c2.city_code != 'Boston'
SELECT AVG(d.distance) AS avg_distance FROM Direct_distance d JOIN City c1 ON d.city1_code = 'Boston' JOIN City c2 ON d.city2_code = c2.city_code WHERE c1.city_code = 'Boston' AND c2.city_code != 'Boston'
SELECT c.city_name FROM City c JOIN Direct_distance d ON c.city_code = d.city1_code AND d.city2_code = 'Chicago' WHERE d.distance = (SELECT MIN(distance) FROM Direct_distance WHERE city1_code = 'Chicago' OR city2_code = 'Chicago') UNION SELECT c.city_name FROM City c JOIN Direct_distance d ON c.city_code = d.city2_code AND d.city1_code = 'Chicago' WHERE d.distance = (SELECT MIN(distance) FROM Direct_distance WHERE city1_code = 'Chicago' OR city2_code = 'Chicago')
SELECT c.city_name FROM City c JOIN Direct_distance d ON c.city_code = d.city1_code AND d.city2_code = 'Chicago' WHERE d.distance = (SELECT MIN(distance) FROM Direct_distance WHERE city1_code = 'Chicago' OR city2_code = 'Chicago') ORDER BY c.city_code LIMIT 1
SELECT c.city_name FROM City c JOIN Direct_distance d ON c.city_code = d.city1_code AND d.city2_code = 'MA' -- Assuming MA is Boston's city_code ORDER BY d.distance DESC LIMIT 1
SELECT c.city_name FROM City c JOIN Direct_distance d ON c.city_code = d.city1_code AND d.city2_code = 'MA' JOIN Student s ON s.city_code = c.city_code WHERE s.Fname = 'Smith' ORDER BY d.distance DESC LIMIT 1
SELECT c.city_code, SUM(d.distance) AS total_distance FROM City c LEFT JOIN Direct_distance d ON c.city_code = d.city1_code OR c.city_code = d.city2_code GROUP BY c.city_code
SELECT c.city_code, SUM(d.distance) AS total_distance FROM City c LEFT JOIN Direct_distance d ON c.city_code = d.city1_code OR c.city_code = d.city2_code GROUP BY c.city_code
SELECT c.city_name, (SELECT AVG(d.distance) FROM Direct_distance d WHERE d.city1_code = c.city_code OR d.city2_code = c.city_code AND d.city1_code != c.city_code AND d.city2_code != c.city_code) AS avg_distance FROM City c
SELECT c.city_name, AVG(d.distance) AS avg_distance FROM City c LEFT JOIN Direct_distance d ON c.city_code = d.city1_code OR c.city_code = d.city2_code GROUP BY c.city_name
SELECT SUM(d.distance) AS total_distance FROM Student s JOIN Direct_distance d ON s.city_code = d.city1_code AND s.city_code = d.city2_code WHERE s.LName = 'Smith' AND s.Fname = 'Linda' OR s.LName = 'Kim' AND s.Fname = 'Tracy'
SELECT d.distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN Student s1 ON c1.city_name = CONCAT(LName, ', ', Fname) AND LName = 'Smith' AND Fname = 'Linda' JOIN City c2 ON d.city2_code = c2.city_code JOIN Student s2 ON c2.city_name = CONCAT(LName, ', ', Fname) AND LName = 'Kim' AND Fname = 'Tracy' WHERE d.city1_code != d.city2_code
SELECT Fname, LName FROM Student WHERE city_code IN ( SELECT city_code FROM City WHERE city_name = 'Linda Smith' ) ORDER BY ( SELECT distance FROM Direct_distance WHERE city1_code = city_code OR city2_code = city_code AND ( SELECT city_code FROM City WHERE city_name = 'Linda Smith' ) IN (city1_code, city2_code) ) DESC LIMIT 1
SELECT CONCAT(S.LName, ' ', S.Fname) AS full_name FROM Student S JOIN City C ON S.city_code = C.city_code JOIN Direct_distance D ON C.city_code = D.city2_code AND 'LINDA_SMITH' = D.city1_code ORDER BY D.distance DESC LIMIT 1
SELECT c.state FROM Student s JOIN City c ON s.city_code = c.city_code WHERE s.Fname = 'Linda'
SELECT c.state FROM Student s JOIN City c ON s.city_code = c.city_code WHERE s.Fname = 'Linda'
SELECT s.sid, s.name, s.rating, s.age FROM Sailors s WHERE s.age > 30
SELECT s.name, s.age, s.rating FROM Sailors s WHERE s.age > 30
SELECT name, age FROM Sailors WHERE age < 30
SELECT s.name, s.age FROM Sailors s WHERE s.age < 30
SELECT b.name, b.color FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE r.sid = 1
SELECT DISTINCT r.bid FROM Reserves r WHERE r.sid = 1
SELECT s.name, b.name FROM Reserves r JOIN Sailors s ON r.sid = s.sid JOIN Boats b ON r.bid = b.bid WHERE b.bid = 102
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.bid = 102
SELECT DISTINCT bid FROM Reserves
SELECT b.bid FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE r.sid IS NOT NULL
SELECT s.name FROM Sailors s WHERE s.name LIKE '%e%'
SELECT s.name FROM Sailors s WHERE s.name LIKE '%e%'
SELECT DISTINCT s.sid FROM Sailors s WHERE s.age > (SELECT MAX(rating) FROM Sailors)
SELECT DISTINCT s.sid FROM Sailors s WHERE s.age NOT IN (SELECT MIN(age) FROM Sailors)
SELECT DISTINCT s.name FROM Sailors s WHERE s.age > ( SELECT MAX(rating) FROM Sailors WHERE rating > 7 )
SELECT DISTINCT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Sailors s2 ON s2.sid != s.sid AND s2.age < s.age AND s2.rating > 7 WHERE s.age > s2.age
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid GROUP BY s.sid, s.name HAVING COUNT(r.sid) >= 1
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid GROUP BY s.sid, s.name HAVING COUNT(r.sid) >= 1
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid GROUP BY s.sid, s.name HAVING COUNT(r.sid) > 1
SELECT DISTINCT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid GROUP BY s.sid, s.name HAVING COUNT(r.sid) >= 2
SELECT DISTINCT s.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid JOIN Sailors s ON r.sid = s.sid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT s.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid JOIN Sailors s ON r.sid = s.sid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT s.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid JOIN Sailors s ON r.sid = s.sid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT s.sid FROM Sailors s LEFT JOIN Reserves r ON s.sid = r.sid WHERE r.sid IS NULL
SELECT DISTINCT s.sid FROM Sailors s LEFT JOIN Reserves r ON s.sid = r.sid WHERE r.sid IS NULL
SELECT s.sid, s.name FROM Sailors s LEFT JOIN Reserves r ON s.sid = r.sid WHERE r.sid IS NULL
SELECT s.sid, s.name FROM Sailors s WHERE NOT EXISTS (SELECT 1 FROM Reserves r WHERE r.sid = s.sid)
SELECT s.sid FROM Sailors s WHERE NOT EXISTS (SELECT 1 FROM Reserves r WHERE r.sid = s.sid)
SELECT sid FROM Sailors WHERE NOT EXISTS (SELECT 1 FROM Reserves WHERE Reserves.sid = Sailors.sid)
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.bid = 103
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON b.bid = r.bid WHERE b.bid = 103
SELECT s.name FROM Sailors s WHERE s.rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT s.name FROM Sailors s WHERE s.rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT s.name FROM Sailors s WHERE s.rating > (SELECT MAX(rating) FROM Sailors WHERE name = 'Luis')
SELECT s.name FROM Sailors s WHERE s.rating > ( SELECT MAX(rating) FROM Sailors WHERE name = 'Luis' )
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE s.rating > 2
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid WHERE s.rating >= 3
SELECT name, age FROM Sailors WHERE age = (SELECT MAX(age) FROM Sailors)
SELECT name, age FROM Sailors WHERE age = (SELECT MAX(age) FROM Sailors)
SELECT COUNT(*) FROM Sailors
SELECT COUNT(*) FROM Sailors
SELECT AVG(Sailors.age) FROM Sailors WHERE Sailors.rating = 7
SELECT AVG(Sailors.age) FROM Sailors WHERE rating = 7
SELECT COUNT(*) FROM Sailors WHERE name LIKE 'D%'
SELECT COUNT(*) FROM Sailors WHERE name LIKE 'D%'
SELECT AVG(Sailors.rating), MAX(Sailors.age) FROM Sailors
SELECT AVG(rating) AS average_rating, MAX(age) AS largest_age FROM Sailors
SELECT b.name, COUNT(r.sid) AS reservation_count FROM Boats b LEFT JOIN Reserves r ON b.bid = r.bid GROUP BY b.name
SELECT b.name AS boat_name, COUNT(r.sid) AS reservation_count FROM Boats b LEFT JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name
SELECT b.name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE b.bid > 50 GROUP BY b.bid, b.name
SELECT b.name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE b.bid > 50 GROUP BY b.bid, b.name
SELECT b.name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name HAVING COUNT(r.sid) > 1
SELECT b.name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name HAVING COUNT(r.sid) > 1
SELECT b.name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name HAVING COUNT(r.sid) > 0 AND EXISTS (SELECT 1 FROM Sailors s WHERE s.sid > 1 AND s.sid IN (SELECT r.sid FROM Reserves r WHERE r.bid = b.bid))
SELECT b.name AS boat_name, COUNT(r.resid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid JOIN Sailors s ON s.sid = r.sid WHERE s.sid > 1 GROUP BY b.bid, b.name
SELECT s.rating, AVG(s.age) AS average_age FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' GROUP BY s.rating
SELECT s.rating, AVG(s.age) AS average_age FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' GROUP BY s.rating
SELECT name, rating, age FROM Sailors ORDER BY rating ASC, age ASC
SELECT name, rating, age FROM Sailors ORDER BY rating DESC, age DESC
SELECT COUNT(*) FROM Boats
SELECT COUNT(*) FROM Boats
SELECT COUNT(*) FROM Boats WHERE color = 'red'
SELECT COUNT(*) FROM Boats WHERE color = 'red'
SELECT Boats.name FROM Reserves JOIN Sailors ON Reserves.sid = Sailors.sid JOIN Boats ON Reserves.bid = Boats.bid WHERE Sailors.age BETWEEN 20 AND 30
SELECT b.name FROM Boats b JOIN Reserves r ON b.bid = r.bid JOIN Sailors s ON s.sid = r.sid WHERE s.age BETWEEN 20 AND 30
SELECT s.name FROM Sailors s WHERE s.rating > ( SELECT MAX(rating) FROM Sailors WHERE EXISTS ( SELECT 1 FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' AND r.sid = s.sid ) )
SELECT s.name FROM Sailors s WHERE s.rating > ( SELECT MAX(r.rating) FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' JOIN Sailors s2 ON r.sid = s2.sid )
SELECT MAX(rating) FROM Sailors
SELECT MAX(rating) FROM Sailors
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.name = 'Melon'
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.name = 'Melon'
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT name, age FROM Sailors ORDER BY rating DESC
SELECT h.Model FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID JOIN store st ON s.Store_ID = st.Store_ID WHERE h.Price = (SELECT MAX(Price) FROM headphone)
SELECT "Model", MAX("Price") AS max_price FROM "headphone" GROUP BY "Model" ORDER BY max_price DESC LIMIT 1
SELECT DISTINCT h.Model FROM headphone h ORDER BY h.Model
SELECT DISTINCT h.Model FROM headphone h ORDER BY h.Model
SELECT Class, COUNT(*) AS Quantity FROM headphone GROUP BY Class ORDER BY Quantity DESC LIMIT 1
SELECT "Class", SUM("Quantity") AS TotalQuantity FROM "stock" s JOIN "headphone" h ON s."Headphone_ID" = h."Headphone_ID" GROUP BY "Class" ORDER BY TotalQuantity DESC LIMIT 1
SELECT h.Class FROM headphone h WHERE EXISTS ( SELECT 1 FROM stock s WHERE s.Headphone_ID = h.Headphone_ID GROUP BY s.Headphone_ID HAVING COUNT(*) > 2 )
SELECT h.Class FROM headphone h WHERE h.Headphone_ID NOT IN ( SELECT s.Headphone_ID FROM stock s GROUP BY s.Headphone_ID HAVING COUNT(DISTINCT s.Headphone_ID) > 2 )
SELECT h.Class, COUNT(*) AS headphone_count FROM headphone h WHERE h.Price > 200 GROUP BY h.Class
SELECT h.Class, COUNT(*) AS quantity FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID WHERE h.Price > 200 GROUP BY h.Class
SELECT COUNT(DISTINCT Earpads) FROM headphone
SELECT COUNT(DISTINCT "Earpads") FROM "headphone"
SELECT h.Earpads, SUM(s.Quantity) as TotalQuantity FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Earpads ORDER BY TotalQuantity DESC LIMIT 2
SELECT e.Earpads, SUM(s.Quantity) AS TotalQuantity FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID JOIN headphone h2 ON h2.Earpads = h.Earpads GROUP BY e.Earpads ORDER BY TotalQuantity DESC LIMIT 2
SELECT h.Model, h.Class, h.Construction FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID JOIN store st ON s.Store_ID = st.Store_ID WHERE h.Driver_matched_dB = (SELECT MIN(h2.Driver_matched_dB) FROM headphone h2)
SELECT h.Model, h.Class, h.Construction FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID WHERE s.Store_ID IN ( SELECT Store_ID FROM stock WHERE Quantity > 0 ) ORDER BY h.Price ASC LIMIT 1
SELECT h.Construction, AVG(h.Price) as AveragePrice FROM headphone h GROUP BY h.Construction
SELECT h.Construction, AVG(h.Price) as AveragePrice FROM headphone h GROUP BY h.Construction
SELECT h.Class FROM headphone h WHERE h.Class IN ( SELECT h2.Class FROM headphone h2 WHERE h2.Earpads = 'Bowls' ) AND h.Class IN ( SELECT h3.Class FROM headphone h3 WHERE h3.Earpads = 'Comfort Pads' )
SELECT DISTINCT h.Class FROM headphone h WHERE h.Earpads IN ('Bowls', 'Comfort Pads')
SELECT h.Model FROM headphone h WHERE h.Construction != 'Plastic' AND h.Earpads IS NOT NULL
SELECT "Earpads" FROM "headphone" WHERE "Construction" != 'plastic'
SELECT h.Model FROM headphone h WHERE h.Price < (SELECT AVG(Price) FROM headphone)
SELECT h.Model FROM headphone h WHERE h.Price < (SELECT AVG(ph.Price) FROM headphone ph)
SELECT s.Name, s.Date_Opened FROM store s ORDER BY s.Date_Opened
SELECT s.Name FROM store s ORDER BY s.Date_Opened
SELECT s.Name, s.Parking FROM store s WHERE s.Neighborhood = 'Tarzana'
SELECT s.Name, s.Parking FROM store s WHERE s.Neighborhood = 'Tarzana'
SELECT DISTINCT "Neighborhood" FROM "store"
SELECT COUNT(DISTINCT "store".Neighborhood) FROM "store"
SELECT s.Neighborhood, COUNT(*) AS Store_Count FROM store s GROUP BY s.Neighborhood
SELECT s.Neighborhood, COUNT(*) AS store_count FROM store s GROUP BY s.Neighborhood
SELECT s.Name, SUM(s.Quantity) AS TotalHeadphones FROM store s JOIN stock st ON s.Store_ID = st.Store_ID GROUP BY s.Store_ID, s.Name ORDER BY TotalHeadphones DESC LIMIT 1
SELECT s.Name, SUM(s.Quantity) AS TotalQuantity FROM store s JOIN stock st ON s.Store_ID = st.Store_ID JOIN headphone h ON st.Headphone_ID = h.Headphone_ID GROUP BY s.Store_ID, s.Name
SELECT s.Name FROM store s LEFT JOIN stock st ON s.Store_ID = st.Store_ID WHERE st.Headphone_ID IS NULL
SELECT s.Name FROM store s LEFT JOIN stock st ON s.Store_ID = st.Store_ID WHERE st.Headphone_ID IS NULL
SELECT h.Model FROM headphone h LEFT JOIN stock s ON h.Headphone_ID = s.Headphone_ID WHERE s.Store_ID IS NULL
SELECT h.Model FROM headphone h LEFT JOIN stock s ON h.Headphone_ID = s.Headphone_ID WHERE s.Store_ID IS NULL
SELECT h.Model, SUM(s.Quantity) as TotalQuantity FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Headphone_ID, h.Model ORDER BY TotalQuantity DESC LIMIT 1
SELECT h.Model FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Headphone_ID, h.Model HAVING SUM(s.Quantity) = (SELECT MAX(total_quantity) FROM ( SELECT SUM(Quantity) AS total_quantity FROM stock GROUP BY Headphone_ID ))
SELECT SUM(Quantity) FROM stock WHERE Store_ID = (SELECT Store_ID FROM store WHERE Name = 'Woodman')
SELECT SUM(Quantity) FROM stock WHERE Store_ID = (SELECT Store_ID FROM store WHERE Name = 'Woodman')
SELECT s.Neighborhood FROM store s LEFT JOIN stock st ON s.Store_ID = st.Store_ID LEFT JOIN headphone h ON st.Headphone_ID = h.Headphone_ID WHERE st.Headphone_ID IS NULL GROUP BY s.Neighborhood HAVING COUNT(st.Headphone_ID) = 0
SELECT "Neighborhood" FROM "store" WHERE NOT EXISTS ( SELECT 1 FROM "stock" s JOIN "headphone" h ON s.Headphone_ID = h.Headphone_ID WHERE s.Store_ID = "store".Store_ID )
SELECT COUNT(*) FROM conference
SELECT COUNT(*) FROM conference
SELECT DISTINCT c.Conference_Name FROM conference c
SELECT DISTINCT Conference_Name FROM conference
SELECT c.Conference_Name, c.Year, c.Location FROM conference c
SELECT c.Conference_ID, c.Conference_Name, c.Year, c.Location FROM conference c
SELECT c.Conference_Name, COUNT(*) AS conference_count FROM conference c GROUP BY c.Conference_Name
SELECT c.Conference_Name, COUNT(*) AS occurrence_count FROM conference c GROUP BY c.Conference_Name
SELECT c.Year, COUNT(*) AS conference_count FROM conference c GROUP BY c.Year
SELECT COUNT(DISTINCT c.Conference_ID) AS total_conferences_per_year FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Year
SELECT Year, COUNT(*) AS conference_count FROM conference GROUP BY Year ORDER BY conference_count ASC LIMIT 1
SELECT Year FROM conference WHERE Conference_ID IN ( SELECT Conference_ID FROM conference_participation GROUP BY Conference_ID HAVING COUNT(staff_ID) = (SELECT MIN(COUNT(staff_ID)) FROM conference_participation GROUP BY Conference_ID) ) LIMIT 1
SELECT c.Location FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Location, c.Conference_ID HAVING COUNT(DISTINCT cp.Conference_ID) >= 2 AND COUNT(c.Conference_ID) >= 2
SELECT DISTINCT c.Location FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Location HAVING COUNT(c.Conference_ID) >= 2
SELECT i.Institution_Name, i.Location, i.Founded FROM institution i
SELECT i.Institution_Name, i.Location, i.Founded FROM institution i
SELECT COUNT(DISTINCT i.Institution_ID) FROM institution i WHERE i.Founded BETWEEN 1850 AND 1900
SELECT COUNT(DISTINCT i.Institution_ID) FROM institution i WHERE i.Founded BETWEEN 1850 AND 1900
SELECT i.Institution_Name, i.Location FROM institution i JOIN conference_participation cp ON i.Institution_ID = cp.Institution_ID WHERE i.Founded = (SELECT MAX(Founded) FROM institution)
SELECT i.Institution_Name, i.Location FROM institution i JOIN conference_participation cp ON i.Institution_ID = cp.Institution_ID WHERE i.Founded = (SELECT MAX(Founded) FROM institution)
SELECT i.Institution_Name, COUNT(s.staff_ID) AS Staff_Count FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800 GROUP BY i.Institution_ID, i.Institution_Name
SELECT i.Institution_ID, i.Institution_Name, COUNT(s.staff_ID) AS staff_count FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800 GROUP BY i.Institution_ID, i.Institution_Name ORDER BY staff_count DESC
SELECT i.Institution_Name FROM institution i LEFT JOIN conference_participation cp ON i.Institution_ID = cp.staff_ID WHERE cp.staff_ID IS NULL
SELECT i.Institution_Name FROM institution i LEFT JOIN conference_participation cp ON i.Institution_ID = cp.staff_ID WHERE cp.staff_ID IS NULL
SELECT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN institution i ON s.Institution_ID = i.Institution_ID WHERE s.Age > (SELECT AVG(Age) FROM staff)
SELECT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN institution i ON s.Institution_ID = i.Institution_ID WHERE s.Age > (SELECT AVG(s.Age) FROM staff s)
SELECT MAX(staff.Age) AS max_age, MIN(staff.Age) AS min_age FROM staff JOIN institution ON staff.Institution_ID = institution.Institution_ID WHERE institution.Location = 'United States'
SELECT MAX(staff.Age) AS max_age, MIN(staff.Age) AS min_age FROM staff
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID JOIN institution i ON s.Institution_ID = i.Institution_ID WHERE s.Nationality = 'Canada'
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID JOIN institution i ON s.Institution_ID = i.Institution_ID WHERE s.Nationality = 'Canada'
SELECT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID AND cp1.role = 'speaker' JOIN conference_participation cp2 ON s.staff_ID = cp2.staff_ID AND cp2.role = 'sponsor' JOIN conference c ON cp1.Conference_ID = c.Conference_ID
SELECT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID AND cp1.role = 'speaker' JOIN conference_participation cp2 ON s.staff_ID = cp2.staff_ID AND cp2.role = 'sponsor' JOIN conference c ON cp1.Conference_ID = c.Conference_ID
SELECT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Conference_Name IN ('ACL', 'NaCL')
SELECT s.name FROM staff s JOIN conference_participation cp1 ON s.staff_ID = cp1.staff_ID AND cp1.Conference_ID IN (SELECT Conference_ID FROM conference WHERE Conference_Name = 'ACL') JOIN conference_participation cp2 ON s.staff_ID = cp2.staff_ID AND cp2.Conference_ID IN (SELECT Conference_ID FROM conference WHERE Conference_Name = 'NACCL')
SELECT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT s.name FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year BETWEEN 2003 AND 2004
SELECT c.Conference_Name, c.Year, (SELECT COUNT(*) FROM conference_participation cp WHERE cp.Conference_ID = c.Conference_ID) AS Participant_Count FROM conference c
SELECT c.Conference_ID, c.Conference_Name, c.Year, (SELECT COUNT(*) FROM conference_participation cp WHERE cp.Conference_ID = c.Conference_ID) AS participant_count FROM conference c
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name ORDER BY COUNT(cp.staff_ID) DESC LIMIT 2
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID GROUP BY c.Conference_ID, c.Conference_Name ORDER BY COUNT(s.staff_ID) DESC LIMIT 2
SELECT s.name, s.Nationality FROM staff s LEFT JOIN conference_participation cp ON s.staff_ID = cp.staff_ID WHERE cp.Conference_ID IS NULL
SELECT s.name, s.Nationality FROM staff s LEFT JOIN conference_participation cp ON s.staff_ID = cp.staff_ID WHERE cp.Conference_ID IS NULL
SELECT i.Institution_Name, i.Location FROM institution i LEFT JOIN conference_participation cp ON i.Institution_ID = cp.staff_ID LEFT JOIN staff s ON cp.staff_ID = s.staff_ID LEFT JOIN conference c ON cp.Conference_ID = c.Conference_ID AND c.Year = 2004 WHERE cp.staff_ID IS NULL AND i.Institution_ID NOT IN ( SELECT DISTINCT s.Institution_ID FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID JOIN conference c ON cp.Conference_ID = c.Conference_ID AND c.Year = 2004 )
SELECT i.Institution_Name, i.Location FROM institution i LEFT JOIN conference_participation cp ON i.Institution_ID = cp.staff_ID LEFT JOIN staff s ON cp.staff_ID = s.staff_ID LEFT JOIN conference c ON cp.Conference_ID = c.Conference_ID WHERE c.Year = 2004 AND cp.Conference_ID IS NULL
SELECT pilot_name FROM PilotSkills WHERE age = (SELECT MAX(age) FROM PilotSkills)
SELECT pilot_name FROM PilotSkills WHERE age = (SELECT MAX(age) FROM PilotSkills)
SELECT p.pilot_name FROM PilotSkills p WHERE p.age < (SELECT AVG(age) FROM PilotSkills) ORDER BY p.age ASC
SELECT p.pilot_name FROM PilotSkills p WHERE p.age < (SELECT AVG(age) FROM PilotSkills) ORDER BY p.age ASC
SELECT p.pilot_name, p.plane_name, p.age, h.location FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age < 30
SELECT p.pilot_name, p.plane_name, p.age, h.location FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age < 30
SELECT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.plane_name = 'Piper Cub' AND p.age < 35
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age < 35 AND p.plane_name = 'Piper Cub'
SELECT "location" FROM "Hangar" WHERE "plane_name" = 'F-14 Fighter'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT COUNT(DISTINCT "location") FROM "Hangar"
SELECT COUNT(DISTINCT location) FROM Hangar
SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Jones' AND age = 32
SELECT h.plane_name FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name WHERE ps.pilot_name = 'Jones' AND ps.age = 32
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT COUNT(*) FROM PilotSkills WHERE age > 40
SELECT COUNT(DISTINCT p.plane_name) FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age < 35 AND h.plane_name = 'B-52 Bomber'
SELECT COUNT(DISTINCT p.pilot_name) FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age < 35 AND h.location LIKE '%B-52%'
SELECT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location = 'Piper Cub' AND p.age = (SELECT MIN(age) FROM PilotSkills)
SELECT pilot_name FROM PilotSkills WHERE age = (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub')
SELECT plane_name FROM Hangar ORDER BY location DESC LIMIT 1
SELECT h.plane_name, COUNT(*) AS frequency FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name GROUP BY h.plane_name ORDER BY frequency DESC LIMIT 1
SELECT plane_name FROM Hangar ORDER BY COUNT(DISTINCT pilot_name) ASC LIMIT 1
SELECT h.plane_name FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name GROUP BY h.plane_name, ps.pilot_name HAVING COUNT(ps.pilot_name) = 1
SELECT COUNT(*) FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name WHERE h.location = 'Chicago'
SELECT COUNT(DISTINCT p.pilot_name) FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location = 'Chicago'
SELECT h.plane_name FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name WHERE ps.pilot_name = 'Smith' AND ps.age = 41
SELECT h.plane_name FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name WHERE ps.pilot_name = 'Smith' AND ps.age = 41
SELECT COUNT(DISTINCT h.plane_name) FROM Hangar h
SELECT COUNT(DISTINCT p.plane_name) FROM PilotSkills p
SELECT COUNT(DISTINCT h.plane_name) FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name WHERE ps.pilot_name = 'Smith'
SELECT COUNT(DISTINCT p.plane_name) FROM PilotSkills p WHERE p.pilot_name = 'Smith'
SELECT COUNT(DISTINCT h.plane_name) FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name WHERE ps.age > 40
SELECT COUNT(DISTINCT p.plane_name) FROM PilotSkills p WHERE p.age > 40
SELECT p.pilot_name FROM PilotSkills p WHERE p.age BETWEEN 30 AND 40 ORDER BY p.age ASC
SELECT p.pilot_name FROM PilotSkills p WHERE p.age BETWEEN 30 AND 40 ORDER BY p.age ASC
SELECT p.pilot_name FROM PilotSkills p ORDER BY p.age DESC
SELECT p.pilot_name, p.age FROM PilotSkills p ORDER BY p.age DESC
SELECT h.location, h.plane_name FROM Hangar h ORDER BY h.plane_name
SELECT h.location, h.plane_name FROM Hangar h ORDER BY h.plane_name
SELECT DISTINCT h.plane_name FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name ORDER BY h.plane_name
SELECT DISTINCT h.plane_name FROM Hangar h ORDER BY h.plane_name
SELECT COUNT(*) FROM PilotSkills WHERE age > 40 OR age < 30
SELECT COUNT(*) FROM PilotSkills WHERE age > 40 OR age < 30
SELECT p.pilot_name, p.age FROM PilotSkills p WHERE p.plane_name IN ('Piper Cub', 'F-14 Fighter') AND (p.plane_name = 'Piper Cub' AND p.age > 35 OR p.plane_name = 'F-14 Fighter' AND p.age < 30)
SELECT p.pilot_name, p.age FROM PilotSkills p WHERE p.plane_name IN ('Piper Cub', 'F-14 Fighter') AND (p.plane_name = 'Piper Cub' AND p.age > 35 OR p.plane_name = 'F-14 Fighter' AND p.age < 30)
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub') AND NOT EXISTS (SELECT 1 FROM PilotSkills WHERE plane_name = 'B-52 Bomber')
SELECT p.pilot_name FROM PilotSkills p WHERE p.plane_name = 'Piper Cub' AND NOT EXISTS ( SELECT 1 FROM PilotSkills p2 WHERE p2.plane_name = 'B-52 Bomber' AND p2.pilot_name = p.pilot_name )
SELECT p.pilot_name FROM PilotSkills p WHERE p.plane_name IN ('Piper Cub', 'B-52 Bomber')
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.plane_name IN ('Piper Cub', 'B-52 Bomber')
SELECT AVG(PilotSkills.age) AS average_age, MIN(PilotSkills.age) AS smallest_age FROM PilotSkills
SELECT AVG("age") AS average_age, MIN("age") AS minimum_age FROM "PilotSkills"
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location IN ('Austin', 'Boston')
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location IN ('Austin', 'Boston')
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.plane_name IN ('Piper Cub', 'F-14 Fighter')
SELECT DISTINCT p.pilot_name FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location IN ('Piper Cub', 'F-14 Fighter')
SELECT h.location, AVG(p.age) AS average_age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name GROUP BY h.location
SELECT h.plane_name, AVG(p.age) AS average_age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name GROUP BY h.plane_name
SELECT h.plane_name, COUNT(*) AS number_of_planes FROM Hangar h GROUP BY h.plane_name
SELECT h.plane_name, COUNT(*) as entry_count FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name GROUP BY h.plane_name
SELECT p.pilot_name, p.age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age = (SELECT MAX(p.age) FROM PilotSkills p2 JOIN Hangar h2 ON p2.plane_name = h2.plane_name GROUP BY p2.plane_name) ORDER BY p.plane_name
SELECT h.plane_name, MAX(p.age) AS oldest_pilot_age FROM Hangar h LEFT JOIN PilotSkills p ON h.plane_name = p.plane_name GROUP BY h.plane_name ORDER BY h.plane_name
SELECT p.pilot_name, h.location AS plane_type FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE p.age = (SELECT MAX(age) FROM PilotSkills) GROUP BY p.pilot_name, h.location ORDER BY p.age DESC
SELECT h.plane_name, MAX(p.age) AS oldest_pilot_age FROM Hangar h LEFT JOIN PilotSkills p ON h.plane_name = p.plane_name GROUP BY h.plane_name UNION ALL SELECT p.plane_name, p.pilot_name FROM PilotSkills p WHERE p.age = (SELECT MAX(p2.age) FROM PilotSkills p2 WHERE p2.plane_name = p.plane_name)
SELECT pilot_name, MAX(age) AS max_age FROM PilotSkills GROUP BY pilot_name
SELECT DISTINCT p.pilot_name, MAX(p.age) AS max_age FROM PilotSkills p GROUP BY p.pilot_name
SELECT h.location AS city, COUNT(p.pilot_name) AS number_of_pilots, AVG(p.age) AS average_age FROM Hangar h LEFT JOIN PilotSkills p ON h.plane_name = p.plane_name GROUP BY h.location
SELECT h.location, COUNT(p.pilot_name) AS number_of_pilots, ROUND(AVG(p.age), 2) AS average_age FROM Hangar h LEFT JOIN PilotSkills p ON h.plane_name = p.plane_name GROUP BY h.location ORDER BY h.location
SELECT COUNT(DISTINCT p.pilot_name) AS pilot_count FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE AVG(p.age) < 35
SELECT h.plane_name, COUNT(DISTINCT p.pilot_name) AS number_of_pilots FROM Hangar h JOIN PilotSkills p ON h.plane_name = p.plane_name GROUP BY h.plane_name HAVING AVG(p.age) < 35 ORDER BY number_of_pilots DESC
SELECT h.location FROM Hangar h JOIN PilotSkills ps ON h.plane_name = ps.plane_name WHERE ps.age = (SELECT MIN(ps.age) FROM PilotSkills ps)
SELECT h.location FROM PilotSkills ps JOIN Hangar h ON ps.plane_name = h.plane_name WHERE ps.age = (SELECT MIN(ps.age) FROM PilotSkills ps)
SELECT p.pilot_name, p.age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location = 'Austin'
SELECT p.pilot_name, p.age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location = 'Austin'
SELECT DISTINCT p.pilot_name FROM PilotSkills p WHERE p.age > ( SELECT MAX(p2.age) FROM PilotSkills p2 WHERE p2.plane_name = 'Piper Cub' )
SELECT DISTINCT p.pilot_name FROM PilotSkills p WHERE p.age > ( SELECT MAX(p2.age) FROM PilotSkills p2 WHERE p2.plane_name = 'Piper Cub' ) ORDER BY p.pilot_name ASC
SELECT COUNT(*) FROM PilotSkills ps1 WHERE EXISTS ( SELECT 1 FROM PilotSkills ps2 WHERE ps2.plane_name = 'F-14 Fighter' AND ps1.age > ps2.age )
SELECT COUNT(*) FROM PilotSkills WHERE age < (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT DISTINCT h.plane_name FROM Hangar h WHERE h.plane_name LIKE '%Bomber%'
SELECT DISTINCT h.plane_name FROM Hangar h WHERE h.plane_name LIKE '%Bomber%'
SELECT COUNT(DISTINCT p.pilot_name) FROM PilotSkills p WHERE p.age > (SELECT MAX(p2.age) FROM PilotSkills p2 WHERE p2.plane_name = 'Piper Cub')
SELECT COUNT(*) FROM PilotSkills WHERE age > (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub')
SELECT Name FROM district WHERE Area_km = (SELECT MAX(Area_km) FROM district)
SELECT "Name", "Area_km", "Government_website" FROM "district" WHERE "Population" = (SELECT MIN("Population") FROM "district")
SELECT d.Name, d.Population FROM district d WHERE d.Area_km > (SELECT AVG(Area_km) FROM district)
SELECT d.Name AS District, d.Area_km AS Area_km, (SELECT AVG(d.Area_km) FROM district) AS Average_Area, (SELECT MAX(d.Area_km) FROM district) AS Max_Area FROM district d ORDER BY d.Area_km DESC
SELECT SUM(d.Population) AS TotalPopulation FROM district d WHERE d.Area_km IN ( SELECT Area_km FROM district ORDER BY Area_km DESC LIMIT 3 )
SELECT d.District_ID, d.Name, d.Government_website FROM district d ORDER BY d.Population DESC
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID WHERE d.Government_website LIKE '%gov%'
SELECT d.District_ID, d.Name FROM district d WHERE d.Population > 4000 OR d.Area_km > 3000
SELECT s.Name, s.Speach_title FROM spokesman s
SELECT AVG(spokesman.Points) AS Average_Points, AVG(spokesman.Age) AS Average_Ages FROM spokesman WHERE Rank_position = 1
SELECT s.Name, s.Points FROM spokesman s WHERE s.Age < 40
SELECT s.Name, s.Age FROM spokesman s WHERE s.Age = (SELECT MAX(Age) FROM spokesman)
SELECT s.Name, s.Points FROM spokesman s JOIN spokesman_district sd ON s.Spokesman_ID = sd.Spokesman_ID WHERE s.Points < (SELECT AVG(Points) FROM spokesman)
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID, d.Name HAVING COUNT(sd.Spokesman_ID) = (SELECT MAX(count) FROM ( SELECT COUNT(*) AS count FROM spokesman_district GROUP BY District_ID ))
SELECT s.Name FROM spokesman s JOIN spokesman_district sd ON s.Spokesman_ID = sd.Spokesman_ID WHERE sd.Start_year < '2004'
SELECT d.Name AS District_Name, COUNT(sd.Spokesman_ID) AS Spokesman_Count FROM district d LEFT JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID, d.Name ORDER BY d.Name
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID JOIN spokesman s ON sd.Spokesman_ID = s.Spokesman_ID WHERE s.Rank_position IN (1, 2) GROUP BY d.District_ID, d.Name HAVING COUNT(DISTINCT sd.Spokesman_ID) >= 2
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID, d.Name HAVING COUNT(DISTINCT sd.Spokesman_ID) > 1
SELECT COUNT(*) FROM district WHERE NOT EXISTS ( SELECT 1 FROM spokesman_district WHERE district.District_ID = spokesman_district.District_ID )
SELECT s.Name FROM spokesman s LEFT JOIN spokesman_district sd ON s.Spokesman_ID = sd.Spokesman_ID WHERE sd.Spokesman_ID IS NULL
SELECT SUM(d.Population) AS Total_Population, AVG(d.Population) AS Average_Population FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID
SELECT s.title FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.year = (SELECT MAX(year) FROM Sculptures)
SELECT s.title, s.year FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID ORDER BY s.year DESC LIMIT 1
SELECT p.title, p.location FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.year = (SELECT MIN(year) FROM Paintings)
SELECT p.title, a.lname, a.fname, p.location FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.year = (SELECT MIN(year) FROM Paintings)
SELECT a.lname, a.fname, s.title FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location = 'gallery 226'
SELECT s.title, a.lname, a.fname FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location = '226'
SELECT title, location FROM Paintings
SELECT p.title, p.location FROM Paintings p
SELECT title, location FROM Sculptures
SELECT title, location FROM Sculptures
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT "medium" FROM "Paintings" WHERE "paintingID" = 80
SELECT a.artistID, a.lname, a.fname FROM Artists a WHERE a.birthYear > 1850 ORDER BY a.artistID
SELECT a.lname, a.fname FROM Artists a WHERE a.birthYear > 1850
SELECT a.lname, a.fname, s.year FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location != 'gallery 226'
SELECT a.lname, a.fname, s.year FROM Sculptures s JOIN Artists a ON s.sculptorID = a.artistID WHERE s.location != 'gallery 226'
SELECT a.lname, a.fname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year < 1900 GROUP BY a.artistID, a.lname, a.fname ORDER BY a.lname, a.fname
SELECT a.artistID, a.lname, a.fname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year < 1900 GROUP BY a.artistID, a.lname, a.fname ORDER BY a.artistID
SELECT a.birthYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year > 1920 GROUP BY a.artistID, a.birthYear ORDER BY a.birthYear
SELECT a.birthYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year > 1920 GROUP BY a.artistID ORDER BY a.birthYear
SELECT a.lname, a.fname FROM Artists a JOIN ( SELECT artistID, MAX(deathYear - birthYear) AS lifeSpan FROM Artists GROUP BY artistID ) AS longest ON a.artistID = longest.artistID WHERE longest.lifeSpan = (SELECT MAX(lifeSpan) FROM longest)
SELECT CONCAT(a.fname, ' ', a.lname) AS fullName FROM Artists a JOIN ( SELECT artistID, MAX(deathYear - birthYear) AS lifeSpan FROM Artists GROUP BY artistID ) AS longest ON a.artistID = longest.artistID
SELECT A.birthYear, A.deathYear, (A.deathYear - A.birthYear) AS lifeSpan, A.lname, A.fname FROM Artists A WHERE A.deathYear - A.birthYear = (SELECT MIN(A2.deathYear - A2.birthYear) FROM Artists A2)
SELECT A.fname, A.lname, A.birthYear, A.deathYear, (A.deathYear - A.birthYear) AS age, MIN(A.deathYear - A.birthYear) OVER () AS max_life FROM Artists A WHERE A.deathYear IS NOT NULL ORDER BY (A.deathYear - A.birthYear) ASC, A.fname, A.lname LIMIT 1
SELECT fname, (2023 - birthYear) AS age FROM Artists WHERE deathYear IS NULL OR deathYear - birthYear = (SELECT MAX(deathYear - birthYear) FROM Artists)
SELECT fname, (2023 - birthYear) AS age FROM Artists WHERE deathYear IS NULL OR deathYear > (SELECT MAX(deathYear) FROM Artists) ORDER BY deathYear DESC, birthYear DESC LIMIT 1
SELECT COUNT(*) FROM Paintings WHERE location = '240'
SELECT COUNT(*) FROM Paintings WHERE location = '240'
SELECT COUNT(*) AS painting_count FROM Paintings WHERE painterID IN ( SELECT artistID FROM Artists WHERE (deathYear - birthYear) = ( SELECT MAX(deathYear - birthYear) FROM Artists ) )
SELECT COUNT(*) AS painting_count FROM Paintings WHERE painterID IN ( SELECT artistID FROM Artists ORDER BY ABS(deathYear - birthYear) DESC LIMIT 1 )
SELECT p.title, p.year FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.fname = 'Mary'
SELECT p.title, p.year FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.fname = 'Mary'
SELECT p.width_mm FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.birthYear < 1850
SELECT SUM(width_mm) AS total_width_mm FROM Paintings WHERE painterID IN ( SELECT artistID FROM Artists WHERE birthYear < 1850 )
SELECT p.location, p.medium FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.fname = 'Pablo'
SELECT p.location, p.medium FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE a.fname = 'Pablo' AND a.fname IS NOT NULL
SELECT a.artistID, a.lname, a.fname FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID ) AND EXISTS ( SELECT 1 FROM Sculptures s WHERE s.sculptorID = a.artistID ) ORDER BY a.artistID
SELECT a.lname, a.fname, CONCAT(a.lname, ', ', a.fname) AS fullName FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID ) OR EXISTS ( SELECT 1 FROM Sculptures s WHERE s.sculptorID = a.artistID )
SELECT a.lname, a.fname FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.medium = 'oil' AND p.painterID = a.artistID ) AND EXISTS ( SELECT 1 FROM Paintings p WHERE p.medium = 'lithograph' AND p.painterID = a.artistID )
SELECT a.lname, a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium IN ('oil', 'lithographic')
SELECT a.birthYear FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.year = 1884 AND p.mediumOn = 'canvas'
SELECT a.birthYear FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.year = 1884
SELECT DISTINCT a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.location = 'gallery 241'
SELECT a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.location = '241' AND p.medium LIKE '%oil%'
SELECT medium, SUM(CASE WHEN medium IS NOT NULL THEN 1 ELSE 0 END) AS work_count FROM ( SELECT medium, mediumOn FROM Paintings UNION ALL SELECT medium, NULL FROM Sculptures ) GROUP BY medium
SELECT medium, SUM(CASE WHEN medium IS NOT NULL THEN 1 ELSE 0 END) AS painting_count, SUM(CASE WHEN mediumOn IS NOT NULL THEN 1 ELSE 0 END) AS painting_on_count, SUM(CASE WHEN medium IS NOT NULL THEN 1 ELSE 0 END) AS sculpture_count FROM Paintings LEFT JOIN Sculptures ON NULL GROUP BY medium UNION ALL SELECT medium, SUM(CASE WHEN medium IS NOT NULL THEN 1 ELSE 0 END) AS painting_count, SUM(CASE WHEN mediumOn IS NOT NULL THEN 1 ELSE 0 END) AS painting_on_count, SUM(CASE WHEN medium IS NOT NULL THEN 1 ELSE 0 END) AS sculpture_count FROM Sculptures GROUP BY medium UNION ALL SELECT medium, SUM(CASE WHEN medium IS NOT NULL THEN 1 ELSE 0 END) AS painting_count, SUM(CASE WHEN mediumOn IS NOT NULL THEN 1 ELSE 0 END) AS painting_on_count, SUM(CASE WHEN medium IS NOT NULL THEN 1 ELSE 0 END) AS sculpture_count FROM
SELECT p.medium, AVG(p.height_mm) AS average_height_mm FROM Paintings p GROUP BY p.medium ORDER BY average_height_mm DESC
SELECT m.medium, AVG(p.height_mm) AS average_height_mm FROM Paintings p JOIN Artists a ON p.painterID = a.artistID JOIN (SELECT DISTINCT medium FROM Paintings) m GROUP BY m.medium ORDER BY m.medium
SELECT p.paintingID, p.location FROM Paintings p WHERE p.year < 1900 GROUP BY p.paintingID, p.location
SELECT COUNT(DISTINCT p.location) AS unique_locations FROM Paintings p WHERE p.year < 1900
SELECT p.title FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.year > 1910 AND p.medium = 'oil'
SELECT p.title, a.fname, a.lname FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.medium = 'oil' AND p.year > 1910
SELECT DISTINCT p.painterID FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.medium = 'oil' AND p.location = '240'
SELECT a.artistID FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.location = '240'
SELECT DISTINCT p.title FROM Paintings p WHERE p.height_mm > ( SELECT MAX(height_mm) FROM Paintings WHERE mediumOn IS NOT NULL )
SELECT DISTINCT p.title FROM Paintings p WHERE p.height_mm > ( SELECT MAX(height_mm) FROM Paintings WHERE mediumOn IS NOT NULL )
SELECT DISTINCT p.paintingID FROM Paintings p WHERE p.year < ( SELECT MAX(p2.year) FROM Paintings p2 WHERE p2.location = 'gallery 240' )
SELECT DISTINCT p.paintingID FROM Paintings p WHERE p.painterID IN ( SELECT a.artistID FROM Artists a JOIN Paintings p2 ON a.artistID = p2.painterID WHERE p2.location = '240' AND p2.year < ( SELECT MAX(p3.year) FROM Paintings p3 WHERE p3.location = '240' ) )
SELECT MAX(p.year) AS oldestPaintingYear FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.year IS NOT NULL
SELECT MAX(paintingID) FROM Paintings WHERE year = (SELECT MIN(year) FROM Paintings)
SELECT a.lname, a.fname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.title LIKE '%female%'
SELECT a.lname, a.fname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE EXISTS ( SELECT 1 FROM Sculptures s2 WHERE s2.title LIKE '%female%' AND s2.sculptorID = a.artistID )
SELECT DISTINCT p.title FROM Paintings p ORDER BY p.title
SELECT DISTINCT p.title FROM Paintings p ORDER BY p.title
SELECT p.title, (p.height_mm + p.width_mm) AS length_mm FROM Paintings p ORDER BY length_mm DESC
SELECT p.title, a.lname, a.fname FROM Paintings p JOIN Artists a ON p.painterID = a.artistID ORDER BY p.height_mm ASC
SELECT p.title AS painting_title, s.title AS sculpture_title FROM Paintings p LEFT JOIN Sculptures s ON 1=1 WHERE (p.year BETWEEN 1900 AND 1950 OR s.year BETWEEN 1900 AND 1950) AND (p.title IS NOT NULL OR s.title IS NOT NULL) UNION SELECT p.title FROM Paintings p WHERE p.year BETWEEN 1900 AND 1950 UNION SELECT s.title FROM Sculptures s WHERE s.year BETWEEN 1900 AND 1950 ORDER BY CASE WHEN p.title IS NOT NULL THEN 0 ELSE 1 END, title
SELECT p.title AS paintingTitle, s.title AS sculptureTitle FROM Paintings p LEFT JOIN Sculptures s ON 1=1 WHERE (p.year BETWEEN 1900 AND 1950 OR s.year BETWEEN 1900 AND 1950) AND (p.title IS NOT NULL OR s.title IS NOT NULL) UNION SELECT p.title AS paintingTitle FROM Paintings p WHERE p.year BETWEEN 1900 AND 1950 UNION SELECT s.title AS sculptureTitle FROM Sculptures s WHERE s.year BETWEEN 1900 AND 1950 ORDER BY CASE WHEN p.title IS NOT NULL THEN 0 ELSE 1 END, title
SELECT title FROM Paintings WHERE painterID = 222 UNION SELECT title FROM Sculptures WHERE sculptorID = 222
SELECT title FROM Paintings WHERE painterID = 222 UNION SELECT title FROM Sculptures WHERE sculptorID = 222
SELECT a.artistID FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.year < 1900 GROUP BY a.artistID HAVING COUNT(p.painterID) = (SELECT MAX(COUNT(p2.painterID)) FROM Artists a2 JOIN Paintings p2 ON a2.artistID = p2.painterID WHERE p2.year < 1900)
SELECT a.artistID FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.year < 1900 GROUP BY a.artistID ORDER BY COUNT(p.painterID) DESC LIMIT 1
SELECT fname FROM Artists WHERE artistID IN ( SELECT DISTINCT sculptorID FROM Sculptures GROUP BY sculptorID ORDER BY COUNT(sculptureID) DESC LIMIT 1 )
SELECT fname FROM Artists WHERE artistID IN ( SELECT sculptorID FROM Sculptures GROUP BY sculptorID ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT p.title FROM Paintings p WHERE p.width_mm < 600 OR p.height_mm > 800
SELECT p.title FROM Paintings p WHERE p.width_mm < 600 OR p.height_mm > 800
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930 UNION SELECT DISTINCT location FROM Sculptures WHERE year < 1885 OR year > 1930
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT DISTINCT p.location FROM Paintings p WHERE p.mediumOn IN ('on panel', 'on canvas')
SELECT DISTINCT p.location FROM Paintings p WHERE p.medium ON IN ('on panels', 'on canvas')
SELECT DISTINCT p.location FROM Paintings p WHERE p.year < 1885 OR p.year > 1930
SELECT DISTINCT p.location FROM Paintings p WHERE p.year < 1885 OR p.year > 1930
SELECT AVG("height_mm") AS avg_height_mm, AVG("width_mm") AS avg_width_mm FROM "Paintings" WHERE "mediumOn" = 'gallery 241' AND "medium" = 'oil'
SELECT AVG("height_mm") AS avg_height_mm, AVG("width_mm") AS avg_width_mm FROM "Paintings" WHERE "medium" = 'oil' AND "location" = '241'
SELECT MAX("height_mm") AS max_height, "paintingID" AS painting_id FROM "Paintings" WHERE "year" < 1900
SELECT p.paintingID, p.height_mm FROM Paintings p WHERE p.year < 1900 ORDER BY p.height_mm DESC LIMIT 1
SELECT p.year, MAX(p.height_mm) AS max_height_mm, MAX(p.width_mm) AS max_width_mm FROM Paintings p GROUP BY p.year
SELECT p.year, MAX(p.height_mm) AS largest_height, MAX(p.width_mm) AS largest_width FROM Paintings p GROUP BY p.year ORDER BY p.year
SELECT a.lname || ' ' || a.fname AS painterName, AVG(p.height_mm) AS avgHeight, AVG(p.width_mm) AS avgWidth FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.lname, a.fname ORDER BY painterName
SELECT a.lname || ' ' || a.fname AS painterName, AVG(p.height_mm) AS avgHeight, AVG(p.width_mm) AS avgWidth FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.lname, a.fname ORDER BY painterName
SELECT a.fname, COUNT(p.paintingID) AS num_paintings FROM Artists a LEFT JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.fname HAVING COUNT(p.paintingID) >= 2 ORDER BY a.fname
SELECT a.fname, COUNT(p.paintingID) AS paintingCount FROM Artists a LEFT JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.fname HAVING COUNT(p.paintingID) >= 2 ORDER BY a.fname
SELECT a.deathYear FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID HAVING COUNT(p.paintingID) <= 3
SELECT a.artistID, a.lname, a.fname, a.birthYear, a.deathYear FROM Artists a JOIN ( SELECT painterID, COUNT(*) as paintingCount FROM Paintings GROUP BY painterID HAVING COUNT(*) < 4 ) p ON a.artistID = p.painterID WHERE a.deathYear IS NOT NULL
SELECT a.deathYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.sculptureID IN ( SELECT sculptureID FROM Sculptures GROUP BY sculptureID ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT a.deathYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID GROUP BY a.artistID HAVING COUNT(s.sculptureID) = (SELECT MIN(COUNT(s2.sculptureID)) FROM Sculptures s2 JOIN Artists a2 ON s2.sculptorID = a2.artistID) ORDER BY a.deathYear DESC LIMIT 1
SELECT p.paintingID, p.height_mm FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.location = '240' AND p.width_mm = (SELECT MAX(width_mm) FROM Paintings WHERE location = '240')
SELECT p.paintingID, p.height_mm FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.location = '240' AND (p.width_mm * p.height_mm) = ( SELECT MAX(p.width_mm * p.height_mm) FROM Paintings p2 JOIN Artists a2 ON p2.painterID = a2.artistID WHERE p2.location = '240' )
SELECT p.paintingID FROM Paintings p WHERE p.year < (SELECT MAX(p2.year) FROM Paintings p2 WHERE p2.location = '240')
SELECT p.paintingID FROM Paintings p WHERE p.year < ( SELECT MIN(p2.year) FROM Paintings p2 WHERE p2.location = '240' )
SELECT p.paintingID FROM Paintings p WHERE p.height_mm > ( SELECT MAX(height_mm) FROM Paintings WHERE year > 1900 )
WITH longest_painting AS ( SELECT MAX(width_mm) AS max_width FROM Paintings WHERE year > 1900 ) SELECT paintingID FROM Paintings WHERE width_mm > (SELECT max_width FROM longest_painting)
SELECT a.artistID, a.lname, a.fname, COUNT(p.paintingID) AS paintingCount FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' GROUP BY a.artistID, a.lname, a.fname ORDER BY paintingCount DESC LIMIT 3
SELECT a.artistID, a.lname, a.fname, COUNT(p.paintingID) AS paintingCount FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' GROUP BY a.artistID, a.lname, a.fname ORDER BY paintingCount DESC
SELECT p.paintingID, p.location, p.title FROM Paintings p WHERE p.medium = 'oil' ORDER BY p.year
SELECT p.paintingID, p.title, p.location FROM Paintings p WHERE p.medium = 'oil' AND p.mediumOn IS NULL ORDER BY p.year
SELECT title, year, location FROM Paintings WHERE height_mm > 1000 ORDER BY title
SELECT p.year, p.location, CONCAT(a.fname, ' ', a.lname) AS name FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.height_mm > 1000 ORDER BY name ASC
SELECT a.artistID, a.lname, a.fname FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID ) AND NOT EXISTS ( SELECT 1 FROM Sculptures s WHERE s.sculptorID = a.artistID ) ORDER BY a.artistID
SELECT a.lname, a.fname FROM Artists a WHERE EXISTS ( SELECT 1 FROM Paintings p WHERE p.painterID = a.artistID ) AND NOT EXISTS ( SELECT 1 FROM Sculptures s WHERE s.sculptorID = a.artistID )
SELECT DISTINCT p.location FROM Paintings p WHERE p.year < 1885 AND NOT EXISTS ( SELECT 1 FROM Paintings p2 WHERE p2.mediumOn = 'canvas' AND p2.location = p.location )
SELECT p.location FROM Paintings p JOIN Artists a ON p.painterID = a.artistID WHERE p.year < 1885 AND p.mediumOn != 'canvas'
SELECT COUNT(*) FROM race
SELECT COUNT(*) FROM race
SELECT "Winning_driver", "Winning_team" FROM "race" ORDER BY "Winning_team" ASC
SELECT D.Winning_driver AS Winning_driver, D.Winning_team AS Winning_team FROM race R JOIN driver D ON R.Driver_ID = D.Driver_ID ORDER BY D.Winning_team ASC
SELECT D.Driver_Name AS Winning_Driver FROM driver D JOIN race R ON D.Driver_ID = R.Driver_ID WHERE R.Winning_driver = D.Driver_Name AND R.Pole_Position != 'Junior Strous'
SELECT D.Driver_Name AS Winning_Driver FROM race R JOIN driver D ON R.Winning_driver = D.Driver_Name WHERE R.Winning_driver != ( SELECT D.Driver_Name FROM driver D WHERE D.Driver_Name = 'Junior Strous' AND EXISTS (SELECT 1 FROM race R2 WHERE R2.Driver_ID = D.Driver_ID) )
SELECT d.Constructor, d.Age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Constructor, d.Age ORDER BY d.Age ASC
SELECT DISTINCT d.Constructor FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID ORDER BY d.Age ASC
SELECT DISTINCT d.Entrant FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID WHERE d.Age >= 20
SELECT DISTINCT Driver.Entrant FROM driver JOIN race ON driver.Driver_ID = race.Driver_ID WHERE driver.Age >= 20
SELECT MAX("Age") AS max_age, MIN("Age") AS min_age FROM "driver"
SELECT MAX("Age") AS Maximum_Age, MIN("Age") AS Minimum_Age FROM "driver"
SELECT DISTINCT "Engine" FROM "driver" WHERE "Age" > 30 OR "Age" < 20
SELECT COUNT(DISTINCT r.Engine) FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE d.Age > 30 OR d.Age < 20
SELECT Driver_Name FROM driver ORDER BY Driver_Name DESC
SELECT Driver_Name FROM driver ORDER BY Driver_Name DESC
SELECT d.Driver_Name, r.Race_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID
SELECT d.Driver_Name, r.Race_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID
SELECT d.Driver_Name, COUNT(r.Road) AS Race_Count FROM driver d LEFT JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Driver_Name
SELECT d.Driver_ID, d.Driver_Name, COUNT(r.Road) AS Race_Count FROM driver d LEFT JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Driver_Name
SELECT d.Age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Age HAVING COUNT(r.Road) = (SELECT MAX(COUNT(r2.Road)) FROM race r2)
SELECT d.Age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Age HAVING COUNT(r.Road) = (SELECT MAX(COUNT(r2.Road)) FROM race r2)
SELECT d.Driver_Name, d.Age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Driver_Name, d.Age HAVING COUNT(r.Road) >= 2
SELECT d.Driver_Name, d.Age FROM driver d WHERE d.Driver_ID IN ( SELECT Driver_ID FROM race GROUP BY Driver_ID HAVING COUNT(DISTINCT Road) >= 2 )
SELECT r.Race_Name FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE d.Age >= 26
SELECT r.Race_Name FROM race r JOIN driver d ON r.Driver_ID = d.Driver_ID WHERE d.Age >= 26
SELECT Driver_Name FROM driver WHERE Constructor != 'Bugatti'
SELECT d.Driver_Name FROM driver d WHERE d.Constructor != 'Bugatti'
SELECT Constructor, COUNT(DISTINCT Driver_ID) AS Number_of_Drivers FROM driver GROUP BY Constructor
SELECT Constructor, COUNT(*) AS NumberOfDrivers FROM driver GROUP BY Constructor
SELECT Engine, COUNT(*) AS Engine_Count FROM driver GROUP BY Engine ORDER BY Engine_Count DESC LIMIT 1
SELECT Engine, COUNT(*) AS engine_count FROM driver GROUP BY Engine ORDER BY engine_count DESC LIMIT 1
SELECT DISTINCT Engine FROM driver WHERE Driver_ID IN ( SELECT Driver_ID FROM race GROUP BY Driver_ID HAVING COUNT(DISTINCT Engine) >= 2 )
SELECT DISTINCT Engine FROM driver WHERE Engine IN ( SELECT Engine FROM driver GROUP BY Engine HAVING COUNT(DISTINCT Driver_ID) >= 2 )
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race)
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race)
SELECT DISTINCT Constructor FROM driver WHERE Age < 20 OR Age > 30 JOIN race ON driver.Driver_ID = race.Driver_ID GROUP BY Constructor
SELECT D.Constructor FROM driver D WHERE D.Driver_ID IN ( SELECT r.Driver_ID FROM race r WHERE r.Driver_ID IN ( SELECT d.Driver_ID FROM driver d WHERE d.Age < 20 ) ) AND D.Driver_ID IN ( SELECT r.Driver_ID FROM race r WHERE r.Driver_ID IN ( SELECT d.Driver_ID FROM driver d WHERE d.Age > 30 ) ) GROUP BY D.Constructor
SELECT DISTINCT Constructor AS Winning_Team FROM race WHERE Winning_driver IS NOT NULL GROUP BY Constructor HAVING COUNT(*) > 1
SELECT Constructor AS WinningTeam, COUNT(*) AS RaceCount FROM race GROUP BY Constructor HAVING COUNT(*) > 1 ORDER BY RaceCount DESC
SELECT D.Driver_Name FROM driver D WHERE D.Driver_ID IN ( SELECT Driver_ID FROM race WHERE Race_Name = 'James Hinchcliffe Pole Position' UNION ALL SELECT Driver_ID FROM race WHERE Race_Name = 'Carl Skerlong Pole Position' )
SELECT d.Driver_Name FROM driver d WHERE d.Driver_ID IN ( SELECT Driver_ID FROM race WHERE Race_Name LIKE '%James Hinchcliffe%' ) AND d.Driver_ID IN ( SELECT Driver_ID FROM race WHERE Race_Name LIKE '%Carl Skerlong%' )
SELECT d.Driver_Name FROM driver d WHERE d.Driver_ID NOT IN ( SELECT Driver_ID FROM race WHERE Race_Name = 'James Hinchcliffe' AND Pole_Position = 'Yes' )
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race WHERE Race_Name = 'James Hinchcliffe')
SELECT COUNT(*) FROM languages
SELECT COUNT(*) FROM languages
SELECT l.name FROM languages l ORDER BY l.name ASC
SELECT l.name FROM languages l ORDER BY l.name
SELECT l.name FROM languages l WHERE EXISTS ( SELECT 1 FROM official_languages ol WHERE ol.language_id = l.id AND EXISTS ( SELECT 1 FROM countries c WHERE c.id = ol.country_id AND c.name LIKE '%ish%' ) )
SELECT l.name FROM languages l WHERE EXISTS ( SELECT 1 FROM official_languages ol WHERE ol.language_id = l.id AND EXISTS ( SELECT 1 FROM countries c WHERE c.id = ol.country_id ) )
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id ORDER BY c.overall_score DESC
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id ORDER BY c.overall_score DESC
SELECT AVG(c.justice_score) AS average_justice_score FROM countries c
SELECT AVG(countries.justice_score) AS average_justice_score FROM countries
SELECT MAX(c.health_score) AS max_health_score, MIN(c.health_score) AS min_health_score FROM countries c LEFT JOIN official_languages ol ON c.id = ol.country_id WHERE c.name != 'Norway' AND ol.language_id IS NULL
SELECT MAX(c.health_score) AS max_health_score, MIN(c.health_score) AS min_health_score FROM countries c WHERE name != 'Norway'
SELECT COUNT(DISTINCT l.id) AS distinct_language_count FROM languages l JOIN official_languages ol ON l.id = ol.language_id
SELECT COUNT(DISTINCT l.id) AS distinct_language_count FROM languages l
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id ORDER BY c.education_score DESC
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id ORDER BY c.education_score DESC
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id WHERE c.politics_score = (SELECT MAX(politics_score) FROM countries)
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id WHERE c.politics_score = (SELECT MAX(politics_score) FROM countries)
SELECT c.name AS country_name, l.name AS language_name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id GROUP BY c.id, l.id ORDER BY c.name, l.name
SELECT c.name AS country_name, l.name AS official_language_name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id GROUP BY c.id, l.id ORDER BY c.name
SELECT l.name AS language_name, COUNT(DISTINCT oc.country_id) AS country_count FROM languages l JOIN official_languages oc ON l.id = oc.language_id GROUP BY l.id, l.name ORDER BY country_count DESC
SELECT l.name AS language_name, COUNT(DISTINCT oc.country_id) AS country_count FROM languages l LEFT JOIN official_languages ol ON l.id = ol.language_id LEFT JOIN countries c ON ol.country_id = c.id GROUP BY l.id, l.name ORDER BY l.name
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name HAVING COUNT(DISTINCT ol.country_id) = ( SELECT MAX(count) FROM ( SELECT COUNT(DISTINCT country_id) AS count FROM official_languages GROUP BY language_id ) )
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name ORDER BY COUNT(ol.language_id) DESC LIMIT 1
SELECT l.name AS language_name FROM official_languages ol JOIN languages l ON ol.language_id = l.id WHERE EXISTS ( SELECT 1 FROM countries c1 WHERE c1.id = ol.country_id GROUP BY c1.id HAVING COUNT(DISTINCT ol.country_id) >= 2 )
SELECT l.name AS language_name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name HAVING COUNT(DISTINCT ol.country_id) >= 2
SELECT AVG(countries.overall_score) AS average_overall_score FROM countries JOIN official_languages ON countries.id = official_languages.country_id JOIN languages ON official_languages.language_id = languages.id WHERE languages.name = 'English'
SELECT AVG(c.overall_score) AS average_overall_score FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id WHERE l.name = 'English'
SELECT l.name FROM official_languages ol JOIN languages l ON ol.language_id = l.id GROUP BY l.id, l.name ORDER BY COUNT(ol.language_id) DESC LIMIT 3
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name HAVING COUNT(DISTINCT ol.country_id) = 3 ORDER BY COUNT(DISTINCT ol.country_id) DESC LIMIT 3
SELECT l.name AS language_name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.id, l.name HAVING COUNT(DISTINCT c.id) > 0 ORDER BY AVG(c.overall_score) DESC
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id GROUP BY l.id, l.name ORDER BY AVG(c.overall_score) DESC
SELECT c.name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id GROUP BY c.id, c.name HAVING COUNT(DISTINCT l.name) = (SELECT MAX(COUNT(DISTINCT l.name)) FROM countries c2 JOIN official_languages ol2 ON c2.id = ol2.country_id JOIN languages l2 ON ol2.language_id = l2.id)
SELECT c.name AS country_name FROM countries c JOIN official_languages ol ON c.id = ol.country_id JOIN languages l ON ol.language_id = l.id GROUP BY c.id, c.name HAVING COUNT(DISTINCT l.id) = (SELECT MAX(COUNT(DISTINCT language_id)) FROM official_languages)
SELECT l.name FROM languages l WHERE NOT EXISTS ( SELECT 1 FROM official_languages ol WHERE ol.language_id = l.id )
SELECT l.name FROM languages l LEFT JOIN official_languages ol ON l.id = ol.language_id WHERE ol.language_id IS NULL
SELECT c.name FROM countries c LEFT JOIN official_languages ol ON c.id = ol.country_id WHERE ol.language_id IS NULL
SELECT c.name FROM countries c LEFT JOIN official_languages ol ON c.id = ol.country_id WHERE ol.language_id IS NULL
SELECT l.name FROM languages l JOIN official_languages ol ON l.id = ol.language_id JOIN countries c ON ol.country_id = c.id WHERE c.overall_score > 95 OR c.overall_score < 90 GROUP BY l.id, l.name HAVING COUNT(DISTINCT ol.country_id) = 2
SELECT l.name FROM languages l WHERE EXISTS ( SELECT 1 FROM official_languages ol JOIN countries c ON ol.country_id = c.id WHERE c.overall_score > 95 AND c.name IN ( SELECT name FROM countries WHERE overall_score < 90 ) AND ol.language_id = l.id )
SELECT DISTINCT a.country, a.town_city FROM Addresses a
SELECT a.address_id, a.line_3_area_locality AS locality, a.town_city AS city, a.country AS country FROM Addresses a
SELECT DISTINCT COUNTY_STATE_PROVINCE AS state_province FROM Addresses WHERE EXISTS ( SELECT 1 FROM Properties WHERE property_address_id = Addresses.address_id )
SELECT p.property_id, a.county_state_province AS state_or_province FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id
SELECT feature_description FROM Features WHERE feature_name = 'rooftop'
SELECT f.feature_description FROM Features f WHERE f.feature_name = 'rooftop'
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id, f.feature_name, f.feature_description ORDER BY COUNT(pf.property_id) DESC LIMIT 1
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id, f.feature_name, f.feature_description HAVING COUNT(pf.property_id) = ( SELECT COUNT(DISTINCT pf2.property_id) FROM Property_Features pf2 WHERE pf2.feature_id = pf.feature_id ) ORDER BY COUNT(pf.property_id) DESC LIMIT 1
SELECT MIN(room_count) AS min_rooms FROM Properties
SELECT MIN(room_count) AS lowest_room_count FROM Properties
SELECT COUNT(DISTINCT p.property_id) AS property_count FROM Properties p WHERE p.parking_lots = '1' OR p.garage_yn = 'Y'
SELECT COUNT(DISTINCT p.property_id) AS property_count FROM Properties p WHERE p.property_type_code IN ( SELECT property_type_code FROM Ref_Property_Types WHERE property_type_description IN ('Parking Lot', 'Garage') ) AND ( (p.property_type_code = 'Parking Lot' AND p.parking_lots = '1') OR (p.property_type_code = 'Garage' AND p.garage_yn = 'Y') )
SELECT u.age_category_code, COUNT(DISTINCT u.age_category_code) as category_count FROM Users u WHERE u.first_name LIKE '%Mother%' OR u.last_name LIKE '%Mother%' GROUP BY u.age_category_code
SELECT u.age_category_code, u.first_name, u.last_name FROM Users u WHERE u.first_name LIKE '%Mother%' OR u.last_name LIKE '%Mother%' OR u.other_user_details LIKE '%Mother%'
SELECT u.first_name FROM Users u JOIN User_Property_History uph ON u.user_id = uph.user_id JOIN Properties p ON uph.property_id = p.property_id GROUP BY u.user_id, u.first_name HAVING COUNT(p.property_id) = ( SELECT MAX(COUNT(p2.property_id)) FROM Users u2 JOIN User_Property_History uph2 ON u2.user_id = uph2.user_id JOIN Properties p2 ON uph2.property_id = p2.property_id )
SELECT u.first_name FROM Users u JOIN User_Property_History uph ON u.user_id = uph.user_id JOIN Properties p ON uph.property_id = p.property_id JOIN User_Property_History uph2 ON p.owner_user_id = uph2.user_id GROUP BY u.user_id, u.first_name HAVING COUNT(uph.property_id) = (SELECT MAX(COUNT(property_id)) FROM User_Property_History uph3 JOIN Properties p2 ON uph3.property_id = p2.property_id JOIN User_Property_History uph4 ON p2.owner_user_id = uph4.user_id GROUP BY uph3.user_id) ORDER BY u.first_name ASC LIMIT 1
SELECT AVG(room_count) AS avg_room_count FROM Properties JOIN Property_Features ON Properties.property_id = Property_Features.property_id JOIN Features ON Property_Features.feature_id = Features.feature_id WHERE Features.feature_name = 'garden'
SELECT AVG(COALESCE(SUM(CASE WHEN f.feature_name = 'garden' THEN 1 ELSE 0 END), 0)) AS avg_rooms_with_garden FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE pf.feature_value = 'garden'
SELECT DISTINCT t.town_city FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE f.feature_name LIKE '%swimming%pool%' AND a.town_city IS NOT NULL
SELECT DISTINCT town_city FROM Properties JOIN Addresses ON Properties.property_address_id = Addresses.address_id JOIN Property_Features ON Properties.property_id = Property_Features.property_id JOIN Features ON Property_Features.feature_id = Features.feature_id WHERE Features.feature_name LIKE '%swimming pool%' OR Features.feature_description LIKE '%swimming pool%'
SELECT p.property_id, p.vendor_requested_price FROM Properties p WHERE p.vendor_requested_price IS NOT NULL AND p.vendor_requested_price = (SELECT MIN(vendor_requested_price) FROM Properties)
SELECT p.property_id, p.vendor_requested_price FROM Properties p WHERE p.vendor_requested_price = (SELECT MIN(p2.vendor_requested_price) FROM Properties p2)
SELECT AVG(ROUND(COUNT(DISTINCT r.room_number), 0)) AS avg_room_count FROM Properties p LEFT JOIN Rooms r ON p.property_id = r.property_id GROUP BY p.property_id
SELECT AVG(room_count) AS average_room_count FROM Properties
SELECT DISTINCT room_size FROM Rooms
SELECT COUNT(DISTINCT room_size) AS distinct_room_sizes FROM Rooms
SELECT u.user_id, us.search_string FROM Users u JOIN User_Searches us ON u.user_id = us.user_id GROUP BY u.user_id, us.search_string HAVING COUNT(us.search_seq) >= 2 ORDER BY u.user_id
SELECT u.user_id, us.search_seq FROM Users u JOIN User_Searches us ON u.user_id = us.user_id GROUP BY u.user_id, us.search_seq HAVING COUNT(us.search_seq) >= 2
SELECT MAX(search_datetime) AS latest_search_time FROM User_Searches
SELECT search_datetime FROM User_Searches ORDER BY search_datetime DESC LIMIT 1
SELECT user_id, search_seq, search_datetime, search_string FROM User_Searches ORDER BY search_string DESC
SELECT search_string, search_datetime FROM User_Searches ORDER BY search_string DESC
SELECT p.property_address_id, a.zip_postcode FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id JOIN Users u ON p.owner_user_id = u.user_id JOIN User_Property_History uh ON u.user_id = uh.user_id GROUP BY p.property_address_id, a.zip_postcode HAVING COUNT(DISTINCT uh.property_id) > 2
SELECT p.property_address_id, a.zip_postcode FROM Properties p JOIN Addresses a ON p.property_address_id = a.address_id JOIN User_Property_History uh ON p.property_id = uh.property_id AND uh.user_id = p.owner_user_id JOIN Users u ON uh.user_id = u.user_id WHERE u.user_id IN ( SELECT user_id FROM User_Property_History uh JOIN Properties p ON uh.property_id = p.property_id AND uh.user_id = p.owner_user_id GROUP BY uh.user_id HAVING COUNT(DISTINCT uh.property_id) <= 2 ) GROUP BY p.property_address_id, a.zip_postcode
SELECT u.user_id, uc.user_category_description AS category_description FROM Users u JOIN Ref_User_Categories uc ON u.user_category_code = uc.user_category_code WHERE u.user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(search_seq) = 1 )
SELECT u.user_id, u.user_category_code FROM Users u WHERE u.user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(search_seq) = 1 )
SELECT u.age_category_code, u.first_name, u.last_name FROM Users u JOIN User_Searches s ON u.user_id = s.user_id WHERE s.search_seq = 1 ORDER BY s.search_datetime DESC LIMIT 1
SELECT u.age_category_code FROM Users u JOIN User_Searches s ON u.user_id = s.user_id WHERE s.search_datetime = (SELECT MIN(search_datetime) FROM User_Searches)
SELECT u.login_name FROM Users u JOIN Ref_Age_Categories a ON u.age_category_code = a.age_category_code WHERE a.age_category_description LIKE '%senior%' ORDER BY u.first_name
SELECT u.login_name FROM Users u JOIN Ref_Age_Categories a ON u.age_category_code = a.age_category_code WHERE a.age_category_description LIKE '%senior%' ORDER BY u.first_name
SELECT COUNT(*) AS total_buyer_searches FROM Users u JOIN User_Searches us ON u.user_id = us.user_id WHERE u.is_buyer = 'YES'
SELECT COUNT(*) AS total_buyer_searches FROM Users u JOIN User_Searches us ON u.user_id = us.user_id WHERE u.is_buyer = 'YES'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT date_registered FROM Users WHERE login_name = 'ratione'
SELECT u.first_name, u.middle_name, u.last_name, u.login_name FROM Users u WHERE u.is_seller = '1'
SELECT first_name, middle_name, last_name, login_name FROM Users WHERE is_seller = 'YES'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id JOIN Ref_Age_Categories ac ON u.age_category_code = ac.age_category_code WHERE ac.age_category_description LIKE '%Senior Citizens%' OR ac.age_category_description LIKE '%Senior%' OR ac.age_category_description LIKE '%Elderly%'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id JOIN Ref_Age_Categories ac ON u.age_category_code = ac.age_category_code WHERE ac.age_category_description LIKE '%senior%' OR ac.age_category_description LIKE '%elderly%' OR ac.age_category_description LIKE '%retired%'
SELECT COUNT(DISTINCT p.property_id) AS property_count FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id GROUP BY p.property_id HAVING COUNT(pf.feature_id) >= 2
SELECT COUNT(DISTINCT p.property_id) AS property_count FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id GROUP BY p.property_id HAVING COUNT(pf.feature_id) >= 2
SELECT p.property_id, p.property_name, COUNT(pp.photo_seq) AS photo_count FROM Properties p LEFT JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY p.property_id, p.property_name ORDER BY p.property_id
SELECT p.property_id, COUNT(pf.photo_seq) AS photo_count FROM Properties p LEFT JOIN Property_Photos pf ON p.property_id = pf.property_id GROUP BY p.property_id
SELECT u.user_id, SUM(CASE WHEN pp.property_id IS NOT NULL THEN 1 ELSE 0 END) AS total_photos FROM Users u LEFT JOIN Properties p ON u.user_id = p.owner_user_id LEFT JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY u.user_id
SELECT u.user_id, COUNT(p.property_id) AS property_photo_count FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY u.user_id ORDER BY property_photo_count DESC
SELECT SUM(p.price_max) AS total_max_price FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id JOIN Ref_User_Categories uc ON u.user_category_code = uc.age_category_code WHERE uc.user_category_description IN ('single mother', 'student') AND p.price_max IS NOT NULL
SELECT SUM(p.price_max) AS total_max_price FROM Properties p JOIN Users u ON p.owner_user_id = u.user_id JOIN Ref_User_Categories uc ON u.user_category_code = uc.age_category_code WHERE uc.user_category_description IN ('single mother', 'student') AND p.price_max IS NOT NULL
SELECT p.property_name, uh.datestamp FROM User_Property_History uh JOIN Properties p ON uh.property_id = p.property_id ORDER BY uh.datestamp
SELECT u.user_id, p.property_name, uh.datestamp FROM User_Property_History uh JOIN Properties p ON uh.property_id = p.property_id JOIN Users u ON uh.user_id = u.user_id ORDER BY uh.datestamp
SELECT p.property_type_code, pt.property_type_description FROM Properties p JOIN Ref_Property_Types pt ON p.property_type_code = pt.property_type_code GROUP BY p.property_type_code, pt.property_type_description ORDER BY COUNT(p.property_id) DESC LIMIT 1
SELECT p.property_type_description, SUM(CASE WHEN p.property_type_code IS NOT NULL THEN 1 ELSE 0 END) AS property_count FROM Properties p JOIN Ref_Property_Types rpt ON p.property_type_code = rpt.property_type_code GROUP BY p.property_type_code, rpt.property_type_description ORDER BY property_count DESC LIMIT 1
SELECT "age_category_description" FROM "Ref_Age_Categories" WHERE "age_category_code" = 'Over 60'
SELECT "age_category_description" FROM "Ref_Age_Categories" WHERE "age_category_code" = 'Over 60'
SELECT f.feature_name AS room_size, COUNT(pf.property_id) AS count FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id WHERE f.feature_name IN ('bedroom', 'bathroom', 'kitchen', 'living room', 'study', 'garage', 'parking lot') GROUP BY f.feature_name ORDER BY f.feature_name
SELECT r.room_size, COUNT(*) AS room_count FROM Rooms r GROUP BY r.room_size ORDER BY room_count DESC
SELECT country FROM Addresses WHERE user_address_id IN ( SELECT user_address_id FROM Users WHERE first_name = 'Robbie' )
SELECT a.country FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id WHERE u.first_name = 'Robbie'
SELECT u.first_name, u.middle_name, u.last_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Addresses a ON p.property_address_id = a.address_id JOIN Users u2 ON a.user_address_id = u2.user_id WHERE u.user_id = u2.user_id
SELECT u.first_name, u.last_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Addresses a ON p.property_address_id = a.address_id WHERE u.user_address_id = a.address_id
SELECT u.login_name, us.search_string FROM Users u LEFT JOIN User_Property_History uph ON u.user_id = uph.user_id LEFT JOIN Properties p ON uph.property_id = p.property_id LEFT JOIN User_Searches us ON u.user_id = us.user_id WHERE u.user_id NOT IN (SELECT owner_user_id FROM Properties) AND uph.property_id IS NULL
SELECT u.login_name, us.search_string FROM Users u LEFT JOIN User_Property_History uph ON u.user_id = uph.user_id LEFT JOIN Properties p ON uph.property_id = p.property_id LEFT JOIN User_Searches us ON u.user_id = us.user_id WHERE p.property_id IS NULL GROUP BY u.user_id, us.search_string ORDER BY u.login_name
SELECT u.user_id, u.last_name FROM Users u JOIN User_Property_History uph ON u.user_id = uph.user_id JOIN Properties p ON uph.property_id = p.property_id WHERE u.user_id IN ( SELECT user_id FROM User_Property_History GROUP BY user_id HAVING COUNT(DISTINCT property_id) >= 2 ) AND u.user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) <= 2 ) GROUP BY u.user_id, u.last_name
SELECT u.user_id, u.last_name FROM Users u JOIN User_Searches us ON u.user_id = us.user_id JOIN User_Property_History uph ON u.user_id = uph.user_id WHERE us.search_seq IN ( SELECT MIN(search_seq) AS min_seq, MAX(search_seq) AS max_seq FROM User_Searches GROUP BY user_id HAVING MAX(search_seq) - MIN(search_seq) <= 2 ) AND uph.property_id IN ( SELECT property_id FROM User_Property_History GROUP BY property_id HAVING COUNT(DISTINCT user_id) >= 2 ) GROUP BY u.user_id, u.last_name
SELECT COUNT(*) FROM bike WHERE weight > 780
SELECT b.product_name, b.weight FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id ORDER BY b.price ASC
SELECT c.heat, c.name, c.nation FROM cyclist c
SELECT MAX(weight) AS max_weight, MIN(weight) AS min_weight FROM bike
SELECT AVG(b.price) FROM bike b WHERE b.material = 'Carbon CC'
SELECT c.name, c.result FROM cyclist c LEFT JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id LEFT JOIN bike b ON cob.bike_id = b.id WHERE c.nation != 'Russia' AND c.id NOT IN (SELECT cob.cyclist_id FROM cyclists_own_bikes cob)
SELECT DISTINCT b.id, b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id WHERE cob.purchase_year > 2015
SELECT b.id, b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id GROUP BY b.id, b.product_name HAVING COUNT(cob.cyclist_id) >= 4
SELECT c.id, c.name FROM cyclist c JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id GROUP BY c.id, c.name HAVING COUNT(cob.bike_id) = (SELECT MAX(COUNT(bike_id)) FROM cyclists_own_bikes)
SELECT DISTINCT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id JOIN cyclist c ON cob.cyclist_id = c.id WHERE c.nation IN ('Russia', 'Great Britain')
SELECT DISTINCT heat FROM cyclist
SELECT COUNT(DISTINCT c.id) AS cyclist_count FROM cyclist c LEFT JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id WHERE cob.bike_id IS NULL AND cob.purchase_year < 2016
SELECT DISTINCT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id JOIN cyclist c ON cob.cyclist_id = c.id WHERE c.result < 4.21558
SELECT b.product_name, b.price FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id WHERE EXISTS ( SELECT 1 FROM cyclist c1 WHERE c1.name = 'Bradley Wiggins' AND EXISTS ( SELECT 1 FROM cyclists_own_bikes cob1 WHERE cob1.cyclist_id = c1.id AND cob1.bike_id = b.id ) ) AND EXISTS ( SELECT 1 FROM cyclist c2 WHERE c2.name = 'Antonio Tauler' AND EXISTS ( SELECT 1 FROM cyclists_own_bikes cob2 WHERE cob2.cyclist_id = c2.id AND cob2.bike_id = b.id ) )
SELECT c.name, c.nation, c.result FROM cyclist c LEFT JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id LEFT JOIN bike b ON cob.bike_id = b.id WHERE cob.bike_id IS NULL
SELECT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id WHERE b.material LIKE '%fiber%'
SELECT c.id, COUNT(cob.bike_id) AS bike_count FROM cyclist c LEFT JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id GROUP BY c.id ORDER BY c.id
SELECT g.Flavor, g.Food, g.Price FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber JOIN customers c ON r.CustomerId = c.Id WHERE g.Food = 'cake' ORDER BY g.Price DESC LIMIT 1
SELECT g.Id, g.Flavor FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber JOIN customers c ON r.CustomerId = c.Id WHERE g.Food = 'cake' AND g.Price = (SELECT MAX(Price) FROM goods) GROUP BY g.Id, g.Flavor
SELECT g.Flavor, MIN(g.Price) AS CheapestPrice FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id, g.Flavor HAVING MIN(g.Price) = (SELECT MIN(Price) FROM goods)
SELECT g.Id, g.Flavor FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber JOIN customers c ON r.CustomerId = c.Id WHERE g.Price = (SELECT MIN(Price) FROM goods) AND g.Food = 'cookie'
SELECT "Id" FROM "goods" WHERE "Flavor" = 'apple'
SELECT "Id" FROM "goods" WHERE "Flavor" = 'apple'
SELECT "Id" FROM "goods" WHERE "Price" < 3
SELECT "Id" FROM "goods" WHERE "Price" < 3
SELECT DISTINCT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'lemon' AND g.Food = 'cake'
SELECT DISTINCT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'lemon' AND g.Food = 'cake'
SELECT g.Food, COUNT(DISTINCT r.CustomerId) AS customer_count FROM goods g LEFT JOIN items i ON g.Id = i.Item LEFT JOIN receipts r ON i.Receipt = r.ReceiptNumber GROUP BY g.Food
SELECT c.LastName, c.FirstName, g.Food, COUNT(i.ReceiptNumber) AS total_items FROM customers c JOIN goods g ON g.Id = i.Item JOIN receipts r ON r.CustomerId = c.Id JOIN items i ON i.Receipt = r.ReceiptNumber GROUP BY c.LastName, c.FirstName, g.Food ORDER BY total_items DESC
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'bakery' GROUP BY c.Id HAVING COUNT(i.Ordinal) >= 15
SELECT DISTINCT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId GROUP BY c.Id HAVING COUNT(r.ReceiptNumber) >= 15
SELECT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'bakery' GROUP BY c.Id, c.LastName HAVING COUNT(i.ReceiptNumber) > 10
SELECT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt GROUP BY c.Id, c.LastName HAVING COUNT(i.ReceiptNumber) > 10
SELECT COUNT(*) FROM goods WHERE Food = 'Cake'
SELECT COUNT(DISTINCT "Food") FROM "goods" WHERE "Food" LIKE '%cake%'
SELECT g.Flavor FROM goods g WHERE g.Id = 'Croissant'
SELECT "Flavor" FROM "goods" WHERE "Food" = 'croissant'
SELECT g.Flavor, g.Food FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId = 15
SELECT g.Flavor, g.Food FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId = 15
SELECT g.Food, AVG(g.Price) AS AveragePrice, MAX(g.Price) AS MaxPrice, MIN(g.Price) AS MinPrice FROM goods g
SELECT g.Food, AVG(g.Price) as AveragePrice, MIN(g.Price) as MinPrice, MAX(g.Price) as MaxPrice FROM goods g
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.Receipt = i.Receipt WHERE i.Item IN ('Cake', 'Cookie')
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt WHERE i.Item IN ('cake', 'cookie') GROUP BY r.ReceiptNumber HAVING COUNT(DISTINCT i.Item) = 2
SELECT r.ReceiptNumber FROM receipts r JOIN customers c ON r.CustomerId = c.Id JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE c.LastName = 'LOGAN' AND g.Food = 'Croissant'
SELECT r.ReceiptNumber FROM receipts r JOIN customers c ON r.CustomerId = c.Id WHERE c.LastName = 'Logan' AND EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE i.Receipt = r.ReceiptNumber AND g.Food = 'croissant' )
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price = (SELECT MAX(Price) FROM goods) JOIN receipts r2 ON r.Receipt = r2.ReceiptNumber
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price = (SELECT MAX(Price) FROM goods) JOIN receipts r2 ON r.ReceiptNumber = r2.ReceiptNumber JOIN customers c ON r2.CustomerId = c.Id LIMIT 1
SELECT g.Flavor, g.Food, g.Price FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id HAVING COUNT(i.Ordinal) = (SELECT MIN(COUNT(i2.Ordinal)) FROM items i2 JOIN goods g2 ON g2.Id = i2.Item)
SELECT g.Flavor, g.Food, g.Price, COUNT(i.Ordinal) AS QuantityBought FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id ORDER BY QuantityBought ASC LIMIT 1
SELECT g.Food, COUNT(g.Id) AS goods_count FROM goods g GROUP BY g.Food
SELECT g.Food, COUNT(*) AS goods_count FROM goods g GROUP BY g.Food
SELECT g.Food, AVG(g.Price) as AveragePrice FROM goods g GROUP BY g.Food
SELECT g.Food, AVG(g.Price) as AveragePrice FROM goods g GROUP BY g.Food
SELECT g.Id FROM goods g WHERE g.Flavor = 'Apricot' AND g.Price < 5
SELECT "Id" FROM "goods" WHERE "Flavor" = 'Apricot' AND "Price" < 5
SELECT g.Flavor FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE g.Price > 10
SELECT g.Flavor FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE g.Price > 10 AND NOT EXISTS ( SELECT 1 FROM goods g2 WHERE g2.Id = i.Item AND g2.Food != 'cake' )
SELECT g.Id, g.Price FROM goods g WHERE g.Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT g.Id, g.Price FROM goods g WHERE g.Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT g.Id FROM goods g WHERE g.Price < (SELECT MIN(Price) FROM goods WHERE Food = 'Tart')
SELECT DISTINCT g.Id FROM goods g WHERE g.Price < (SELECT MIN(Price) FROM goods WHERE Food = 'Tart')
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13 AND r.CustomerId IN (SELECT Id FROM customers WHERE LastName LIKE '%' OR FirstName LIKE '%')
SELECT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id JOIN customers c ON r.CustomerId = c.Id WHERE g.Price > 15
SELECT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id JOIN customers c ON r.CustomerId = c.Id WHERE g.Price > 15
SELECT "Id" FROM "goods" WHERE "Id" LIKE '%APP%'
SELECT "Id" FROM "goods" WHERE "Id" LIKE '%APP%'
SELECT g.Flavor, g.Food, g.Price FROM goods g WHERE g.Id = '70'
SELECT g.Id, g.Price FROM goods g WHERE g.Id = '70'
SELECT LastName FROM customers ORDER BY LastName
SELECT LastName FROM customers ORDER BY LastName
SELECT "Id" FROM "goods" ORDER BY "Id"
SELECT DISTINCT "Id" FROM "goods" ORDER BY "Id"
SELECT r.ReceiptNumber, r.Date, c.LastName, c.FirstName FROM receipts r JOIN customers c ON r.CustomerId = c.Id WHERE r.ReceiptNumber IN ( SELECT i.Receipt FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'pie' OR c.Id = 12 )
SELECT r.ReceiptNumber FROM receipts r WHERE EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Flavor = 'pie' OR r.CustomerId = 12 )
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN ( SELECT MAX(Date) AS latest_date FROM receipts ) latest ON r.Date = latest.latest_date
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN ( SELECT MAX(Date) AS LatestDate FROM receipts ) latest ON r.Date = latest.LatestDate
SELECT r.ReceiptNumber, r.Date FROM receipts r WHERE r.Date = (SELECT MIN(r2.Date) FROM receipts r2) OR EXISTS (SELECT 1 FROM goods g WHERE g.Price > 10 AND EXISTS (SELECT 1 FROM items i WHERE i.Item = g.Id AND i.Receipt = r.ReceiptNumber))
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 10 UNION SELECT DISTINCT r.ReceiptNumber FROM receipts r WHERE r.Date = (SELECT MIN(r2.Date) FROM receipts r2)
SELECT g.Id FROM goods g WHERE g.Food IN ('Cookie', 'Cake') AND g.Price BETWEEN 3 AND 7
SELECT "Id" FROM "goods" WHERE "Food" IN ('Cookies', 'Cakes') AND "Price" BETWEEN 3 AND 7
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC, r.ReceiptNumber ASC LIMIT 1
SELECT c.LastName, c.FirstName FROM customers c JOIN receipts r ON c.Id = r.CustomerId WHERE r.Date = (SELECT MIN(r2.Date) FROM receipts r2)
SELECT AVG(g.Price) AS average_price FROM goods g WHERE g.Flavor IN ('blackberry', 'blueberry')
SELECT g.Flavor, AVG(g.Price) AS AveragePrice FROM goods g WHERE g.Flavor IN ('blackberry', 'blueberry') GROUP BY g.Flavor
SELECT g.Price FROM goods g JOIN items i ON g.Id = i.Item WHERE g.Flavor = 'cheese' GROUP BY g.Id HAVING MIN(g.Price) = (SELECT MIN(Price) FROM goods WHERE Flavor = 'cheese')
SELECT g.Id, g.Flavor, g.Food, g.Price FROM goods g WHERE g.Flavor LIKE '%cheese%' ORDER BY g.Price ASC LIMIT 1
SELECT g.Flavor, MAX(g.Price) AS highest_price, MIN(g.Price) AS lowest_price, AVG(g.Price) AS average_price FROM goods g GROUP BY g.Flavor ORDER BY g.Flavor
SELECT g.Flavor, MAX(g.Price) as MaxPrice, MIN(g.Price) as MinPrice, AVG(g.Price) as AvgPrice FROM goods g GROUP BY g.Flavor ORDER BY g.Flavor
SELECT g.Food, MIN(g.Price) AS LowestPrice, MAX(g.Price) AS HighestPrice FROM goods g GROUP BY g.Food ORDER BY g.Food
SELECT g.Food, MIN(g.Price) AS min_price, MAX(g.Price) AS max_price FROM goods g GROUP BY g.Food ORDER BY g.Food
SELECT Date, COUNT(*) AS ReceiptCount FROM receipts GROUP BY Date ORDER BY ReceiptCount DESC LIMIT 3
SELECT r.Date, COUNT(*) AS receipt_count FROM receipts r GROUP BY r.Date ORDER BY receipt_count DESC LIMIT 3
SELECT c.Id, c.LastName, c.FirstName, (SELECT COUNT(*) FROM receipts r WHERE r.CustomerId = c.Id) AS shopCount FROM customers c ORDER BY shopCount DESC LIMIT 1
SELECT c.Id, COUNT(i.Receipt) AS PurchaseCount FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt GROUP BY c.Id ORDER BY PurchaseCount DESC LIMIT 1
SELECT r.Date, COUNT(DISTINCT c.Id) AS distinct_customers FROM receipts r JOIN customers c ON r.CustomerId = c.Id GROUP BY r.Date
SELECT r.Date, COUNT(DISTINCT c.Id) AS CustomerCount FROM receipts r JOIN customers c ON r.CustomerId = c.Id GROUP BY r.Date ORDER BY r.Date
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'Tart' ORDER BY c.FirstName
SELECT c.LastName, c.FirstName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'apple' AND g.Food = 'Tarts'
SELECT g.Id FROM goods g WHERE g.Flavor = 'Cookies' AND g.Price < (SELECT MIN(good.Price) FROM goods good WHERE good.Flavor = 'Croissants')
SELECT g.Id FROM goods g WHERE g.Id IN ( SELECT i.Item FROM items i WHERE i.Item IN ( SELECT g2.Food FROM goods g2 WHERE g2.Food = 'croissant' ) AND EXISTS ( SELECT 1 FROM goods g3 WHERE g3.Id = i.Item AND g3.Price < ( SELECT g4.Price FROM goods g4 WHERE g4.Id = ( SELECT i2.Item FROM items i2 WHERE i2.Item IN ( SELECT g5.Food FROM goods g5 WHERE g5.Food = 'cookies' ) ) ) ) )
SELECT g.Id FROM goods g WHERE g.Food = 'Tart' AND (SELECT AVG(Price) FROM goods WHERE Food = 'Tart') <= g.Price
SELECT g.Id FROM goods g WHERE g.Food = 'Tart' AND g.Price >= (SELECT AVG(Price) FROM goods WHERE Food = 'Cake')
SELECT g.Id FROM goods g WHERE g.Price > (SELECT AVG(Price) FROM goods) * 2
SELECT g.Id FROM goods g WHERE g.Price > (SELECT AVG(Price) FROM goods) * 2
SELECT g.Id, g.Flavor, g.Food FROM goods g ORDER BY g.Price
SELECT g.Id, g.Flavor, g.Food, g.Price FROM goods g ORDER BY g.Price
SELECT g.Id, g.Flavor FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber WHERE r.CustomerId IN (SELECT Id FROM customers WHERE LastName LIKE 'Cake%') ORDER BY g.Flavor
SELECT g.Id, g.Flavor FROM goods g WHERE g.Food = 'cake' ORDER BY g.Flavor
SELECT i.Item, COUNT(*) as quantity FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'chocolate' GROUP BY i.Item HAVING COUNT(*) <= 10
SELECT i.Item, COUNT(*) as purchase_count FROM items i JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'chocolate' GROUP BY i.Item HAVING COUNT(*) <= 10
SELECT g.Flavor FROM goods g WHERE g.Id IN ( SELECT i.Item FROM items i WHERE i.Receipt IN ( SELECT r.ReceiptNumber FROM receipts r WHERE r.CustomerId IN ( SELECT c.Id FROM customers c WHERE c.LastName = 'Cake' ) ) ) AND g.Id NOT IN ( SELECT i.Item FROM items i WHERE i.Receipt IN ( SELECT r.ReceiptNumber FROM receipts r WHERE r.CustomerId IN ( SELECT c.Id FROM customers c WHERE c.LastName = 'Tart' ) ) )
SELECT g.Flavor FROM goods g WHERE g.Food = 'Cake' AND NOT EXISTS (SELECT 1 FROM goods g2 WHERE g2.Food = 'Tart' AND g2.Id = g.Id)
SELECT g.Flavor, g.Food, g.Price, COUNT(i.ReceiptNumber) AS receipt_count FROM goods g LEFT JOIN items i ON g.Id = i.Item GROUP BY g.Id ORDER BY receipt_count DESC LIMIT 3
SELECT g.Flavor, g.Food, COUNT(i.Ordinal) as PurchaseCount FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Id, g.Flavor, g.Food ORDER BY PurchaseCount DESC LIMIT 3
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE SUM(g.Price) > 150 GROUP BY c.Id
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id WHERE EXISTS ( SELECT 1 FROM items i2 JOIN goods g2 ON i2.Item = g2.Id JOIN receipts r2 ON i2.Receipt = r2.ReceiptNumber WHERE r2.CustomerId = c.Id GROUP BY r2.CustomerId HAVING SUM(g2.Price) > 150 )
SELECT c.Id FROM customers c JOIN ( SELECT r.ReceiptNumber, c.CustomerId, SUM(g.Price) AS total_spending FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY r.ReceiptNumber, c.CustomerId ) spending ON c.Id = spending.CustomerId WHERE spending.total_spending > 5 AND c.Id IN ( SELECT r.CustomerId FROM receipts r GROUP BY r.CustomerId HAVING COUNT(DISTINCT i.Item) > 0 )
SELECT c.Id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.Receipt = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY c.Id HAVING AVG(g.Price) > 5
SELECT Date FROM receipts WHERE CustomerId IN ( SELECT Id FROM customers ) AND EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE i.Receipt = receipts.ReceiptNumber GROUP BY i.Receipt HAVING SUM(g.Price) > 100 )
SELECT Date FROM receipts WHERE CustomerId IN ( SELECT Id FROM customers ) AND EXISTS ( SELECT 1 FROM items i JOIN goods g ON i.Item = g.Id WHERE i.Receipt = receipts.ReceiptNumber GROUP BY i.Receipt HAVING SUM(g.Price) > 100 )
SELECT COUNT(DISTINCT Driver_ID) FROM driver
SELECT COUNT(DISTINCT Driver_ID) FROM driver
SELECT d.Make, COUNT(d.Driver_ID) AS Number_of_Drivers FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID GROUP BY d.Make, d.Driver_ID HAVING d.Points > '150'
SELECT d.Make, COUNT(*) AS Driver_Count FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID GROUP BY d.Make, d.Driver_ID HAVING SUM(d.Points) > 150
SELECT d.Make, AVG(d.Age) AS AverageAge FROM driver d GROUP BY d.Make
SELECT d.Make, AVG(d.Age) AS AverageAge FROM driver d GROUP BY d.Make
SELECT AVG(Laps) AS AverageLaps FROM driver WHERE Age < 20
SELECT AVG(Laps) AS AverageLaps FROM driver WHERE Age < 20
SELECT t.Make AS Team, t.Manager, t.Sponsor, d.Car_Owner FROM team t LEFT JOIN team_driver td ON t.Team_ID = td.Team_ID LEFT JOIN driver d ON td.Driver_ID = d.Driver_ID ORDER BY d.Car_Owner
SELECT t.Team, t.Make, t.Manager, t.Sponsor, t.Car_Owner FROM team t ORDER BY t.Car_Owner
SELECT t.Make FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID GROUP BY t.Make, t.Team_ID HAVING COUNT(DISTINCT td.Team_ID) > 1
SELECT t.Make FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID GROUP BY t.Make, t.Team_ID HAVING COUNT(DISTINCT td.Team_ID) > 1
SELECT DISTINCT t.Make FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID JOIN team t2 ON t2.Team_ID = td.Team_ID WHERE t.Car_Owner = 'Buddy Arrington'
SELECT t.Make FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID WHERE d.Car_Owner = 'Buddy Arrington'
SELECT MAX("Points"), MIN("Points") FROM "driver"
SELECT MAX("Points"), MIN("Points") FROM "driver"
SELECT COUNT(*) FROM driver WHERE Points < '150'
SELECT COUNT(*) FROM driver WHERE Points < '150'
SELECT d.Driver FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID ORDER BY d.Age ASC
SELECT Driver FROM driver ORDER BY Age ASC
SELECT Driver.Driver AS Driver_Name FROM driver JOIN team_driver ON driver.Driver_ID = team_driver.Driver_ID JOIN team ON team_driver.Team_ID = team.Team_ID ORDER BY driver.Points DESC
SELECT Driver.Driver, Driver.Points FROM driver JOIN team_driver ON driver.Driver_ID = team_driver.Driver_ID JOIN team ON team_driver.Team_ID = team.Team_ID ORDER BY Driver.Points DESC
SELECT d.Driver, c.Country FROM driver d JOIN country c ON d.Country = c.Country_Id
SELECT d.Driver, c.Country FROM driver d JOIN country c ON d.Country = c.Country_Id
SELECT MAX(driver.Points) AS MaxPoints FROM driver JOIN country ON driver.Country = country.Country_Id WHERE country.Capital = 'Dublin'
SELECT MAX(d.Points) AS Maximum_Points FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID JOIN country c ON d.Country = c.Country_Id WHERE c.Capital = 'Dublin'
SELECT AVG(d.Age) AS AverageAge FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Official_native_language = 'English'
SELECT AVG(d.Age) AS AverageAge FROM driver d JOIN country c ON d.Country = c.Country_Id WHERE c.Official_native_language = 'English'
SELECT DISTINCT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID WHERE d.Points > '150'
SELECT DISTINCT c.Country_Id, c.Country FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID JOIN country c ON d.Country = c.Country_Id WHERE d.Points > '150'
SELECT c.Capital FROM country c JOIN driver d ON c.Country_Id = d.Country JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID WHERE d.Points = (SELECT MAX(Points) FROM driver) GROUP BY c.Country_Id, c.Capital
SELECT c.Country, c.Capital FROM country c JOIN driver d ON c.Country_Id = d.Country JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID WHERE d.Points = (SELECT MAX(Points) FROM driver)
SELECT d.Make, COUNT(*) AS Driver_Count FROM driver d GROUP BY d.Make
SELECT d.Make, COUNT(*) AS Driver_Count FROM driver d GROUP BY d.Make
SELECT t.Make, COUNT(t.Make) AS driver_count FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Make, t.Team_ID ORDER BY driver_count DESC LIMIT 1
SELECT t.Make, COUNT(d.Driver_ID) AS Driver_Count FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Make ORDER BY Driver_Count DESC LIMIT 1
SELECT DISTINCT d.Make FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID GROUP BY d.Driver_ID, d.Make HAVING COUNT(d.Driver_ID) >= 3
SELECT d.Make FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID GROUP BY d.Driver_ID, d.Make HAVING COUNT(d.Driver_ID) >= 3 UNION SELECT t.Make FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Team_ID, t.Make HAVING COUNT(d.Driver_ID) >= 3 UNION SELECT d.Make FROM driver d JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID GROUP BY d.Driver_ID, d.Make HAVING COUNT(d.Driver_ID) >= 3 UNION SELECT t.Make FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID GROUP BY t.Team_ID, t.Make HAVING COUNT(td.Driver_ID) >= 3
SELECT "Team" FROM "team" WHERE NOT EXISTS ( SELECT 1 FROM "team_driver" td JOIN "driver" d ON td.Driver_ID = d.Driver_ID WHERE td.Team_ID = "team".Team_ID )
SELECT "Team_ID", "Team" FROM "team" WHERE NOT EXISTS ( SELECT 1 FROM "team_driver" td JOIN "driver" d ON td.Driver_ID = d.Driver_ID WHERE td.Team_ID = "team".Team_ID )
SELECT c.Country FROM country c JOIN team t ON c.Country_Id = ANY(SELECT d.Country FROM driver d WHERE d.Make = 'Dodge' OR d.Make = 'Chevrolet') JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY c.Country_Id, c.Country HAVING COUNT(DISTINCT CASE WHEN d.Make = 'Dodge' THEN d.Driver_ID END) > 0 AND COUNT(DISTINCT CASE WHEN d.Make = 'Chevrolet' THEN d.Driver_ID END) > 0
SELECT DISTINCT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country JOIN team_driver td ON d.Driver_ID = td.Driver_ID JOIN team t ON td.Team_ID = t.Team_ID WHERE d.Make IN ('Dodge', 'Chevrolet')
SELECT SUM(Points) AS TotalPoints, AVG(Points) AS AveragePoints FROM driver
SELECT SUM(Points) AS Total_Points, AVG(Points) AS Average_Points FROM driver
SELECT "Country" FROM "country" WHERE NOT EXISTS ( SELECT 1 FROM "driver" WHERE "Country" = "country"."Country_Id" )
SELECT "Country" FROM "country" WHERE NOT EXISTS ( SELECT 1 FROM "driver" d JOIN "team_driver" td ON d.Driver_ID = td.Driver_ID WHERE d.Country = "country".Country_Id )
SELECT t.Manager, t.Sponsor FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Team_ID, t.Manager, t.Sponsor ORDER BY COUNT(d.Driver_ID) DESC LIMIT 1
SELECT t.Make AS Team, td.Team_ID, t.Manager, t.Sponsor FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Team_ID, t.Make, t.Manager, t.Sponsor ORDER BY COUNT(d.Driver_ID) DESC LIMIT 1
SELECT t.Make AS Team, td.Team_ID, t.Manager, t.Car_Owner FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID JOIN driver d ON td.Driver_ID = d.Driver_ID GROUP BY t.Team_ID, t.Make, t.Manager, t.Car_Owner HAVING COUNT(d.Driver_ID) >= 2
SELECT t.Team, t.Manager, t.Car_Owner FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID GROUP BY t.Team_ID, t.Team, t.Manager, t.Car_Owner HAVING COUNT(td.Driver_ID) >= 2
SELECT COUNT(*) FROM institution
SELECT COUNT(*) FROM institution
SELECT Name FROM institution ORDER BY Name ASC
SELECT Name FROM institution ORDER BY Name
SELECT Name FROM institution ORDER BY Founded ASC
SELECT i.Name, i.Founded FROM institution i ORDER BY i.Founded
SELECT "City", "Province" FROM "institution"
SELECT "City", "Province" FROM "institution"
SELECT MIN(Enrollment), MAX(Enrollment) FROM institution
SELECT MAX(Enrollment) AS MaxEnrollment, MIN(Enrollment) AS MinEnrollment FROM institution
SELECT i.Affiliation FROM institution i WHERE i.City != 'Vancouver'
SELECT "Affiliation" FROM "institution" WHERE "City" != 'Vancouver'
SELECT i.Stadium FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY i.Capacity DESC
SELECT "Stadium", "Capacity" FROM "institution" ORDER BY "Capacity" DESC
SELECT Stadium FROM institution WHERE Enrollment = (SELECT MAX(Enrollment) FROM institution)
SELECT Stadium FROM institution WHERE Enrollment = (SELECT MAX(Enrollment) FROM institution)
SELECT i.Name, c.Nickname FROM institution i LEFT JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT i.Name, c.Nickname FROM institution i LEFT JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT Nickname FROM Championship JOIN Institution ON Championship.Institution_ID = Institution.Institution_ID WHERE Institution.Enrollment = (SELECT MIN(Enrollment) FROM Institution)
SELECT Nickname FROM Championship JOIN Institution ON Championship.Institution_ID = Institution.Institution_ID WHERE Institution.Enrollment = (SELECT MIN(Enrollment) FROM Institution)
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID GROUP BY i.Institution_ID, i.Name ORDER BY c.Number_of_Championships DESC
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY c.Number_of_Championships DESC
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID WHERE c.Number_of_Championships >= 1
SELECT SUM(Championship.Number_of_Championships) AS TotalChampionships FROM Championship JOIN Institution ON Championship.Institution_ID = Institution.Institution_ID WHERE Institution.Affiliation = 'public'
SELECT SUM(Championship.Number_of_Championships) AS TotalChampionships FROM Championship JOIN Institution ON Championship.Institution_ID = Institution.Institution_ID WHERE Institution.Affiliation = 'Public'
SELECT Affiliation, SUM(Enrollment) AS Total_Institutions FROM institution GROUP BY Affiliation ORDER BY Total_Institutions DESC
SELECT i.Affiliation, COUNT(*) AS Number_of_Institutions FROM institution i GROUP BY i.Affiliation
SELECT Affiliation, COUNT(*) AS Affiliation_Count FROM institution GROUP BY Affiliation ORDER BY Affiliation_Count DESC LIMIT 1
SELECT Affiliation, COUNT(*) AS Affiliation_Count FROM institution GROUP BY Affiliation ORDER BY Affiliation_Count DESC LIMIT 1
SELECT DISTINCT Founded AS Year FROM institution WHERE COUNT(*) > 1 GROUP BY Founded HAVING COUNT(*) > 1
SELECT Founded AS year, COUNT(*) AS number_of_institutions FROM institution GROUP BY Founded HAVING COUNT(*) > 1 ORDER BY year
SELECT c.Nickname FROM Championship c JOIN Institution i ON c.Institution_ID = i.Institution_ID WHERE i.Capacity IS NOT NULL ORDER BY i.Capacity DESC
SELECT c.Nickname FROM Championship c JOIN Institution i ON c.Institution_ID = i.Institution_ID ORDER BY i.Capacity DESC
SELECT SUM(institution.Enrollment) AS TotalEnrollment FROM institution WHERE City IN ('Vancouver', 'Calgary')
SELECT i.Enrollment FROM institution i WHERE i.City IN ('Vancouver', 'Calgary')
SELECT DISTINCT i.Province FROM institution i WHERE i.Founded < 1920 AND EXISTS ( SELECT 1 FROM institution i2 WHERE i2.Province = i.Province AND i2.Founded >= 1950 )
SELECT DISTINCT i.Province FROM institution i WHERE i.Founded < 1920 AND i.Founded > 1950
SELECT COUNT(DISTINCT "Province") AS distinct_provinces FROM "institution"
SELECT COUNT(DISTINCT i.Province) AS ProvinceCount FROM institution i
SELECT Code, Location, Capacity FROM Warehouses
SELECT Code, Location, Capacity FROM Warehouses
SELECT DISTINCT Boxes.Contents FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code WHERE Warehouses.Location = 'New York'
SELECT DISTINCT Boxes.Contents FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code WHERE Warehouses.Location = 'New York'
SELECT Contents FROM Boxes WHERE Value > 150
SELECT Boxes.Contents FROM Boxes WHERE Boxes.Value > 150
SELECT w.Code, AVG(b.Value) AS AverageValue FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, AVG(b.Value) AS AverageValue FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT AVG(Value) AS AverageValue, SUM(Value) AS TotalValue FROM Boxes
SELECT AVG(Value) AS AverageValue, SUM(Value) AS TotalValue FROM Boxes
SELECT AVG(Capacity) AS AverageCapacity, SUM(Capacity) AS TotalCapacity FROM Warehouses
SELECT SUM(Capacity) AS TotalCapacity, AVG(Capacity) AS AverageCapacity FROM Warehouses
SELECT Boxes.Contents, AVG(Boxes.Value) AS AverageValue, MAX(Boxes.Value) AS MaximumValue FROM Boxes GROUP BY Boxes.Contents
SELECT b.Contents, ROUND(AVG(b.Value), 2) AS AverageValue, MAX(b.Value) AS MaximumValue FROM Boxes b GROUP BY b.Contents
SELECT Contents, SUM(Value) AS TotalValue FROM Boxes GROUP BY Contents ORDER BY TotalValue DESC LIMIT 1
SELECT Contents FROM Boxes WHERE Value = (SELECT MAX(Value) FROM Boxes)
SELECT AVG(Boxes.Value) FROM Boxes
SELECT AVG(Boxes.Value) FROM Boxes
SELECT DISTINCT Contents FROM Boxes
SELECT DISTINCT Contents FROM Boxes
SELECT COUNT(DISTINCT Contents) FROM Boxes
SELECT COUNT(DISTINCT Contents) FROM Boxes
SELECT DISTINCT w.Location FROM Warehouses w
SELECT DISTINCT "Location" FROM "Warehouses"
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT SUM(Boxes.Value) FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code WHERE Warehouses.Location IN ('Chicago', 'New York')
SELECT SUM(Boxes.Value) FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code WHERE Warehouses.Location IN ('Chicago', 'New York')
SELECT DISTINCT b.Contents FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT b.Contents FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York') GROUP BY b.Code, b.Contents HAVING COUNT(DISTINCT w.Location) = 2
SELECT DISTINCT b.Contents FROM Boxes b WHERE NOT EXISTS ( SELECT 1 FROM Warehouses w WHERE w.Location = 'New York' AND w.Code = b.Warehouse )
SELECT b.Contents FROM Boxes b WHERE NOT EXISTS ( SELECT 1 FROM Warehouses w WHERE w.Location = 'New York' AND b.Warehouse = w.Code )
SELECT w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE EXISTS ( SELECT 1 FROM Boxes b1 WHERE b1.Contents = 'Rocks' AND b1.Warehouse = b.Warehouse ) AND NOT EXISTS ( SELECT 1 FROM Boxes b2 WHERE b2.Contents = 'Scissors' AND b2.Warehouse = b.Warehouse )
SELECT w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents IN ('Rocks', 'Rock') AND NOT b.Contents IN ('Scissors', 'Scissors')
SELECT w.Code, w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE EXISTS ( SELECT 1 FROM Boxes b2 WHERE b2.Contents IN ('Rocks', 'Scissors') AND b2.Warehouse = b.Warehouse )
SELECT DISTINCT w.Code FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents IN ('Rocks', 'Scissors')
SELECT w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents IN ('Rocks', 'Scissors')
SELECT w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents IN ('Rocks', 'Scissors')
SELECT Code, Contents FROM Boxes ORDER BY Value
SELECT Boxes.Code, Boxes.Contents FROM Boxes ORDER BY Boxes.Value
SELECT Code, Contents FROM Boxes WHERE Value = (SELECT MIN(Value) FROM Boxes)
SELECT "Code", "Contents" FROM "Boxes" WHERE "Value" = (SELECT MIN("Value") FROM "Boxes")
SELECT DISTINCT b.Contents FROM Boxes b WHERE b.Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT b.Contents FROM Boxes b WHERE b.Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT Contents FROM Boxes ORDER BY Contents
SELECT DISTINCT Contents FROM Boxes ORDER BY Contents
SELECT b.Code FROM Boxes b WHERE b.Value > ( SELECT MAX(box.Value) FROM Boxes box WHERE box.Contents = 'Rocks' )
SELECT b.Code FROM Boxes b WHERE b.Value > ( SELECT MAX(box.Value) FROM Boxes box WHERE LOWER(box.Contents) = 'rocks' )
SELECT b.Code, b.Contents FROM Boxes b WHERE b.Value > ( SELECT MAX(b2.Value) FROM Boxes b2 WHERE b2.Contents = 'Scissors' )
SELECT b.Code, b.Contents FROM Boxes b WHERE b.Value > ( SELECT MAX(bo.Value) FROM Boxes bo WHERE bo.Contents LIKE '%Scissors%' )
SELECT SUM(Boxes.Value) AS TotalValue FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code WHERE Warehouses.Code IN ( SELECT Code FROM Warehouses ORDER BY Capacity DESC LIMIT 1 )
SELECT SUM(Boxes.Value) AS total_value FROM Boxes JOIN Warehouses ON Boxes.Warehouse = Warehouses.Code WHERE Warehouses.Code IN ( SELECT Code FROM Warehouses ORDER BY Capacity DESC LIMIT 1 )
SELECT w.Code, AVG(b.Value) AS avg_box_value FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code HAVING AVG(b.Value) > 150
SELECT w.Code, AVG(b.Value) AS AverageValue FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code HAVING AVG(b.Value) > 150
SELECT Boxes.Contents, SUM(Boxes.Value) AS TotalValue, COUNT(Boxes.Code) AS NumberOfBoxes FROM Boxes GROUP BY Boxes.Contents
SELECT b.Contents, SUM(b.Value) AS TotalValue, COUNT(b.Code) AS NumberOfBoxes FROM Boxes b GROUP BY b.Contents
SELECT Warehouses.Location, SUM(Warehouses.Capacity) AS TotalCapacity, AVG(Warehouses.Capacity) AS AverageCapacity, MAX(Warehouses.Capacity) AS MaxCapacity FROM Warehouses GROUP BY Warehouses.Location
SELECT w.Location, SUM(w.Capacity) AS TotalCapacity, AVG(w.Capacity) AS AverageCapacity, MAX(w.Capacity) AS MaxCapacity FROM Warehouses w GROUP BY w.Location
SELECT SUM(Capacity) FROM Warehouses
SELECT SUM(Capacity) FROM Warehouses
SELECT w.Location, b.Value FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code GROUP BY w.Location, b.Value ORDER BY w.Location, b.Value DESC LIMIT 1
SELECT w.Location, MAX(b.Value) AS MostExpensiveBoxValue FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Location
SELECT w.Code, COUNT(b.Code) AS BoxCount FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, COUNT(b.Code) AS BoxCount FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT COUNT(DISTINCT w.Location) FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents LIKE '%Rocks%'
SELECT COUNT(DISTINCT b.Warehouse) FROM Boxes b WHERE b.Contents LIKE '%Rocks%'
SELECT b.Code, w.Location FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code
SELECT b.Code, w.Location FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'Chicago'
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'Chicago'
SELECT w.Code, COUNT(b.Code) AS BoxCount FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, COUNT(b.Code) AS BoxCount FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, COUNT(DISTINCT b.Contents) AS distinct_contents_count FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT w.Code, COUNT(DISTINCT b.Contents) AS NumberOfContentsTypes FROM Warehouses w LEFT JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code
SELECT Code FROM Warehouses WHERE Capacity > (SELECT SUM(Value) FROM Boxes WHERE Warehouse = Code)
SELECT w.Code FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse GROUP BY w.Code HAVING COUNT(b.Code) > w.Capacity
SELECT SUM(Boxes.Value) FROM Boxes WHERE Warehouse NOT IN (SELECT Code FROM Warehouses WHERE Location = 'Chicago')
SELECT SUM(b.Value) FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location != 'Chicago'
SELECT University_Name, City, State FROM university ORDER BY University_Name ASC
SELECT "University_Name", "City", "State" FROM "university" ORDER BY "University_Name" ASC
SELECT COUNT(DISTINCT u.University_ID) FROM university u WHERE u.State IN ('Illinois', 'Ohio')
SELECT COUNT(DISTINCT u.University_ID) FROM university u WHERE u.State IN ('Illinois', 'Ohio')
SELECT MAX("Enrollment") AS max_enrollment, AVG("Enrollment") AS avg_enrollment, MIN("Enrollment") AS min_enrollment FROM university
SELECT MAX("Enrollment") AS max_enrollment, AVG("Enrollment") AS avg_enrollment, MIN("Enrollment") AS min_enrollment FROM university
SELECT u.Team_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.Enrollment > (SELECT AVG(Enrollment) FROM university)
SELECT u.Team_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.Enrollment > (SELECT AVG(Enrollment) FROM university)
SELECT "Home_Conference" FROM "university"
SELECT DISTINCT Home_Conference FROM university
SELECT Home_Conference, COUNT(*) AS University_Count FROM university GROUP BY Home_Conference ORDER BY University_Count DESC
SELECT Home_Conference, COUNT(DISTINCT University_ID) AS University_Count FROM university GROUP BY Home_Conference ORDER BY Home_Conference
SELECT "State", COUNT(*) AS University_Count FROM "university" GROUP BY "State" ORDER BY University_Count DESC LIMIT 1
SELECT "State" FROM "university" GROUP BY "State" ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT u.Home_Conference FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.Enrollment > 2000 GROUP BY u.Home_Conference HAVING AVG(u.Enrollment) > 2000
SELECT DISTINCT u.Home_Conference FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.Enrollment > 2000 GROUP BY u.Home_Conference HAVING AVG(u.Enrollment) > 2000
SELECT Home_Conference, SUM(Enrollment) AS Total_Enrollment FROM university GROUP BY Home_Conference ORDER BY Total_Enrollment ASC LIMIT 1
SELECT Home_Conference FROM university WHERE Home_Conference IS NOT NULL GROUP BY Home_Conference HAVING COUNT(University_ID) = (SELECT MIN(COUNT(University_ID)) FROM university WHERE Home_Conference IS NOT NULL GROUP BY Home_Conference)
SELECT "Major_Name", "Major_Code" FROM "major" ORDER BY "Major_Code"
SELECT m.Major_Name, m.Major_Code FROM major m ORDER BY m.Major_Code
SELECT m.Major_Name, mr.Rank FROM major_ranking mr JOIN major m ON mr.Major_ID = m.Major_ID JOIN university u ON mr.University_ID = u.University_ID WHERE u.University_Name = 'Augustana College'
SELECT m.Major_Name, mr.Rank FROM major_ranking mr JOIN major m ON mr.Major_ID = m.Major_ID JOIN university u ON mr.Uniiversity_ID = u.University_ID WHERE u.University_Name = 'Augustana College'
SELECT u.University_Name, u.City, u.State FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank = 1
SELECT u.University_Name, u.City, u.State FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Code = 1 AND mr.Rank = 1
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE mr.Rank = 1 GROUP BY u.University_ID, u.University_Name HAVING COUNT(m.Major_ID) = ( SELECT MAX(COUNT(m2.Major_ID)) FROM university u2 JOIN major_ranking mr2 ON u2.University_ID = mr2.University_ID JOIN major m2 ON mr2.Major_ID = m2.Major_ID WHERE mr2.Rank = 1 )
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE mr.Rank = 1 GROUP BY u.University_ID, u.University_Name HAVING COUNT(m.Major_ID) = (SELECT MAX(COUNT(m2.Major_ID)) FROM university u2 JOIN major_ranking mr2 ON u2.University_ID = mr2.University_ID JOIN major m2 ON mr2.Major_ID = m2.Major_ID WHERE mr2.Rank = 1)
SELECT u.University_Name FROM university u LEFT JOIN major_ranking mr ON u.University_ID = mr.University_ID LEFT JOIN major m ON mr.Major_ID = m.Major_ID WHERE mr.Rank IS NULL AND mr.University_ID IS NULL
SELECT u.University_Name FROM university u WHERE NOT EXISTS ( SELECT 1 FROM major_ranking mr WHERE mr.Rank = 1 AND mr.University_ID = u.University_ID )
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name IN ('Accounting', 'Urban Education')
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name IN ('Accounting', 'Urban Education') GROUP BY u.University_ID, u.University_Name HAVING COUNT(DISTINCT mr.Major_ID) = 2
SELECT u.University_Name, o.Rank FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.State = 'Wisconsin'
SELECT u.University_Name, o.Rank FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.State = 'Wisconsin'
SELECT u.University_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Reputation_point + o.Research_point + o.Citation_point = ( SELECT MAX(o2.Total) FROM overall_ranking o2 JOIN university u2 ON o2.University_ID = u2.University_ID )
SELECT u.University_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Reputation_point + o.Research_point + o.Citation_point = ( SELECT MAX(o2.Total) FROM overall_ranking o2 JOIN university u2 ON o2.University_ID = u2.University_ID )
SELECT u.University_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID ORDER BY o.Reputation_point ASC
SELECT u.University_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID ORDER BY o.Reputation_point ASC
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank >= 3
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank >= 3
SELECT SUM(u.Enrollment) AS TotalEnrollment FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Rank <= 5
SELECT SUM(u.Enrollment) AS Total_Enrollment FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Rank <= 5
SELECT u.University_Name, o.Citation_point FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Rank <= 3 AND o.Reputation_point > 0 ORDER BY o.Rank, o.Reputation_point DESC
SELECT u.University_Name, or.Citation_point FROM university u JOIN overall_ranking or ON u.University_ID = or.University_ID WHERE or.Reputation_point IN (SELECT MAX(or2.Reputation_point) FROM overall_ranking or2 GROUP BY or2.University_ID) ORDER BY or.Reputation_point DESC LIMIT 3
SELECT DISTINCT u.State FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.Enrollment < 3000 GROUP BY u.State, u.University_ID HAVING COUNT(u.University_ID) > 2
SELECT DISTINCT u.State FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.Enrollment < 3000 GROUP BY u.State, u.University_ID HAVING COUNT(u.University_ID) > 2
SELECT Title FROM Movies WHERE Rating IS NULL
SELECT Title FROM Movies WHERE Rating IS NULL
SELECT Title FROM Movies WHERE Rating = 'G'
SELECT Title FROM Movies WHERE Rating = 'G'
SELECT Title FROM Movies WHERE Code IN (SELECT Movie FROM MovieTheaters WHERE Name = 'Odeon')
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name = 'Odeon'
SELECT m.Title, mt.Name FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT m.Title, mt.Name FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT COUNT(*) FROM Movies WHERE Rating = 'G'
SELECT COUNT(*) FROM Movies WHERE Rating = 'G'
SELECT COUNT(DISTINCT m.Code) AS movie_count FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie
SELECT COUNT(DISTINCT Movie) AS movie_count FROM MovieTheaters
SELECT COUNT(DISTINCT Movies.Code) AS distinct_movie_count FROM MovieTheaters JOIN Movies ON MovieTheaters.Movie = Movies.Code
SELECT COUNT(DISTINCT Movies.Code) AS distinct_movie_count FROM Movies
SELECT COUNT(DISTINCT Code) FROM MovieTheaters
SELECT COUNT(DISTINCT Code) FROM MovieTheaters
SELECT "Rating" FROM "Movies" WHERE "Title" LIKE '%Citizen%'
SELECT m.Rating FROM Movies m WHERE EXISTS ( SELECT 1 FROM MovieTheaters t WHERE t.Movie = m.Code AND ( t.Name LIKE '%Citizen%' OR m.Title LIKE '%Citizen%' ) )
SELECT Name FROM MovieTheaters WHERE Movie IN ( SELECT Code FROM Movies WHERE Rating IN ('G', 'PG') )
SELECT Name FROM MovieTheaters JOIN Movies ON MovieTheaters.Movie = Movies.Code WHERE Movies.Rating IN ('G', 'PG')
SELECT m.Title FROM Movies m JOIN MovieTheaters t ON m.Code = t.Movie WHERE t.Name IN ('Odeon', 'Imperial')
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie WHERE mt.Name IN ('Odeon', 'Imperial')
SELECT Title FROM Movies WHERE Code IN ( SELECT Movie FROM MovieTheaters WHERE Name IN ('Odeon', 'Imperial') )
SELECT Title FROM Movies WHERE Code IN ( SELECT Movie FROM MovieTheaters WHERE Name IN ('Odeon', 'Imperial') )
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters WHERE Name = 'Odeon')
SELECT m.Title FROM Movies m WHERE EXISTS ( SELECT 1 FROM MovieTheaters t WHERE t.Code = 5 AND t.Movie = m.Code )
SELECT Title FROM Movies ORDER BY Title ASC
SELECT Title FROM Movies ORDER BY Title ASC
SELECT Title FROM Movies ORDER BY Rating
SELECT Title FROM Movies ORDER BY Rating
SELECT Name, COUNT(*) AS MovieCount FROM MovieTheaters GROUP BY Code, Name HAVING COUNT(*) = (SELECT MAX(COUNT(*)) FROM MovieTheaters GROUP BY Code, Name) ORDER BY MovieCount DESC LIMIT 1
SELECT Name FROM MovieTheaters WHERE Movie IN ( SELECT Movie FROM MovieTheaters GROUP BY Movie ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT m.Title, COUNT(mt.Code) AS TheaterCount FROM Movies m JOIN MovieTheaters mt ON m.Code = mt.Movie GROUP BY m.Code, m.Title HAVING COUNT(mt.Code) = (SELECT MAX(TheaterCount) FROM (SELECT COUNT(mt.Code) AS TheaterCount FROM MovieTheaters mt JOIN Movies m ON mt.Movie = m.Code GROUP BY mt.Movie)) ORDER BY TheaterCount DESC LIMIT 1
SELECT m.Title FROM Movies m JOIN ( SELECT Movie, COUNT(*) as theater_count FROM MovieTheaters GROUP BY Movie ORDER BY theater_count DESC LIMIT 1 ) t ON m.Code = t.Movie
SELECT Rating, COUNT(*) AS MovieCount FROM Movies GROUP BY Rating
SELECT Rating, COUNT(*) AS MovieCount FROM Movies GROUP BY Rating
SELECT COUNT(*) FROM Movies WHERE Rating IS NOT NULL
SELECT COUNT(*) FROM Movies WHERE Rating IS NOT NULL
SELECT Name FROM MovieTheaters WHERE Movie IN (SELECT Code FROM Movies)
SELECT Name FROM MovieTheaters WHERE Movie IN (SELECT Code FROM Movies)
SELECT Name FROM MovieTheaters WHERE Movie IS NULL
SELECT Name FROM MovieTheaters WHERE Movie IS NULL
SELECT Name FROM MovieTheaters WHERE Movie IN (SELECT Code FROM Movies WHERE Rating = 'G')
SELECT Name FROM MovieTheaters WHERE Movie IN (SELECT Code FROM Movies WHERE Rating = 'G')
SELECT Title FROM Movies
SELECT Title FROM Movies
SELECT DISTINCT Rating FROM Movies
SELECT DISTINCT Rating FROM Movies
SELECT m.Code, m.Title, m.Rating FROM Movies m WHERE m.Rating IS NULL OR m.Rating = ''
SELECT m.Code, m.Title, m.Rating FROM Movies m WHERE m.Rating IS NULL OR m.Rating NOT IN ('R', 'PG', 'PG-13', 'G', 'NR')
SELECT m.Title FROM Movies m WHERE NOT EXISTS ( SELECT 1 FROM MovieTheaters t WHERE t.Movie = m.Code )
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters)
SELECT c.Name AS ClientName FROM Client c JOIN Package p ON c.AccountNumber = p.Recipient JOIN Shipment s ON p.Shipment = s.ShipmentID WHERE p.Weight = (SELECT MAX(Weight) FROM Package) ORDER BY c.Name
SELECT c.Name FROM Package p JOIN Client c ON p.Recipient = c.AccountNumber WHERE p.Weight = (SELECT MAX(Weight) FROM Package)
SELECT SUM(Weight) FROM Package WHERE Sender IN ( SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong' )
SELECT SUM(Weight) AS TotalWeight FROM Package WHERE Sender IN ( SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong' )
SELECT Position FROM Employee WHERE Name = 'Amy Wong'
SELECT Position FROM Employee WHERE Name = 'Amy Wong'
SELECT "Salary", "Position" FROM "Employee" WHERE "Name" = 'Turanga Leela'
SELECT "Salary", "Position" FROM "Employee" WHERE "Name" = 'Turanga Leela'
SELECT AVG(e.Salary) AS AverageSalary FROM Employee e WHERE e.Position LIKE '%Intern%'
SELECT AVG(Salary) FROM Employee WHERE Position LIKE '%intern%'
SELECT Level FROM Has_Clearance WHERE Employee = (SELECT EmployeeID FROM Employee WHERE Position = 'Physician')
SELECT Level FROM Has_Clearance WHERE Employee IN (SELECT EmployeeID FROM Employee WHERE Position = 'Physician')
SELECT p.PackageNumber FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Employee e ON s.Manager = e.EmployeeID WHERE e.Name = 'Leo Wong'
SELECT COUNT(*) FROM Package WHERE Sender = ( SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong' )
SELECT p.PackageNumber FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Employee e ON s.Manager = e.EmployeeID JOIN Client c ON e.Name = 'Leo Wong' AND c.AccountNumber = e.EmployeeID
SELECT p.PackageNumber FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Has_Clearance h ON s.Manager = h.Employee JOIN Employee e ON h.Employee = e.EmployeeID JOIN Client c ON e.Name = 'Leo Wong' JOIN Package p2 ON p2.Recipient = c.AccountNumber
SELECT p.PackageNumber, p.Contents, p.Weight, c.Name AS SenderName, c.Name AS RecipientName FROM Package p JOIN Client c ON p.Sender = c.AccountNumber WHERE c.Name = 'Leo Wong' OR p.Recipient = ( SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong' )
SELECT DISTINCT p.PackageNumber FROM Package p JOIN Client c ON p.Sender = c.AccountNumber AND c.Name = 'Leo Wong' UNION SELECT DISTINCT p.PackageNumber FROM Package p JOIN Client c ON p.Recipient = c.AccountNumber AND c.Name = 'Leo Wong'
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT AccountNumber FROM Client WHERE Name = 'Ogden Wernstrom') AND Recipient = (SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong')
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT AccountNumber FROM Client WHERE Name = 'Ogden Wernstrom') AND Recipient = (SELECT AccountNumber FROM Client WHERE Name = 'Leo Wong')
SELECT Contents FROM Package WHERE Sender = ( SELECT EmployeeID FROM Employee WHERE Name = 'John Zoidfarb' )
SELECT Contents FROM Package WHERE Sender IN ( SELECT EmployeeID FROM Employee WHERE Name = 'John Zoidfarb' )
SELECT p.PackageNumber, p.Weight FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Employee e ON s.Manager = e.EmployeeID WHERE e.Name LIKE '%John%' ORDER BY p.Weight DESC LIMIT 1
SELECT p.PackageNumber, p.Weight FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Employee e ON s.Manager = e.EmployeeID JOIN Client c ON p.Sender = c.AccountNumber WHERE c.Name LIKE '%John%' ORDER BY p.Weight DESC LIMIT 1
SELECT PackageNumber, Weight FROM Package WHERE Weight IN ( SELECT Weight FROM Package ORDER BY Weight ASC LIMIT 3 ) ORDER BY Weight ASC
SELECT PackageNumber, Weight FROM Package WHERE Weight IN ( SELECT Weight FROM Package ORDER BY Weight ASC LIMIT 3 ) ORDER BY Weight ASC
SELECT c.Name, COUNT(p.ShipmentID) AS PackageCount FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber, c.Name ORDER BY PackageCount DESC LIMIT 1
SELECT c.Name, COUNT(p.PackageNumber) AS PackageCount FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.AccountNumber, c.Name ORDER BY PackageCount DESC LIMIT 1
SELECT c.AccountNumber, c.Name, COUNT(p.ShipmentID) AS PackagesReceived FROM Client c JOIN Package p ON c.AccountNumber = p.Recipient GROUP BY c.AccountNumber, c.Name ORDER BY PackagesReceived ASC LIMIT 1
SELECT c.Name, COUNT(p.PackageNumber) AS PackageCount FROM Client c JOIN Package p ON c.AccountNumber = p.Recipient GROUP BY c.AccountNumber, c.Name ORDER BY PackageCount ASC LIMIT 1
SELECT c.Name FROM Client c WHERE EXISTS ( SELECT 1 FROM Package p WHERE p.Sender = c.AccountNumber GROUP BY p.Sender HAVING COUNT(*) > 1 )
SELECT c.Name FROM Client c WHERE EXISTS ( SELECT 1 FROM Package p WHERE p.Sender = c.AccountNumber GROUP BY p.Sender HAVING COUNT(*) > 1 )
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT "Name", "Coordinates" FROM "Planet" ORDER BY "Name" ASC
SELECT "Name", "Coordinates" FROM "Planet" ORDER BY "Name" ASC
SELECT ShipmentID FROM Shipment WHERE Manager IN (SELECT EmployeeID FROM Employee WHERE Name = 'Phillip J. Fry')
SELECT s.ShipmentID FROM Shipment s JOIN Has_Clearance h ON s.Manager = h.Employee JOIN Employee e ON h.Employee = e.EmployeeID WHERE e.Name = 'Phillip J Fry'
SELECT Date FROM Shipment
SELECT Date FROM Shipment
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars')
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars')
SELECT s.ShipmentID FROM Shipment s JOIN Has_Clearance h ON s.Manager = h.Employee JOIN Employee e ON h.Employee = e.EmployeeID JOIN Planet p ON s.Planet = p.PlanetID WHERE p.Name = 'Mars' AND e.Name = 'Turanga Leela'
SELECT ShipmentID FROM Shipment JOIN Has_Clearance ON Shipment.Manager = Has_Clearance.Employee JOIN Planet ON Shipment.Planet = Planet.PlanetID WHERE Planet.Name = 'Mars' AND Employee.Name = 'Turanga Leela'
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') OR Manager IN (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') AND Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT p.Name, COUNT(s.ShipmentID) AS TotalShipments FROM Planet p LEFT JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.Name
SELECT p.Name AS PlanetName, COUNT(s.ShipmentID) AS NumberOfShipments FROM Planet p LEFT JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name
SELECT p.Name, COUNT(s.ShipmentID) AS ShipmentCount FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name ORDER BY ShipmentCount DESC LIMIT 1
SELECT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name ORDER BY COUNT(s.ShipmentID) DESC LIMIT 1
SELECT e.Name, COUNT(s.ShipmentID) AS ShipmentCount FROM Employee e JOIN Shipment s ON e.EmployeeID = s.Manager GROUP BY e.EmployeeID, e.Name ORDER BY ShipmentCount DESC
SELECT e.Name, COUNT(s.ShipmentID) AS ShipmentCount FROM Employee e JOIN Shipment s ON e.EmployeeID = s.Manager GROUP BY e.EmployeeID, e.Name ORDER BY ShipmentCount DESC
SELECT SUM(Weight) FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID WHERE pl.Name = 'Mars'
SELECT SUM(Weight) FROM Package WHERE Recipient IN ( SELECT AccountNumber FROM Client WHERE Name = 'Mars' )
SELECT p.Name, SUM(p.Weight) AS TotalWeight FROM Planet p LEFT JOIN Shipment s ON p.PlanetID = s.Planet LEFT JOIN Package pkg ON s.ShipmentID = pkg.Shipment GROUP BY p.Name
SELECT p.Name AS PlanetName, SUM(p.Weight) AS TotalPackageWeight FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Planet pl ON s.Planet = pl.PlanetID GROUP BY p.Name ORDER BY TotalPackageWeight DESC
SELECT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pkg ON s.ShipmentID = pkg.Shipment JOIN Client c_rec ON pkg.Recipient = c.RecipientAccountNumber JOIN Client c_sen ON pkg.Sender = c_sen.AccountNumber WHERE SUM(pkg.Weight) > 30
SELECT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pkg ON s.ShipmentID = pkg.Shipment WHERE SUM(pkg.Weight) > 30 GROUP BY p.PlanetID, p.Name
SELECT p.PackageNumber FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Has_Clearance h ON s.Manager = h.Employee JOIN Planet pl ON s.Planet = pl.PlanetID JOIN Employee e ON h.Employee = e.EmployeeID AND e.Name = 'Zapp Brannigan' WHERE pl.Name = 'Omicron Persei 8'
SELECT COUNT(*) FROM Package WHERE Sender = (SELECT AccountNumber FROM Client WHERE Name = 'Zapp Brannigan') AND Shipment = (SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Omicron Persei 8'))
SELECT p.PackageNumber FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID WHERE s.Planet = ( SELECT PlanetID FROM Planet WHERE Name = 'Omicron Persei 8' OR Name = 'Zapp Brannigan' ) OR ( SELECT e.Name FROM Employee e WHERE e.Name = 'Zapp Brannigan' ) = 'Zapp Brannigan' AND p.Sender IN ( SELECT AccountNumber FROM Client WHERE Name = 'Zapp Brannigan' )
SELECT COUNT(*) AS package_count FROM Package WHERE Recipient IN ( SELECT AccountNumber FROM Client WHERE Name = 'Zapp Brannigan' ) OR Planet IN ( SELECT PlanetID FROM Planet WHERE Name = 'Omicron Persei 8' )
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT e.Name FROM Employee e WHERE NOT EXISTS ( SELECT 1 FROM Has_Clearance h WHERE h.Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') AND h.Employee = e.EmployeeID )
SELECT e.Name FROM Employee e WHERE NOT EXISTS ( SELECT 1 FROM Has_Clearance h WHERE h.Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') AND h.Employee = e.EmployeeID )
SELECT e.Name FROM Employee e JOIN Has_Clearance h ON e.EmployeeID = h.Employee JOIN Planet p ON h.Planet = p.PlanetID WHERE p.Name = 'Omega III'
SELECT e.Name FROM Employee e JOIN Has_Clearance h ON e.EmployeeID = h.Employee JOIN Planet p ON h.Planet = p.PlanetID WHERE p.Name = 'Omega III'
SELECT p.Name FROM Planet p JOIN Has_Clearance h ON p.PlanetID = h.Planet JOIN Employee e ON h.Employee = e.EmployeeID GROUP BY p.PlanetID, p.Name HAVING COUNT(DISTINCT e.EmployeeID) = 1
SELECT p.Name FROM Planet p JOIN Has_Clearance h ON p.PlanetID = h.Planet JOIN Employee e ON h.Employee = e.EmployeeID GROUP BY p.PlanetID, p.Name HAVING COUNT(DISTINCT e.EmployeeID) = 1
SELECT e.Name FROM Employee e WHERE e.Salary BETWEEN 5000 AND 10000
SELECT e.Name FROM Employee e WHERE e.Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT e.Name FROM Employee e WHERE e.Salary > (SELECT AVG(Salary) FROM Employee) OR e.Salary > 5000
SELECT COUNT(DISTINCT e.EmployeeID) FROM Employee e LEFT JOIN Has_Clearance h ON e.EmployeeID = h.Employee AND h.Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') WHERE h.EmployeeID IS NULL
SELECT COUNT(*) FROM Employee e WHERE NOT EXISTS ( SELECT 1 FROM Has_Clearance h WHERE h.Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') AND h.Employee = e.EmployeeID )
SELECT COUNT(*) FROM game
SELECT COUNT(*) FROM game
SELECT g.Title, g.Developers FROM game g ORDER BY g.Units_sold_Millions DESC
SELECT g.Title, g.Developers FROM game g ORDER BY g.Units_sold_Millions DESC
SELECT AVG(Units_sold_Millions) AS Average_Units_Sold FROM game WHERE Developers NOT LIKE '%Nintendo%'
SELECT AVG(Units_sold_Millions) FROM game WHERE Developers NOT LIKE '%Nintendo%'
SELECT "Platform_name", "Market_district" FROM "platform"
SELECT "Platform_name", "Market_district" FROM "platform"
SELECT p.Platform_ID, p.Platform_name FROM platform p WHERE p.Download_rank = 1
SELECT Platform_ID, Platform_name FROM platform WHERE Download_rank = 1
SELECT MAX(Rank_of_the_year) AS max_rank, MIN(Rank_of_the_year) AS min_rank FROM player
SELECT MAX(Rank_of_the_year) AS Max_Rank, MIN(Rank_of_the_year) AS Min_Rank FROM player
SELECT COUNT(*) FROM player WHERE Rank_of_the_year < 3
SELECT COUNT(*) FROM player WHERE Rank_of_the_year <= 3
SELECT Player_name FROM player ORDER BY Player_name ASC
SELECT DISTINCT p.Player_name FROM player p ORDER BY p.Player_name
SELECT Player_name, College FROM player ORDER BY Rank_of_the_year DESC
SELECT Player_name, College FROM player ORDER BY Rank_of_the_year DESC
SELECT p.Player_name, p.Rank_of_the_year FROM player p JOIN game_player gp ON p.Player_ID = gp.Player_ID JOIN game g ON gp.Game_ID = g.Game_ID WHERE g.Title = 'Super Mario World'
SELECT p.Player_name, p.Rank_of_the_year FROM player p JOIN game_player gp ON p.Player_ID = gp.Player_ID JOIN game g ON gp.Game_ID = g.Game_ID WHERE g.Title = 'Super Mario World'
SELECT DISTINCT g.Developers FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn'
SELECT DISTINCT g.Developers FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn' AND EXISTS ( SELECT 1 FROM game_player gp2 JOIN player p2 ON gp2.Player_ID = p2.Player_ID WHERE gp2.Game_ID = g.Game_ID AND p2.College = 'Auburn' )
SELECT AVG(g.Units_sold_Millions) AS avg_units_sold FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard'
SELECT AVG(g.Units_sold_Millions) FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard'
SELECT g.Title, p.Platform_name FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID
SELECT g.Title, p.Platform_name FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID
SELECT g.Title FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT g.Title FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT g.Franchise, COUNT(g.Game_ID) AS Number_of_Games FROM game g GROUP BY g.Franchise
SELECT g.Franchise, COUNT(g.Game_ID) AS game_count FROM game g GROUP BY g.Franchise ORDER BY game_count DESC
SELECT g.Franchise, COUNT(g.Game_ID) AS game_count FROM game g GROUP BY g.Franchise ORDER BY game_count DESC LIMIT 1
SELECT g.Franchise, COUNT(*) as game_count FROM game g GROUP BY g.Franchise ORDER BY game_count DESC LIMIT 1
SELECT DISTINCT g.Franchise FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID GROUP BY g.Game_ID, g.Franchise HAVING COUNT(DISTINCT g.Game_ID) >= 2 AND COUNT(g.Game_ID) >= 2
SELECT DISTINCT g.Franchise FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID GROUP BY g.Game_ID, g.Franchise HAVING COUNT(DISTINCT g.Game_ID) >= 2 AND COUNT(g.Game_ID) = COUNT(g.Game_ID) + COUNT(gp.Game_ID)
SELECT p.Player_name FROM player p LEFT JOIN game_player gp ON p.Player_ID = gp.Player_ID WHERE gp.Player_ID IS NULL
SELECT "Player_name" FROM "player" WHERE NOT EXISTS ( SELECT 1 FROM "game_player" gp JOIN "game" g ON gp."Game_ID" = g."Game_ID" WHERE gp."Player_ID" = "player"."Player_ID" )
SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College IN ('Oklahoma', 'Auburn') AND EXISTS ( SELECT 1 FROM game_player gp2 JOIN player p2 ON gp2.Player_ID = p2.Player_ID WHERE p2.College = 'Oklahoma' AND gp.Game_ID = gp2.Game_ID )
SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College IN ('Oklahoma', 'Auburn')
SELECT DISTINCT g.Franchise FROM game g
SELECT DISTINCT g.Franchise FROM game g
SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID WHERE NOT EXISTS ( SELECT 1 FROM player p JOIN game_player gp2 ON p.Player_ID = gp2.Player_ID WHERE p.Position = 'Guard' AND gp.Game_ID = gp2.Game_ID )
SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID LEFT JOIN player p ON gp.Player_ID = p.Player_ID AND p.Position = 'Guard' WHERE gp.Player_ID IS NULL
SELECT "Name", "Year_Profits_billion" AS profit FROM "press" ORDER BY "Year_Profits_billion" DESC
SELECT Name FROM press ORDER BY Year_Profits_billion DESC
SELECT p.Name FROM press p WHERE p.Month_Profits_billion > 1 OR p.Year_Profits_billion > 15
SELECT "Name" FROM "press" WHERE "Year_Profits_billion" > 15 OR "Month_Profits_billion" > 1
SELECT p.Press_ID, p.Name, AVG(p.Year_Profits_billion) AS Average_Year_Profit, MAX(p.Year_Profits_billion) AS Maximum_Year_Profit FROM press p GROUP BY p.Press_ID, p.Name
SELECT p.Press_ID, p.Name, AVG(p.Year_Profits_billion) AS Average_Yearly_Profit, MAX(p.Year_Profits_billion) AS Maximum_Yearly_Profit FROM press p
SELECT Name FROM press WHERE Month_Profits_billion = (SELECT MAX(Month_Profits_billion) FROM press)
SELECT Name FROM press WHERE Month_Profits_billion = (SELECT MAX(Month_Profits_billion) FROM press)
SELECT Name, MAX(Month_Profits_billion) AS max_month_profit, MIN(Month_Profits_billion) AS min_month_profit FROM press WHERE Month_Profits_billion IS NOT NULL
SELECT Name FROM press WHERE Month_Profits_billion = (SELECT MAX(Month_Profits_billion) FROM press) UNION SELECT Name FROM press WHERE Month_Profits_billion = (SELECT MIN(Month_Profits_billion) FROM press)
SELECT COUNT(*) FROM author WHERE Age < 30
SELECT COUNT(*) FROM author WHERE Age < 30
SELECT Gender, AVG(Age) AS Average_Age FROM author GROUP BY Gender
SELECT a.Gender, AVG(a.Age) AS Average_Age FROM author a GROUP BY a.Gender
SELECT a.Gender, COUNT(*) AS Number_of_Authors FROM author a WHERE a.Age > 30 GROUP BY a.Gender
SELECT a.Gender, COUNT(*) AS Number_of_Authors FROM author a WHERE a.Age > 30 GROUP BY a.Gender
SELECT Title FROM book ORDER BY Release_date DESC
SELECT Title FROM book ORDER BY Release_date DESC
SELECT "Book_Series", COUNT(*) AS "Number_of_Books" FROM "book" GROUP BY "Book_Series" ORDER BY "Number_of_Books" DESC
SELECT b.Book_Series, COUNT(*) AS Book_Count FROM book b GROUP BY b.Book_Series ORDER BY Book_Count DESC
SELECT b.Title, b.Release_date FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY b.Sale_Amount DESC LIMIT 5
SELECT b.Title, b.Release_date FROM book b ORDER BY b.Sale_Amount ASC LIMIT 5
SELECT DISTINCT b.Book_Series FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE b.Sale_Amount NOT LIKE '%1000%' AND b.Sale_Amount LIKE '%500%' OR b.Sale_Amount LIKE '%1000%' AND b.Sale_Amount NOT LIKE '%500%'
SELECT b.Book_Series FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE EXISTS (SELECT 1 FROM book b2 WHERE b2.Book_Series = b.Book_Series AND b2.Sale_Amount > '1000') AND EXISTS (SELECT 1 FROM book b3 WHERE b3.Book_Series = b.Book_Series AND b3.Sale_Amount < '500')
SELECT a.Name FROM author a WHERE EXISTS ( SELECT 1 FROM book b1 WHERE b1.Author_ID = a.Author_ID AND b1.Book_Series = 'MM' ) AND EXISTS ( SELECT 1 FROM book b2 WHERE b2.Author_ID = a.Author_ID AND b2.Book_Series = 'LT' )
SELECT a.Name FROM author a WHERE EXISTS ( SELECT 1 FROM book b WHERE b.Author_ID = a.Author_ID AND b.Book_Series = 'MM' ) AND EXISTS ( SELECT 1 FROM book b WHERE b.Author_ID = a.Author_ID AND b.Book_Series = 'LT' )
SELECT a.Name, a.Age FROM author a LEFT JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_ID IS NULL
SELECT a.Name FROM author a LEFT JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_ID IS NULL
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID, a.Name HAVING COUNT(b.Book_ID) > 1
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID, a.Name HAVING COUNT(b.Book_ID) > 1
SELECT b.Title, a.Name AS Author_Name, p.Name AS Publisher_Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY b.Sale_Amount DESC LIMIT 3
SELECT b.Title, a.Name AS Author_Name, p.Name AS Press_Name FROM book b JOIN author a ON b.Author_ID = a.Author_ID JOIN press p ON b.Press_ID = p.Press_ID ORDER BY b.Sale_Amount DESC LIMIT 3
SELECT p.Name, SUM(b.Sale_Amount) AS Total_Sale_Amount FROM press p LEFT JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name ORDER BY Total_Sale_Amount DESC
SELECT p.Name, SUM(b.Sale_Amount) AS Total_Sale_Amount FROM press p LEFT JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name ORDER BY Total_Sale_Amount DESC
SELECT p.Name, COUNT(b.Book_ID) AS Book_Count FROM press p JOIN book b ON p.Press_ID = b.Press_ID WHERE b.Sale_Amount LIKE '%1000%' GROUP BY p.Press_ID, p.Name HAVING COUNT(b.Book_ID) > 0
SELECT p.Name, COUNT(b.Book_ID) AS Book_Count FROM press p LEFT JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name HAVING COUNT(b.Book_ID) > 0 AND SUM(CASE WHEN b.Sale_Amount > '1000' THEN 1 ELSE 0 END) > 0
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Sale_Amount IN ('1000000000', '2000000000', '3000000000', '4000000000', '5000000000') ORDER BY b.Sale_Amount DESC LIMIT 1
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Sale_Amount = ( SELECT MAX(CAST(Sale_Amount AS INTEGER)) FROM book WHERE Sale_Amount IS NOT NULL )
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID, a.Name, a.Gender HAVING COUNT(b.Book_ID) = (SELECT MAX(book_count) FROM ( SELECT COUNT(*) AS book_count FROM book GROUP BY Author_ID ))
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID, a.Name, a.Gender HAVING COUNT(b.Book_ID) = (SELECT MAX(book_count) FROM ( SELECT COUNT(*) AS book_count FROM book GROUP BY Author_ID ))
SELECT a.Name FROM author a WHERE NOT EXISTS ( SELECT 1 FROM book b WHERE b.Press_ID = (SELECT Press_ID FROM press WHERE Name = 'Accor') AND b.Author_ID = a.Author_ID )
SELECT a.Name FROM author a WHERE NOT EXISTS ( SELECT 1 FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE p.Name = 'Accor' AND b.Author_ID = a.Author_ID )
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name, p.Year_Profits_billion HAVING COUNT(b.Book_ID) > 2
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name, p.Year_Profits_billion HAVING COUNT(b.Book_ID) > 2
SELECT COUNT(DISTINCT author_name) FROM Authors
SELECT DISTINCT a.author_name FROM Authors a
SELECT author_name, other_details FROM Authors
SELECT other_details FROM Authors WHERE author_name = 'Addison Denesik'
SELECT COUNT(*) FROM Documents
SELECT author_name FROM Documents WHERE document_id = 4
SELECT a.author_name FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE d.document_name = 'Travel to Brazil'
SELECT COUNT(DISTINCT d.document_id) FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE a.author_name = 'Era Kerluke'
SELECT d.document_name, d.document_description, a.other_details FROM Documents d JOIN Authors a ON d.author_name = a.author_name
SELECT d.document_id, a.author_name FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE a.author_name = 'Bianka Cummings'
SELECT a.author_name, a.other_details FROM Documents d JOIN Authors a ON d.author_name = a.author_name WHERE d.document_name = 'Travel to China'
SELECT a.author_name, COUNT(d.document_id) AS document_count FROM Authors a LEFT JOIN Documents d ON a.author_name = d.author_name GROUP BY a.author_name
SELECT a.author_name FROM Authors a JOIN Documents d ON a.author_name = d.author_name GROUP BY a.author_name ORDER BY COUNT(d.document_id) DESC LIMIT 1
SELECT a.author_name FROM Authors a JOIN Documents d ON a.author_name = d.author_name GROUP BY a.author_name HAVING COUNT(d.document_id) >= 2
SELECT COUNT(DISTINCT bp.process_id) AS total_processes FROM Business_Processes bp
SELECT bp.process_id, bp.process_name, bp.process_description FROM Business_Processes bp WHERE bp.process_id = 9
SELECT bp.process_name FROM Business_Processes bp WHERE bp.process_id = 9 AND bp.next_process_id IS NOT NULL
SELECT COUNT(DISTINCT "process_outcome_code") AS process_outcome_count FROM "Process_Outcomes"
SELECT "process_outcome_code", "process_outcome_description" FROM "Process_Outcomes"
SELECT process_outcome_description FROM Process_Outcomes WHERE process_outcome_code = 'working'
SELECT COUNT(*) FROM Process_Status
SELECT "process_status_code", "process_status_description" FROM "Process_Status"
SELECT process_status_description FROM Process_Status WHERE process_status_code = 'ct'
SELECT COUNT(DISTINCT s.staff_id) FROM Staff s
SELECT s.staff_id, s.staff_details FROM Staff s
SELECT staff_details FROM Staff WHERE staff_id = 100
SELECT COUNT(DISTINCT staff_role_code) FROM Ref_Staff_Roles
SELECT "staff_role_code", "staff_role_description" FROM "Ref_Staff_Roles"
SELECT "staff_role_description" FROM "Ref_Staff_Roles" WHERE "staff_role_code" = 'HR'
SELECT COUNT(DISTINCT d.document_id) AS document_count FROM Documents d JOIN Documents_Processes dp ON d.document_id = dp.document_id
SELECT DISTINCT bp.process_id FROM Business_Processes bp JOIN Documents_Processes dp ON bp.process_id = dp.process_id JOIN Documents d ON dp.document_id = d.document_id
SELECT DISTINCT d.document_id FROM Documents d LEFT JOIN Documents_Processes dp ON d.document_id = dp.document_id WHERE dp.document_id IS NULL
SELECT DISTINCT bp.process_id FROM Business_Processes bp LEFT JOIN Documents_Processes dp ON bp.process_id = dp.process_id LEFT JOIN Documents d ON dp.document_id = d.document_id WHERE d.document_id IS NULL
SELECT d.process_outcome_code, d.process_status_code, ro.process_outcome_description, ps.process_status_description FROM Documents_Processes d JOIN Process_Outcomes ro ON d.process_outcome_code = ro.process_outcome_code JOIN Process_Status ps ON d.process_status_code = ps.process_status_code WHERE d.document_id = 0
SELECT bp.process_name FROM Documents d JOIN Documents_Processes dp ON d.document_id = dp.document_id JOIN Business_Processes bp ON dp.process_id = bp.process_id WHERE d.document_name = 'Travel to Brazil'
SELECT bp.process_id, COUNT(dp.document_id) AS document_count FROM Business_Processes bp LEFT JOIN Documents_Processes dp ON bp.process_id = dp.process_id GROUP BY bp.process_id
SELECT COUNT(DISTINCT s.staff_id) AS staff_count FROM Staff_in_Processes si JOIN Documents_Processes dp ON si.document_id = dp.document_id AND si.process_id = 9 JOIN Documents d ON dp.document_id = d.document_id WHERE d.document_id = 0
SELECT s.staff_id, COUNT(DISTINCT sp.document_id) AS document_process_count FROM Staff s LEFT JOIN Staff_in_Processes sp ON s.staff_id = sp.staff_id GROUP BY s.staff_id
SELECT srf.staff_role_code, COUNT(dp.process_id) AS document_process_count FROM Ref_Staff_Roles srf JOIN Staff_in_Processes sip ON srf.staff_role_code = sip.staff_role_code GROUP BY srf.staff_role_code ORDER BY document_process_count DESC
SELECT COUNT(DISTINCT s.staff_role_code) FROM Staff_in_Processes s JOIN Staff_in_Processes si ON s.staff_id = si.staff_id WHERE s.staff_id = 3
SELECT COUNT(*) FROM Agencies
SELECT COUNT(*) FROM Agencies
SELECT agency_id, agency_details FROM Agencies
SELECT a.agency_id, a.agency_details FROM Agencies a
SELECT COUNT(*) FROM Clients
SELECT COUNT(*) FROM Clients
SELECT client_id, client_details FROM Clients
SELECT client_id, client_details FROM Clients
SELECT a.agency_id, COUNT(c.client_id) AS client_count FROM Agencies a LEFT JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id
SELECT a.agency_id, COUNT(c.client_id) AS client_count FROM Agencies a LEFT JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(c.client_id) = (SELECT MAX(client_count) FROM ( SELECT COUNT(*) AS client_count FROM Clients GROUP BY agency_id ))
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(c.client_id) = (SELECT MAX(client_count) FROM ( SELECT COUNT(*) AS client_count FROM Clients GROUP BY agency_id ))
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(c.client_id) >= 2
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(c.client_id) >= 2
SELECT a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id WHERE c.client_details LIKE '%Mac%'
SELECT a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id WHERE c.client_details LIKE '%Mac%'
SELECT c.client_id, c.sic_code, c.client_details, a.agency_id, a.agency_details, s.staff_id, s.staff_details FROM Clients c LEFT JOIN Agencies a ON c.agency_id = a.agency_id LEFT JOIN Staff s ON a.agency_id = s.agency_id
SELECT c.client_id, c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT sic_code, COUNT(*) AS client_count FROM Clients GROUP BY sic_code ORDER BY client_count DESC
SELECT sic_code, COUNT(client_id) AS client_count FROM Clients GROUP BY sic_code
SELECT c.client_id, c.client_details, c.sic_code FROM Clients c WHERE c.sic_code = 'Bad'
SELECT c.client_id, c.client_details FROM Clients c WHERE c.sic_code = 'Bad'
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id
SELECT DISTINCT a.agency_id FROM Agencies a LEFT JOIN Clients c ON a.agency_id = c.agency_id WHERE c.client_id IS NULL
SELECT a.agency_id FROM Agencies a LEFT JOIN Clients c ON a.agency_id = c.agency_id WHERE c.client_id IS NULL
SELECT COUNT(*) FROM Invoices
SELECT COUNT(*) FROM Invoices
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id
SELECT c.client_id, COUNT(i.invoice_id) AS invoice_count FROM Clients c LEFT JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id
SELECT c.client_id, COUNT(i.invoice_id) AS invoice_count FROM Clients c LEFT JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id
SELECT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id, c.client_details ORDER BY COUNT(i.invoice_id) DESC LIMIT 1
SELECT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id, c.client_details HAVING COUNT(i.invoice_id) = ( SELECT MAX(invoice_count) FROM ( SELECT COUNT(*) AS invoice_count FROM Invoices GROUP BY client_id ) )
SELECT DISTINCT c.client_id FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id HAVING COUNT(i.invoice_id) >= 2
SELECT DISTINCT c.client_id FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id HAVING COUNT(i.invoice_id) >= 2
SELECT i.invoice_status, COUNT(*) AS invoice_count FROM Invoices i GROUP BY i.invoice_status ORDER BY i.invoice_status
SELECT i.invoice_status, COUNT(i.invoice_id) AS invoice_count FROM Invoices i GROUP BY i.invoice_status ORDER BY i.invoice_status
SELECT "invoice_status", COUNT(*) as invoice_count FROM "Invoices" GROUP BY "invoice_status" ORDER BY invoice_count DESC LIMIT 1
SELECT "invoice_status" FROM "Invoices" GROUP BY "invoice_status" ORDER BY COUNT(*) DESC LIMIT 1
SELECT i.invoice_id, i.invoice_status, i.invoice_details, c.client_id, c.client_details, c.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id JOIN Agencies a ON c.agency_id = a.agency_id ORDER BY i.invoice_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details, c.client_id, c.client_details, a.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON i.client_id = c.client_id JOIN Agencies a ON c.agency_id = a.agency_id
SELECT DISTINCT meeting_type, purpose_of_meeting, other_details FROM Meetings
SELECT DISTINCT "meeting_type", "other_details" FROM "Meetings"
SELECT m.meeting_outcome, m.purpose_of_meeting FROM Meetings m
SELECT DISTINCT meeting_outcome, purpose_of_meeting FROM Meetings
SELECT p.payment_id, p.payment_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id WHERE i.invoice_status = 'Working'
SELECT p.payment_id, p.payment_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id WHERE i.invoice_status = 'Working'
SELECT i.invoice_id, i.invoice_status FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id WHERE p.payment_id IS NULL
SELECT i.invoice_id, i.invoice_status FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id WHERE p.payment_id IS NULL
SELECT COUNT(*) FROM Payments
SELECT COUNT(*) AS payment_count FROM Payments
SELECT p.payment_id, i.invoice_id, i.invoice_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id
SELECT p.payment_id, i.invoice_id, p.payment_details FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id
SELECT DISTINCT p.payment_id, i.invoice_status FROM Payments p JOIN Invoices i ON p.invoice_id = i.invoice_id
SELECT DISTINCT i.invoice_id, i.invoice_status FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id
SELECT i.invoice_id, COUNT(p.payment_id) AS payment_count FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id
SELECT i.invoice_id, COUNT(p.payment_id) as payment_count FROM Invoices i LEFT JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id, i.invoice_status, i.invoice_details ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT COUNT(DISTINCT s.staff_id) FROM Staff s
SELECT COUNT(*) FROM Staff
SELECT a.agency_id, COUNT(s.staff_id) AS staff_count FROM Agencies a LEFT JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id
SELECT a.agency_id, COUNT(s.staff_id) AS staff_count FROM Agencies a LEFT JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(s.staff_id) = (SELECT MAX(COUNT(staff_id)) FROM Agencies a JOIN Staff s ON a.agency_id = s.agency_id)
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(s.staff_id) = (SELECT MAX(COUNT(staff_id)) FROM Agencies a JOIN Staff s ON a.agency_id = s.agency_id)
SELECT meeting_outcome, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_outcome ORDER BY meeting_count DESC
SELECT m.meeting_outcome, COUNT(m.meeting_id) AS meeting_count FROM Meetings m GROUP BY m.meeting_outcome ORDER BY meeting_count DESC
SELECT c.client_id, COUNT(m.meeting_id) AS meeting_count FROM Clients c LEFT JOIN Meetings m ON c.client_id = m.client_id GROUP BY c.client_id
SELECT c.client_id, COUNT(m.meeting_id) AS meeting_count FROM Clients c LEFT JOIN Meetings m ON c.client_id = m.client_id GROUP BY c.client_id
SELECT c.client_id, c.sic_code, COUNT(m.meeting_id) AS meeting_count, GROUP_CONCAT(DISTINCT m.meeting_type ORDER BY m.meeting_type SEPARATOR ', ') AS meeting_types FROM Clients c LEFT JOIN Meetings m ON c.client_id = m.client_id GROUP BY c.client_id, c.sic_code ORDER BY c.client_id
SELECT meeting_type, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_type ORDER BY meeting_count DESC
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT m.meeting_id, COUNT(sim.staff_id) AS staff_count FROM Meetings m LEFT JOIN Staff_in_Meetings sim ON m.meeting_id = sim.meeting_id GROUP BY m.meeting_id
SELECT m.meeting_id, COUNT(si.staff_id) AS staff_count FROM Meetings m LEFT JOIN Staff_in_Meetings si ON m.meeting_id = si.meeting_id GROUP BY m.meeting_id
SELECT s.staff_id, COUNT(m.meeting_id) AS meeting_count FROM Staff_in_Meetings m JOIN Staff s ON m.staff_id = s.staff_id GROUP BY s.staff_id ORDER BY meeting_count ASC LIMIT 1
SELECT s.staff_id FROM Staff s JOIN Staff_in_Meetings sm ON s.staff_id = sm.staff_id JOIN Meetings m ON sm.meeting_id = m.meeting_id GROUP BY s.staff_id HAVING COUNT(m.meeting_id) = (SELECT MIN(COUNT(m2.meeting_id)) FROM Staff s2 JOIN Staff_in_Meetings sm2 ON s2.staff_id = sm2.staff_id JOIN Meetings m2 ON sm2.meeting_id = m2.meeting_id WHERE EXISTS (SELECT 1 FROM Staff_in_Meetings sm3 WHERE sm3.meeting_id = m2.meeting_id)) AND EXISTS (SELECT 1 FROM Staff_in_Meetings sm4 WHERE sm4.meeting_id = m.meeting_id)
SELECT COUNT(DISTINCT s.staff_id) AS staff_count FROM Staff_in_Meetings sm JOIN Staff s ON sm.staff_id = s.staff_id
SELECT COUNT(DISTINCT s.staff_id) FROM Staff_in_Meetings sm JOIN Staff s ON sm.staff_id = s.staff_id
SELECT COUNT(DISTINCT s.staff_id) AS staff_not_attended FROM Staff s LEFT JOIN Staff_in_Meetings sm ON s.staff_id = sm.staff_id LEFT JOIN Meetings m ON sm.meeting_id = m.meeting_id WHERE sm.meeting_id IS NULL
SELECT COUNT(DISTINCT s.staff_id) AS staff_count FROM Staff s LEFT JOIN Staff_in_Meetings sm ON s.staff_id = sm.staff_id LEFT JOIN Meetings m ON sm.meeting_id = m.meeting_id WHERE m.meeting_id IS NULL
SELECT c.client_id, c.client_details FROM Clients c LEFT JOIN Meetings m ON c.client_id = m.client_id LEFT JOIN Invoices i ON c.client_id = i.client_id WHERE m.meeting_id IS NOT NULL OR i.invoice_id IS NOT NULL
SELECT c.client_id, c.client_details FROM Clients c LEFT JOIN Meetings m ON c.client_id = m.client_id LEFT JOIN Invoices i ON c.client_id = i.client_id WHERE m.meeting_id IS NOT NULL OR i.invoice_id IS NOT NULL
SELECT s.staff_id, s.staff_details FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id WHERE s.staff_details LIKE '%s%'
SELECT s.staff_id, s.staff_details FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id WHERE s.staff_details LIKE '%s%'
SELECT c.client_id, c.sic_code, a.agency_id FROM Clients c JOIN Meetings m ON c.client_id = m.client_id JOIN Staff_in_Meetings sm ON m.meeting_id = sm.meeting_id JOIN Staff s ON sm.staff_id = s.staff_id JOIN Agencies a ON s.agency_id = a.agency_id WHERE m.meeting_id IN ( SELECT meeting_id FROM Meetings GROUP BY meeting_id HAVING COUNT(DISTINCT sm.staff_id) = 1 ) AND c.client_id IN ( SELECT client_id FROM Invoices GROUP BY client_id HAVING COUNT(*) > 0 )
SELECT c.client_id, c.sic_code, c.agency_id FROM Clients c JOIN Meetings m ON c.client_id = m.client_id JOIN Invoices i ON c.client_id = i.client_id JOIN Staff_in_Meetings sm ON m.meeting_id = sm.meeting_id GROUP BY c.client_id, c.sic_code, c.agency_id HAVING COUNT(DISTINCT sm.meeting_id) = 1 AND COUNT(i.invoice_id) > 0
SELECT m.meeting_id, m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id JOIN Staff_in_Meetings sim ON m.meeting_id = sim.meeting_id JOIN Staff s ON sim.staff_id = s.staff_id ORDER BY m.meeting_id
SELECT m.meeting_id, m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id LEFT JOIN Staff s ON s.staff_id IN ( SELECT staff_id FROM Staff_in_Meetings WHERE meeting_id = m.meeting_id )
