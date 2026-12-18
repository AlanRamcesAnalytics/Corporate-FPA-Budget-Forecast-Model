USE [FP&A Project 2];
GO

SELECT
    r.Forecast_Year,
    r.Customers,
    r.Price_Per_Customer,
    r.Revenue,
    h.Sales_Employees,
    h.Marketing_Employees,
    h.GA_Employees,
    h.Total_Employees,
    h.Avg_Salary,
    h.Total_Payroll,
    o.Marketing_Expense,
    o.Rent_Expense,
    o.Software_Expense,
    o.Other_Expenses,
    o.Total_Operating_Expenses,
    (h.Total_Payroll + o.Total_Operating_Expenses) AS Total_Expenses,
    (r.Revenue - h.Total_Payroll - o.Total_Operating_Expenses) AS EBITDA,
    (r.Revenue - h.Total_Payroll - o.Total_Operating_Expenses) / r.Revenue AS EBITDA_Margin,
    (r.Revenue - LAG(r.Revenue) OVER (ORDER BY r.Forecast_Year))
        / LAG(r.Revenue) OVER (ORDER BY r.Forecast_Year) AS Revenue_Growth
FROM Revenue_Forecast r
INNER JOIN Headcount_Forecast h
    ON r.Forecast_Year = h.Forecast_Year
INNER JOIN Operating_Expenses_Forecast o
    ON r.Forecast_Year = o.Forecast_Year
ORDER BY r.Forecast_Year;
