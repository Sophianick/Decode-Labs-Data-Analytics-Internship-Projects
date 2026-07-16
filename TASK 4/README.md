# Decode Labs Task 4: Data Visualization

## Overview

This project is the fourth task of my Decode Labs Data Analytics Internship. The objective was to build an interactive Power BI dashboard that communicates key business insights from an e-commerce sales dataset.

---

## Dataset

- Rows: 1,200
- Columns: 14

The dataset contains customer orders, products, payment methods, referral sources, order status, sales values, and shipping information.

---

## Data Preparation

Before visualization, the dataset was prepared by:

- Checking for duplicate records.
- Identifying missing values.
- Replacing missing CouponCode values with **"No Coupon Used."**
- Verifying data consistency.

---

## Data Modeling

A Date Table was created to enable time intelligence.

Additional columns created:

- Year
- Month
- Month Number
- Quarter

The Date Table was linked to the Sales table using the Date field.

---

## DAX Measures

The following measures were created:

- Total Revenue
- Total Orders
- Total Customers
- Total Quantity Sold
- Average Order Value

---

## Dashboard Visualizations

- Monthly Revenue Trend
- Revenue by Product
- Orders by Product
- Revenue by Referral Source
- Orders by Referral Source
- Payment Method Usage by Customers
- Order Status Distribution

---

## Key Insights

- Revenue peaked in June following steady growth from April.
- Chair generated the highest revenue.
- Printer recorded the highest number of orders.
- Instagram generated the highest number of customer orders.
- Customers preferred online payment methods.
- Cancelled orders represented the largest order status.

---

## Tools Used

- Microsoft Excel
- Microsoft Power BI
- DAX

---

## Files Included

- `Task4_PowerBI.pbix`
- `Dashboard.png*
- `Task4_Report.docx`
- `README.md`

---

