-- CRICKET MANAGEMENT SYSTEM
-- Complete SQL Server database script
-- Run this file in SQL Server Management Studio (SSMS).
-- It creates the database, tables, sample data, procedures, functions, and triggers.

CIF DB_ID(N'CricketMgtSystem_Proj') IS NULL
    CREATE DATABASE CricketMgtSystem_Proj;
GO 

Use CricketMgtSystem_Proj
Go

CREATE TABLE Users
(
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    [password] VARCHAR(50) NOT NULL,
    [role] VARCHAR(30) NOT NULL,
    email VARCHAR(100) UNIQUE
);
GO

CREATE TABLE Players
(
    player_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(20),
    age INT,
    [role] VARCHAR(50)
);
GO

CREATE TABLE Teams
(
    team_id INT IDENTITY(1,1) PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    coach_name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
GO

CREATE TABLE TeamPlayers
(
    team_player_id INT IDENTITY(1,1) PRIMARY KEY,
    team_id INT NOT NULL,
    player_id INT NOT NULL,
    jersey_number INT,
    FOREIGN KEY (team_id) REFERENCES Teams(team_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    UNIQUE (team_id, player_id)
);
GO

CREATE TABLE Matches
(
    match_id INT IDENTITY(1,1) PRIMARY KEY,
    team1_id INT NOT NULL,
    team2_id INT NOT NULL,
    venue VARCHAR(100),
    match_date DATE,
    [status] VARCHAR(30),
    toss_winner INT,
    FOREIGN KEY (team1_id) REFERENCES Teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES Teams(team_id),
    FOREIGN KEY (toss_winner) REFERENCES Teams(team_id)
);
GO

CREATE TABLE MatchScheduling
(
    schedule_id INT IDENTITY(1,1) PRIMARY KEY,
    match_id INT NOT NULL UNIQUE,
    team1_id INT NOT NULL,
    team2_id INT NOT NULL,
    match_date DATE,
    venue VARCHAR(100),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (team1_id) REFERENCES Teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES Teams(team_id)
);
GO

CREATE TABLE MatchResults
(
    result_id INT IDENTITY(1,1) PRIMARY KEY,
    match_id INT NOT NULL UNIQUE,
    winner_team_id INT,
    runs_scored INT,
    wickets INT,
    man_of_the_match INT,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (winner_team_id) REFERENCES Teams(team_id),
    FOREIGN KEY (man_of_the_match) REFERENCES Players(player_id)
);
GO

CREATE TABLE MatchPlayerPerformance
(
    performance_id INT IDENTITY(1,1) PRIMARY KEY,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
    runs INT DEFAULT 0,
    wickets INT DEFAULT 0,
    catches INT DEFAULT 0,
    overs DECIMAL(5,2) DEFAULT 0,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    UNIQUE (match_id, player_id)
);
GO

CREATE TABLE PlayerStats
(
    player_stat_id INT IDENTITY(1,1) PRIMARY KEY,
    player_id INT NOT NULL,
    match_id INT NOT NULL,
    runs INT DEFAULT 0,
    wickets INT DEFAULT 0,
    catches INT DEFAULT 0,
    overs DECIMAL(5,2) DEFAULT 0,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    UNIQUE (player_id, match_id)
);
GO

CREATE TABLE Reports
(
    report_id INT IDENTITY(1,1) PRIMARY KEY,
    report_type VARCHAR(50),
    generated_date DATE,
    team_performance VARCHAR(MAX),
    match_history VARCHAR(MAX)
);
GO

/* =========================================================
   INSERT 20 USERS
   ========================================================= */
INSERT INTO Users (username, [password], [role], email)
VALUES
('user1','123','Admin','user1@gmail.com'),
('user2','123','Admin','user2@gmail.com'),
('user3','123','Manager','user3@gmail.com'),
('user4','123','Manager','user4@gmail.com'),
('user5','123','Coach','user5@gmail.com'),
('user6','123','Coach','user6@gmail.com'),
('user7','123','Coach','user7@gmail.com'),
('user8','123','Scorer','user8@gmail.com'),
('user9','123','Scorer','user9@gmail.com'),
('user10','123','User','user10@gmail.com'),
('user11','123','User','user11@gmail.com'),
('user12','123','User','user12@gmail.com'),
('user13','123','User','user13@gmail.com'),
('user14','123','User','user14@gmail.com'),
('user15','123','User','user15@gmail.com'),
('user16','123','Coach','user16@gmail.com'),
('user17','123','Coach','user17@gmail.com'),
('user18','123','Scorer','user18@gmail.com'),
('user19','123','Manager','user19@gmail.com'),
('user20','123','Admin','user20@gmail.com');
GO

/* =========================================================
   INSERT 20 PLAYERS
   ========================================================= */
INSERT INTO Players
(first_name, last_name, email, phone_number, age, [role])
VALUES
('Ali','Khan','ali@gmail.com','03000000001',25,'Batsman'),
('Ahmed','Raza','ahmed@gmail.com','03000000002',27,'Bowler'),
('Usman','Ali','usman@gmail.com','03000000003',24,'All Rounder'),
('Hamza','Khan','hamza@gmail.com','03000000004',26,'Batsman'),
('Bilal','Ahmed','bilal@gmail.com','03000000005',29,'Bowler'),
('Hassan','Raza','hassan@gmail.com','03000000006',23,'Batsman'),
('Omar','Khan','omar@gmail.com','03000000007',28,'Bowler'),
('Saad','Ali','saad@gmail.com','03000000008',25,'All Rounder'),
('Talha','Raza','talha@gmail.com','03000000009',30,'Batsman'),
('Zain','Khan','zain@gmail.com','03000000010',22,'Bowler'),
('Arslan','Ali','arslan@gmail.com','03000000011',27,'Batsman'),
('Danish','Khan','danish@gmail.com','03000000012',26,'Bowler'),
('Fahad','Raza','fahad@gmail.com','03000000013',24,'All Rounder'),
('Usama','Khan','usama@gmail.com','03000000014',29,'Batsman'),
('Ahsan','Ali','ahsan@gmail.com','03000000015',25,'Bowler'),
('Rehan','Khan','rehan@gmail.com','03000000016',23,'Batsman'),
('Shahzaib','Raza','shahzaib@gmail.com','03000000017',28,'Bowler'),
('Waqas','Ali','waqas@gmail.com','03000000018',31,'All Rounder'),
('Imran','Khan','imran@gmail.com','03000000019',27,'Batsman'),
('Kamran','Raza','kamran@gmail.com','03000000020',30,'Bowler');
GO

/* =========================================================
   INSERT 20 TEAMS
   Each team is connected with one user.
   ========================================================= */
INSERT INTO Teams
(team_name, coach_name, city, country, user_id)
VALUES
('Lahore Tigers','Coach Ali','Lahore','Pakistan',1),
('Karachi Stars','Coach Ahmed','Karachi','Pakistan',2),
('Islamabad Eagles','Coach Usman','Islamabad','Pakistan',3),
('Peshawar Kings','Coach Hamza','Peshawar','Pakistan',4),
('Multan Lions','Coach Bilal','Multan','Pakistan',5),
('Quetta Warriors','Coach Hassan','Quetta','Pakistan',6),
('Rawalpindi Stars','Coach Omar','Rawalpindi','Pakistan',7),
('Faisalabad Tigers','Coach Saad','Faisalabad','Pakistan',8),
('Sialkot Eagles','Coach Talha','Sialkot','Pakistan',9),
('Hyderabad Kings','Coach Zain','Hyderabad','Pakistan',10),
('Gujranwala Lions','Coach Arslan','Gujranwala','Pakistan',11),
('Bahawalpur Stars','Coach Danish','Bahawalpur','Pakistan',12),
('Sargodha Eagles','Coach Fahad','Sargodha','Pakistan',13),
('Abbottabad Kings','Coach Usama','Abbottabad','Pakistan',14),
('Sukkur Tigers','Coach Ahsan','Sukkur','Pakistan',15),
('Mardan Lions','Coach Rehan','Mardan','Pakistan',16),
('Jhelum Stars','Coach Shahzaib','Jhelum','Pakistan',17),
('Gujrat Eagles','Coach Waqas','Gujrat','Pakistan',18),
('Kasur Kings','Coach Imran','Kasur','Pakistan',19),
('Sahiwal Tigers','Coach Kamran','Sahiwal','Pakistan',20);
GO

/* =========================================================
   INSERT 20 TEAM-PLAYER RELATION RECORDS
   ========================================================= */
INSERT INTO TeamPlayers (team_id, player_id, jersey_number)
VALUES
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,4),
(5,5,5),
(6,6,6),
(7,7,7),
(8,8,8),
(9,9,9),
(10,10,10),
(11,11,11),
(12,12,12),
(13,13,13),
(14,14,14),
(15,15,15),
(16,16,16),
(17,17,17),
(18,18,18),
(19,19,19),
(20,20,20);
GO

/* =========================================================
   INSERT 20 MATCHES
   ========================================================= */
INSERT INTO Matches
(team1_id, team2_id, venue, match_date, [status], toss_winner)
VALUES
(1,2,'Lahore Stadium','2026-01-01','Completed',1),
(3,4,'Islamabad Stadium','2026-01-02','Completed',3),
(5,6,'Multan Stadium','2026-01-03','Completed',6),
(7,8,'Rawalpindi Stadium','2026-01-04','Completed',7),
(9,10,'Sialkot Stadium','2026-01-05','Completed',10),
(11,12,'Gujranwala Stadium','2026-01-06','Completed',11),
(13,14,'Sargodha Stadium','2026-01-07','Completed',14),
(15,16,'Sukkur Stadium','2026-01-08','Completed',15),
(17,18,'Jhelum Stadium','2026-01-09','Completed',18),
(19,20,'Kasur Stadium','2026-01-10','Completed',19),
(1,3,'Lahore Stadium','2026-01-11','Completed',3),
(2,4,'Karachi Stadium','2026-01-12','Completed',2),
(5,7,'Multan Stadium','2026-01-13','Completed',5),
(6,8,'Quetta Stadium','2026-01-14','Completed',8),
(9,11,'Sialkot Stadium','2026-01-15','Completed',9),
(10,12,'Hyderabad Stadium','2026-01-16','Completed',12),
(13,15,'Sargodha Stadium','2026-01-17','Completed',13),
(14,16,'Abbottabad Stadium','2026-01-18','Completed',16),
(17,19,'Jhelum Stadium','2026-01-19','Completed',17),
(18,20,'Gujrat Stadium','2026-01-20','Completed',20);
GO

/* =========================================================
   INSERT 20 MATCH SCHEDULES
   ========================================================= */
INSERT INTO MatchScheduling
(match_id, team1_id, team2_id, match_date, venue)
VALUES
(1,1,2,'2026-01-01','Lahore Stadium'),
(2,3,4,'2026-01-02','Islamabad Stadium'),
(3,5,6,'2026-01-03','Multan Stadium'),
(4,7,8,'2026-01-04','Rawalpindi Stadium'),
(5,9,10,'2026-01-05','Sialkot Stadium'),
(6,11,12,'2026-01-06','Gujranwala Stadium'),
(7,13,14,'2026-01-07','Sargodha Stadium'),
(8,15,16,'2026-01-08','Sukkur Stadium'),
(9,17,18,'2026-01-09','Jhelum Stadium'),
(10,19,20,'2026-01-10','Kasur Stadium'),
(11,1,3,'2026-01-11','Lahore Stadium'),
(12,2,4,'2026-01-12','Karachi Stadium'),
(13,5,7,'2026-01-13','Multan Stadium'),
(14,6,8,'2026-01-14','Quetta Stadium'),
(15,9,11,'2026-01-15','Sialkot Stadium'),
(16,10,12,'2026-01-16','Hyderabad Stadium'),
(17,13,15,'2026-01-17','Sargodha Stadium'),
(18,14,16,'2026-01-18','Abbottabad Stadium'),
(19,17,19,'2026-01-19','Jhelum Stadium'),
(20,18,20,'2026-01-20','Gujrat Stadium');
GO

/* =========================================================
   INSERT 20 MATCH RESULTS
   ========================================================= */
INSERT INTO MatchResults
(match_id, winner_team_id, runs_scored, wickets, man_of_the_match)
VALUES
(1,1,180,5,1),
(2,3,170,4,3),
(3,6,165,6,6),
(4,7,190,3,7),
(5,10,175,5,10),
(6,11,185,4,11),
(7,14,160,6,14),
(8,15,172,5,15),
(9,18,188,3,18),
(10,19,168,7,19),
(11,3,195,4,3),
(12,2,178,5,2),
(13,5,182,6,5),
(14,8,176,4,8),
(15,9,169,7,9),
(16,12,181,5,12),
(17,13,187,4,13),
(18,16,173,6,16),
(19,17,179,5,17),
(20,20,186,4,20);
GO

/* =========================================================
   INSERT 20 PLAYER PERFORMANCE RECORDS
   ========================================================= */
INSERT INTO MatchPlayerPerformance
(match_id, player_id, runs, wickets, catches, overs)
VALUES
(1,1,80,0,1,0),
(2,3,45,2,1,4),
(3,6,60,2,1,5),
(4,7,75,0,2,0),
(5,10,55,2,1,4),
(6,11,70,1,2,3),
(7,14,40,3,1,8),
(8,15,65,1,2,6),
(9,18,78,0,2,0),
(10,19,52,2,1,5),
(11,3,88,0,2,0),
(12,2,72,1,1,2),
(13,5,66,2,2,6),
(14,8,58,2,1,7),
(15,9,73,0,3,0),
(16,12,61,2,1,5),
(17,13,82,0,2,0),
(18,16,47,3,1,8),
(19,17,69,1,2,4),
(20,20,77,0,2,0);
GO

/* =========================================================
   INSERT 20 PLAYER STATS
   ========================================================= */
INSERT INTO PlayerStats
(player_id, match_id, runs, wickets, catches, overs)
VALUES
(1,1,80,0,1,0),
(3,2,45,2,1,4),
(6,3,60,2,1,5),
(7,4,75,0,2,0),
(10,5,55,2,1,4),
(11,6,70,1,2,3),
(14,7,40,3,1,8),
(15,8,65,1,2,6),
(18,9,78,0,2,0),
(19,10,52,2,1,5),
(3,11,88,0,2,0),
(2,12,72,1,1,2),
(5,13,66,2,2,6),
(8,14,58,2,1,7),
(9,15,73,0,3,0),
(12,16,61,2,1,5),
(13,17,82,0,2,0),
(16,18,47,3,1,8),
(17,19,69,1,2,4),
(20,20,77,0,2,0);
GO

/* =========================================================
   INSERT 20 REPORTS
   ========================================================= */
INSERT INTO Reports
(report_type, generated_date, team_performance, match_history)
VALUES
('Match Report','2026-01-01','Lahore Tigers won','Lahore Tigers vs Karachi Stars'),
('Match Report','2026-01-02','Islamabad Eagles won','Islamabad Eagles vs Peshawar Kings'),
('Match Report','2026-01-03','Quetta Warriors won','Multan Lions vs Quetta Warriors'),
('Match Report','2026-01-04','Rawalpindi Stars won','Rawalpindi Stars vs Faisalabad Tigers'),
('Match Report','2026-01-05','Hyderabad Kings won','Sialkot Eagles vs Hyderabad Kings'),
('Match Report','2026-01-06','Gujranwala Lions won','Gujranwala Lions vs Bahawalpur Stars'),
('Match Report','2026-01-07','Abbottabad Kings won','Sargodha Eagles vs Abbottabad Kings'),
('Match Report','2026-01-08','Sukkur Tigers won','Sukkur Tigers vs Mardan Lions'),
('Match Report','2026-01-09','Gujrat Eagles won','Jhelum Stars vs Gujrat Eagles'),
('Match Report','2026-01-10','Kasur Kings won','Kasur Kings vs Sahiwal Tigers'),
('Match Report','2026-01-11','Islamabad Eagles won','Lahore Tigers vs Islamabad Eagles'),
('Match Report','2026-01-12','Karachi Stars won','Karachi Stars vs Peshawar Kings'),
('Match Report','2026-01-13','Multan Lions won','Multan Lions vs Rawalpindi Stars'),
('Match Report','2026-01-14','Faisalabad Tigers won','Quetta Warriors vs Faisalabad Tigers'),
('Match Report','2026-01-15','Sialkot Eagles won','Sialkot Eagles vs Gujranwala Lions'),
('Match Report','2026-01-16','Bahawalpur Stars won','Hyderabad Kings vs Bahawalpur Stars'),
('Match Report','2026-01-17','Sargodha Eagles won','Sargodha Eagles vs Sukkur Tigers'),
('Match Report','2026-01-18','Mardan Lions won','Abbottabad Kings vs Mardan Lions'),
('Match Report','2026-01-19','Jhelum Stars won','Jhelum Stars vs Kasur Kings'),
('Match Report','2026-01-20','Sahiwal Tigers won','Gujrat Eagles vs Sahiwal Tigers');
GO

/* =========================================================
   CHECK: Every table should contain 20 records
   ========================================================= */
SELECT 'Users' AS TableName, COUNT(*) AS TotalRecords FROM Users
UNION ALL
SELECT 'Players', COUNT(*) FROM Players
UNION ALL
SELECT 'Teams', COUNT(*) FROM Teams
UNION ALL
SELECT 'TeamPlayers', COUNT(*) FROM TeamPlayers
UNION ALL
SELECT 'Matches', COUNT(*) FROM Matches
UNION ALL
SELECT 'MatchScheduling', COUNT(*) FROM MatchScheduling
UNION ALL
SELECT 'MatchResults', COUNT(*) FROM MatchResults
UNION ALL
SELECT 'MatchPlayerPerformance', COUNT(*) FROM MatchPlayerPerformance
UNION ALL
SELECT 'PlayerStats', COUNT(*) FROM PlayerStats
UNION ALL
SELECT 'Reports', COUNT(*) FROM Reports;
GO

/* =========================================================
   OPTIONAL: DISPLAY ALL TABLE DATA
   ========================================================= */
SELECT * FROM Users;
SELECT * FROM Players;
SELECT * FROM Teams;
SELECT * FROM TeamPlayers;
SELECT * FROM Matches;
SELECT * FROM MatchScheduling;
SELECT * FROM MatchResults;
SELECT * FROM MatchPlayerPerformance;
SELECT * FROM PlayerStats;
SELECT * FROM Reports;
GO


-- Cricket Management System: procedures, functions aur triggers
-- Pehle tables wali script chalayein, phir ye file (SSMS mein F5).
USE CricketMgtSystem_Proj;
GO

/* ===== App wale Insert procedures (10) ===== */
CREATE OR ALTER PROCEDURE sp_InsertUser
    @username VARCHAR(50),
    @password VARCHAR(50),
    @role VARCHAR(30),
    @email VARCHAR(100) = NULL
AS
BEGIN
    INSERT INTO Users ([username], [password], [role], [email])
    VALUES (@username, @password, @role, @email);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertPlayer
    @first_name VARCHAR(50),
    @last_name VARCHAR(50),
    @email VARCHAR(100) = NULL,
    @phone_number VARCHAR(20) = NULL,
    @age INT = NULL,
    @role VARCHAR(50) = NULL
AS
BEGIN
    INSERT INTO Players ([first_name], [last_name], [email], [phone_number], [age], [role])
    VALUES (@first_name, @last_name, @email, @phone_number, @age, @role);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertTeam
    @team_name VARCHAR(100),
    @coach_name VARCHAR(100) = NULL,
    @city VARCHAR(50) = NULL,
    @country VARCHAR(50) = NULL,
    @user_id INT = NULL
AS
BEGIN
    INSERT INTO Teams ([team_name], [coach_name], [city], [country], [user_id])
    VALUES (@team_name, @coach_name, @city, @country, @user_id);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertTeamPlayer
    @team_id INT,
    @player_id INT,
    @jersey_number INT = NULL
AS
BEGIN
    INSERT INTO TeamPlayers ([team_id], [player_id], [jersey_number])
    VALUES (@team_id, @player_id, @jersey_number);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertMatch
    @team1_id INT,
    @team2_id INT,
    @venue VARCHAR(100) = NULL,
    @match_date DATE = NULL,
    @status VARCHAR(30) = NULL,
    @toss_winner INT = NULL
AS
BEGIN
    INSERT INTO Matches ([team1_id], [team2_id], [venue], [match_date], [status], [toss_winner])
    VALUES (@team1_id, @team2_id, @venue, @match_date, @status, @toss_winner);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertMatchSchedule
    @match_id INT,
    @team1_id INT,
    @team2_id INT,
    @match_date DATE = NULL,
    @venue VARCHAR(100) = NULL
AS
BEGIN
    INSERT INTO MatchScheduling ([match_id], [team1_id], [team2_id], [match_date], [venue])
    VALUES (@match_id, @team1_id, @team2_id, @match_date, @venue);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertMatchResult
    @match_id INT,
    @winner_team_id INT = NULL,
    @runs_scored INT = NULL,
    @wickets INT = NULL,
    @man_of_the_match INT = NULL
AS
BEGIN
    INSERT INTO MatchResults ([match_id], [winner_team_id], [runs_scored], [wickets], [man_of_the_match])
    VALUES (@match_id, @winner_team_id, @runs_scored, @wickets, @man_of_the_match);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertPerformance
    @match_id INT,
    @player_id INT,
    @runs INT = NULL,
    @wickets INT = NULL,
    @catches INT = NULL,
    @overs DECIMAL(5,2) = NULL
AS
BEGIN
    INSERT INTO MatchPlayerPerformance ([match_id], [player_id], [runs], [wickets], [catches], [overs])
    VALUES (@match_id, @player_id, @runs, @wickets, @catches, @overs);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertPlayerStat
    @player_id INT,
    @match_id INT,
    @runs INT = NULL,
    @wickets INT = NULL,
    @catches INT = NULL,
    @overs DECIMAL(5,2) = NULL
AS
BEGIN
    INSERT INTO PlayerStats ([player_id], [match_id], [runs], [wickets], [catches], [overs])
    VALUES (@player_id, @match_id, @runs, @wickets, @catches, @overs);
END;
GO

CREATE OR ALTER PROCEDURE sp_InsertReport
    @report_type VARCHAR(50),
    @generated_date DATE,
    @team_performance VARCHAR(MAX) = NULL,
    @match_history VARCHAR(MAX) = NULL
AS
BEGIN
    INSERT INTO Reports ([report_type], [generated_date], [team_performance], [match_history])
    VALUES (@report_type, @generated_date, @team_performance, @match_history);
END;
GO

/* ===== Naye columns (PDF wale procedures/functions ke liye) ===== */
IF COL_LENGTH('dbo.Players', 'is_active') IS NULL
    ALTER TABLE dbo.Players ADD is_active BIT NOT NULL DEFAULT 1;
GO
IF COL_LENGTH('dbo.MatchPlayerPerformance', 'balls_faced') IS NULL
    ALTER TABLE dbo.MatchPlayerPerformance ADD balls_faced INT NOT NULL DEFAULT 0;
GO
IF COL_LENGTH('dbo.MatchPlayerPerformance', 'runs_conceded') IS NULL
    ALTER TABLE dbo.MatchPlayerPerformance ADD runs_conceded INT NOT NULL DEFAULT 0;
GO

/* =================== PROCEDURES (12) =================== */

-- 1) Team add
CREATE OR ALTER PROCEDURE usp_AddTeam
    @team_name VARCHAR(100), @coach_name VARCHAR(100) = NULL,
    @city VARCHAR(50) = NULL, @country VARCHAR(50) = NULL, @user_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NULLIF(LTRIM(RTRIM(@team_name)), '') IS NULL
        THROW 51001, 'Team name is required.', 1;
    IF EXISTS (SELECT 1 FROM Teams WHERE team_name = @team_name)
        THROW 51002, 'A team with this name already exists.', 1;

    INSERT INTO Teams (team_name, coach_name, city, country, user_id)
    VALUES (@team_name, @coach_name, @city, @country, @user_id);
    SELECT SCOPE_IDENTITY() AS NewTeamID;
END;
GO

-- 2) Team update
CREATE OR ALTER PROCEDURE usp_UpdateTeam
    @team_id INT, @team_name VARCHAR(100), @coach_name VARCHAR(100) = NULL,
    @city VARCHAR(50) = NULL, @country VARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM Teams WHERE team_id = @team_id)
        THROW 51003, 'Team does not exist.', 1;
    IF NULLIF(LTRIM(RTRIM(@team_name)), '') IS NULL
        THROW 51001, 'Team name is required.', 1;
    IF EXISTS (SELECT 1 FROM Teams WHERE team_name = @team_name AND team_id <> @team_id)
        THROW 51002, 'Another team already uses this name.', 1;

    UPDATE Teams
    SET team_name = @team_name, coach_name = @coach_name, city = @city, country = @country
    WHERE team_id = @team_id;
END;
GO

-- 3) Player add (team ke sath)
CREATE OR ALTER PROCEDURE usp_AddPlayer
    @team_id INT, @first_name VARCHAR(50), @last_name VARCHAR(50), @email VARCHAR(100),
    @role VARCHAR(50), @phone_number VARCHAR(20) = NULL, @age INT = NULL, @jersey_number INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    IF NOT EXISTS (SELECT 1 FROM Teams WHERE team_id = @team_id)
        THROW 51003, 'Team does not exist.', 1;
    IF @role NOT IN ('Batsman', 'Bowler', 'All Rounder', 'Wicket Keeper')
        THROW 51004, 'Invalid player role.', 1;

    BEGIN TRANSACTION;
    INSERT INTO Players (first_name, last_name, email, phone_number, age, [role])
    VALUES (@first_name, @last_name, @email, @phone_number, @age, @role);

    DECLARE @player_id INT = SCOPE_IDENTITY();
    INSERT INTO TeamPlayers (team_id, player_id, jersey_number)
    VALUES (@team_id, @player_id, @jersey_number);
    COMMIT;
    SELECT @player_id AS NewPlayerID;
END;
GO

-- 4) Player update
CREATE OR ALTER PROCEDURE usp_UpdatePlayer
    @player_id INT, @first_name VARCHAR(50), @last_name VARCHAR(50),
    @role VARCHAR(50), @is_active BIT = 1
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM Players WHERE player_id = @player_id)
        THROW 51005, 'Player does not exist.', 1;
    IF @role NOT IN ('Batsman', 'Bowler', 'All Rounder', 'Wicket Keeper')
        THROW 51004, 'Invalid player role.', 1;

    UPDATE Players
    SET first_name = @first_name, last_name = @last_name, [role] = @role, is_active = @is_active
    WHERE player_id = @player_id;
END;
GO

-- 5) Player delete (sirf jab us ka koi record na ho)
CREATE OR ALTER PROCEDURE usp_DeletePlayer
    @player_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    IF NOT EXISTS (SELECT 1 FROM Players WHERE player_id = @player_id)
        THROW 51005, 'Player does not exist.', 1;
    IF EXISTS (SELECT 1 FROM MatchPlayerPerformance WHERE player_id = @player_id)
       OR EXISTS (SELECT 1 FROM PlayerStats WHERE player_id = @player_id)
       OR EXISTS (SELECT 1 FROM MatchResults WHERE man_of_the_match = @player_id)
        THROW 51006, 'Player has match records. Deactivate the player instead.', 1;

    BEGIN TRANSACTION;
    DELETE FROM TeamPlayers WHERE player_id = @player_id;
    DELETE FROM Players WHERE player_id = @player_id;
    COMMIT;
END;
GO

-- 6) Match schedule
CREATE OR ALTER PROCEDURE usp_ScheduleMatch
    @team1_id INT, @team2_id INT, @match_date DATE, @venue VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    IF @team1_id = @team2_id
        THROW 51007, 'A team cannot play against itself.', 1;
    IF @match_date IS NULL OR NULLIF(LTRIM(RTRIM(@venue)), '') IS NULL
        THROW 51008, 'Match date and venue are required.', 1;

    BEGIN TRANSACTION;
    INSERT INTO Matches (team1_id, team2_id, venue, match_date, [status])
    VALUES (@team1_id, @team2_id, @venue, @match_date, 'Scheduled');

    DECLARE @match_id INT = SCOPE_IDENTITY();
    INSERT INTO MatchScheduling (match_id, team1_id, team2_id, match_date, venue)
    VALUES (@match_id, @team1_id, @team2_id, @match_date, @venue);
    COMMIT;
    SELECT @match_id AS NewMatchID;
END;
GO

-- 7) Player ki match performance save ya update
CREATE OR ALTER PROCEDURE usp_SavePlayerMatchStats
    @match_id INT, @player_id INT, @runs INT, @balls_faced INT, @wickets INT,
    @overs DECIMAL(5,2), @runs_conceded INT, @catches INT = 0
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM Matches WHERE match_id = @match_id)
        THROW 51009, 'Match does not exist.', 1;
    IF EXISTS (SELECT 1 FROM Matches WHERE match_id = @match_id AND [status] IN ('Completed', 'Cancelled'))
        THROW 51010, 'Stats cannot be changed for a completed or cancelled match.', 1;
    IF NOT EXISTS (SELECT 1 FROM Players WHERE player_id = @player_id AND is_active = 1)
        THROW 51005, 'Active player does not exist.', 1;
    IF @runs < 0 OR @balls_faced < 0 OR @overs < 0 OR @runs_conceded < 0 OR @catches < 0
       OR @wickets NOT BETWEEN 0 AND 10
        THROW 51011, 'Values cannot be negative; wickets must be 0 to 10.', 1;

    IF EXISTS (SELECT 1 FROM MatchPlayerPerformance WHERE match_id = @match_id AND player_id = @player_id)
        UPDATE MatchPlayerPerformance
        SET runs = @runs, balls_faced = @balls_faced, wickets = @wickets,
            overs = @overs, runs_conceded = @runs_conceded, catches = @catches
        WHERE match_id = @match_id AND player_id = @player_id;
    ELSE
        INSERT INTO MatchPlayerPerformance
            (match_id, player_id, runs, balls_faced, wickets, overs, runs_conceded, catches)
        VALUES
            (@match_id, @player_id, @runs, @balls_faced, @wickets, @overs, @runs_conceded, @catches);
END;
GO

-- 8) Match complete karna aur result save karna
CREATE OR ALTER PROCEDURE usp_CompleteMatch
    @match_id INT, @winner_team_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM Matches WHERE match_id = @match_id)
        THROW 51009, 'Match does not exist.', 1;
    IF EXISTS (SELECT 1 FROM Matches WHERE match_id = @match_id AND [status] IN ('Completed', 'Cancelled'))
        THROW 51012, 'Match is already completed or cancelled.', 1;

    INSERT INTO MatchResults (match_id, winner_team_id) VALUES (@match_id, @winner_team_id);
END;
GO

-- 9) Team ke active players
CREATE OR ALTER PROCEDURE usp_GetPlayersByTeam
    @team_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT p.player_id, p.first_name, p.last_name, p.[role], t.jersey_number
    FROM TeamPlayers t
    JOIN Players p ON p.player_id = t.player_id
    WHERE t.team_id = @team_id AND p.is_active = 1
    ORDER BY p.first_name;
END;
GO

-- 10) Team ke saare matches
CREATE OR ALTER PROCEDURE usp_GetTeamMatches
    @team_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT m.match_id, m.match_date, m.venue, m.[status],
           a.team_name AS team1, b.team_name AS team2, w.team_name AS winner
    FROM Matches m
    JOIN Teams a ON a.team_id = m.team1_id
    JOIN Teams b ON b.team_id = m.team2_id
    LEFT JOIN MatchResults r ON r.match_id = m.match_id
    LEFT JOIN Teams w ON w.team_id = r.winner_team_id
    WHERE m.team1_id = @team_id OR m.team2_id = @team_id
    ORDER BY m.match_date DESC;
END;
GO

-- 11) Player deactivate
CREATE OR ALTER PROCEDURE usp_DeactivatePlayer
    @player_id INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM Players WHERE player_id = @player_id)
        THROW 51005, 'Player does not exist.', 1;
    UPDATE Players SET is_active = 0 WHERE player_id = @player_id;
END;
GO

-- 12) Scheduled match delete
CREATE OR ALTER PROCEDURE usp_DeleteScheduledMatch
    @match_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    IF NOT EXISTS (SELECT 1 FROM Matches WHERE match_id = @match_id AND [status] = 'Scheduled')
        THROW 51013, 'Only an existing scheduled match can be deleted.', 1;
    IF EXISTS (SELECT 1 FROM MatchPlayerPerformance WHERE match_id = @match_id)
       OR EXISTS (SELECT 1 FROM PlayerStats WHERE match_id = @match_id)
       OR EXISTS (SELECT 1 FROM MatchResults WHERE match_id = @match_id)
        THROW 51014, 'Match has records and cannot be deleted.', 1;

    BEGIN TRANSACTION;
    DELETE FROM MatchScheduling WHERE match_id = @match_id;
    DELETE FROM Matches WHERE match_id = @match_id;
    COMMIT;
END;
GO

/* =================== FUNCTIONS (12) =================== */

-- Scalar 1) Strike rate
CREATE OR ALTER FUNCTION fn_BattingStrikeRate (@player_id INT, @match_id INT)
RETURNS DECIMAL(8,2)
AS
BEGIN
    RETURN (SELECT CAST(runs * 100.0 / NULLIF(balls_faced, 0) AS DECIMAL(8,2))
            FROM dbo.MatchPlayerPerformance
            WHERE player_id = @player_id AND match_id = @match_id);
END;
GO

-- Scalar 2) Economy (4.3 overs = 4 over aur 3 balls)
CREATE OR ALTER FUNCTION fn_BowlingEconomy (@player_id INT, @match_id INT)
RETURNS DECIMAL(8,2)
AS
BEGIN
    RETURN (SELECT CAST(runs_conceded /
                   NULLIF(FLOOR(overs) + (overs - FLOOR(overs)) * 10 / 6, 0) AS DECIMAL(8,2))
            FROM dbo.MatchPlayerPerformance
            WHERE player_id = @player_id AND match_id = @match_id);
END;
GO

-- Scalar 3) Total runs
CREATE OR ALTER FUNCTION fn_PlayerTotalRuns (@player_id INT)
RETURNS INT
AS
BEGIN
    RETURN (SELECT COALESCE(SUM(runs), 0) FROM dbo.MatchPlayerPerformance WHERE player_id = @player_id);
END;
GO

-- Scalar 4) Total wickets
CREATE OR ALTER FUNCTION fn_PlayerTotalWickets (@player_id INT)
RETURNS INT
AS
BEGIN
    RETURN (SELECT COALESCE(SUM(wickets), 0) FROM dbo.MatchPlayerPerformance WHERE player_id = @player_id);
END;
GO

-- Inline 5) Team ke players
CREATE OR ALTER FUNCTION fn_PlayersByTeam (@team_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT p.player_id, p.first_name, p.last_name, p.[role], p.is_active, t.team_name
    FROM dbo.TeamPlayers tp
    JOIN dbo.Players p ON p.player_id = tp.player_id
    JOIN dbo.Teams t ON t.team_id = tp.team_id
    WHERE tp.team_id = @team_id
);
GO

-- Inline 6) Team ke matches
CREATE OR ALTER FUNCTION fn_MatchesByTeam (@team_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT m.match_id, m.match_date, m.venue, m.[status],
           a.team_name AS team1, b.team_name AS team2, w.team_name AS winner
    FROM dbo.Matches m
    JOIN dbo.Teams a ON a.team_id = m.team1_id
    JOIN dbo.Teams b ON b.team_id = m.team2_id
    LEFT JOIN dbo.MatchResults r ON r.match_id = m.match_id
    LEFT JOIN dbo.Teams w ON w.team_id = r.winner_team_id
    WHERE m.team1_id = @team_id OR m.team2_id = @team_id
);
GO

-- Inline 7) Match scorecard
CREATE OR ALTER FUNCTION fn_MatchScorecard (@match_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT p.player_id, p.first_name, p.last_name, s.runs, s.balls_faced,
           s.wickets, s.overs, s.runs_conceded, s.catches
    FROM dbo.MatchPlayerPerformance s
    JOIN dbo.Players p ON p.player_id = s.player_id
    WHERE s.match_id = @match_id
);
GO

-- Inline 8) Team ke players ke totals
CREATE OR ALTER FUNCTION fn_TeamPlayerTotals (@team_id INT)
RETURNS TABLE
AS
RETURN
(
    SELECT p.player_id, p.first_name, p.last_name,
           COALESCE(SUM(s.runs), 0) AS total_runs,
           COALESCE(SUM(s.wickets), 0) AS total_wickets,
           COUNT(s.match_id) AS matches_with_stats
    FROM dbo.TeamPlayers tp
    JOIN dbo.Players p ON p.player_id = tp.player_id
    LEFT JOIN dbo.MatchPlayerPerformance s ON s.player_id = p.player_id
    WHERE tp.team_id = @team_id
    GROUP BY p.player_id, p.first_name, p.last_name
);
GO

-- Multi-statement 9) Player career summary
CREATE OR ALTER FUNCTION fn_PlayerCareerSummary (@player_id INT)
RETURNS @summary TABLE
(
    player_id INT, player_name VARCHAR(101), matches_with_stats INT,
    total_runs INT, total_wickets INT, total_catches INT, average_runs DECIMAL(8,2)
)
AS
BEGIN
    INSERT INTO @summary
    SELECT p.player_id, CONCAT(p.first_name, ' ', p.last_name), COUNT(s.match_id),
           COALESCE(SUM(s.runs), 0), COALESCE(SUM(s.wickets), 0), COALESCE(SUM(s.catches), 0),
           COALESCE(AVG(CAST(s.runs AS DECIMAL(10,2))), 0)
    FROM dbo.Players p
    LEFT JOIN dbo.MatchPlayerPerformance s ON s.player_id = p.player_id
    WHERE p.player_id = @player_id
    GROUP BY p.player_id, p.first_name, p.last_name;
    RETURN;
END;
GO

-- Multi-statement 10) Points table (jeet = 2, tie = 1)
CREATE OR ALTER FUNCTION fn_TeamStandings ()
RETURNS @standings TABLE
(
    team_id INT, team_name VARCHAR(100), played INT, won INT, tied INT, lost INT, points INT
)
AS
BEGIN
    INSERT INTO @standings (team_id, team_name, played, won, tied, lost)
    SELECT t.team_id, t.team_name, COUNT(m.match_id),
           SUM(CASE WHEN r.winner_team_id = t.team_id THEN 1 ELSE 0 END),
           SUM(CASE WHEN m.match_id IS NOT NULL AND r.winner_team_id IS NULL THEN 1 ELSE 0 END),
           SUM(CASE WHEN r.winner_team_id <> t.team_id THEN 1 ELSE 0 END)
    FROM dbo.Teams t
    LEFT JOIN dbo.Matches m
           ON (m.team1_id = t.team_id OR m.team2_id = t.team_id) AND m.[status] = 'Completed'
    LEFT JOIN dbo.MatchResults r ON r.match_id = m.match_id
    GROUP BY t.team_id, t.team_name;

    UPDATE @standings SET points = won * 2 + tied;
    RETURN;
END;
GO

-- Multi-statement 11) Top run scorers
CREATE OR ALTER FUNCTION fn_TopRunScorers (@top_n INT)
RETURNS @top TABLE (rank_no INT, player_id INT, player_name VARCHAR(101), total_runs INT)
AS
BEGIN
    IF @top_n IS NULL OR @top_n <= 0 RETURN;

    INSERT INTO @top
    SELECT TOP (@top_n)
           ROW_NUMBER() OVER (ORDER BY SUM(s.runs) DESC, p.player_id),
           p.player_id, CONCAT(p.first_name, ' ', p.last_name), SUM(s.runs)
    FROM dbo.Players p
    JOIN dbo.MatchPlayerPerformance s ON s.player_id = p.player_id
    WHERE p.is_active = 1
    GROUP BY p.player_id, p.first_name, p.last_name
    ORDER BY SUM(s.runs) DESC, p.player_id;
    RETURN;
END;
GO

-- Multi-statement 12) Top wicket takers
CREATE OR ALTER FUNCTION fn_TopWicketTakers (@top_n INT)
RETURNS @top TABLE (rank_no INT, player_id INT, player_name VARCHAR(101), total_wickets INT)
AS
BEGIN
    IF @top_n IS NULL OR @top_n <= 0 RETURN;

    INSERT INTO @top
    SELECT TOP (@top_n)
           ROW_NUMBER() OVER (ORDER BY SUM(s.wickets) DESC, p.player_id),
           p.player_id, CONCAT(p.first_name, ' ', p.last_name), SUM(s.wickets)
    FROM dbo.Players p
    JOIN dbo.MatchPlayerPerformance s ON s.player_id = p.player_id
    WHERE p.is_active = 1
    GROUP BY p.player_id, p.first_name, p.last_name
    ORDER BY SUM(s.wickets) DESC, p.player_id;
    RETURN;
END;
GO

/* =================== TRIGGERS (4) =================== */

-- Players ki history rakhne ke liye log table
IF OBJECT_ID('dbo.PlayerLog', 'U') IS NULL
    CREATE TABLE dbo.PlayerLog (
        log_id      INT IDENTITY(1,1) PRIMARY KEY,
        player_id   INT NOT NULL,
        player_name VARCHAR(120),
        action_type VARCHAR(10) NOT NULL,
        action_date DATETIME NOT NULL DEFAULT GETDATE()
    );
GO

-- 1) Player add, update ya delete ho to log mein save ho
CREATE OR ALTER TRIGGER trg_Players_Log
ON Players
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO PlayerLog (player_id, player_name, action_type)
    SELECT i.player_id, CONCAT(i.first_name, ' ', i.last_name),
           CASE WHEN EXISTS (SELECT 1 FROM deleted d WHERE d.player_id = i.player_id)
                THEN 'UPDATE' ELSE 'INSERT' END
    FROM inserted i;

    INSERT INTO PlayerLog (player_id, player_name, action_type)
    SELECT d.player_id, CONCAT(d.first_name, ' ', d.last_name), 'DELETE'
    FROM deleted d
    WHERE NOT EXISTS (SELECT 1 FROM inserted i WHERE i.player_id = d.player_id);
END;
GO

-- 2) Ek team mein do players ka jersey number same na ho
CREATE OR ALTER TRIGGER trg_TeamPlayers_Jersey
ON TeamPlayers
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN TeamPlayers t ON t.team_id = i.team_id
                                 AND t.jersey_number = i.jersey_number
                                 AND t.team_player_id <> i.team_player_id)
        THROW 50001, 'Is team mein ye jersey number pehle se mojood hai.', 1;
END;
GO

-- 3) Result aaye to match "Completed" ho, result delete ho to wapas "Scheduled"
--    Winner un dono teams mein se hona zaroori hai
CREATE OR ALTER TRIGGER trg_MatchResults_Status
ON MatchResults
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN Matches m ON m.match_id = i.match_id
               WHERE i.winner_team_id NOT IN (m.team1_id, m.team2_id))
        THROW 50002, 'Winner is match ki teams mein se hona chahiye.', 1;

    UPDATE Matches
    SET [status] = 'Completed'
    WHERE match_id IN (SELECT match_id FROM inserted);

    UPDATE Matches
    SET [status] = 'Scheduled'
    WHERE match_id IN (SELECT match_id FROM deleted)
      AND match_id NOT IN (SELECT match_id FROM MatchResults);
END;
GO

-- 4) Performance sirf us player ki likhi jaye jo match ki kisi team mein ho
DROP TRIGGER IF EXISTS trg_Performance_NoDuplicate;
GO

CREATE OR ALTER TRIGGER trg_Performance_TeamCheck
ON MatchPlayerPerformance
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1
               FROM inserted i
               JOIN Matches m ON m.match_id = i.match_id
               WHERE NOT EXISTS (SELECT 1 FROM TeamPlayers t
                                 WHERE t.player_id = i.player_id
                                   AND t.team_id IN (m.team1_id, m.team2_id)))
        THROW 50003, 'Ye player is match ki kisi team mein nahi hai.', 1;
END;
GO

/* =================== TEST =================== */
SELECT * FROM dbo.fn_TeamStandings() ORDER BY points DESC;
SELECT * FROM dbo.fn_TopRunScorers(5);
EXEC usp_GetTeamMatches @team_id = 1;
GO