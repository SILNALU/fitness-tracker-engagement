# Fitness trackers: do people give up after two weeks?

One file said yes. A second file, with the same people and the same dates, said no.

![Two dot charts of how many days each of 34 people wore a tracker. In the daily file, 5 reach 15 days. In the hourly file, 29 do.](figures/real-answer-1.png)

**Tools:** R, tidyverse, R Markdown

**Data:** [Fitbit data shared on Kaggle](https://www.kaggle.com/datasets/arashnic/fitbit) (CC0). 35 people, 34 of them with recorded steps, 12 March to 12 April 2016. The case study is set around Bellabeat, a wellness technology company.

## What I found

- **My first answer was wrong.** The daily file shows only 5 of 34 people wearing the tracker for 15 days or more. It looks like people give up.
- **The file was incomplete.** 23 of 35 people start on the same day, 1 April. Most of March is missing.
- **Most people kept wearing it.** The hourly file shows 29 of 34 people reaching 15 days. The typical person wore it on 30 of 32.
- **People who walk least wear it least:** 17 of 32 days for people under 5,000 steps a day, against 31 for people over 10,000.

![Line chart of people with recorded steps each day. The hourly file stays between 18 and 32 people all month. The daily file stays under 10 until 1 April, then matches it.](figures/two-files-1.png)

## What I would recommend

1. Do not build a campaign around a two-week drop-off. The data does not show one.
2. Look at the second month instead, when the number of people recording falls from 33 to 22.
3. Give people who walk less a goal of their own, not 10,000 steps for everyone.

## Limits

This is a small sample of volunteers from 2016, with no information on age or gender. It suggests questions to test, not firm conclusions.

## Files

- [`fitness-tracker-analysis.md`](fitness-tracker-analysis.md): full report, with code and charts
- `fitness-tracker-analysis.Rmd`: source of the report
- `brand_theme.R`: chart colours and fonts

To run it, download the data from Kaggle, save the two exports in `data/mar-apr/` and `data/apr-may/` and knit the `.Rmd`.

Case study from the Google Data Analytics certificate. I used Claude, an AI assistant, to help review and restructure this analysis.
