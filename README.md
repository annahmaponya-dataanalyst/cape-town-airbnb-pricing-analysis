# Cape Town Short-Term Rental Pricing & Market Analysis (Python | SQL | Tableau)

## Business Objective
Short-term rental hosts, property investors, and tourism analysts in Cape Town need data-driven pricing benchmarks to maximize occupancy and revenue across diverse coastal and urban wards. This end-to-end project analyzes **22,966 Cape Town Airbnb listings** using **Python**, **SQL**, and **Tableau Public** to uncover spatial pricing premiums, property-size elasticity, and predictive price drivers.

## Data Wrangling & Regex Feature Engineering
* **Outlier & Quality Control:** Filtered out zero/missing rates and capped the top 5% ultra-luxury outliers (`> R13,000/night`) to model **20,495 representative listings** (`R160` min, `R1,886` median, `R13,000` max).
* **Regex Text Extraction:** Extracted structured property attributes embedded inside unstructured listing titles (`name`), engineering `bedrooms`, `beds`, `baths`, `rating`, and `area_label` features.
* **SQL Market Aggregation:** Queried the cleaned dataset via SQLite (`cape_town_market_queries.sql`) using `GROUP BY`, `HAVING`, `CASE WHEN` segmentation, and `RANK()` window functions.

## Exploratory Data Analysis & SQL Ward Insights
![Exploratory Data Analysis](eda_cape_town_pricing.png)

* **Atlantic Seaboard & Luxury Ward Premiums:** **Ward 62** (`R4,160.05/night`, 508 listings) and **Ward 54** (`R4,049.43/night`, 2,509 listings) command the highest average nightly rates, while **Ward 115** (Cape Town CBD / Foreshore / Green Point) leads market volume with **4,318 listings** and **148,555 reviews** (`R2,843.52/night`).
* **Property Capacity Scaling:** Median nightly prices scale steeply with regex-extracted bedroom count-rising from ~`R1,200` (1 bedroom) to ~`R2,500` (2 bedrooms), ~`R3,800` (3 bedrooms), and ~`R6,900` (5 bedrooms).

## Predictive Pricing Model Comparison
Evaluated on a 20% hold-out test set (`4,099` properties):

| Model | $R^2$ Score | RMSE (ZAR) | MAE (ZAR) |
| :--- | :---: | :---: | :---: |
| **Ridge Linear Regression** (Baseline) | 0.4681 | R1,725.14 | R1,174.71 |
| **Random Forest Regressor** | **0.6480** | **R1,403.34** | **R897.46** |

![Model Results and Feature Importance](model_cape_town_pricing.png)

## Key Price Drivers & Recommendations
1. **Bathroom & Capacity Ratios Matter Most:** Regex-extracted `baths` ranked as the #1 driver of nightly pricing (`> 0.43` feature importance), outperforming raw bedroom count-indicating that en-suite/multi-bathroom layouts justify significant rate premiums.
2. **Micro-Location Precision:** Continuous `longitude` and `latitude` coordinates ranked #2 and #3, capturing coastal proximity premiums within the same municipal ward.
3. * **Interactive Market Exploration:** [Explore the Live Cape Town Airbnb Pricing Dashboard on Tableau Public]https://public.tableau.com/views/CapeTownShort-TermRentalPricingMarketAnalysis/CapeTownShort-TermRentalPricingMarketAnalysis?:language=en-US&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link

## Tools Used
* **Python:** `pandas`, `NumPy`, `scikit-learn`, `Matplotlib`, `Seaborn`, `sqlite3`
* **SQL:** Aggregations, `CASE WHEN` segmentation, Common Table Expressions (CTEs), Window Functions (`RANK()`)
* **Visualization:** Tableau Public
