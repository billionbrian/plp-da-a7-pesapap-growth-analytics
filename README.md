# PesaPap Growth Analytics

## Project Summary

PesaPap is a Kenyan digital-payments startup seeking to understand its growth performance and evaluate the effectiveness of a new onboarding experience. The company recently conducted an A/B experiment where Group B was exposed to a simplified sign-up screen while Group A continued using the existing onboarding process.

This project analyzes user acquisition, transaction behavior, product performance, customer value, retention patterns, and the onboarding experiment. SQL was used to answer business questions, while Python and SQLite were used to build analytical workflows, KPI scorecards, cohort analysis, RFM segmentation, and experiment evaluation.

---

## Repository Structure

```text
plp-da-a7-pesapap-growth-analytics/
│
├── README.md
├── generate_data.py
├── requirements.txt
├── .gitignore
├── pesapap_analysis.ipynb
│
├── sql/
│   └── queries.sql
│
└── reports/
    └── growth_memo.md
```

---

## Dataset Description

The project uses three generated datasets:

### users

Contains customer registration information.

| Column | Description | Key |
|----------|----------|----------|
| user_id | Unique user identifier | Primary Key |
| signup_date | Date of user registration | |
| county | User county | |
| acquisition_channel | Source of acquisition | |

### transactions

Contains transaction activity undertaken by users.

| Column | Description | Key |
|----------|----------|----------|
| txn_id | Unique transaction identifier | Primary Key |
| user_id | User performing transaction | Foreign Key → users.user_id |
| txn_date | Transaction date | |
| product | Product category | |
| amount | Transaction value (KES) | |

### experiment

Contains onboarding experiment assignment and outcomes.

| Column | Description | Key |
|----------|----------|----------|
| user_id | User identifier | Primary Key / Foreign Key |
| group | Experimental group (A or B) | |
| converted | Conversion outcome (1 = Converted, 0 = Not Converted) | |

---

## Data Validation

A validation check was performed to identify records where transaction dates occurred before user signup dates.

This issue was quantified and documented because such records can distort customer lifecycle metrics, retention calculations, and onboarding analyses.

Where appropriate, these records should be excluded from analyses that require a valid customer journey timeline.

---

## Business Questions Addressed

The SQL analysis answers the following business questions:

1. Are there transactions that occurred before user signup dates?
2. How many users were acquired from each acquisition channel?
3. Which counties contributed the highest number of users?
4. Which products generated the highest transaction volume and revenue?
5. Which acquisition channels generated the most revenue?
6. What is the average transaction value by product?
7. How has revenue changed over time?
8. How can customers be segmented by value?
9. What are the month-over-month revenue trends?

Questions involving customer segmentation and revenue trends make use of:

- Common Table Expressions (CTEs)
- CASE WHEN statements
- LAG window functions

---

## KPI Scorecard

The notebook calculates and documents the following KPIs:

| KPI | Definition | Calculation |
|----------|----------|----------|
| Total Users | Registered users | COUNT(user_id) |
| Total Transactions | Successful transactions | COUNT(txn_id) |
| Total Revenue | Value processed through the platform | SUM(amount) |
| Average Transaction Value | Average transaction size | AVG(amount) |
| Conversion Rate | Percentage of converted users | Converted Users ÷ Total Users |
| Monthly Active Users | Active users per month | COUNT(DISTINCT user_id) |
| Retention Rate | Returning users from cohorts | Retained Users ÷ Cohort Size |

---

## Customer Analytics

### RFM Analysis

Customer behavior was evaluated using:

- Recency
- Frequency
- Monetary Value

Users were segmented into value groups based on transaction activity and spending patterns.

### Cohort Retention Analysis

Users were grouped according to signup cohorts to measure retention over time.

Incomplete cohort periods were identified and flagged to avoid misleading retention interpretations.

---

## Experiment Analysis

### Hypotheses

#### Null Hypothesis (H₀)

There is no difference in conversion rates between onboarding Group A and onboarding Group B.

#### Alternative Hypothesis (H₁)

There is a difference in conversion rates between onboarding Group A and onboarding Group B.

### Analysis Performed

- Group balance check
- Conversion rate calculation
- Relative lift computation
- Chi-square test of independence
- 95% confidence interval estimation
- Business interpretation

---

## Technologies Used

- Python
- Pandas
- NumPy
- SQLite
- SciPy
- Jupyter Notebook
- SQL

---

## How to Run

### Step 1: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 2: Generate the Dataset

```bash
python generate_data.py
```

This creates:

```text
users.csv
transactions.csv
experiment.csv
```

### Step 3: Open the Notebook

```bash
jupyter notebook
```

Open:

```text
pesapap_analysis.ipynb
```

### Step 4: Run All Cells

Execute the notebook from top to bottom to:

- Build the SQLite database
- Run SQL analysis
- Generate KPI scorecards
- Create RFM segments
- Produce cohort retention tables
- Evaluate the onboarding experiment

---

## Headline Recommendation

The onboarding experiment indicates that the simplified onboarding experience (Group B) produces a higher conversion rate than the existing onboarding process (Group A).

The observed conversion uplift is approximately 27% relative to the control experience. If statistical testing confirms significance (p-value < 0.05 and confidence interval excluding zero), PesaPap should roll out onboarding version B to all users.

The company should continue monitoring retention and long-term customer value after implementation to ensure that increased conversions translate into sustainable growth.

---

## Author

PLP Data Analytics Assignment – PesaPap Growth Analytics
