-- =====================================================================
-- Real Estate Report 03: New Listings by Month
-- =====================================================================
-- WHAT THIS SHOWS:
--   Month-over-month listing volume and how many of those listings have
--   sold vs. are still active or pending -- a quick read on market pace
--   and seasonality.
-- =====================================================================

USE real_estate_data;

SELECT
    DATE_FORMAT(list_date, '%Y-%m')             AS list_month,
    COUNT(*)                                     AS new_listings,
    SUM(status = 'Sold')                         AS sold,
    SUM(status = 'Active')                       AS active,
    SUM(status = 'Pending')                      AS pending
FROM listings
GROUP BY list_month
ORDER BY list_month;
