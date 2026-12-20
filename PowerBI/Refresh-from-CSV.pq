let
    Raw = File.Contents(SourcePath),
    Rows = Csv.Document(Raw, [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Rows, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers, {{"period", type text}, {"revenue", type number}, {"budget_profit", type number}, {"forecast_profit", type number}, {"gap", type number}, {"volume", type number}, {"price", type number}, {"unit_cost", type number}, {"fixed_cost", type number}}, "en-NZ")
in
    Typed