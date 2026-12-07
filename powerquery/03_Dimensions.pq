// Dimensions: product, customer, sales rep. Staging -> strict types -> conform.
let
    ProductRaw   = Csv.Document(File.Contents(pDataFolder & "dim_product.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    ProductTyped = Table.TransformColumnTypes(Table.PromoteHeaders(ProductRaw), {
        {"product_id", type text}, {"product_name", type text}, {"category", type text},
        {"brand", type text}, {"unit_cost_aed", type number}, {"list_price_aed", type number}}),

    CustomerRaw   = Csv.Document(File.Contents(pDataFolder & "dim_customer.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    CustomerTyped = Table.TransformColumnTypes(Table.PromoteHeaders(CustomerRaw), {
        {"customer_id", type text}, {"customer_name", type text}, {"segment", type text},
        {"emirate", type text}, {"customer_since", type date}}),

    RepRaw   = Csv.Document(File.Contents(pDataFolder & "dim_sales_rep.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    RepTyped = Table.TransformColumnTypes(Table.PromoteHeaders(RepRaw), {
        {"rep_id", type text}, {"rep_name", type text}, {"region", type text}, {"hire_date", type date}}),

    TargetsRaw   = Csv.Document(File.Contents(pDataFolder & "targets_monthly.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    TargetsTyped = Table.TransformColumnTypes(Table.PromoteHeaders(TargetsRaw), {
        {"month", type text}, {"region", type text}, {"target_revenue_aed", type number}})
in
    // Split into load-ready queries via Reference (one per table).
    [Products = ProductTyped, Customers = CustomerTyped, Reps = RepTyped, Targets = TargetsTyped]
