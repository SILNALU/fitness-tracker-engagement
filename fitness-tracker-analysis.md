Fitness trackers: do people give up after two weeks?
================
Silvia Navio

- [The question](#the-question)
- [The data](#the-data)
- [The first answer: people give up](#the-first-answer-people-give-up)
- [The check: when does each person’s data
  start?](#the-check-when-does-each-persons-data-start)
- [The real answer: most people kept wearing
  it](#the-real-answer-most-people-kept-wearing-it)
- [People who walk more wear it
  more](#people-who-walk-more-wear-it-more)
- [What happens after the first
  month?](#what-happens-after-the-first-month)
- [What I would recommend](#what-i-would-recommend)
- [Limits](#limits)

## The question

Bellabeat makes wellness trackers for women. Its marketing team wants to
know how people use trackers like theirs.

**How long do people keep wearing a fitness tracker?**

My first answer was wrong. This report shows that answer, the check that
caught the mistake, and what the data really says.

## The data

- **Source:** [FitBit Fitness Tracker
  Data](https://www.kaggle.com/datasets/arashnic/fitbit) on Kaggle
  (CC0). The original study is by Furberg and others, [published on
  Zenodo](https://zenodo.org/record/53894).
- **Who:** up to 35 Fitbit users who agreed to share their data. No
  information on age or gender.
- **When:** 12 March to 12 April 2016, with a second export up to 12
  May.
- **Files used:** `dailyActivity_merged.csv` (one row per person per
  day) and `hourlySteps_merged.csv` (one row per person per hour).

``` r
library(tidyverse)
source("brand_theme.R")

daily <- read_csv("data/mar-apr/dailyActivity_merged.csv", show_col_types = FALSE) %>%
  distinct() %>%
  transmute(id = factor(Id), date = mdy(ActivityDate), steps = TotalSteps)

read_hourly <- function(path) {
  read_csv(path, show_col_types = FALSE) %>%
    distinct() %>%
    transmute(id = factor(Id), date = as_date(mdy_hms(ActivityHour)), steps = StepTotal)
}

hourly       <- read_hourly("data/mar-apr/hourlySteps_merged.csv")
hourly_later <- read_hourly("data/apr-may/hourlySteps_merged.csv")
```

In every file, I count a day as “worn” when it has at least one step. A
day with no steps most likely means the tracker was not worn.

``` r
daily_worn <- daily %>% filter(steps > 0)

hourly_worn <- hourly %>%
  group_by(id, date) %>%
  summarise(steps = sum(steps)) %>%
  ungroup() %>%
  filter(steps > 0)
```

## The first answer: people give up

``` r
summarise_days <- function(worn, label) {
  worn %>%
    count(id, name = "days") %>%
    summarise(
      file           = label,
      people         = n(),
      median_days    = median(days),
      fifteen_plus   = sum(days >= 15),
      twentyfive_plus = sum(days >= 25)
    )
}

summarise_days(daily_worn, "Daily file") %>%
  knitr::kable(col.names = c("File", "People", "Median days worn", "15 days or more", "25 days or more"))
```

| File       | People | Median days worn | 15 days or more | 25 days or more |
|:-----------|-------:|-----------------:|----------------:|----------------:|
| Daily file |     34 |               12 |               5 |               1 |

Only 5 of 34 people wore the tracker for 15 days or more. It looks like
a clear story: most people give up within two weeks.

## The check: when does each person’s data start?

If people were giving up, their records would stop early. Here, they
start late.

``` r
daily %>%
  group_by(id) %>%
  summarise(first_day = min(date)) %>%
  count(first_day, name = "people") %>%
  mutate(first_day = str_trim(format(first_day, "%e %B"))) %>%
  knitr::kable(col.names = c("First day in the daily file", "People"))
```

| First day in the daily file | People |
|:----------------------------|-------:|
| 12 March                    |      2 |
| 25 March                    |      2 |
| 29 March                    |      6 |
| 30 March                    |      1 |
| 1 April                     |     23 |
| 2 April                     |      1 |

23 of 35 people start on the same day, 1 April. People do not all buy a
tracker on the same day, so this comes from how the file was exported.

The hourly file covers the same dates and the same people, so I can
compare the two.

``` r
per_day <- bind_rows(
  hourly_worn %>% count(date, name = "people") %>% mutate(file = "Hourly file"),
  daily_worn  %>% count(date, name = "people") %>% mutate(file = "Daily file")
)

file_labels <- tibble(
  file   = c("Hourly file", "Daily file"),
  date   = as_date(c("2016-03-12", "2016-03-12")),
  people = c(32.4, 4.6)
)

ggplot(per_day, aes(date, people, colour = file)) +
  geom_line(aes(linewidth = file)) +
  geom_text(data = file_labels, aes(label = file), hjust = 0, colour = ink,
            family = text_font, fontface = "bold", size = 5) +
  scale_colour_manual(values = c("Hourly file" = olive, "Daily file" = grey)) +
  scale_linewidth_manual(values = c("Hourly file" = 1.5, "Daily file" = 1.1)) +
  scale_x_date(breaks = as_date(c("2016-03-12", "2016-03-19", "2016-03-26", "2016-04-01", "2016-04-12")),
               date_labels = "%e %b") +
  scale_y_continuous(limits = c(0, 35), breaks = c(0, 10, 20, 30),
                     expand = expansion(mult = c(0, 0.02))) +
  labs(
    title    = "The daily file misses most of March",
    subtitle = "People with recorded steps each day, 12 March to 12 April 2016",
    caption  = "Data: Fitbit data shared on Kaggle (CC0), 34 people. The last day is not complete. Silvia Navio"
  ) +
  theme_brand()
```

<img src="figures/two-files-1.png" alt="Line chart of people with recorded steps each day from 12 March to 12 April 2016. The hourly file stays between 18 and 32 people. The daily file shows fewer than 10 people until 1 April, then jumps to match the hourly file."  />

From April onwards, both files agree. Before that, the daily file is
almost empty.

``` r
both <- inner_join(daily_worn, hourly_worn, by = c("id", "date"), suffix = c("_daily", "_hourly"))

both %>%
  summarise(
    shared_days  = n(),
    same_steps   = scales::percent(mean(abs(steps_daily - steps_hourly) <= 0.02 * steps_daily), 1)
  ) %>%
  knitr::kable(col.names = c("Person-days in both files", "Same step count (within 2%)"))
```

| Person-days in both files | Same step count (within 2%) |
|--------------------------:|:----------------------------|
|                       384 | 95%                         |

Where both files have a day, the step counts match. The days in the
daily file are right. There are just too few of them.

## The real answer: most people kept wearing it

``` r
days_worn <- bind_rows(
  daily_worn  %>% count(id, name = "days") %>% mutate(file = "Daily file"),
  hourly_worn %>% count(id, name = "days") %>% mutate(file = "Hourly file")
) %>%
  group_by(file) %>%
  mutate(file = str_glue("{file}: {sum(days >= 15)} of {n()} people reach 15 days")) %>%
  group_by(file, days) %>%
  mutate(stack = row_number()) %>%
  ungroup()

ggplot(days_worn, aes(days, stack, fill = days >= 15)) +
  geom_point(shape = 21, size = 4.4, colour = paper, stroke = 0.5) +
  geom_vline(xintercept = 14.5, colour = slate, linewidth = 0.4) +
  facet_wrap(~file, ncol = 1) +
  scale_fill_manual(values = c(`TRUE` = olive, `FALSE` = sand)) +
  scale_x_continuous(breaks = c(1, 5, 10, 15, 20, 25, 32), limits = c(0, 33)) +
  scale_y_continuous(limits = c(0.3, 11.6), breaks = NULL) +
  labs(
    title    = "Same people, same dates, opposite answer",
    subtitle = "Days each person wore the tracker, out of 32. Each dot is one person.",
    caption  = "Data: Fitbit data shared on Kaggle (CC0), 34 people, 12 March to 12 April 2016. Silvia Navio"
  ) +
  theme_brand(grid = "none") +
  theme(axis.line.x = element_line(colour = ink, linewidth = 0.4))
```

<img src="figures/real-answer-1.png" alt="Dot chart comparing how many days people wore the tracker. In the daily file, 5 of 34 people reach 15 days. In the hourly file, 29 of 34 do."  />

``` r
bind_rows(
  summarise_days(daily_worn, "Daily file"),
  summarise_days(hourly_worn, "Hourly file")
) %>%
  knitr::kable(col.names = c("File", "People", "Median days worn", "15 days or more", "25 days or more"))
```

| File        | People | Median days worn | 15 days or more | 25 days or more |
|:------------|-------:|-----------------:|----------------:|----------------:|
| Daily file  |     34 |               12 |               5 |               1 |
| Hourly file |     34 |               30 |              29 |              23 |

23 of 34 people wore the tracker on 25 days or more. The typical person
wore it on 30 of 32.

## People who walk more wear it more

``` r
people <- hourly_worn %>%
  group_by(id) %>%
  summarise(days = n(), avg_steps = mean(steps)) %>%
  mutate(level = cut(avg_steps, c(0, 5000, 7500, 10000, Inf), right = FALSE,
                     labels = c("Under 5,000", "5,000 to 7,499", "7,500 to 9,999", "10,000 or more")))

by_level <- people %>%
  group_by(level) %>%
  summarise(people = n(), days = mean(days))

ggplot(by_level, aes(level, days, fill = level == "Under 5,000")) +
  geom_col(width = 0.7) +
  geom_text(aes(label = scales::number(days, 1)), vjust = -0.7,
            family = text_font, fontface = "bold", size = 5.4, colour = ink) +
  scale_fill_manual(values = c(`TRUE` = olive, `FALSE` = sand)) +
  scale_x_discrete(labels = paste0(by_level$level, "\n", by_level$people, " people")) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.12)), breaks = NULL) +
  labs(
    title    = "People who walk least wear it about half the time",
    subtitle = "Average days worn out of 32, by each person's average daily steps",
    caption  = "Data: Fitbit data shared on Kaggle (CC0), 34 people, 12 March to 12 April 2016. Silvia Navio"
  ) +
  theme_brand(grid = "none") +
  theme(axis.line.x = element_line(colour = ink, linewidth = 0.5))
```

<img src="figures/steps-and-days-1.png" alt="Bar chart of the average days the tracker was worn by daily step level. People averaging under 5,000 steps wore it 17 of 32 days. People averaging 10,000 or more wore it 31 of 32 days."  />

The link is moderate (Spearman correlation 0.55) and the groups are
small. It also has two possible readings. People who walk less may lose
interest, or people who wear the tracker for only part of the day may
record fewer steps.

## What happens after the first month?

The second export covers 12 April to 12 May, so I can follow the same
people for longer.

``` r
hourly_later %>%
  group_by(id, date) %>%
  summarise(steps = sum(steps)) %>%
  ungroup() %>%
  filter(steps > 0) %>%
  count(date, name = "people") %>%
  filter(date %in% as_date(c("2016-04-15", "2016-04-22", "2016-04-29", "2016-05-06", "2016-05-10"))) %>%
  mutate(date = format(date, "%e %B")) %>%
  knitr::kable(col.names = c("Date", "People with recorded steps"))
```

| Date     | People with recorded steps |
|:---------|---------------------------:|
| 15 April |                         33 |
| 22 April |                         31 |
| 29 April |                         28 |
| 6 May    |                         28 |
| 10 May   |                         22 |

The number of people falls slowly, from 33 in mid-April to 22 on 10 May.
I cannot tell how much of that is people giving up and how much is the
export ending earlier for some of them.

## What I would recommend

1.  **Do not build a campaign around a two-week drop-off.** The data
    does not show one.
2.  **Look at the second month instead.** That is where the numbers
    start to fall. A short survey would show whether people stop, and
    why.
3.  **Give people who walk less a goal of their own.** 11 of 34 people
    average under 5,000 steps a day. A goal of 10,000 is far from where
    they start.

## Limits

- 34 people is a small sample, and they volunteered. The results are
  questions to test, not firm conclusions.
- The data is from 2016 and has no information on age or gender.
  Bellabeat’s customers are women, so they may behave differently.
- A day with one step counts as worn. A stricter rule would lower the
  numbers a little.

**What I learnt:** check where each person’s data starts and ends before
measuring how long they stayed.
