-- =====================================================================
-- Real Estate Report 01: Median List Price by Region
-- =====================================================================
-- WHAT THIS SHOWS:
--   The median list price and listing count for each region, so you can
--   compare relative market strength at a glance without a few outlier
--   mansions (or teardowns) skewing a simple average.
--
-- HOW TO EXPORT AS CSV IN WORKBENCH:
--   1. Run this query (lightning bolt button or Ctrl+Shift+Enter)
--   2. In the result grid, click the small export icon (looks like a grid
--      with an arrow) at the top of the results panel
--   3. Choose "Export recordset to an external file"
--   4. Pick CSV format, choose your folder, click Save
-- =====================================================================

USE real_estate_data;

SELECT
    region,
    COUNT(*)                                            AS listing_count,
    ROUND(AVG(list_price), 0)                            AS avg_list_price,
    -- median via percentile function (MySQL 8.0+)
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY list_price) OVER (PARTITION BY region), 0) AS median_list_price
FROM listings
GROUP BY region
ORDER BY median_list_price DESC;
