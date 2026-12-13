CRICKET MANAGEMENT SYSTEM - SETUP

1. Install Python packages:
   python -m pip install pyodbc

2. Install Microsoft ODBC Driver 17 or 18 for SQL Server.

3. Open CricketMgtSystem_Proj_Fixed.sql in SQL Server Management Studio (SSMS).
   Run the FULL script. It creates/uses CricketMgtSystem_Proj, tables, sample data,
   stored procedures, functions and triggers.

4. Open db.py and check SERVER. It must exactly match the Server name shown in SSMS.
   Current configured value: RajaAhmad01\SQLEXPRESS

5. Run from this folder:
   python main.py

6. Sample login from the included SQL seed data:
   Username: user1
   Password: 123

Files:
- main.py: Tkinter application
- db.py: SQL Server connection
- screens.py: CRUD screen and field definitions
- validation.py: input validation
- CricketMgtSystem_Proj_Fixed.sql: corrected database script

IMPORTANT:
The SQL file is adjusted to use the table names expected by the application and
stored procedures (Users, Players, Teams, etc.). Make sure you run this corrected
SQL file in SSMS before starting the Python app.
