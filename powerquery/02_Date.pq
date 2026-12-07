// Date dimension (mark as Date table in the model).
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
    MonthKey    = Table.AddColumn(MonthName, "Month Key", each Date.Year([Date]) * 100 + Date.Month([Date]), Int64.Type),
    Quarter     = Table.AddColumn(MonthKey, "Quarter", each "Q" & Text.From(Date.QuarterOfYear([Date])) & " " & Text.From(Date.Year([Date])), type text),
    DayName     = Table.AddColumn(Quarter, "Day", each Date.ToText([Date], "ddd"), type text),
    IsWorkday   = Table.AddColumn(DayName, "Is Workday", each Date.DayOfWeek([Date], Day.Sunday) + 1 <= 5, type logical)
in
    IsWorkday
