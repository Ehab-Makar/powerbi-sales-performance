// Facts: order lines and pipeline opportunities.
let
    // ---------- fact_order_line ----------
    OrdRaw   = Csv.Document(File.Contents(pDataFolder & "fact_order_line.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    OrdTyped = Table.TransformColumnTypes(Table.PromoteHeaders(OrdRaw), {
        {"order_id", Int64.Type}, {"order_date", type date}, {"customer_id", type text},
        {"product_id", type text}, {"rep_id", type text}, {"channel", type text},
        {"quantity", Int64.Type}, {"unit_price_aed", type number}, {"unit_cost_aed", type number},
        {"discount_pct", type number}, {"line_status", type text}}),
    // Grain-native measures columns (safe: additive at the same grain)
    OrdExt   = Table.AddColumn(OrdTyped, "net_revenue_aed", each
                 if [line_status] = "Delivered" then [quantity] * [unit_price_aed] else 0, type number),
    OrdCost  = Table.AddColumn(OrdExt, "cogs_aed", each
                 if [line_status] = "Delivered" then [quantity] * [unit_cost_aed] else 0, type number),

    // ---------- fact_pipeline ----------
    PipeRaw   = Csv.Document(File.Contents(pDataFolder & "fact_pipeline.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    PipeTyped = Table.TransformColumnTypes(Table.PromoteHeaders(PipeRaw), {
        {"opportunity_id", type text}, {"created_date", type date}, {"customer_id", type text},
        {"rep_id", type text}, {"source", type text}, {"stage", type text},
        {"amount_aed", type number}, {"close_date", type date}}),
    // Blank close_date arrives as null; keep stage order explicit for the funnel
    PipeStage = Table.AddColumn(PipeTyped, "stage_order", each
        List.PositionOf({"Lead", "Qualified", "Proposal", "Negotiation", "Closed Won", "Closed Lost"}, [stage]), Int64.Type)
in
    [OrderLines = OrdCost, Pipeline = PipeStage]
