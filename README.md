# 🛡️ Mission SafeCity – Women's Safety Analytics Platform

> **An end-to-end Data Analytics & Business Intelligence project that transforms synthetic women's safety data into actionable insights using Python, SQL, and Power BI.**

![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)
![Python](https://img.shields.io/badge/Python-Data%20Analytics-blue?logo=python)
![SQL](https://img.shields.io/badge/SQL-Database-orange)
![DAX](https://img.shields.io/badge/DAX-Measures-green)
![Git](https://img.shields.io/badge/Git-Version%20Control-red?logo=git)
![License](https://img.shields.io/badge/License-Portfolio-success)

---

# 📑 Table of Contents

- [📖 Project Overview](#-project-overview)
- [⭐ Project Highlights](#-project-highlights)
- [🎯 Problem Statement](#-problem-statement)
- [🚀 Project Workflow](#-project-workflow)
- [🛠️ Tech Stack](#️-tech-stack)
- [📂 Project Structure](#-project-structure)
- [📊 Dataset Summary](#-dataset-summary)
- [🗄️ Database Schema](#️-database-schema)
- [📊 Power BI Dashboards](#-power-bi-dashboards)
- [📈 Business Questions](#-business-questions-answered)
- [📌 Key KPIs](#-key-kpis)
- [🧠 DAX Measures](#-dax-measures)
- [🐍 Python Modules](#-python-modules)
- [🧮 SQL Analysis](#-sql-analysis)
- [📊 Key Insights](#-key-insights)
- [💡 Recommendations](#-recommendations)
- [🚀 Future Enhancements](#-future-enhancements)
- [▶️ Getting Started](#️-getting-started)
- [📷 Dashboard Preview](#-dashboard-preview)
- [🎓 Skills Demonstrated](#-skills-demonstrated)
- [📜 License](#-license)
- [👨‍💻 Author](#-author)

---

# 📖 Project Overview

**Mission SafeCity** is an end-to-end **Data Analytics and Business Intelligence** project that demonstrates how analytics can support public safety decision-making in a modern smart city.

Built around a **fictional city named Haven City**, the project uses **synthetically generated datasets** to simulate real-world women's safety incidents, emergency response operations, public infrastructure, and location-based risk levels. This approach enables meaningful analysis while ensuring that no real personal or sensitive information is used.

The project covers the complete analytics lifecycle—from **data generation using Python**, **database design and querying with SQL**, to the development of **interactive Power BI dashboards** for executive reporting and operational intelligence.

The resulting dashboards help decision-makers:

- Identify high-risk locations across the city
- Monitor incident trends over time
- Evaluate emergency response performance
- Detect infrastructure gaps
- Optimize patrol deployment
- Support data-driven resource allocation

This project showcases the complete workflow of a modern data analytics solution—from raw data generation to actionable business insights.

---

# ⭐ Project Highlights

- ✅ End-to-end Data Analytics project
- ✅ Synthetic data generation using Python
- ✅ Relational database design using SQL
- ✅ Interactive Power BI dashboards
- ✅ Business KPIs and DAX measures
- ✅ Executive and Operational reporting
- ✅ Data validation and quality checks
- ✅ Business Intelligence storytelling

---

# 🎯 Problem Statement

Women's safety remains one of the most important challenges for urban communities. Modern cities generate vast amounts of incident data every day, but without effective analytics, it is difficult to transform that information into actionable decisions.

**Mission SafeCity** demonstrates how Business Intelligence can help authorities analyze safety incidents, monitor emergency response performance, identify infrastructure deficiencies, and prioritize preventive actions.

Using a fictional smart city named **Haven City**, this project simulates realistic public safety scenarios through synthetic datasets, allowing meaningful analysis without exposing real-world personal or confidential information.

The project is designed to answer key business questions such as:

- Which locations experience the highest safety risks?
- Which zones require increased police patrols?
- How effective are emergency response operations?
- Where should CCTV cameras and streetlights be installed?
- Which incident categories are becoming more frequent?
- How can available resources be allocated more efficiently?

By integrating **Python**, **SQL**, and **Power BI**, Mission SafeCity transforms raw operational data into interactive dashboards that support informed, data-driven decision-making.


---

# 🚀 Project Workflow

Mission SafeCity follows a complete end-to-end analytics workflow, transforming raw synthetic data into interactive business intelligence dashboards.

```text
              Python
                 │
                 ▼
     Synthetic Data Generation
                 │
                 ▼
          CSV Data Files
                 │
                 ▼
      SQL Database & ETL
                 │
                 ▼
     Data Validation & Analysis
                 │
                 ▼
        Business SQL Queries
                 │
                 ▼
        Power BI Data Model
                 │
                 ▼
     Interactive Dashboards
          │               │
          ▼               ▼
 Executive Dashboard   Risk Intelligence Dashboard
```

This workflow demonstrates the complete analytics pipeline—from generating realistic datasets to delivering actionable insights through interactive visualizations.

---

# 🛠️ Tech Stack

The project leverages industry-standard tools across the analytics lifecycle.

| Technology | Purpose |
|------------|---------|
| 🐍 **Python** | Synthetic data generation and automation |
| 🐼 **Pandas** | Data cleaning and manipulation |
| 🗄️ **SQL** | Database design, data loading, and business analysis |
| 📊 **Power BI** | Interactive dashboards and reporting |
| 📈 **DAX** | KPI calculations and analytical measures |
| 🌿 **Git & GitHub** | Version control and project management |

---

# 📊 Dataset Summary

All datasets used in this project are **synthetically generated** and are intended solely for educational and portfolio purposes. No real personal or confidential information is included.

### Dataset Includes

- Women's safety incident records
- Location master data
- Emergency response outcomes
- CCTV and public infrastructure details
- Emergency device information
- Incident categories
- Risk classifications

> **Note:** Haven City is a fictional smart city created exclusively for this project to demonstrate real-world Business Intelligence workflows without using sensitive data.

---

# 📂 Project Structure

```text
Mission-SafeCity/
│
├── dashboard/
│   └── Mission_SafeCity.pbix
│
├── Documentation/
│   └── Data_Audit.md
│
├── excel/
│   ├── incidents.xlsx
│   ├── locations.xlsx
│   ├── infrastructure.xlsx
│   ├── devices.xlsx
│   ├── incident_type.xlsx
│   ├── response_outcome.xlsx
│   └── Mission_SafeCity_Data_Validation.xlsx
│
├── images/
│   ├── Executive_Dashboard.png
│   └── Risk_Intelligence_Dashboard.png
│
├── python/
│   ├── main.py
│   ├── config.py
│   ├── generate_incidents.py
│   ├── generate_locations.py
│   ├── generate_infrastructure.py
│   ├── generate_devices.py
│   ├── generate_incident_types.py
│   ├── generate_response_outcomes.py
│   └── import_incidents.py
│
├── sql/
│   ├── database.sql
│   └── final_database_setup.sql
│
├── synthetic_data/
│   ├── incidents.csv
│   ├── locations.csv
│   ├── infrastructure.csv
│   ├── devices.csv
│   ├── incident_types.csv
│   ├── response_outcomes.csv
│   └── safety.csv
│
├── Data_Audit.ipynb
├── README.md
├── requirements.txt
└── .gitignore
```

### Repository Overview

| Folder | Description |
|---------|-------------|
| **dashboard/** | Power BI dashboard files |
| **Documentation/** | Project documentation and data audit reports |
| **excel/** | Validated Excel datasets |
| **images/** | Dashboard screenshots for GitHub preview |
| **python/** | Synthetic data generation scripts |
| **sql/** | Database schema, ETL, and analytical SQL scripts |
| **synthetic_data/** | Generated CSV datasets |
| **Data_Audit.ipynb** | Data quality validation notebook |
| **README.md** | Project documentation |


---

# 🗄️ Database Schema

Mission SafeCity is built on a **normalized relational database** designed to ensure data integrity, minimize redundancy, and support efficient analytical queries.

The database models key entities involved in women's safety analytics and establishes relationships that enable meaningful business insights across multiple dimensions.

### Database Tables

| Table | Description |
|--------|-------------|
| **Incidents** | Stores details of reported safety incidents, response times, victim demographics, and incident attributes. |
| **Locations** | Contains geographical information, zones, and risk classifications for each location. |
| **Infrastructure** | Maintains infrastructure details such as CCTV availability, streetlights, and patrol frequency. |
| **Devices** | Stores information about emergency devices and panic button installations. |
| **Incident Types** | Defines standardized categories of reported incidents. |
| **Response Outcomes** | Records emergency response status and final outcomes. |

The database relationships were initially created in **SQL** and later recreated within **Power BI** to build an optimized semantic data model for reporting and visualization.



---

# 📊 Power BI Dashboards

Mission SafeCity includes **two interactive Power BI dashboards**, each designed to support a different level of decision-making.

---

## 📊 Executive Dashboard

The **Executive Dashboard** provides a high-level overview of women's safety performance across Haven City, enabling stakeholders to monitor trends, evaluate emergency response efficiency, and identify areas requiring immediate attention.

### Dashboard Features

- 📌 Total Incidents
- ⏱️ Average Response Time
- 👩 Average Victim Age
- 🚨 Panic Button Usage Percentage
- 📈 Incident Trend Analysis
- 🗺️ Incidents by Zone
- 📊 Incident Type Distribution
- ⏳ Average Response Time by Zone
- 🎛️ Interactive Zone Filters
- 📌 Dynamic KPI Cards
- 💡 Executive Insights Panel

### Business Value

This dashboard enables decision-makers to:

- Monitor city-wide safety performance
- Track incident trends over time
- Evaluate emergency response efficiency
- Support strategic planning through KPI-driven insights

---

## 🛡️ Risk Intelligence Dashboard

The **Risk Intelligence Dashboard** is designed for operational teams responsible for monitoring infrastructure, identifying high-risk areas, and optimizing resource allocation.

### Dashboard Features

- 🚩 High-Risk Locations
- 📹 CCTV Coverage Analysis
- 💡 Streetlight Coverage
- 🚓 Patrol Frequency Monitoring
- 🗺️ Interactive Risk Map
- 📊 Risk Level Distribution
- 📍 Infrastructure Distribution
- 🎛️ Dynamic Zone Filters
- 💡 Infrastructure Insights
- 📌 Recommendations Panel

### Business Value

This dashboard helps authorities:

- Identify infrastructure deficiencies
- Prioritize surveillance investments
- Improve patrol allocation
- Reduce safety risks through proactive planning

---

# 📈 Business Questions Answered

Mission SafeCity is designed to answer key business questions that support strategic planning and operational decision-making.

### Incident Analysis

- Which zones experience the highest number of incidents?
- Which incident categories occur most frequently?
- How have incidents changed over time?

### Emergency Response

- What is the average emergency response time?
- Which locations experience slower response times?
- How effective are emergency response outcomes?

### Infrastructure

- Which locations require additional CCTV cameras?
- Which areas need improved streetlight coverage?
- How does infrastructure availability relate to risk levels?

### Resource Allocation

- Which zones require increased patrol coverage?
- Which areas should be prioritized for future investments?
- How can available resources be allocated more efficiently?

---

# 📌 Key Performance Indicators (KPIs)

The dashboards monitor several KPIs to evaluate safety performance and operational efficiency.

## Executive Dashboard KPIs

- 📍 Total Incidents
- ⏱️ Average Response Time
- 👩 Average Victim Age
- 🚨 Panic Button Usage (%)

---

## Risk Intelligence Dashboard KPIs

- 🚩 High-Risk Locations
- 📹 Average CCTV Coverage
- 💡 Average Streetlight Coverage
- 🚓 High Patrol Areas

---

# 🧠 DAX Measures

Power BI DAX measures were created to calculate business KPIs and provide dynamic insights throughout the dashboards.

### Total Incidents

```DAX
Total Incidents =
COUNT(incidents[Incident_ID])
```

---

### Average Response Time

```DAX
Average Response Time =
AVERAGE(incidents[Response_Time_Minutes])
```

---

### Average Victim Age

```DAX
Average Victim Age =
AVERAGE(incidents[Victim_Age])
```

---

### Panic Button Usage %

```DAX
Panic Button Usage % =
DIVIDE(
    CALCULATE(
        COUNTROWS(incidents),
        incidents[Panic_Button_Used] = "Yes"
    ),
    COUNTROWS(incidents)
)
```

These measures enable interactive filtering, dynamic KPI cards, trend analysis, and executive reporting across the Power BI dashboards.

---

# 🐍 Python Modules

Python serves as the foundation of the **Mission SafeCity** data pipeline, automating the generation of realistic synthetic datasets that simulate women's safety incidents within the fictional city of **Haven City**.

Each module is responsible for generating a specific dataset while maintaining relationships between tables to support downstream SQL analysis and Power BI reporting.

## Python Components

| Module | Purpose |
|---------|---------|
| `main.py` | Executes the complete data generation workflow |
| `config.py` | Stores project configuration and reusable parameters |
| `generate_incidents.py` | Generates synthetic incident records |
| `generate_locations.py` | Creates location and zone information |
| `generate_infrastructure.py` | Simulates CCTV, streetlights, and public infrastructure |
| `generate_devices.py` | Generates emergency device and panic button data |
| `generate_incident_types.py` | Creates standardized incident categories |
| `generate_response_outcomes.py` | Generates emergency response outcomes |
| `import_incidents.py` | Imports generated datasets into the SQL database |

### Key Capabilities

- Automated synthetic data generation
- Realistic business scenarios
- Relational dataset creation
- Reproducible workflows
- Scalable data generation
- Portfolio-safe data with no personal information

---

# 🧮 SQL Analysis

SQL was used to design, populate, validate, and analyze the relational database that powers the dashboards.

Beyond database creation, SQL enabled the extraction of meaningful business insights through analytical queries.

## SQL Responsibilities

- Database schema creation
- Table relationships and constraints
- Data import and validation
- Business analysis queries
- Data quality verification
- Performance-ready relational modeling

### Example Business Analysis

The SQL layer can answer questions such as:

- Which zones record the highest number of incidents?
- What is the average emergency response time by zone?
- Which locations have insufficient CCTV coverage?
- Which incident types are increasing over time?
- Which areas require additional patrol deployment?
- How does infrastructure availability impact risk levels?

These analytical queries form the foundation for the Power BI dashboards and support evidence-based decision-making.

---

# 📊 Key Insights

Analysis of the synthetic dataset revealed several operational patterns that can help improve public safety planning.

## Incident Trends

- Certain city zones consistently experience higher incident volumes than others.
- Specific incident categories contribute disproportionately to overall safety concerns.
- Incident trends vary over time, highlighting the need for continuous monitoring.

## Emergency Response

- Emergency response times differ across zones, indicating opportunities to improve resource deployment.
- Faster response times can significantly improve operational effectiveness and public confidence.

## Infrastructure

- High-risk locations frequently coincide with lower CCTV and streetlight coverage.
- Infrastructure investments can play an important role in reducing risk levels.

## Resource Allocation

- Patrol coverage can be optimized by focusing on areas with consistently high incident frequency.
- Data-driven deployment strategies help maximize operational efficiency while minimizing resource waste.

---

# 💡 Recommendations

Based on the analytical findings, the following recommendations could help improve public safety operations.

### Infrastructure Improvements

- Install additional CCTV cameras in high-risk areas.
- Increase streetlight coverage in poorly illuminated locations.
- Prioritize infrastructure upgrades based on incident density.

### Emergency Response

- Improve response times in slower-performing zones.
- Optimize emergency resource allocation using historical incident trends.

### Patrol Planning

- Increase patrol frequency in high-risk locations.
- Deploy officers based on predictive incident patterns rather than fixed schedules.

### Business Intelligence

- Continuously monitor KPIs using interactive dashboards.
- Refresh analytical reports regularly to support data-driven decision-making.

---

# 🚀 Future Enhancements

Mission SafeCity provides a strong analytics foundation that can be expanded into a real-world smart city solution.

Potential enhancements include:

- 🤖 Predictive risk analysis using Machine Learning
- 📡 Real-time IoT sensor integration
- 🚨 Live emergency incident monitoring
- 🌦️ Weather-based incident prediction
- 📱 Public safety mobile application
- ☁️ Azure SQL Database deployment
- 🔄 Automated ETL pipelines
- 📊 Power BI Service deployment with scheduled refresh
- 🗺️ GIS-based geospatial analysis
- 📈 Forecasting future incident trends
- 🔐 Role-based dashboard security
- 🌐 Cloud-based reporting and collaboration

These enhancements would further improve scalability, automation, and decision support while aligning the project with modern Business Intelligence best practices.


---

# ▶️ Getting Started

Follow the steps below to set up and explore the Mission SafeCity project on your local machine.

## 1️⃣ Clone the Repository

```bash
git clone https://github.com/mee-sha/Mission-SafeCity.git
cd Mission-SafeCity
```

---

## 2️⃣ Install Dependencies

Install all required Python libraries using:

```bash
pip install -r requirements.txt
```

---

## 3️⃣ Generate Synthetic Data

Run the main Python script to generate the project datasets.

```bash
python main.py
```

This will generate all required CSV files used throughout the analytics pipeline.

---

## 4️⃣ Create the SQL Database

Execute the SQL scripts in the following order:

```text
database.sql
```

followed by

```text
final_database_setup.sql
```

These scripts create the database schema, establish relationships, and import the generated datasets.

---

## 5️⃣ Open the Power BI Dashboard

Open the Power BI project file:

```text
Mission_SafeCity.pbix
```

Refresh the data model if necessary to load the latest generated datasets.

Your dashboards are now ready for exploration.

---

# 📷 Dashboard Preview

## 📊 Executive Dashboard

> **High-level overview of women's safety trends, emergency response performance, and city-wide KPIs.**


## 📊 Executive Dashboard

> High-level overview of women's safety trends, emergency response performance, and city-wide KPIs.

![Executive Dashboard](images/Executive_Dashboard.png)

---

## 🛡️ Risk Intelligence Dashboard

> **Operational dashboard designed to identify high-risk locations, infrastructure gaps, and resource allocation opportunities.**

## 🛡️ Risk Intelligence Dashboard

> Operational dashboard designed to identify high-risk locations, infrastructure gaps, and resource allocation opportunities.

![Risk Intelligence Dashboard](images/Risk_Intelligence_Dashboard.png)

---

# 🎯 Skills Demonstrated

This project showcases practical skills across the complete Data Analytics lifecycle.

## 📊 Data Analytics

- Exploratory Data Analysis (EDA)
- Business Intelligence
- KPI Development
- Data Storytelling
- Dashboard Design
- Analytical Thinking

---

## 🗄️ SQL

- Relational Database Design
- Data Modeling
- SQL Querying
- Data Validation
- Joins & Aggregations
- Business Analysis

---

## 🐍 Python

- Synthetic Data Generation
- Automation
- Data Manipulation
- Pandas
- Modular Programming

---

## 📈 Power BI

- Interactive Dashboards
- DAX Measures
- Data Modeling
- Drill-through Analysis
- KPI Cards
- Dynamic Filtering

---

## 💼 Business Intelligence

- Executive Reporting
- Operational Reporting
- Decision Support
- Infrastructure Analysis
- Risk Assessment
- Resource Optimization

---

# 🌟 Project Outcomes

Mission SafeCity demonstrates how modern analytics tools can transform raw operational data into meaningful business insights.

Through the integration of **Python**, **SQL**, and **Power BI**, the project delivers an end-to-end analytics solution that supports:

- Data-driven decision-making
- Public safety performance monitoring
- Infrastructure planning
- Emergency response analysis
- Resource optimization
- Executive reporting

The project reflects industry-standard practices in **Data Analytics**, **Business Intelligence**, and **Data Visualization**, making it a strong portfolio project for aspiring data professionals.

---

# 📜 License

This project was developed for **educational and portfolio purposes**.

All datasets are **synthetically generated**, and the fictional city of **Haven City** is used solely to demonstrate analytics workflows without exposing real-world personal or confidential information.

---

# 👨‍💻 Author

## Kavya

**Aspiring Data Analyst**

Passionate about transforming data into actionable insights using **Python**, **SQL**, and **Power BI**.

### Connect with Me

- 💼 LinkedIn: *https://www.linkedin.com/in/kavya-chauhan-a57401291/*
- 🐙 GitHub: *https://github.com/mee-sha*

---

# ⭐ Support

If you found this project helpful or interesting, consider giving it a ⭐ on GitHub.

Your support helps showcase the project and motivates future improvements.

---

> *Thank you for visiting the Mission SafeCity repository! Feedback, suggestions, and contributions are always welcome.*