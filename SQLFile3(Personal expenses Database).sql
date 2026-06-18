-- Create Database
CREATE DATABASE PersonalExpenseDB;
GO

-- Use Database
USE PersonalExpenseDB;
GO

-- Create Expenses Table
CREATE TABLE Expenses
(
    ExpenseID INT IDENTITY(1,1) PRIMARY KEY,
    ExpenseDate DATE NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Description VARCHAR(100)
);
GO

-- Insert Sample Data
INSERT INTO Expenses (ExpenseDate, Category, Amount, Description)
VALUES
('2026-06-01', 'Food', 250, 'Lunch'),
('2026-06-02', 'Transport', 100, 'Bus Fare'),
('2026-06-03', 'Shopping', 1200, 'New Dress'),
('2026-06-04', 'Food', 300, 'Dinner'),
('2026-06-05', 'Entertainment', 500, 'Movie Ticket');
GO

-- Display All Expenses
SELECT * FROM Expenses;
GO

-- Calculate Total Expenses
SELECT SUM(Amount) AS TotalExpenses
FROM Expenses;
GO

-- Category-wise Expense Report
SELECT
    Category,
    SUM(Amount) AS TotalSpent
FROM Expenses
GROUP BY Category;
GO

-- Find Highest Expense
SELECT TOP 1 *
FROM Expenses
ORDER BY Amount DESC;
GO

-- Find Expenses Greater Than 300
SELECT *
FROM Expenses
WHERE Amount > 300;
GO

-- Update an Expense
UPDATE Expenses
SET Amount = 350
WHERE ExpenseID = 1;
GO

-- Delete an Expense
DELETE FROM Expenses
WHERE ExpenseID = 2;
GO

-- View Final Records
SELECT * FROM Expenses;
GO