# Fitness trackers: how long do people keep using them?

A case study on how people use smart devices, set around the wellness technology company Bellabeat.

![Each dot is one of 34 people. Nine tracked for under 10 days, 20 for 10 to 14 days, four for 15 to 24 days and one for 25 days or more.](fitness-tracker-chart.png)

**Tools:** R, tidyverse, R Markdown

**Data:** Fitbit data shared on Kaggle (CC0). 34 people, 12 March to 12 April 2016. 457 daily records, 396 after cleaning.

## What I found

- Only 5 of 34 people (15%) tracked for 15 days or more.
- The median was 12 days.
- Being active did not mean tracking for longer: people averaging 10,000 steps or more tracked for 12.8 days, and people averaging 5,000 to 7,499 tracked for 14.2.
- 12 of 34 people averaged fewer than 5,000 steps a day.

## What I would recommend

1. Focus on the first two weeks, when most people stop.
2. Set goals from each person's own starting point, not 10,000 steps for everyone.
3. Reward consistency, not only high step counts.

## Limits

This is a small sample from 2016, with no information on age or gender. It suggests questions to test, not firm conclusions.

## Files

- `Bellabeat.Rmd`: code and notes
- `Bellabeat.html`: full report

Case study from the Google Data Analytics certificate.
