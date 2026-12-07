// Date dimension built entirely in Power Query (no source file needed).
// Covers the analysis window from 01_Parameters. Mark as Date table in the model.
let
    StartDate   = pStartDate,
    EndDate     = pEndDate,
    DayCount    = Duration.Days(EndDate - StartDate) + 1,

    Dates       = List.Dates(StartDate, DayCount, #duration(1, 0, 0, 0)),
    ToTable     = Table.FromList(Dates, Splitter.SplitByNothing(), {"Date"}),
    Typed       = Table.TransformColumnTypes(ToTable, {{"Date", type date}}),

    Year        = Table.AddColumn(Typed, "Year", each Date.Year([Date]), Int64.Type),
    MonthNum    = Table.AddColumn(Year, "Month Number", each Date.Month([Date]), Int64.Type),
    MonthName   = Table.AddColumn(MonthNum, "Month", each Date.ToText([Date], "MMM yyyy"), type text),
    Quarter     = Table.AddColumn(MonthName, "Quarter", each "Q" & Text.From(Date.QuarterOfYear([Date])) & " " & Text.From(Date.Year([Date])), type text),
    WeekStart   = Table.AddColumn(Quarter, "Week Starting", each Date.StartOfWeek([Date], Day.Sunday), type date),
    DayName     = Table.AddColumn(WeekStart, "Day", each Date.ToText([Date], "ddd"), type text),
    DayOfWeek   = Table.AddColumn(DayName, "Day of Week", each Date.DayOfWeek([Date], Day.Sunday) + 1, Int64.Type),
    // UAE working week: Sunday-Thursday
    IsWorkday   = Table.AddColumn(DayOfWeek, "Is Workday", each [Day of Week] >= 1 and [Day of Week] <= 5, type logical),
    MonthKey    = Table.AddColumn(IsWorkday, "Month Key", each Date.Year([Date]) * 100 + Date.Month([Date]), Int64.Type)
in
    MonthKey
