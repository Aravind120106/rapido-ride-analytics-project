Rapido Ride Analytics Dashboard

A Power BI and SQL analysis of 5,000 ride bookings across 4 cities (Mumbai, Bangalore, Chennai, Hyderabad), 3 vehicle types (Auto, Bike, Cab) and 3 payment methods (Cash, UPI, Card), covering Jan to Oct 2026.

Note: This is a practice dataset, built to demonstrate dashboard design, SQL and analysis skills. It is not real Rapido data.

TOOLS

Power BI, SQL (MySQL), Excel and CSV, GitHub

DASHBOARD

2 pages: Rapido Overview (KPI cards, revenue trend, vehicle, city and payment breakdowns) and Cancellation Analysis (cancellation rate by city, vehicle type and payment method).

![Overview](overview.png)

![Cancellation Analysis](cancellation_analysis.png)

KEY FINDINGS

- 2,494 of 5,000 bookings (49.9%) were cancelled.
- The rate was similar across segments: cities 48.7% to 51.7%, vehicle types 49.4% to 50.4%, payment methods 49.5% to 50.5%.
- Completed-ride revenue was 4,11,986 (average 164 per ride). Mumbai led with 26.8% of revenue and the lowest cancellation rate (48.7%). Bangalore had the lowest revenue and the highest cancellation rate (51.7%).
- Cancellations peaked in June (53.5%) and April (53.0%).
- Fares showed almost no relationship with trip distance (correlation -0.03), a data-quality point worth checking in real data.

RECOMMENDATIONS

- Record the cancellation reason and driver acceptance time.
- Count revenue from completed rides only.

FILES

- Rapido_Ride_Data.csv: raw data
- Rapido_Cleaned_Data.csv: cleaned data used in Power BI
- Rapido_Ride_Analytics_Dashboard.pbix: Power BI dashboard
- Rapido_SQL_Analysis.sql: 6 SQL queries (revenue, cancellation, monthly trend, average fare)
- overview.png and cancellation_analysis.png: dashboard screenshots
