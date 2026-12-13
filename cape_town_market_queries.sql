-- ============================================================================
-- CAPE TOWN SHORT-TERM RENTAL PRICING & MARKET ANALYSIS (SQL PORTFOLIO SCRIPT)
-- Dataset: 20,495 Cleaned Cape Town Airbnb Listings (ZAR)
-- ============================================================================

-- 1. Top 10 Highest-Priced Municipal Wards (Minimum 100 Listings)
SELECT 
    neighbourhood AS municipal_ward,
    COUNT(*) AS total_listings,
    ROUND(AVG(price_zar), 2) AS avg_nightly_price_zar,
    ROUND(AVG(bedrooms), 1) AS avg_bedrooms,
    ROUND(AVG(availability_365), 1) AS avg_days_available,
    SUM(number_of_reviews) AS total_reviews
FROM cape_town_listings
GROUP BY neighbourhood
HAVING COUNT(*) >= 100
ORDER BY avg_nightly_price_zar DESC
LIMIT 10;

-- 2. Pricing & Supply Breakdown by Property / Room Type
SELECT 
    room_type,
    COUNT(*) AS listing_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS market_share_pct,
    ROUND(AVG(price_zar), 2) AS avg_nightly_price_zar,
    ROUND(AVG(minimum_nights), 1) AS avg_min_nights
FROM cape_town_listings
GROUP BY room_type
ORDER BY listing_count DESC;

-- 3. Price Tier Segmentation Using CASE WHEN
SELECT 
    CASE 
        WHEN price_zar < 1000 THEN '1. Budget (< R1,000)'
        WHEN price_zar BETWEEN 1000 AND 2499 THEN '2. Mid-Market (R1,000 - R2,499)'
        WHEN price_zar BETWEEN 2500 AND 4999 THEN '3. Upscale (R2,500 - R4,999)'
        ELSE '4. Luxury (R5,000+)'
    END AS price_segment,
    COUNT(*) AS total_listings,
    ROUND(AVG(price_zar), 2) AS segment_avg_price,
    ROUND(AVG(reviews_per_month), 2) AS avg_monthly_reviews
FROM cape_town_listings
GROUP BY price_segment
ORDER BY price_segment;

-- 4. Commercial Multi-Listing Hosts vs. Individual Hosts
SELECT 
    CASE 
        WHEN calculated_host_listings_count = 1 THEN 'Single-Listing Host'
        WHEN calculated_host_listings_count BETWEEN 2 AND 5 THEN 'Small Portfolio (2-5)'
        ELSE 'Commercial Operator (6+)'
    END AS host_segment,
    COUNT(DISTINCT host_id) AS unique_hosts,
    COUNT(*) AS total_listings,
    ROUND(AVG(price_zar), 2) AS avg_nightly_price_zar,
    ROUND(AVG(availability_365), 1) AS avg_annual_availability
FROM cape_town_listings
GROUP BY host_segment
ORDER BY total_listings DESC;

-- 5. Top 3 Highest-Priced Listings per Room Type (Window Function)
WITH RankedListings AS (
    SELECT 
        id,
        area_label,
        neighbourhood AS municipal_ward,
        room_type,
        bedrooms,
        baths,
        price_zar,
        RANK() OVER (PARTITION BY room_type ORDER BY price_zar DESC, number_of_reviews DESC) AS price_rank
    FROM cape_town_listings
)
SELECT *
FROM RankedListings
WHERE price_rank <= 3;
