--Abdallah Ahmed Hamdi
--abdo579138460@gmail.com
-- Gym Management System
-- SQL Server Project
-- Create Database
CREATE DATABASE Gym_Management
USE Gym_Management
-- Create Branches Table
CREATE TABLE Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    City NVARCHAR(50) NOT NULL,
    Address NVARCHAR(200) NOT NULL
)
-- Create Members Table
CREATE TABLE Members (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Phone VARCHAR(15) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female')),
    DateOfBirth DATE,
    JoinDate DATE DEFAULT GETDATE(),
    MembershipStatus VARCHAR(20) DEFAULT 'Active'
        CHECK (MembershipStatus IN ('Active', 'Inactive')),
    BranchID INT NOT NULL,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
)
-- Create Membership Plans Table
CREATE TABLE MembershipPlans (
    PlanID INT IDENTITY(1,1) PRIMARY KEY,
    PlanName NVARCHAR(100) NOT NULL,
    Duration INT NOT NULL CHECK (Duration > 0),
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    Description NVARCHAR(200)
)
-- Create Trainers Table
CREATE TABLE Trainers (
    TrainerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Phone VARCHAR(15) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Specialization NVARCHAR(100),
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    HireDate DATE NOT NULL,
    BranchID INT NOT NULL,
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
)
-- Create Subscriptions Table
CREATE TABLE Subscriptions (
    SubscriptionID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    PlanID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    PaymentStatus VARCHAR(20) DEFAULT 'Pending'
        CHECK (PaymentStatus IN ('Paid', 'Pending', 'Partial')),
    SubscriptionStatus VARCHAR(20) DEFAULT 'Active'
        CHECK (SubscriptionStatus IN ('Active', 'Expired', 'Cancelled')),
    CHECK (EndDate > StartDate),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (PlanID) REFERENCES MembershipPlans(PlanID)
)
-- Create Training Sessions Table
CREATE TABLE TrainingSessions (
    SessionID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    TrainerID INT NOT NULL,
    SessionDate DATE NOT NULL,
    StartTime TIME NOT NULL,
    Duration INT CHECK (Duration > 0),
    SessionStatus VARCHAR(20) DEFAULT 'Booked'
        CHECK (SessionStatus IN ('Booked', 'Completed', 'Cancelled')),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (TrainerID) REFERENCES Trainers(TrainerID)
)
-- Create Payments Table
CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriptionID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    PaymentDate DATE DEFAULT GETDATE(),
    PaymentMethod VARCHAR(20) NOT NULL
        CHECK (PaymentMethod IN ('Cash', 'Card', 'Transfer')),
    FOREIGN KEY (SubscriptionID)
        REFERENCES Subscriptions(SubscriptionID)
)
-- Add New Column
ALTER TABLE Members
ADD EmergencyPhone VARCHAR(15)
-- Add Constraint
ALTER TABLE MembershipPlans
ADD CONSTRAINT CHK_Price CHECK (Price >= 100)
-- Drop Constraint

ALTER TABLE MembershipPlans
DROP CONSTRAINT CHK_Price
-- Create Practice Table
CREATE TABLE TestTable (
    ID INT PRIMARY KEY,
    Name VARCHAR(50)
)
-- Drop Practice Table
DROP TABLE TestTable
-- Part 2: DML
-- Insert Branches
INSERT INTO Branches (BranchName, City, Address)
VALUES
('Power Gym', 'Cairo', 'Nasr City'),
('Power Gym', 'Giza', 'Dokki'),
('Power Gym', 'Qalyubia', 'Shubra El Kheima')
-- Insert Members
INSERT INTO Members
(FullName, Phone, Email, Gender, DateOfBirth,
JoinDate, MembershipStatus, BranchID)
VALUES
('Ahmed Ali', '01011111111', 'ahmed@gmail.com',
'Male', '2003-05-10', '2025-01-01', 'Active', 1),

('Mohamed Hassan', '01022222222', 'mohamed@gmail.com',
'Male', '2002-03-15', '2025-01-05', 'Active', 1),

('Mariam Adel', '01033333333', 'mariam@gmail.com',
'Female', '2004-07-20', '2025-02-01', 'Active', 2),

('Omar Khaled', '01044444444', 'omar@gmail.com',
'Male', '2001-09-12', '2025-02-10', 'Inactive', 2),

('Sara Ahmed', '01055555555', 'sara@gmail.com',
'Female', '2003-11-25', '2025-03-01', 'Active', 3),

('Youssef Samir', '01066666666', 'youssef@gmail.com',
'Male', '2002-06-18', '2025-03-05', 'Active', 3),

('Nour Tarek', '01077777777', 'nour@gmail.com',
'Female', '2004-04-22', '2025-04-01', 'Active', 1),

('Karim Hany', '01088888888', 'karim@gmail.com',
'Male', '2001-08-30', '2025-04-10', 'Inactive', 2),

('Salma Mostafa', '01099999999', 'salma@gmail.com',
'Female', '2003-12-05', '2025-05-01', 'Active', 3),

('Hassan Ibrahim', '01111111111', 'hassan@gmail.com',
'Male', '2002-02-14', '2025-05-15', 'Active', 1)
-- Insert Membership Plans
INSERT INTO MembershipPlans
(PlanName, Duration, Price, Description)
VALUES
('Monthly', 1, 500, 'One month membership'),
('Quarterly', 3, 1300, 'Three months membership'),
('Yearly', 12, 4500, 'One year membership')
-- Insert Trainers
INSERT INTO Trainers
(FullName, Phone, Email, Specialization,
Salary, HireDate, BranchID)
VALUES
('Ahmed Magdy', '01211111111', 'magdy@gmail.com',
'Bodybuilding', 6000, '2024-01-01', 1),

('Mahmoud Ashraf', '01222222222', 'ashraf@gmail.com',
'Fitness', 5500, '2024-02-01', 1),

('Hany Salah', '01233333333', 'hany@gmail.com',
'Weight Loss', 5000, '2024-03-01', 2),

('Mina George', '01244444444', 'mina@gmail.com',
'Strength', 6500, '2024-04-01', 2),

('Amr Hassan', '01255555555', 'amr@gmail.com',
'Cardio', 5800, '2024-05-01', 3)
-- Insert Subscriptions
INSERT INTO Subscriptions
(MemberID, PlanID, StartDate, EndDate,
PaymentStatus, SubscriptionStatus)
VALUES
(1, 1, '2025-01-01', '2025-02-01', 'Paid', 'Expired'),
(2, 2, '2025-01-05', '2025-04-05', 'Paid', 'Expired'),
(3, 3, '2025-02-01', '2026-02-01', 'Partial', 'Active'),
(4, 1, '2025-02-10', '2025-03-10', 'Paid', 'Expired'),
(5, 2, '2025-03-01', '2025-06-01', 'Paid', 'Active'),
(6, 1, '2025-03-05', '2025-04-05', 'Pending', 'Cancelled'),
(7, 2, '2025-04-01', '2025-07-01', 'Paid', 'Active'),
(8, 1, '2025-04-10', '2025-05-10', 'Paid', 'Expired'),
(9, 3, '2025-05-01', '2026-05-01', 'Partial', 'Active'),
(10, 1, '2025-05-15', '2025-06-15', 'Paid', 'Active')
-- Insert Training Sessions
INSERT INTO TrainingSessions
(MemberID, TrainerID, SessionDate, StartTime,
Duration, SessionStatus)
VALUES
(1, 1, '2025-05-01', '10:00', 60, 'Completed'),
(2, 1, '2025-05-02', '11:00', 60, 'Completed'),
(3, 1, '2025-05-03', '12:00', 45, 'Completed'),
(4, 1, '2025-05-04', '10:00', 60, 'Completed'),
(5, 1, '2025-05-05', '09:00', 60, 'Completed'),
(6, 1, '2025-05-06', '11:00', 45, 'Completed'),
(7, 2, '2025-05-07', '14:00', 60, 'Completed'),
(8, 3, '2025-05-08', '15:00', 45, 'Completed'),
(9, 4, '2025-05-09', '16:00', 60, 'Booked'),
(10, 5, '2025-05-10', '17:00', 60, 'Booked'),
(1, 2, '2025-05-11', '10:00', 45, 'Completed'),
(2, 3, '2025-05-12', '11:00', 60, 'Completed')
-- Insert Payments
INSERT INTO Payments
(SubscriptionID, Amount, PaymentDate, PaymentMethod)
VALUES
(1, 500, '2025-01-01', 'Cash'),
(2, 1300, '2025-01-05', 'Card'),
(3, 2000, '2025-02-01', 'Cash'),
(4, 500, '2025-02-10', 'Cash'),
(5, 1300, '2025-03-01', 'Card'),
(7, 1300, '2025-04-01', 'Transfer'),
(8, 500, '2025-04-10', 'Cash'),
(9, 2500, '2025-05-01', 'Card'),
(10, 500, '2025-05-15', 'Cash'),
(3, 1000, '2025-05-01', 'Transfer'),
(9, 1000, '2025-05-10', 'Cash')
-- Update Member Phone
UPDATE Members
SET Phone = '01012345678'
WHERE MemberID = 1
-- Update Plan Price
UPDATE MembershipPlans
SET Price = 550
WHERE PlanID = 1
-- Update Subscription Status
UPDATE Subscriptions
SET SubscriptionStatus = 'Cancelled'
WHERE SubscriptionID = 10
-- Insert Test Member
INSERT INTO Members
(FullName, Phone, Email, Gender, BranchID)
VALUES
('Test Member', '01000000000', 'test@gmail.com', 'Male', 1)
-- Delete Test Member
DELETE FROM Members
WHERE Email = 'test@gmail.com'
-- Part 3: DQL
-- A. Basic SELECT, Filtering and Sorting
-- 1. Display all members
SELECT * FROM Members
-- 2. Display active members
SELECT * FROM Members
WHERE MembershipStatus = 'Active'
-- 3. Find members who joined after a specific date
SELECT * FROM Members
WHERE JoinDate > '2025-03-01'
-- 4. Display trainers by salary
SELECT * FROM Trainers
ORDER BY Salary DESC
-- 5. Find plans within a price range
SELECT * FROM MembershipPlans
WHERE Price BETWEEN 500 AND 2000
-- 6. Use AND
SELECT * FROM Members
WHERE Gender = 'Male' AND MembershipStatus = 'Active'
-- Use OR
SELECT * FROM Members
WHERE BranchID = 1 OR BranchID = 2
-- Use NOT
SELECT * FROM Members
WHERE NOT MembershipStatus = 'Active'
-- 7. Use IN
SELECT * FROM Members
WHERE BranchID IN (1, 2)
-- Use BETWEEN
SELECT * FROM Trainers
WHERE Salary BETWEEN 5000 AND 6000
-- Use LIKE
SELECT * FROM Members
WHERE FullName LIKE 'A%'
-- Use IS NULL
SELECT * FROM Members
WHERE Email IS NULL
-- Use IS NOT NULL
SELECT * FROM Members
WHERE Email IS NOT NULL
-- 8. Use DISTINCT and ORDER BY
SELECT DISTINCT BranchID FROM Members
ORDER BY BranchID
-- B. Aggregate Functions, GROUP BY and HAVING
-- 1. Count total members
SELECT COUNT(*) AS TotalMembers
FROM Members
-- 2. Calculate average trainer salary
SELECT AVG(Salary) AS AverageSalary
FROM Trainers
-- 3. Find highest and lowest plan prices
SELECT MAX(Price) AS HighestPrice,
       MIN(Price) AS LowestPrice
FROM MembershipPlans
-- 4. Calculate total payments
SELECT SUM(Amount) AS TotalPayments
FROM Payments
-- 5. Count members in each branch
SELECT BranchID, COUNT(*) AS TotalMembers
FROM Members
GROUP BY BranchID
-- 6. Count subscriptions for each plan
SELECT PlanID, COUNT(*) AS TotalSubscriptions
FROM Subscriptions
GROUP BY PlanID
-- 7. Find trainers with more than 5 completed sessions
SELECT TrainerID, COUNT(*) AS TotalSessions
FROM TrainingSessions
WHERE SessionStatus = 'Completed'
GROUP BY TrainerID
HAVING COUNT(*) > 5
-- 8. Find plans with more than 3 subscriptions
SELECT PlanID, COUNT(*) AS TotalSubscriptions
FROM Subscriptions
GROUP BY PlanID
HAVING COUNT(*) > 3
-- C. JOINS
-- 1. Join Members and Subscriptions
SELECT Members.FullName, Subscriptions.SubscriptionID,
       Subscriptions.StartDate, Subscriptions.EndDate
FROM Members
INNER JOIN Subscriptions
ON Members.MemberID = Subscriptions.MemberID;
-- 2. Display all members with or without subscriptions
SELECT Members.FullName, Subscriptions.SubscriptionID
FROM Members
LEFT JOIN Subscriptions
ON Members.MemberID = Subscriptions.MemberID
-- 3. Join Members, Subscriptions and MembershipPlans
SELECT Members.FullName, MembershipPlans.PlanName,
       Subscriptions.StartDate, Subscriptions.EndDate
FROM Members
INNER JOIN Subscriptions
ON Members.MemberID = Subscriptions.MemberID
INNER JOIN MembershipPlans
ON Subscriptions.PlanID = MembershipPlans.PlanID
-- 4. Join Trainers and TrainingSessions
SELECT Trainers.FullName, TrainingSessions.SessionDate,
       TrainingSessions.SessionStatus
FROM Trainers
INNER JOIN TrainingSessions
ON Trainers.TrainerID = TrainingSessions.TrainerID
-- 5. Join Members, TrainingSessions and Trainers
SELECT Members.FullName AS MemberName,
       Trainers.FullName AS TrainerName,
       TrainingSessions.SessionDate
FROM Members
INNER JOIN TrainingSessions
ON Members.MemberID = TrainingSessions.MemberID
INNER JOIN Trainers
ON TrainingSessions.TrainerID = Trainers.TrainerID


-- 6. Join Payments, Subscriptions and Members

SELECT Members.FullName, Payments.Amount,
       Payments.PaymentDate, Payments.PaymentMethod
FROM Payments
INNER JOIN Subscriptions
ON Payments.SubscriptionID = Subscriptions.SubscriptionID
INNER JOIN Members
ON Subscriptions.MemberID = Members.MemberID
-- D. Subqueries
-- 1. Find members with payments above average
SELECT DISTINCT Members.FullName, Payments.Amount
FROM Members
INNER JOIN Subscriptions
ON Members.MemberID = Subscriptions.MemberID
INNER JOIN Payments
ON Subscriptions.SubscriptionID = Payments.SubscriptionID
WHERE Payments.Amount > (
    SELECT AVG(Amount)
    FROM Payments
)
-- 2. Find trainers with salary above average
SELECT * FROM Trainers
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Trainers
)
-- 3. Find members without training sessions

SELECT * FROM Members
WHERE MemberID NOT IN (
    SELECT MemberID
    FROM TrainingSessions
)
-- 4. Find plans with price above average
SELECT * FROM MembershipPlans
WHERE Price > (
    SELECT AVG(Price)
    FROM MembershipPlans
)
-- 5. Use IN
SELECT * FROM Members
WHERE MemberID IN (
    SELECT MemberID
    FROM Subscriptions
)
-- Use EXISTS
SELECT * FROM Members M
WHERE EXISTS (
    SELECT 1 FROM TrainingSessions T
    WHERE T.MemberID = M.MemberID
)
-- Use NOT EXISTS
SELECT * FROM Members M
WHERE NOT EXISTS (
    SELECT 1 FROM Subscriptions S
    WHERE S.MemberID = M.MemberID
)
-- E. Set Operators
-- 1. Use UNION
SELECT FullName FROM Members
UNION
SELECT FullName FROM Trainers
-- 2. Use UNION ALL
-- UNION removes duplicates
-- UNION ALL keeps duplicates

SELECT FullName FROM Members
UNION ALL
SELECT FullName FROM Trainers
-- 3. Use INTERSECT
SELECT MemberID FROM Subscriptions
INTERSECT
SELECT MemberID FROM TrainingSessions
-- 4. Use EXCEPT
SELECT MemberID FROM Subscriptions
EXCEPT
SELECT MemberID FROM TrainingSessions
-- F. Window Functions
-- 1. Rank members by total payments using ROW_NUMBER
SELECT M.MemberID, M.FullName,
       SUM(P.Amount) AS TotalPayments,
       ROW_NUMBER() OVER (
           ORDER BY SUM(P.Amount) DESC, M.MemberID
       ) AS RowNum
FROM Members M
INNER JOIN Subscriptions S
ON M.MemberID = S.MemberID
INNER JOIN Payments P
ON S.SubscriptionID = P.SubscriptionID
GROUP BY M.MemberID, M.FullName
-- 2. Rank trainers by salary
SELECT FullName, Salary,
       RANK() OVER (ORDER BY Salary DESC) AS SalaryRank,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank
FROM Trainers
-- 3. Calculate total payments per member using PARTITION BY
SELECT M.FullName, P.Amount,
       SUM(P.Amount) OVER (
           PARTITION BY M.MemberID
       ) AS TotalPayments
FROM Members M
INNER JOIN Subscriptions S
ON M.MemberID = S.MemberID
INNER JOIN Payments P
ON S.SubscriptionID = P.SubscriptionID
-- 4. Compare payment with previous payment using LAG
SELECT PaymentID, Amount, PaymentDate,
       LAG(Amount) OVER (
           ORDER BY PaymentDate, PaymentID
       ) AS PreviousPayment
FROM Payments
-- 5. Display next training session using LEAD
SELECT SessionID, SessionDate,
       LEAD(SessionDate) OVER (
           ORDER BY SessionDate, StartTime, SessionID
       ) AS NextSessionDate
FROM TrainingSessions;
-- 6. Find top 2 trainers by number of sessions
WITH TrainerCount AS (
    SELECT T.TrainerID, T.FullName,
           COUNT(S.SessionID) AS TotalSessions,
           ROW_NUMBER() OVER (
               ORDER BY COUNT(S.SessionID) DESC, T.TrainerID
           ) AS RowNum
    FROM Trainers T
    LEFT JOIN TrainingSessions S
    ON T.TrainerID = S.TrainerID
    GROUP BY T.TrainerID, T.FullName
)
SELECT * FROM TrainerCount
WHERE RowNum <= 2
-- Part 4: DCL
-- Create Login
USE master
CREATE LOGIN ReceptionistLogin
WITH PASSWORD = 'Gym@2025Test'
-- Create User
USE Gym_Management
CREATE USER Receptionist
FOR LOGIN ReceptionistLogin
-- Grant SELECT and INSERT on Members
GRANT SELECT, INSERT
ON Members
TO Receptionist
-- Grant SELECT on Payments
GRANT SELECT
ON Payments
TO Receptionist
-- Deny DELETE on Members
DENY DELETE
ON Members
TO Receptionist
-- Revoke INSERT on Members
REVOKE INSERT
ON Members
FROM Receptionist
-- Test User Permissions
EXECUTE AS USER = 'Receptionist'
SELECT * FROM Members
SELECT * FROM Payments
REVERT
-- Check All Tables
SELECT * FROM Branches
SELECT * FROM Members
SELECT * FROM MembershipPlans
SELECT * FROM Trainers
SELECT * FROM Subscriptions
SELECT * FROM TrainingSessions
SELECT * FROM Payments
-- End of Project
