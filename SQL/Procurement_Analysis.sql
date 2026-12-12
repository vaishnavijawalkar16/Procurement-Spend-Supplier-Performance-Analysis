SELECT
    SUM(Quantity * `Negotiated_Price`) AS total_procurement_spend
FROM cleaned_data;

SELECT
    SUM(Quantity) AS total_quantity_purchased
FROM cleaned_data;

SELECT
    COUNT(DISTINCT `PO_ID`) AS total_purchase_orders
FROM cleaned_data;

SELECT
    COUNT(DISTINCT `Supplier`) AS total_suppliers
FROM cleaned_data;

#Which suppliers receive the highest procurement expenditure

SELECT
    Supplier,
    SUM(Quantity * Negotiated_Price) AS total_spend
FROM cleaned_data
GROUP BY Supplier
ORDER BY total_spend DESC;

#what purchasing category consumes the most budget

SELECT
	Item_Category,
    SUM(Quantity * Negotiated_Price) As category_spend
FROM cleaned_data
GROUP BY `Item_Category`
ORDER BY category_spend DESC;

#how much potential saving has the company achieved

SELECT
    SUM(Quantity * Unit_Price) AS original_spend,
    SUM(Quantity * Negotiated_Price) AS negotiated_spend,
    SUM(Quantity * (Unit_Price - Negotiated_Price)) AS potential_savings
FROM cleaned_data;