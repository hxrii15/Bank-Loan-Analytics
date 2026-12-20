# 🏦 Bank Loan Analytics Dashboard

An end-to-end loan portfolio analysis built with **Excel, MySQL, Power BI and Tableau**. It turns two raw loan datasets into interactive dashboards that show how much was funded, how much came back, and which borrower segments, loan purposes and regions drive the portfolio.

---

## 📌 Problem Statement

Loan data is usually split across multiple files, which makes it hard to answer basic portfolio questions:

- How much money has been lent, and how much has actually been received?
- How has lending grown over the years?
- Which borrower grades and loan purposes carry the most exposure?
- How do loan outcomes (Fully Paid, Current, Charged Off) vary by state?
- Does income or address verification relate to repayment?

This project combines the datasets, cleans them, calculates the key metrics (KPIs), and presents everything in interactive dashboards, so a decision-maker can answer these questions in seconds instead of working through raw tables.

---

## 🔗 Live Dashboards

| Tool | Link |
|------|------|
| Tableau Public | [View the Tableau dashboard](https://public.tableau.com/shared/FFDSZPPPW?:display_count=n&:origin=viz_share_link) |
| Power BI | See the `.pbix` file in this repo and the screenshot below |
| Video walkthrough | https://lnkd.in/p/dqyD-VUT
---

## 📂 Dataset

| File | Format | Description |
|------|--------|-------------|
| `Finance_1.csv` | CSV | [loan and borrower details, e.g. loan amount, interest rate, grade, purpose, verification status] |
| `Finance_2.xlsx` | Excel | [additional loan details, e.g. payments, revolving balance, last payment date] |

The two datasets were cleaned and joined on [common column, e.g. `id`].

---

## 🛠️ Tools & Skills Used

- **Excel:** data cleaning and initial KPI analysis
- **MySQL:** rebuilt the KPI analysis using joins across the two datasets
- **Power BI:** data modelling, DAX measures and interactive dashboard design
- **Tableau:** built the same analysis as a second interactive dashboard

---

## 🔄 Project Workflow

1. **Data cleaning:** cleaned both datasets column by column (handled missing values, data types and formatting).
2. **KPI analysis in Excel:** calculated the required KPIs using formulas and pivot tables (`Analysis.xlsx`).
3. **SQL analysis:** loaded the cleaned data into MySQL and reproduced the same KPIs using joins, with Finance_1 as the first dataset and Finance_2 as the second.
4. **Dashboards:** built an interactive Power BI dashboard with slicers for Year, Verification Status and Grade, and recreated the analysis in Tableau Public.

---

## 📊 Key Metrics

| KPI | Value |
|-----|-------|
| Total Loans | **39,717** |
| Amount Funded | **$435M** |
| Payment Received | **$483M** |
| Average Interest Rate | **12%** |
| Revolving Balance | **$532M** |

---

## 📈 Dashboard Visuals

- **Year-wise Loan Amount:** loan volume by year (2007-2011) with a year-over-year (YoY) growth line
- **Payment Received by Verification Status:** Verified vs Not Verified share of total payments
- **Loan Status by States:** map showing Fully Paid, Current and Charged Off loans by state
- **Revolving Balance by Grade:** revolving balance across credit grades A to G
- **Funded Amount by Loan Purpose:** which purposes receive the most funding
- **Last Payment and Amount by House Ownership:** payments over time by Mortgage, Rent, Own and Other
- **Interactive slicers:** Year, Verification Status and Grade

![Power BI Dashboard].
<img width="1328" height="742" alt="Screenshot 2026-12-20 155233" src="https://github.com/user-attachments/assets/356fe4a1-f07f-4c94-b5b3-8e4b6065bb3d" />


---

## 🔍 Key Insights

- **Verified loans account for 68.19% ($329M)** of the $483M received, and Not Verified loans account for 31.81% ($154M).
- **Lending grew every year from 2007 to 2011**, with 2011 the highest. YoY growth slowed each year, from 525.28% in 2008 to 119.69% in 2011, as the base got larger.
- **Debt consolidation is by far the largest loan purpose**, well ahead of credit card, home improvement and the others.
- **Grade B has the highest revolving balance**, followed by A and C. Balances fall steadily through grades D to G.
- **Borrowers with a mortgage or who rent make the most payments**, far more than those who own their home. Payment volume peaks around 2012.
- Payments received ($483M) exceed the amount funded ($435M), which reflects interest and fees collected on top of principal.

---

## 📁 Repository Structure

```
Bank-Loan-Analytics/
├── Finance_1.csv
├── Finance_2.xlsx
├── Analysis.xlsx          # Excel KPI analysis
├── [SQL script name].sql  # MySQL queries
├── [Dashboard name].pbix  # Power BI dashboard
├── dashboard.png          # Dashboard screenshot
└── README.md
```

---

## ▶️ How to Use

1. Open the `.pbix` file in **Power BI Desktop**.
2. Use the Year, Verification Status and Grade slicers to filter every visual.
3. Run the `.sql` file in MySQL to reproduce the KPI results.
4. Or explore the interactive version on [Tableau Public](https://public.tableau.com/shared/FFDSZPPPW?:display_count=n&:origin=viz_share_link).

> Large files are stored with **Git LFS**. Install it with `git lfs install` before cloning.

---

## 👤 Author

**Hariharan M**
MCA Graduate | Aspiring Data Analyst
🔗 [LinkedIn](https://www.linkedin.com/in/hariharanm-data/)
