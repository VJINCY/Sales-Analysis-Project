--Cleansed DIM_Date Table
SELECT 
  [DateKey], 
  [FullDateAlternateKey] As Date, 
  -- ,[DayNumberOfWeek]
  [EnglishDayNameOfWeek] As Day, 
  -- ,[SpanishDayNameOfWeek]
  --,[FrenchDayNameOfWeek]
  --,[DayNumberOfMonth]
  --,[DayNumberOfYear]
  --,[WeekNumberOfYear]
  [EnglishMonthName] As Month, 
  LEFT([EnglishMonthName], 3) AS MonthShort, 
  ----useful for front end date navigation and frond end graphs
  --,[SpanishMonthName]
  --,[FrenchMonthName]
  [MonthNumberOfYear] AS MonthNo, 
  [CalendarQuarter] AS Quarter, 
  [CalendarYear] AS Year 
  --[calendar sememster]
  --,[CalendarSemester]
  --,[FiscalQuarter]
  --,[FiscalYear]
  --,[FiscalSemester]
FROM 
  [AdventureWorksDW2019].[dbo].[DimDate] 
WHERE 
  CalendarYear >= 2019
