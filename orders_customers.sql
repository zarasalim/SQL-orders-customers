SELECT
    "ShipCity" AS "City",
    COUNT(*) AS "OrderCount"
FROM
    public.orders
GROUP BY
    "ShipCity"
ORDER BY
    "OrderCount" DESC



SELECT
    "Country",
    COUNT(*) AS "CustomerCount"
FROM
    public.customers
GROUP BY
    "Country"
ORDER BY
    "CustomerCount" DESC




SELECT
    EXTRACT(YEAR FROM "OrderDate") AS "Year",
    "ShipCountry" AS "Country",
    COUNT(*) AS "OrderCount"
FROM
    public.orders
GROUP BY
    EXTRACT(YEAR FROM "OrderDate"),
    "ShipCountry"
ORDER BY
    "Year" ASC,
    "Country" ASC