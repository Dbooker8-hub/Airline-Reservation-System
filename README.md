Airline Reservation System
A comprehensive desktop application that simulates an airline reservation system (similar to Expedia). This project demonstrates advanced Object-Oriented Programming (OOP) principles, cloud database integration, and GUI development.

🚀 Features
* User Authentication: Secure registration and login with password recovery via security questions.

* Role-Based Access Control: Distinct interfaces and privileges for Customer and Admin users (utilizing Java Inheritance and Polymorphism).

* Customer Portal:

  * Search for flights by city, date, and time.

  * Book, view, and cancel reservations.

  * Conflict detection (prevents double-booking and overlapping flight times).

  * Real-time capacity tracking (prevents booking full flights).

* Admin Portal:

  * Full CRUD (Create, Read, Update, Delete) capabilities for flight schedules.

  * Ability to manage flight inventory and passenger counts.

* Data Persistence: User accounts and reservations are saved to a cloud-hosted database, ensuring data is retained across sessions.

🛠️ Technologies Used
* Language: Java

* GUI: JavaFX with Scene Builder (FXML)

* Database: Microsoft Azure (MySQL Flexible Server)

* Database Management Tool: DBeaver

* Database Connectivity: JDBC (Java Database Connectivity)

* Security: Azure Key Vault (for secure credential management)

🏗️ Architecture & OOP Concepts
* The application is built using a multi-class, layered architecture:

* VO (Value Object) Package: Contains the data models. Utilizes Abstraction (User abstract class), Inheritance (Admin and Customer extend User), and Encapsulation (private fields with getters/setters).

* DAOPackage (Data Access Object): Handles all database interactions (UserDao, FlightDao, BookingDao).

* bizlogic Package: Contains the core business rules (Facade, Bizlogic). Implements the Reservable interface for booking logic.

* org.example.group2_project: Contains the JavaFX Controllers (AdminController, CustomerDashboardController, etc.) and the main application entry point (Launcher.java).

⚠️ Note on the Live Database
This project was originally connected to a live Microsoft Azure MySQL Flexible Server. Because this was hosted on an Azure for Students subscription, the cloud database has been disabled now that the course has ended and credits have expired.

To run this project, you will need to provision your own local or cloud MySQL database (Instructions below).

⚙️ How to Run the Project
1. Set up the Database:

* Ensure you have a MySQL server running (either locally via XAMPP/MySQL Workbench, or a new cloud instance).

* Create a database named cis3270db.

* [Insert a note here if you have a SQL export file, e.g., "Run the schema.sql file found in the /database folder to create the necessary tables."]

2. Update the Connection Settings:

* Navigate to the DatabaseConnection.java file located in the DAOPackage.

* Important: The original code uses DefaultAzureCredentialBuilder to pull credentials from Azure Key Vault. To run this locally, you will need to replace the loadConfig() method with your own local database URL, username, and password.

  * Example local connection: jdbc:mysql://localhost:3306/cis3270db

3. Compile and Run:

* Run the Launcher.java file to start the JavaFX application.

👥 Contributors
This project was built using a Vertical Slice Architecture, where each team member was responsible for the full-stack development (Frontend GUI, Backend Logic, and Database Integration) of their assigned module.

* Dylan Booker – Flight Catalog, Management & Cloud Infrastructure

  * Provisioned and configured the Microsoft Azure MySQL server and database schema, populating the flight tables with initial data

  * Developed the Flight Search GUI (filtering by city, date, and time).

  * Built the Admin Flight Control Panel for full CRUD (Create, Read, Update, Delete) operations on flight schedules.

  * Implemented flight capacity tracking logic (FlightFullyBookedException) and seat availability UI indicators.

  * Created the FlightDao for parameterized JDBC queries and FlightService for business logic.

* Grace – Authentication, Security & Splash Module

  * Developed the Splash Screen, Main Menu, Login, and Registration GUIs.

  * Implemented the abstract User class and its Admin/Customer subclasses.

  * Built secure password recovery via security questions and the UserDao for authentication.

* Tavion Reddick – Reservation, Booking & Conflict Engine Module

  * Developed the Customer Itinerary Dashboard and Booking Confirmation flow.

  * Engineered the Schedule Conflict Detection Algorithm to prevent overlapping flight bookings.

  * Implemented atomic JDBC transactions (setAutoCommit(false), commit, rollback) to safely manage bookings and seat counts simultaneously.
