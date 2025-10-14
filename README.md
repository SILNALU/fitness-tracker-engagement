# 💪 Bellabeat Case Study: Smart Device Usage Analysis

![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge&logo=r&logoColor=white)
![RStudio](https://img.shields.io/badge/RStudio-75AADB?style=for-the-badge&logo=RStudio&logoColor=white)
![Tidyverse](https://img.shields.io/badge/tidyverse-1A162D?style=for-the-badge&logo=tidyverse&logoColor=white)
[![Kaggle](https://img.shields.io/badge/Kaggle-20BEFF?style=for-the-badge&logo=Kaggle&logoColor=white)](https://www.kaggle.com/code/silvianavoluque/bellabeat-analysis)
[![View Notebook](https://img.shields.io/badge/View%20on%20Kaggle-blue?style=flat-square)]([YOUR-KAGGLE-URL-HERE](https://www.kaggle.com/code/silvianavoluque/bellabeat-analysis))

## 📋 Project Overview

This project analyzes smart device fitness data to provide insights for Bellabeat, a high-tech wellness company focused on empowering women through health tracking. The analysis explores how consumers use non-Bellabeat smart devices to uncover opportunities for Bellabeat's marketing strategy.

**Business Question:** How can Bellabeat, a wellness technology company for women, leverage smart device usage trends to drive growth?

## 🎯 Key Insights

- **Activity Levels:** Most users fall into the "lightly active" category, indicating an opportunity for engagement campaigns
- **Sleep Patterns:** Users average 7 hours of sleep per night, with high variability suggesting personalized sleep coaching opportunities
- **Usage Consistency:** Device usage drops significantly on weekends, revealing retention challenges
- **Correlation Discovery:** Strong relationship between total steps and calories burned, validating step-tracking as a key metric

## 🛠️ Tools & Technologies

- **R** - Statistical analysis and data processing
- **RStudio** - Integrated development environment
- **tidyverse** (dplyr, ggplot2, tidyr) - Data wrangling and visualization
- **lubridate** - Date/time handling
- **R Markdown** - Dynamic reporting

## 📊 Dataset

**Source:** [FitBit Fitness Tracker Data (Kaggle)](https://www.kaggle.com/datasets/arashnic/fitbit)

- **Time Period:** March 12, 2016 - May 12, 2016 (2 months)
- **Participants:** 30 FitBit users
- **Data Type:** Activity, sleep, and heart rate data
- **License:** CC0: Public Domain

**Dataset Details:**
- Daily activity metrics (steps, distance, calories, activity intensity)
- Sleep records (total minutes asleep, time in bed)
- Hourly intensities and steps
- Weight log information

## 📁 Repository Structure

```
bellabeat-analysis/
├── README.md                          # Project overview (this file)
├── Bellabeat.Rmd                      # R Markdown analysis file
├── Bellabeat.html                     # HTML output report
├── Case_Study_2_play-it-smart.pdf     # Presentation slides
├── data/                              # Raw data files
│   ├── dailyActivity_merged.csv
│   └── Fitabase_Data/                 # Additional FitBit datasets
└── images/                            # Visualizations (optional)
```

## 🔍 Analysis Framework

Following the **6 phases of data analysis:**

1. **Ask** - Define business objectives and stakeholder needs
2. **Prepare** - Gather FitBit data and assess quality
3. **Process** - Clean, transform, and validate data
4. **Analyze** - Explore patterns, trends, and correlations
5. **Share** - Create compelling visualizations and narratives
6. **Act** - Deliver actionable marketing recommendations

## 📈 Key Visualizations

This analysis features:
- Activity level distribution across users
- Daily step patterns and trends
- Sleep duration analysis
- Correlation between steps, calories, and activity intensity
- Time-series activity trends
- User segmentation by engagement level

## 💡 Strategic Recommendations

### 1. **Personalized Wellness Coaching**
Create in-app coaching features that adapt to individual activity levels, especially targeting the "lightly active" majority

### 2. **Weekend Engagement Campaign**
Develop weekend-specific challenges and notifications to combat the drop in device usage during weekends

### 3. **Sleep Wellness Program**
Launch a sleep improvement program with personalized insights, given the variability in sleep patterns

### 4. **Gamification Strategy**
Implement achievement badges and social features to boost daily engagement and long-term retention

### 5. **Content Marketing Focus**
Create educational content about the link between daily steps and calorie burn to motivate consistent device usage

## 🚀 How to Reproduce This Analysis

**Prerequisites:**
```r
install.packages(c("tidyverse", "lubridate", "ggplot2", "dplyr", "tidyr"))
```

**Steps:**
1. Clone this repository
2. Download the [FitBit dataset from Kaggle](https://www.kaggle.com/datasets/arashnic/fitbit)
3. Place CSV files in the `data/` directory
4. Open `Bellabeat.Rmd` in RStudio
5. Click "Knit to HTML" to generate the full report

## 🎓 Skills Demonstrated

- **Data Cleaning:** Handling missing values, duplicates, and data type conversions
- **Exploratory Data Analysis:** Statistical summaries and pattern recognition
- **Data Visualization:** Creating clear, impactful charts with ggplot2
- **Business Analytics:** Translating data insights into marketing strategies
- **Technical Communication:** Presenting findings to non-technical stakeholders

## 📝 About This Project

This case study is part of the **Google Data Analytics Professional Certificate** program. It showcases end-to-end data analysis capabilities including:
- Real-world business problem solving
- Working with public datasets
- Generating actionable business recommendations
- Professional documentation and reporting

## 🏆 Project Highlights

✅ Analyzed **940,000+ activity records** from 30 users  
✅ Identified **3 key user segments** for targeted marketing  
✅ Delivered **5 actionable recommendations** for product growth  
✅ Created **reproducible analysis** with full documentation

## 👩‍💻 Author

**Silvia Navío Luque**  
Data Analyst | Python & R Developer

- 📧 silvianavioluque@gmail.com
- 🌐 Portfolio: [github.com/SILNALU](https://github.com/SILNALU)

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

💡 **Interested in collaborating or have questions?** Feel free to reach out!

⭐ **Found this useful?** Star this repository to show your support!
