USE [FP&A Project 2];
GO

CREATE TABLE Revenue_Forecast (
    Forecast_Year INT,
    Customers DECIMAL(18,2),
    Price_Per_Customer DECIMAL(18,2),
    Revenue DECIMAL(18,2)
);

USE [FP&A Project 2];
GO

INSERT INTO Revenue_Forecast (Forecast_Year, Customers, Price_Per_Customer, Revenue)
VALUES
(2025, 1000, 50, 50000),
(2026, 1080, 51.5, 55620),
(2027, 1166.4, 53.05, 61871.69),
(2028, 1259.71, 54.64, 68826.07),
(2029, 1360.49, 56.28, 76562.12);

SELECT*FROM Revenue_Forecast
USE [FP&A Project 2];
GO

INSERT INTO Headcount_Forecast 
(Forecast_Year, Sales_Employees, Marketing_Employees, GA_Employees, Total_Employees, Avg_Salary, Total_Payroll)
VALUES
(2025, 10, 5, 8, 23, 60000, 1380000),
(2026, 10.8, 5.4, 8.64, 24.84, 61800, 1535112),
(2027, 11.664, 5.832, 9.3312, 26.8272, 63654, 1707658.59),
(2028, 12.59712, 6.29856, 10.0777, 28.97338, 65563.62, 1899599.41),
(2029, 13.60489, 6.80244, 10.88391, 31.29125, 67530.53, 2113114.39);

USE [FP&A Project 2];
GO

CREATE TABLE Headcount_Forecast (
    Forecast_Year INT,
    Sales_Employees DECIMAL(18,2),
    Marketing_Employees DECIMAL(18,2),
    GA_Employees DECIMAL(18,2),
    Total_Employees DECIMAL(18,2),
    Avg_Salary DECIMAL(18,2),
    Total_Payroll DECIMAL(18,2)
);

USE [FP&A Project 2];
GO

CREATE TABLE Operating_Expenses_Forecast (
    Forecast_Year INT,
    Marketing_Expense DECIMAL(18,2),
    Rent_Expense DECIMAL(18,2),
    Software_Expense DECIMAL(18,2),
    Other_Expenses DECIMAL(18,2),
    Total_Operating_Expenses DECIMAL(18,2)
);

USE [FP&A Project 2];
GO

INSERT INTO Operating_Expenses_Forecast
(Forecast_Year, Marketing_Expense, Rent_Expense, Software_Expense, Other_Expenses, Total_Operating_Expenses)
VALUES
(2025, 20000, 30000, 10000, 5000, 65000),
(2026, 20600, 30900, 10300, 5150, 66950),
(2027, 21218, 31827, 10609, 5304.50, 68958.50),
(2028, 21854.54, 32781.81, 10927.27, 5463.63, 71027.26),
(2029, 22510.18, 33765.26, 11255.09, 5627.54, 73158.07);

USE [FP&A Project 2];
GO

SELECT
    r.Forecast_Year,
    r.Revenue,
    h.Total_Payroll,
    o.Total_Operating_Expenses,
    (h.Total_Payroll + o.Total_Operating_Expenses) AS Total_Expenses,
    (r.Revenue - h.Total_Payroll - o.Total_Operating_Expenses) AS EBITDA
FROM Revenue_Forecast r
INNER JOIN Headcount_Forecast h
    ON r.Forecast_Year = h.Forecast_Year
INNER JOIN Operating_Expenses_Forecast o
    ON r.Forecast_Year = o.Forecast_Year
ORDER BY r.Forecast_Year;
