**# Hotel Reservation System

## Project Description

This project is a hotel reservation database management system. It was created using SQL and MariaDB.

It stores customer, room, reservation and payment details. The main purpose of this database is to keep hotel information organised and make it easier to manage reservations and payments.

## Database Structure

There are five main tables in this database:

- **customers** – Details of the customers, such as their names, email addresses and phone numbers.
- **room_types** – Details of the room types and prices of those types, such as Single, Double, Deluxe and Family.
- **rooms** – Details of the room numbers, room types and room status, for example whether a room is available.
- **reservations** – Details of the reservation of rooms by customers, including check-in dates, check-out dates and booking status.
- **payments** – Details of payments made by customers, including the amount, payment method and payment status.

Each table has its own purpose, but they are connected to each other. For example, a reservation is connected to a customer and a room. A payment is connected to a reservation.

## Entity Relationship Diagram

![Hotel Reservation ER Diagram](Hotel%20Reservation%20ER%20Diagram.png)

This diagram shows the relationship between the five tables of the database. It also shows how the tables are connected through primary keys and foreign keys.

The customers table is connected to reservations, rooms are also connected to reservations, room_types are connected to rooms, and reservations are connected to payments.

## SQL Features

The database and tables are created using SQL.

- Primary and foreign keys have been implemented to connect the tables.
- Unique and default values are included to keep the data organised.
- Sample data has been inserted into the database to test the system.
- Queries contain JOINs of the tables. They combine information from related tables. For example, reservation details can be displayed together with customer names and room numbers.
- GROUP BY and aggregate functions are used to organise and calculate data, such as the total payment amount for each payment status.
- Queries on each of the tables: customers, rooms, reservations and payments, have been implemented.

## How to Run

1. Install MariaDB and open a database management tool, like DBeaver.
2. Open the file named `hotel_reservation_queries.sql`.
3. Review the SQL script before executing it.
4. Execute the script using a MariaDB connection. This creates the database and tables and inserts the sample records.
5. Run the SELECT queries to view the results. These queries display customer details, room information, reservations and payment summaries.

**Important:** The SQL script contains DROP TABLE statements. Running it can delete existing tables and their data.

## Technologies Used

- SQL
- MariaDB
- DBeaver

## Project Files

- `hotel_reservation_queries.sql` – Contains SQL commands to create the database and tables as well as the queries.
- `Hotel Reservation ER Diagram.png` – Entity Relationship Diagram.
- `README.md` – Project documentation.
