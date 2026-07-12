-- =====================================================================
-- Real Estate Report 02: Price per Square Foot by Property Type
-- =====================================================================
-- WHAT THIS SHOWS:
--   Average price-per-square-foot for each property type (single family,
--   condo, townhouse, multi-family), which normalizes for size and makes
--   it easier to compare very different property types on equal footing.
-- =====================================================================

USE real_estate_data;

SELECT
    property_type,
    COUNT(*)                                    AS listing_count,
    ROUND(AVG(list_price / sqft), 2)            AS avg_price_per_sqft,
    ROUND(AVG(sqft), 0)                          AS avg_sqft
FROM listings
GROUP BY property_type
ORDER BY avg_price_per_sqft DESC;
