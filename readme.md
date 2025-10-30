# 🚗 Australian Fatal Road Accident (1989–2021)

## 📘 Project Overview
This end-to-end data analytics project explores **Australia’s fatal road accidents (1989–2021)** using **Power BI, SQL, and Python**.  
It uncovers trends, demographic risks, and predictive insights to help understand and prevent fatal crashes through data-driven decision-making.

---

## 🧭 Project Workflow

### **1️⃣ Data Collection & Cleaning**
- Source: Australian national crash records (1989–2021)
- Cleaned missing values, standardized column formats, and removed duplicates
- Created consistent data types (e.g., converted numeric fields, normalized text categories)
- Verified **48K unique death records** after cleaning

![](Images\Screenshot_SS.png)
![](Images\Screenshot_DD.png)

CHECK SQL QUERIES FROM HERE:(Sql_analysis\analysis.sql)


### **2️⃣ Exploratory Data Analysis (EDA)**
- Identified high-risk demographics and time patterns
- Visualized distributions for deaths by **year, speed limit, state, and road user type**
- Found strong correlations between **weekends, speed zones, and crash severity**

![](Images/accident_time_day_type.png)
**Weekday-Daytime**: Highest accident frequency

**Weekend-Nighttime**: Noticeably high accident count compared to weekday nights.
- This suggests traffic volume and driver behaviour both play key roles depending on the time and day type.

![](Images/age_vs_crash.png)
**Insights**:
- **Younger** age groups especially **17-25 years** are most frequently involved in accidents , with a higher share of **single_vehicle** crashes indicating risk taking behaviour. **middle-aged** drivers In bracket **26-39** bracket closed also show high crash counts while older groups have fewer but more multiple vehicle crashes likely due to reduced reaction time.

![](Images/crash_type_speed_limit.png)

**Insight**:Higher Speed limits are associated with multiple vehicle crashes while single_vehicle crashes occur across a slightly broader range including lower limits

![](Images/gender_vsroaduser.png)
**Insights**: Most accidents involve **male drivers** and **motorcycle riders** while **female** involvement is higher in **passenger** and **pedestrian** roles this highlights a gender based exposure difference in road usage patterns.

### **3️⃣ Statistical Testing (Chi-Square Test)**
- Tested categorical variables against crash severity  
  Variables: `Gender`, `Time of Day`, `Day of Week`, `Age Group`
- All variables showed **p < 0.05**, confirming strong associations with crash types
- Insights validated EDA findings statistically

### **4️⃣ Predictive Modeling (Python)**
- Built a **Logistic Regression model** to predict fatal crashes
- Independent variables: `Gender`, `Time of Day`, `Day of Week`, `Age Group`
- Achieved **~62% accuracy** — better performance in predicting fatal crashes (Recall = 0.71)
- Suggested further model enhancement using **Random Forest/XGBoost**

### **5️⃣ Data Visualization (Power BI)**
- Designed an interactive Power BI dashboard
- Showed yearly trends, demographic breakdowns, speed zones, and state-level analysis
- Delivered key takeaways for **policy-making and safety awareness**

---

## 📊 Power BI Dashboard Insights

### 🚗 Overall Statistics
- **Total Deaths:** 53,000 fatalities (1989–2021)
- **Weekend Deaths:** 22,000 (~40% of total)
- **Holiday Deaths:** 1,899
- **Average Speed Limit:** 82.07 km/h
- **High-Speed Deaths:** 25,000 (~50% of all deaths)
- **Unique Records:** 48K — minimal duplication

![DASHBOARD ](Images/Screenshot.png)
---

### 📅 Trend Analysis – Deaths by Year
- Fatalities dropped from ~2.8K (1989) to ~0.8K (2021) → **~70% decline**
- Reflects effective road safety policies and technology improvements
- Post-2010 fatalities stable at ~1K–1.2K annually

---

### 📆 Fatalities by Day of Week
| Day | Deaths | Insight |
|------|---------|---------|
| Saturday | 10K | Leisure and nightlife increase weekend risk |
| Friday | 9K | Start of weekend travel and gatherings |
| Monday–Tuesday | 6K each | Lowest fatalities, regular commute |

🟢 **Insight:** Accidents peak on weekends → need stronger enforcement and awareness campaigns.

---

### 🧍‍♂️ Fatalities by Road User
- **Drivers:** 24K deaths — highest risk group  
- **Passengers:** 12K  
- **Pedestrians:** 8K  
- **Motorcyclists:** 7K  
- **Cyclists:** 1K  

🟠 **Insight:** Drivers and passengers form the majority of fatalities, suggesting potential driver error and speed involvement.

---

### 🧓 Fatalities by Age Group
| Age Group | Deaths | Key Observation |
|------------|---------|----------------|
| 17–26 yrs | 14K | Most vulnerable |
| 40–64 yrs | 13K | High exposure risk |
| 26–39 yrs | 12K | Moderate risk |
| 75+ yrs | 5K | Low exposure but fragile |
| 0–16 yrs | 4K | Lowest fatalities |

🔵 **Insight:** Younger adults (17–26) and middle-aged (40–64) drivers make up over half of all deaths.

---

### 🛣️ Fatalities by Speed Limit
| Speed Limit | Deaths |
|--------------|--------|
| 100 km/h | 18K |
| 60 km/h | 14K |
| 80 km/h | 7K |
| 110 km/h | 6K |
| 50–70 km/h | ~4K combined |

🔴 **Insight:** High-speed zones (≥100 km/h) contribute nearly 50% of all fatalities.

---

### 🗺️ Fatalities by State
| State | Deaths |
|--------|--------|
| NSW | 16.3K |
| VIC | 11.5K |
| QLD | 10.5K |
| WA | 6.3K |
| SA | 4.5K |
| NT | 1.6K |
| TAS | 1.5K |

🟣 **Insight:** NSW, VIC, and QLD together account for ~70% of all road fatalities due to higher population and traffic density.

---

### ⚙️ Key Dashboard Takeaways
✅ Fatalities declined steadily since 1989.  
✅ **Weekends + High Speed + Young Drivers = Highest Risk Combination.**  
✅ Driver behavior and human error are critical factors.  
✅ Ongoing improvement needed in **urban congestion and speed enforcement**.

---

## 🧠 Chi-Square Test Insights

| Variable | p-value | Relationship | Insight |
|-----------|----------|--------------|----------|
| Gender | 0.00000 | ✅ Significant | Males more prone to severe crashes |
| Time of Day | 0.00000 | ✅ Significant | Night-time crashes more severe |
| Day of Week | 0.00000 | ✅ Significant | Weekend crash patterns differ sharply |
| Age Group | 0.00000 | ✅ Significant | Young and middle-aged drivers most affected |

🔍 **Key Takeaway:**  
All categorical variables significantly affect crash severity — demographics and time-based factors are key predictors.

➡️ **Implication:**  
Use these variables for **predictive modeling** and **policy-based risk mitigation**.

---

## 🤖 Predictive Analysis (Python)

### Model Used
**Logistic Regression**  
Predicting the probability of a fatal crash using:
`Gender`, `Time of Day`, `Day of Week`, `Age Group`

### 📈 Model Performance
- **Accuracy:** 61.88%  
- Reasonable for real-world accident data  
- Performs better for predicting **fatal crashes** (Recall = 0.71)

| Metric | Precision | Recall | F1-Score | Support |
|---------|------------|--------|-----------|----------|
| Non-Fatal (0) | 0.58 | 0.51 | 0.54 | 4715 |
| Fatal (1) | 0.64 | 0.71 | 0.67 | 5849 |
| **Overall Accuracy** | **0.62** | — | — | 10564 |

### 🔎 Insights
- Higher recall for fatal crashes → strong model bias toward identifying fatalities.  
- Lower precision for non-fatal → minor false positives.  
- Indicates data complexity → advanced algorithms like **Random Forest** or **XGBoost** can improve prediction.  
- Confirms earlier findings: **time, day, and age** are strong predictors of crash severity.

---

## 💡 Business & Policy Recommendations
✅ Strengthen weekend & night-time patrols.  
✅ Targeted campaigns for **young & male drivers**.  
✅ Monitor **high-speed zones** with smart cameras.  
✅ Improve **road lighting & infrastructure** for nighttime safety.  
✅ Promote **public awareness** on responsible driving habits.

---

## 🎓 Learnings from the Project
- Mastered storytelling and dashboard creation in **Power BI**.  
- Applied **Chi-Square Test** for hypothesis validation.  
- Built and evaluated a **Logistic Regression model** in Python.  
- Combined insights from SQL, Python, and BI into real-world recommendations.  
- Learned how to turn **data into policy-focused actions**.

---

## 🧾 Summary
This project integrates **EDA**, **statistical validation**, and **predictive analytics** to uncover patterns in 32 years of Australian road accident data.  
It provides actionable insights for improving **public safety, enforcement strategies, and awareness campaigns**.

> **Final Insight:**  
> 🚦 _Weekends + High Speed + Young Drivers = Highest Fatal Crash Risk_

---

## 🛠️ Tools & Technologies
- **Power BI** → Dashboarding & visualization  
- **Python (pandas, scikit-learn, scipy)** → EDA, Chi-Square Test, Logistic Regression  
- **SQL (PostgreSQL)** → Data querying & KPI generation  
- **Excel** → Initial data cleaning and summary statistics

---


