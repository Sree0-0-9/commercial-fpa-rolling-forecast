let
    Source = Excel.Workbook(File.Contents(WorkbookPath), null, true),
    View = Source{[Item="Summary",Kind="Sheet"]}[Data],
    Anchor = List.PositionOf(View[Column1], "Month"),
    Start = if Anchor < 0 then List.PositionOf(View[Column2], "Month") else Anchor,
    Col = if Anchor < 0 then 1 else 0,
    Sample = if Start < 0 then error "Missing forecast header" else Table.Range(View,Start+1,12),
    Slice = Table.SelectColumns(Sample,List.Range(Table.ColumnNames(Sample),Col,9)),
    Labels = {"period","revenue","budget_profit","forecast_profit","gap","volume","price","unit_cost","fixed_cost"},
    Named = Table.RenameColumns(Slice,List.Zip({Table.ColumnNames(Slice),Labels})),
    Typed = Table.TransformColumnTypes(Named,List.Transform(List.Skip(Labels), each {_,type number}), "en-NZ"),
    Month = Table.TransformColumns(Typed,{{"period",each Date.ToText(Date.From(_),"yyyy-MM"),type text}}),
    Result = if Table.RowCount(Month) <> 12 or List.Count(List.Distinct(Month[period])) <> 12 then error "Confirm 12 months" else Month
in
    Result
