# Marketing A/B Testing Analysis
## Project Overview
Analyzed 588,101 user records from a digital ad campaign A/B test 
using MySQL and Excel to measure whether showing ads increased 
conversions compared to a PSA control group, and to identify the 
best day, hour, and ad exposure level for maximizing conversions.
## Tools Used
- **MySQL** — Data import, cleaning and analysis
- **Excel** — Dashboard and chart visualizations
- **Dataset** — Marketing A/B Testing (Kaggle)
## Business Questions Answered
1. How many users saw the ad vs the PSA (control)?
2. What is the overall conversion rate?
3. Which group converted more — ad or PSA?
4. What is the conversion rate difference between groups?
5. Which day of the week had the highest conversions?
6. Which hour of the day had the highest conversions?
7. How does the number of ads shown affect conversion?
## Key Insights
- **Ad group** converted at 2.55% vs **1.79%** for PSA — a 0.76 point (43% relative) lift
- Overall conversion rate across all 588,101 users was **2.52%**
- **Monday** had the highest conversion rate at 3.28%
- **4 PM** was the best-converting hour at 3.08%
- Conversion rate jumped from **0.33%** (1-10 ads) to **13.24%** (50+ ads) as ad exposure increased
- Only **4%** of users were held in the control group, with 96% shown ads
## Dashboard Features
- KPI Cards — Overall Conversion Rate, Ad Group Rate, PSA Group Rate, Conversion Lift
- Conversion Rate: Ad vs PSA
- Conversion Rate by Day of Week
- Conversion Rate by Hour of Day
- Conversion Rate by Ad Exposure
## Dataset
- Source: [Marketing A/B Testing Dataset — Kaggle](https://www.kaggle.com/datasets/faviovaz/marketing-ab-testing)
- Records: 588,101 rows
- Columns: User ID, Test Group, Converted, Total Ads, Most Ads Day, Most Ads Hour
