SELECT
    gt1.product_name prd1,
    gt2.product_name prd2,
    COUNT(DISTINCT gt1.transaction_id) AS pairs
FROM
    './drill-013-cart-combos/grocery_transactions.csv' gt1
    JOIN './drill-013-cart-combos/grocery_transactions.csv' gt2 ON gt2.transaction_id = gt1.transaction_id
    AND gt1.upc < gt2.upc
GROUP BY
    1,
    2
ORDER BY
    pairs DESC
LIMIT
    1