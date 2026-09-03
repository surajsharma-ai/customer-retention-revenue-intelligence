# Customer Intelligence & Revenue Optimization Platform

[![SQL](https://img.shields.io/badge/SQL-MySQL-00758F?style=flat&logo=mysql&logoColor=white)](#)
[![Excel](https://img.shields.io/badge/Excel-Dashboards-217346?style=flat&logo=microsoft-excel&logoColor=white)](#)
[![Star Schema](https://img.shields.io/badge/Data_Warehouse-Star_Schema-blueviolet?style=flat)](#)
[![Predictive Analytics](https://img.shields.io/badge/Analytics-RFM_%7C_CLV_%7C_Churn_Scoring-orange?style=flat)](#)
[![License](https://img.shields.io/badge/License-MIT-green?style=flat)](#)

---

## 📌 Executive Overview

Customer acquisition is expensive, and retaining existing customers is critical for sustainable long-term revenue growth.

This project delivers an enterprise-grade **Customer Intelligence & Revenue Optimization Platform** designed to analyze customer transactional and behavioral data, detect early churn signals, perform advanced customer segmentation, and prescribe targeted retention actions.

The platform bridges relational data warehousing, multi-factor SQL predictive analytics, automated pipelines, and interactive C-suite Excel dashboards to simulate real-world decision-making across revenue operations, marketing, and customer success teams.

---

## 🎯 Project Objectives

- **Analyze Purchasing Behavior:** Capture transaction grain, order frequencies, average order value (AOV), and gross/net margin profitability.
- **Identify High-Value Customers:** Calculate Customer Lifetime Value (CLV) and assign tiered account statuses (Platinum, Gold, Silver, Bronze).
- **Segment Customer Base:** Perform algorithmic RFM (Recency, Frequency, Monetary) segmentation across customer cohorts.
- **Predict Churn Risk:** Implement a 7-factor weighted scoring model (0–14 scale) evaluating purchase inactivity, engagement drop, cart abandons, and support ticket dissatisfaction (CSAT).
- **Quantify Financial Exposure:** Calculate dynamic **Revenue-at-Risk** to protect top-line revenue before customers churn.
- **Analyze Retention Cohorts:** Measure cohort retention decay across 12-month acquisition cycles.
- **Evaluate Channel ROI:** Measure Customer Acquisition Cost (CAC), Return on Ad Spend (ROAS), and channel quality.
- **Automate Business Reporting:** Provide one-click monthly executive rollups and automated customer tier recalculation stored procedures.
- **Simulate Revenue Scenarios:** Enable what-if scenario testing in Excel to evaluate the financial impact of retention gains and churn reduction.

---

## 🛠️ Tech Stack

| Component | Tool / Technology | Purpose |
| :--- | :--- | :--- |
| **Database Engine** | MySQL 8.0+ | Relational data warehouse, star schema, indexing, and transactional integrity |
| **Analytics & Modeling** | SQL (Views, CTEs, Window Functions) | CLV modeling, RFM segmentation, 7-factor churn scoring, Pareto & Cohort analysis |
| **Pipeline Automation** | SQL Stored Procedures | One-click monthly executive reporting and dynamic tier status recalculation |
| **Business Intelligence** | Microsoft Excel (Pivot Tables, Power Query, Dynamic Modeling) | Interactive executive KPI cards, drill-downs, channel attribution, and what-if revenue simulation |
| **Version Control & CI** | Git & GitHub | Codebase version control, schema migrations, and documentation showcase |

---

## 🏛️ System & Workflow Architecture

The platform is structured into **6 modular architectural stages**, flowing seamlessly from raw telemetry ingestion to automated data pipelines, analytical modeling, interactive BI dashboards, and strategic business interventions:

```
Data Ingestion ──► Star Schema Warehouse ──► Analytics & Churn Engine ──► Automation Pipelines ──► Interactive Dashboards ──► Strategic Revenue Actions
```

### High-Resolution Architecture Workflow Diagram

![Customer Intelligence Platform Workflow Architecture](Screenshots/workflow_architecture.png)

---

### Interactive Native Workflow Diagram (GitHub Mermaid)

```mermaid
flowchart TD
    subgraph S1["1. DATA INGESTION & SOURCE LAYER"]
        D1["dim_customer<br/>(Demographics, City, Age, Signup Date)"]
        D2["dim_channel<br/>(Acquisition Channel, CPA)"]
        D3["dim_product<br/>(Product Master, SKU, Price, Cost)"]
        D4["dim_date<br/>(Calendar Dimension, Cohort Keys)"]
        E1["customer_activity<br/>(Sessions, Pageviews, Cart Abandonment)"]
        E2["support_tickets<br/>(Issue Types, SLA, CSAT 1-5 Scores)"]
    end

    subgraph S2["2. STAR SCHEMA DATA WAREHOUSE"]
        F1["fact_sales<br/>(Grain: Line-Item Order Transactions)<br/>sale_id, customer_id, product_id, date_id, channel_id, revenue, profit"]
        IDX["High-Performance Indexing<br/>Composite B-Tree Indexes on Customer, Date & Sales"]
        D1 -->|1:N| F1
        D2 -->|1:N| F1
        D3 -->|1:N| F1
        D4 -->|1:N| F1
        F1 --- IDX
    end

    subgraph S3["3. ANALYTICS & CHURN PREDICTION ENGINE"]
        A1["CLV Analysis & Tiering<br/>(AOV × Frequency × Lifespan | Platinum to Bronze)"]
        A2["RFM Segmentation<br/>(NTILE Scoring: Champions, Loyal, At-Risk, Lost)"]
        A3["Pareto Analysis (80/20 Rule)<br/>(Cumulative Revenue Distribution & Concentration)"]
        A4["Predictive Churn Risk Engine<br/>(7-Factor Scoring Algorithm: 0-14 Scale | Critical, High, Med, Low)"]
        A5["Cohort Retention Matrix<br/>(Month 0 to Month 12+ Cohort Tracking)"]
        A6["Channel Performance Analytics<br/>(CAC vs. LTV, ROAS & Channel Quality)"]
        A7["Prescriptive Recommendations<br/>(Segment Action Plans & Channel Routing)"]
    end

    subgraph S4["4. AUTOMATION & PIPELINES"]
        P1["SP: generate_monthly_report()<br/>(Automated Executive Rollup & Churn Alerts)"]
        P2["SP: update_customer_tiers()<br/>(Dynamic Loyalty Tier & Active Status Sync)"]
    end

    subgraph S5["5. BUSINESS INTELLIGENCE & DASHBOARDS"]
        B1["Executive Overview Dashboard<br/>(Executive_dashboard.xlsx)"]
        B2["Customer Segmentation BI<br/>(segmentation_dashboard.xlsx)"]
        B3["Churn Risk & Exposure BI<br/>(churn_dashboard.xlsx)"]
        B4["Marketing Channel BI<br/>(channel_dashboard.xlsx)"]
        B5["Revenue & Churn Simulator<br/>(revenue_simulator_dashboard.xlsx)"]
    end

    subgraph S6["6. STRATEGIC BUSINESS IMPACT & INTERVENTIONS"]
        ACT1["VIP Rewards & Retention Programs<br/>(Exclusive Perks & Concierge Service for Champions)"]
        ACT2["Urgent Churn Interventions<br/>(Targeted SMS/Calls & Win-Back Offers for Critical Risk)"]
        ACT3["CX Quality & SLA Remediation<br/>(Address Delivery/Refund Bottlenecks & Low CSAT)"]
        ACT4["Growth & Budget Optimization<br/>(Reallocate Ad Spend to High-ROAS Acquisition Channels)"]
    end

    %% Pipeline Interconnections
    F1 --> A1 & A2 & A3 & A5 & A6
    E1 & E2 --> A4
    F1 --> A4
    A1 & A2 & A4 --> A7
    A1 & A2 & A4 & F1 --> P1 & P2
    P1 & P2 & A1 & A2 & A4 & A6 --> B1 & B2 & B3 & B4 & B5
    B1 & B2 & B3 & B4 & B5 --> ACT1 & ACT2 & ACT3 & ACT4

    %% Styling
    classDef stage1 fill:#082f49,stroke:#0284c7,stroke-width:2px,color:#f0f9ff;
    classDef stage2 fill:#1e1b4b,stroke:#4f46e5,stroke-width:2px,color:#e0e7ff;
    classDef stage3 fill:#2e1065,stroke:#9333ea,stroke-width:2px,color:#fae8ff;
    classDef stage4 fill:#064e3b,stroke:#059669,stroke-width:2px,color:#ecfdf5;
    classDef stage5 fill:#14532d,stroke:#16a34a,stroke-width:2px,color:#f0fdf4;
    classDef stage6 fill:#451a03,stroke:#d97706,stroke-width:2px,color:#fef3c7;

    class D1,D2,D3,D4,E1,E2 stage1;
    class F1,IDX stage2;
    class A1,A2,A3,A4,A5,A6,A7 stage3;
    class P1,P2 stage4;
    class B1,B2,B3,B4,B5 stage5;
    class ACT1,ACT2,ACT3,ACT4 stage6;
```

---

### Architectural Breakdown by Stage

#### Stage 1: Data Ingestion & Source Layer
- **Master Dimension Entities:** `dim_customer`, `dim_channel`, `dim_product`, and `dim_date` establishing reference data.
- **Behavioral Telemetry:** `customer_activity` captures digital engagement logs including session frequency, page views, dwell time, and shopping cart abandonments.
- **Customer Support Logs:** `support_tickets` tracks operational friction points, issue types (Billing, Product, Delivery, Refund, Technical), resolution SLA times, and customer satisfaction (CSAT) scores.

#### Stage 2: Star Schema Data Warehouse
- **Central Fact Table (`fact_sales`):** Connects orders to dimensions at line-item granularity, tracking transaction revenue, product cost of goods sold (COGS), discount percentages, and realized net profit.
- **Performance Indexing Tier:** Dedicated composite B-Tree indexes (`idx_sales_cust_date`, `idx_activity_customer`, `idx_ticket_customer`, etc.) ensure sub-second execution on complex analytical queries across thousands of records.

#### Stage 3: SQL Analytics & Predictive Modeling Engine
- **Customer Lifetime Value (`vw_clv_analysis`):** Calculates historical and predictive CLV based on AOV, order frequency, and retention span, assigning customers into VIP tiers (Platinum, Gold, Silver, Bronze).
- **RFM Customer Segmentation (`vw_rfm_segmentation`):** Distributes customers across 11 behavioral segments using recency, frequency, and monetary quantile ranks.
- **Pareto Analysis (80/20 Rule):** Computes cumulative revenue curves to identify the vital 20% of customers driving 80% of revenue.
- **7-Factor Churn Risk Model (`vw_churn_risk`):** Scores risk from 0 to 14 points, assigns Risk Levels (Critical, High, Medium, Low), isolates the primary root-cause reason, and calculates financial **Revenue-at-Risk**.
- **Cohort Retention Analysis:** Measures cohort retention percentages from Month 0 through Month 12+.
- **Channel Economics:** Computes CAC, ROAS, and customer quality metrics per marketing acquisition channel.
- **Prescriptive Recommendation Engine (`vw_recommendations`):** Maps segments and risk categories directly to targeted intervention strategies and prioritized communication channels.

#### Stage 4: Automation & Pipeline Maintenance
- **Monthly Rollup Procedure (`generate_monthly_report`):** One-click executive summary procedure extracting monthly revenue, profit, AOV, churn alerts, top 10 customers, and segment distributions.
- **Tier Synchronization Procedure (`update_customer_tiers`):** Stored procedure automating dynamic customer tier recalculation and active/inactive status maintenance.

#### Stage 5: Business Intelligence & Interactive Dashboards
- Five purpose-built Excel workbooks featuring dynamic Pivot Tables, slicers, trend charts, and conditional formatting for executive stakeholders and operational managers.

#### Stage 6: Strategic Business Impact & Interventions
- Converts analytical intelligence into actionable operational plays: VIP concierge perks, win-back retention discounts, customer support triage, and marketing budget reallocations.

---

## 🗄️ Database Schema & Data Warehouse Design

The platform uses a **Star Schema** architecture optimized for analytical query performance:

```
                 ┌───────────────┐
                 │  dim_channel  │
                 └───────┬───────┘
                         │ 1:N
┌──────────────┐         │         ┌───────────────┐
│ dim_customer ├─────────┼─────────┤  dim_product  │
└──────┬───────┘         │         └───────┬───────┘
       │ 1:N             ▼ 1:N             │ 1:N
       │          ┌──────────────┐         │
       └─────────►│  fact_sales  │◄────────┘
                  └──────┬───────┘
                         │ 1:N
                         ▲
                 ┌───────┴───────┐
                 │   dim_date    │
                 └───────────────┘

Operational Satellite Tables:
  • customer_activity (1:N from dim_customer)
  • support_tickets   (1:N from dim_customer)
```

---

## 📊 Key Analytics Models

### 1. Customer Lifetime Value (CLV)
$$\text{CLV} = \text{Average Order Value (AOV)} \times \text{Purchase Frequency} \times \text{Customer Lifespan}$$

| Customer Tier | Annual Spend / CLV Threshold | Strategic Playbook |
| :--- | :--- | :--- |
| **Platinum** | > \$3,000 | Dedicated account manager, VIP concierge, zero-friction support |
| **Gold** | \$1,500 – \$3,000 | Loyalty rewards, early access to sales, priority delivery |
| **Silver** | \$500 – \$1,500 | Upsell & cross-sell campaigns, category bundle discounts |
| **Bronze** | < \$500 | Educational onboarding, second-purchase discount incentives |

---

### 2. Algorithmic RFM Segmentation
Customers are scored across three dimensions:
- **Recency (R):** Days elapsed since the customer's last order.
- **Frequency (F):** Total number of distinct orders placed.
- **Monetary (M):** Total net revenue generated by the customer.

| RFM Segment | Characteristics | Recommended Strategy |
| :--- | :--- | :--- |
| **Champions** | Bought recently, buy often, highest spenders | Reward loyalty, early product access, brand ambassadors |
| **Loyal Customers** | Steady repeat buyers, responsive to promotions | Upsell higher-value products, offer referral perks |
| **Potential Loyalists** | Recent buyers with above-average spend | Onboarding nurture flows, loyalty membership invitations |
| **Recent Customers** | Purchased recently but low frequency | Welcome email series, prompt second purchase |
| **At Risk** | Spent big in the past, haven't purchased recently | High-priority win-back offers, personalized phone/email outreach |
| **Need Attention** | Above-average frequency/value, recency slipping | Limited-time reactivation discounts, feedback surveys |
| **Lost Customers** | Lowest recency, frequency, and monetary scores | Low-cost reactivation campaigns or archive |

---

### 3. Predictive Churn Risk Model (0–14 Score)

The churn risk model evaluates **7 behavioral and operational risk factors**:

| Risk Factor | Criteria | Weight / Points |
| :--- | :--- | :---: |
| **Purchase Recency** | > 90 days inactive / > 60 days / > 30 days | 5 / 3 / 1 pts |
| **Website Engagement** | 0 sessions in 30 days / < 3 sessions | 2 / 1 pts |
| **Customer Satisfaction (CSAT)** | Average CSAT < 2.0 / < 3.0 | 3 / 2 pts |
| **Unresolved Critical Tickets** | Unresolved 'High' or 'Critical' tickets > 0 | 2 pts |
| **Support Ticket Volume** | 3 or more support tickets logged | 1 pt |
| **Declining Frequency** | Orders prior 3m > 0 and orders last 3m = 0 | 2 pts |
| **Cart Abandonment** | 2 or more abandoned shopping carts | 1 pt |

#### Risk Categorization & Financial Exposure
- **Critical Risk (10–14 pts):** 90% probability of churn $\rightarrow \text{Revenue at Risk} = \text{Total Spend} \times 0.90$
- **High Risk (7–9 pts):** 65% probability of churn $\rightarrow \text{Revenue at Risk} = \text{Total Spend} \times 0.65$
- **Medium Risk (4–6 pts):** 35% probability of churn $\rightarrow \text{Revenue at Risk} = \text{Total Spend} \times 0.35$
- **Low Risk (0–3 pts):** Healthy, active engagement $\rightarrow \text{Revenue at Risk} = \text{Total Spend} \times 0.10$

---

### 4. Prescriptive Recommendations Engine

| Priority | Customer Segment | Risk Level | Action Plan | Primary Channel |
| :---: | :--- | :--- | :--- | :--- |
| **1** | Cannot Lose Them | Critical / High | Executive outreach, customized commercial terms, dedicated support | Phone Call + Personal Email |
| **2** | Champions | Low / Medium | VIP rewards, early product previews, personal loyalty manager | Personal Email + App Notification |
| **3** | At Risk | Critical / High | Urgent retention package, 20% win-back voucher, priority support | Email + SMS + Phone |
| **4** | Loyal Customers | Low / Medium | Tier upgrade bonuses, anniversary rewards, referral incentives | Email + App Notification |
| **5** | Need Attention | Medium | Time-sensitive re-engagement discount, customer satisfaction survey | Email + App Notification |
| **6** | About to Sleep | High | Win-back discount (15%), "We miss you" messaging, free shipping voucher | Email + SMS |

---

## 📈 Interactive Excel Dashboards Showcase

The business intelligence layer consists of five interactive Excel dashboards:

### 1. Executive Overview Dashboard
> **C-Suite KPI Control Center:** Tracks top-line revenue, active customer counts, blended churn rate, average CLV, and monthly revenue trajectory.
![Executive Dashboard](Screenshots/Executive_dashboard.png)

---

### 2. Customer Segmentation Dashboard
> **RFM & Tier Analysis:** Visualizes customer distribution across behavioral segments, revenue contribution per segment, and customer tier migration.
![Segmentation Dashboard](Screenshots/sementation-Dashboard.png)

---

### 3. Churn Risk & Revenue Exposure Dashboard
> **Early Warning & Retention Center:** Identifies customers in Critical and High risk brackets, monitors total revenue at risk, and details primary churn root causes.
![Churn Risk Dashboard](Screenshots/churn-risk%20dashboard.png)

---

### 4. Marketing Channel Performance Dashboard
> **Acquisition Economics:** Compares Customer Acquisition Cost (CAC) against Customer Lifetime Value (LTV), showing ROAS and channel volume.
![Channel Dashboard](Screenshots/channel-dashboard.png)

---

### 5. Revenue & Churn Simulator Dashboard
> **What-If Scenario Modeling:** Allows decision makers to test interactive scenarios—such as evaluating revenue lift from reducing churn by 5% or boosting repeat purchase frequency.
![Revenue Simulator Dashboard](Screenshots/Revenue-simulator.png)

---

## 📂 Repository Structure

```
customer-retention-revenue-intelligence/
├── Documentation/
│   ├── CHANDIGARH UNIVERSITY.docx       # Project academic & technical documentation
│   ├── workflow_architecture.png        # High-resolution architecture workflow diagram (PNG)
│   └── workflow_architecture.svg        # Scalable vector architecture diagram (SVG)
│
├── Excel_Dashboard/
│   ├── Executive_dashboard.xlsx          # Executive KPI overview workbook
│   ├── segmentation_dashboard.xlsx       # RFM segmentation & customer tier workbook
│   ├── churn_dashboard.xlsx              # Churn risk & revenue-at-risk workbook
│   ├── channel_dashboard.xlsx            # Marketing channel CAC vs. LTV workbook
│   └── revenue_simulator_dashboard.xlsx  # What-if revenue scenario simulator workbook
│
├── SQL_Scripts/
│   ├── 01_Setup/
│   │   ├── 01_create_database.sql       # Database creation & initialization
│   │   ├── 02_dimension_tables.sql      # Star schema dimension tables (dim_*)
│   │   ├── 03_fact_table.sql            # Central transactional fact table (fact_sales)
│   │   ├── 04_operational_tables.sql    # Event tracking (activity, support tickets)
│   │   └── 05_indexes.sql               # B-Tree performance optimization indexes
│   │
│   ├── 02_Data_generation/
│   │   ├── 01_channels.sql              # Marketing acquisition channel seeds
│   │   ├── 02_products.sql              # Product catalog data seeds
│   │   ├── 03_dates.sql                 # Date dimension & calendar seeds
│   │   ├── 04_customers.sql             # Customer profile demographic seeds
│   │   ├── 05_sales.sql                 # Historical order transaction seeds
│   │   └── 06_activity_and_support.sql  # Web telemetry & support ticket seeds
│   │
│   ├── 03_Analytics/
│   │   ├── 01_customer_lifetime_value.sql # CLV calculation & tiering view
│   │   ├── 02_rfm_segmentation.sql      # RFM quantile scoring & segment view
│   │   ├── 03_cohort_retention.sql      # 12-month cohort retention matrix
│   │   ├── 04_pareto_analysis.sql       # 80/20 cumulative revenue distribution
│   │   ├── 05_churn_risk_model.sql      # 7-factor churn scoring & risk view
│   │   ├── 06_channel_performance.sql   # CAC, ROAS & channel efficiency view
│   │   ├── 07_monthly_trends.sql        # MoM revenue & order growth view
│   │   └── 08_recommendations.sql       # Prescriptive action matrix view
│   │
│   ├── 04_Automation/
│   │   ├── 01_monthly_report.sql        # Automated monthly reporting stored procedure
│   │   └── 02_tier_update.sql           # Dynamic tier maintenance stored procedure
│   │
│   └── 05_Export/                       # Automated export scripts & staging
│
├── Screenshots/
│   ├── workflow_architecture.png        # Workflow architecture visual
│   ├── workflow_architecture.svg        # Workflow architecture vector SVG
│   ├── Executive_dashboard.png          # Executive dashboard screenshot
│   ├── sementation-Dashboard.png        # Customer segmentation screenshot
│   ├── churn-risk dashboard.png         # Churn risk dashboard screenshot
│   ├── channel-dashboard.png            # Channel performance screenshot
│   └── Revenue-simulator.png            # Revenue simulator screenshot
│
├── generate_architecture_diagram.py     # Python script to generate architecture visuals
├── .gitignore                           # Git ignore rules for office temp & cache files
└── README.md                            # Comprehensive project documentation
```

---

## 🚀 Execution & Setup Guide

To replicate this platform locally in MySQL:

1. **Initialize Database & Tables:**
   Execute scripts in sequential order:
   ```sql
   SOURCE SQL_Scripts/01_Setup/01_create_database.sql;
   SOURCE SQL_Scripts/01_Setup/02_dimension_tables.sql;
   SOURCE SQL_Scripts/01_Setup/03_fact_table.sql;
   SOURCE SQL_Scripts/01_Setup/04_operational_tables.sql;
   SOURCE SQL_Scripts/01_Setup/05_indexes.sql;
   ```

2. **Ingest Synthetic Data:**
   ```sql
   SOURCE SQL_Scripts/02_Data_generation/01_channels.sql;
   SOURCE SQL_Scripts/02_Data_generation/02_products.sql;
   SOURCE SQL_Scripts/02_Data_generation/03_dates.sql;
   SOURCE SQL_Scripts/02_Data_generation/04_customers.sql;
   SOURCE SQL_Scripts/02_Data_generation/05_sales.sql;
   SOURCE SQL_Scripts/02_Data_generation/06_activity_and_support.sql;
   ```

3. **Deploy Analytics Views:**
   ```sql
   SOURCE SQL_Scripts/03_Analytics/01_customer_lifetime_value.sql;
   SOURCE SQL_Scripts/03_Analytics/02_rfm_segmentation.sql;
   SOURCE SQL_Scripts/03_Analytics/03_cohort_retention.sql;
   SOURCE SQL_Scripts/03_Analytics/04_pareto_analysis.sql;
   SOURCE SQL_Scripts/03_Analytics/05_churn_risk_model.sql;
   SOURCE SQL_Scripts/03_Analytics/06_channel_performance.sql;
   SOURCE SQL_Scripts/03_Analytics/07_monthly_trends.sql;
   SOURCE SQL_Scripts/03_Analytics/08_recommendations.sql;
   ```

4. **Deploy Automation Procedures:**
   ```sql
   SOURCE SQL_Scripts/04_Automation/01_monthly_report.sql;
   SOURCE SQL_Scripts/04_Automation/02_tier_update.sql;
   ```

5. **Generate a Monthly Report:**
   ```sql
   CALL generate_monthly_report(2026, 3);
   ```

6. **Explore Excel Dashboards:**
   Open any workbook from `Excel_Dashboard/` to explore interactive slicers, pivot tables, and what-if simulators.

---

## 🔮 Future Roadmap

- [ ] **Machine Learning Churn Prediction:** Train XGBoost / Random Forest classification models to predict churn probabilities with feature importance scoring.
- [ ] **Real-Time Pipeline (dbt + Airflow):** Transition SQL scripts to orchestrated dbt models scheduled via Apache Airflow.
- [ ] **Cloud Data Warehouse Migration:** Port star schema to Snowflake or Google BigQuery with automated dbt documentation.
- [ ] **Interactive Web BI App:** Deploy a Streamlit / Power BI dashboard connected directly to the analytical database.

---

## 👨‍💻 Author

**Suraj Sharma**  
*MCA (Artificial Intelligence & Machine Learning)*  
Chandigarh University  

- **GitHub:** [@surajsharma-ai](https://github.com/surajsharma-ai)
- **Domain:** Data Analytics, Machine Learning & Business Intelligence Systems

---

## 📜 License

This project is licensed under the MIT License — feel free to use, modify, and reference for educational and portfolio purposes.
