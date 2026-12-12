# Hotel Booking Data Analysis

## Project Overview

This project focuses on analyzing hotel booking data to identify booking trends, customer behavior, cancellation patterns, and hotel performance.

The analysis was conducted using **Python (Pandas), SQL, and Power BI** to demonstrate different approaches to data cleaning, exploratory data analysis, business problem-solving, and data visualization.

The project uses the Hotel Booking Demand dataset, which contains booking information for a City Hotel and a Resort Hotel.

## Tools & Technologies

- **Python:** Data cleaning, data manipulation, and exploratory data analysis.
- **Pandas:** Data analysis and business question exploration.
- **SQL (MySQL):** Data querying, aggregation, and business analysis.
- **Power BI:** Interactive dashboards and data visualization.
- **Jupyter Notebook:** Python analysis environment.

## Dataset

The project uses the [Hotel Booking Demand Dataset](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand) from Kaggle.

The dataset contains hotel booking records, including:

- Hotel type
- Arrival dates
- Number of guests
- Length of stay
- Average Daily Rate (ADR)
- Customer type
- Market segment
- Lead time
- Booking cancellation status

**Note:** The original CSV dataset is not included in this repository because of its file size. Please download it from Kaggle to reproduce the analysis.

## Project Structure

```text
hotel-booking-analysis/
│
├── python/
│   └── hotel_booking_analysis.ipynb
│
├── sql/
│   └── hotel_booking_analysis.sql
│
├── powerbi/
│   └── hotel_booking_dashboard.pbix
│
├── images/
│   ├── dashboard_page1.png
│   └── dashboard_page2.png
││
├── requirements.txt
└── README.md
```

## Data Cleaning

Data preparation was performed before analysis.

Key cleaning steps included:

- Removing duplicate records.
- Handling missing values.
- Checking data types.
- Removing invalid booking records where appropriate.
- Creating additional columns for analysis, including total nights.
- Preparing a clean dataset for further analysis.

The cleaned dataset contains **87,396 records and 32 columns**.

## Exploratory Data Analysis & Business Questions

The project explores several business questions using both Pandas and SQL.

Examples include:

1. How many total bookings are recorded?
2. Which hotel type receives more bookings?
3. What is the overall booking cancellation rate?
4. Which customer type has the highest cancellation rate?
5. Which countries generate the most bookings?
6. Which market segment contributes the most bookings?
7. How do booking trends change across months?
8. What is the average daily rate (ADR) by month?
9. What is the average length of stay for each hotel type?
10. How does lead time relate to booking cancellations?

## Key Findings

Some of the main findings from the analysis include:

- The dataset contains 87,396 bookings after cleaning.
- City Hotel has a higher cancellation rate (30.21%) than Resort Hotel (23.71%).
- The overall cancellation rate is approximately 27.5%.
- Transient customers have the highest cancellation rate (30.32%).
- Online Travel Agencies (Online TA) are the largest market segment.
- Portugal is the country with the highest number of bookings.

## Power BI Dashboard

An interactive Power BI dashboard was developed to present the analysis and make the findings easier to explore.

### Page 1 – Booking Overview

This page focuses on overall booking performance, booking trends, and customer behavior.

![Booking Overview](images/dashboard_page1.png)

### Page 2 – Cancellation Analysis

This page focuses on booking cancellations and the factors associated with cancellation behavior.

![Cancellation Analysis](images/dashboard_page2.png)

## How to Explore This Project

1. Download the original dataset from Kaggle.
2. Open the Python notebook to explore the data cleaning and analysis process.
3. Review the SQL file to see the business queries.
4. Open the Power BI file to explore the interactive dashboard.

**Note:** The Power BI report may require reconnecting the dataset to your local CSV file before it can be refreshed.

## Project Goal

The goal of this project is to strengthen practical Data Analytics skills and demonstrate the ability to transform raw data into meaningful business insights using Python, SQL, and Power BI.

---

**Author:** medisa