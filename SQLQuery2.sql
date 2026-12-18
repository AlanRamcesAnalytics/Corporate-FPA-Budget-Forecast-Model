USE [FP&A Project 2];
GO

SELECT
    r.Forecast_Year,
    r.Revenue,
    h.Total_Payroll,
    o.Total_Operating_Expenses,
    
    (h.Total_Payroll + o.Total_Operating_Expenses) AS Total_Expenses,
    
    (r.Revenue - h.Total_Payroll - o.Total_Operating_Expenses) AS EBITDA,
    
    -- EBITDA Margin
    (r.Revenue - h.Total_Payroll - o.Total_Operating_Expenses) / r.Revenue AS EBITDA_Margin,
    
    -- Revenue Growth %
    (r.Revenue - LAG(r.Revenue) OVER (ORDER BY r.Forecast_Year)) 
        / LAG(r.Revenue) OVER (ORDER BY r.Forecast_Year) AS Revenue_Growth

FROM Revenue_Forecast r
INNER JOIN Headcount_Forecast h
    ON r.Forecast_Year = h.Forecast_Year
INNER JOIN Operating_Expenses_Forecast o
    ON r.Forecast_Year = o.Forecast_Year

ORDER BY r.Forecast_Year;
