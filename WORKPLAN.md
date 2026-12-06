# Work Plan: STAT 501 Project (Boston Airbnb Prices)

Hi Kaushik and Romasha,

I've submitted our team roster and proposal on Gradescope (copy in `proposal.pdf`), so we're set on the topic. This file is how I'm thinking we split the rest of the work. If anything here doesn't work for you, tell me and we'll adjust.

**Our research question:** How does the nightly price of Boston Airbnb listings relate to guest capacity, host status, and neighborhood?

**Deadline:** the final report is due **Sun Dec 27** on Gradescope (one per group). It has to be 3–5 pages including graphs; the R code appendix doesn't count toward the limit.

At the end of the semester we each rate each other's contributions, so I've given everyone clearly defined pieces that are theirs.

---

## Who does what

| | Me (Deva) | Kaushik | Romasha |
|---|---|---|---|
| **Report section** | 2. Data | 1. Introduction | 4. Conclusions |
| **Analysis A** | Linear regression: price vs. `accommodates` | 95% CI for difference in mean price, Superhost vs. not | One-way ANOVA + Tukey: price across 5 neighborhoods |
| **Analysis B** | Descriptive plots for the Data section | 95% CI for proportion of listings with 30+ minimum nights | Chi-square: room type vs. Superhost |
| **R script(s)** | `R/00_get_data.R`, `R/01_descriptive.R`, `R/02_regression.R` | `R/03_superhost_ci.R`, `R/04_proportion_ci.R` | `R/05_anova.R`, `R/06_chisq.R` |
| **Report file(s)** | `report/sections/02_data.tex`, `report/sections/03a_regression.tex` | `report/sections/01_introduction.tex`, `report/sections/03b_superhost_ci.tex`, `report/sections/03c_proportion_ci.tex` | `report/sections/03d_anova.tex`, `report/sections/03e_chisq.tex`, `report/sections/04_conclusions.tex` |
| **Extra** | I'll assemble `report/main.tex` and submit the final report on Gradescope | Proofread the full draft for flow and page count | Collect data concerns from all of us for the Conclusions |

**Cross-checks:** before Dec 22, each of us checks one other person's assumption checks. I'll check Kaushik's, Kaushik checks Romasha's, and Romasha checks mine.

---

## What each analysis must include (from the handout)

**Linear regression (me)**
- [ ] Graph of each variable separately (histogram of price, bar chart/histogram of `accommodates`)
- [ ] Descriptive statistics of both variables
- [ ] Scatterplot
- [ ] Correlation
- [ ] Regression line with inference (slope test and CI) and assumption checks (residual plot, normal Q-Q plot)

**95% CI for difference in means, Superhost vs. not (Kaushik)**
- [ ] Descriptive statistics for both groups
- [ ] Graphs (side-by-side boxplots or histograms)
- [ ] 95% CI for the difference in mean price, with assumption checks (independence, sample sizes, shape)

**95% CI for a proportion, 30+ minimum nights (Kaushik)**
- [ ] Graph (bar chart)
- [ ] Descriptive statistics: what share of the sample requires 30+ nights
- [ ] 95% CI for the proportion, with assumption checks (success/failure counts ≥ 10)
- [ ] Drop the 39 listings with missing `minimum_nights` for this analysis only

**One-way ANOVA (Romasha)**
- [ ] Neighborhoods, fixed in advance: Dorchester, Downtown, Back Bay, Roxbury, South End
- [ ] Side-by-side boxplots
- [ ] Assumption checks (independence, normality within groups, equal variance: largest SD / smallest SD < 2)
- [ ] ANOVA F-test
- [ ] If significant: Tukey multiple comparisons, output and explanation in dollars

**Chi-square (Romasha)**
- [ ] Use only "Entire home/apt" and "Private room" (drop the shared and hotel rooms, and say why)
- [ ] Graph of each variable separately
- [ ] Assumption check (all expected counts ≥ 5)
- [ ] Chi-square test
- [ ] If related: explanation and side-by-side bar chart

---

## Shared rules (so all our numbers match)

- Everyone uses `data/listings_clean.csv`, made by `R/00_get_data.R`. Please don't clean the data separately.
- The cleaning in `00_get_data.R`: drop listings with no price, and drop listings over $1,000/night. Anything specific to your analysis, like the room types for chi-square, goes in your own script and gets mentioned in your write-up.
- Save figures as PDFs to `figures/` with your analysis number as a prefix, for example `figures/05_anova_boxplot.pdf`. Keep them small (about 3.2 in wide) so two fit side by side.
- Describe effect sizes in dollars, not just p-values. With n ≈ 3,400 nearly everything will be significant.
- Send data concerns for the Conclusions to Romasha. The ones I already know about:
  - About 20% of listings had no price.
  - Price is right-skewed.
  - Some hosts own many listings, which breaks independence. One host has 87 listings, and the top 10 hosts own 16% of listings.
  - The data covers all listings at one point in time, not a random sample.
  - The data is observational.

## Page budget (5 pages maximum)

| Section | Pages |
|---|---|
| Introduction | ~0.4 |
| Data | ~0.8 |
| Analysis (5 analyses, ~0.6 each including figures) | ~3.0 |
| Conclusions | ~0.5 |

## Timeline

| Dates | Goal |
|---|---|
| ~~Dec 8~~ | ~~Roster and proposal~~ (done, I submitted it) |
| Dec 7–8 | Clone the repo and run `R/00_get_data.R`. |
| Dec 9–13 | Descriptive plots and first runs of every analysis pushed. |
| Dec 14–19 | Analyses finished with assumption checks; figures saved to `figures/`. |
| Dec 20–22 | Write your report sections; do your cross-check. |
| Dec 23 | I'll assemble the full draft; everyone reads it. |
| Dec 24–26 | Fixes; I'll submit on Gradescope by **Dec 26**, a day before the deadline. |

Thanks, both. Message me if you get stuck with git or R.

Deva
