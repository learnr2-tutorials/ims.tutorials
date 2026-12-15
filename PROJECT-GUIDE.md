# Project guide: ims.tutorials

`ims.tutorials` is a learnr2 tutorial package with one tutorial per
chapter of *Introduction to Modern Statistics*, covering an introductory
statistics course (distributions, sampling, estimation, uncertainty,
regression) worked through in R.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored. When a lesson learned here applies to every collection,
fix it in making-tutorials, not here.

## The source

**[*Introduction to Modern
Statistics*](https://openintrostat.github.io/ims/)** (2nd edition) by
Mine Çetinkaya-Rundel and Johanna Hardin. Its source is
[OpenIntroStat/ims](https://github.com/OpenIntroStat/ims), one Quarto
file per chapter. Rendered figures are in
`_freeze/<chapter>/figure-html/<label>-1.png` (600 dpi, so always shrink
them), and a few hand-made ones are in `images/`.

**License: [CC BY-SA
3.0](https://github.com/OpenIntroStat/ims/blob/main/LICENSE.md).** The
guide’s *copy and adapt* rules apply (§7, *The source’s license*): we
copy and adapt the book’s sentences and figures, copy each chapter’s
review summary into the tutorial’s Summary, and acknowledge with the
BY-SA sentence, linking
<https://creativecommons.org/licenses/by-sa/3.0/>. The license does not
cover OpenIntro’s branding, logo, or book covers, or a photo the book
credits to someone else (the possum in Chapter 7). A book figure keeps
the book’s own alt text. The Applications chapters have no review
summary, so their tutorials have none.

| Part | Chapter |
|----|----|
| 1\. Introduction to data | 1 [Hello data](https://openintrostat.github.io/ims/data-hello.html) · 2 [Study design](https://openintrostat.github.io/ims/data-design.html) · 3 [Applications: Data](https://openintrostat.github.io/ims/data-applications.html) |
| 2\. Exploratory data analysis | 4 [Exploring categorical data](https://openintrostat.github.io/ims/explore-categorical.html) · 5 [Exploring numerical data](https://openintrostat.github.io/ims/explore-numerical.html) · 6 [Applications: Explore](https://openintrostat.github.io/ims/explore-applications.html) |
| 3\. Regression modeling | 7 [Linear regression with a single predictor](https://openintrostat.github.io/ims/model-slr.html) · 8 [Linear regression with multiple predictors](https://openintrostat.github.io/ims/model-mlr.html) · 9 [Logistic regression](https://openintrostat.github.io/ims/model-logistic.html) · 10 [Applications: Model](https://openintrostat.github.io/ims/model-applications.html) |
| 4\. Foundations of inference | 11 [Hypothesis testing with randomization](https://openintrostat.github.io/ims/foundations-randomization.html) · 12 [Confidence intervals with bootstrapping](https://openintrostat.github.io/ims/foundations-bootstrapping.html) · 13 [Inference with mathematical models](https://openintrostat.github.io/ims/foundations-mathematical.html) · 14 [Decision errors](https://openintrostat.github.io/ims/foundations-errors.html) · 15 [Applications: Foundations](https://openintrostat.github.io/ims/foundations-applications.html) |
| 5\. Statistical inference | 16 [Inference for a single proportion](https://openintrostat.github.io/ims/inference-one-prop.html) · 17 [Comparing two proportions](https://openintrostat.github.io/ims/inference-two-props.html) · 18 [Two-way tables](https://openintrostat.github.io/ims/inference-tables.html) · 19 [A single mean](https://openintrostat.github.io/ims/inference-one-mean.html) · 20 [Two independent means](https://openintrostat.github.io/ims/inference-two-means.html) · 21 [Paired means](https://openintrostat.github.io/ims/inference-paired-means.html) · 22 [Many means](https://openintrostat.github.io/ims/inference-many-means.html) · 23 [Applications: Infer](https://openintrostat.github.io/ims/inference-applications.html) |
| 6\. Inferential modeling | 24 [Inference for regression, single predictor](https://openintrostat.github.io/ims/inf-model-slr.html) · 25 [Multiple predictors](https://openintrostat.github.io/ims/inf-model-mlr.html) · 26 [Logistic regression](https://openintrostat.github.io/ims/inf-model-logistic.html) · 27 [Applications: Model and infer](https://openintrostat.github.io/ims/inf-model-applications.html) |

OpenIntro also publishes learnr tutorials and R labs for the book
([openintro.org/book/ims](https://www.openintro.org/book/ims/)). They
show which exercises the authors pair with each chapter, but students
type code into exercise chunks there, so do not copy their structure.

## What this package sets

- **Reference tutorial:** `inst/tutorials/hello-data/`. Copy its
  patterns.
- **Length:** 60 minutes or less, which generally means around 40
  exercises.
- **Students arrive** having done `vscode.tutorials` through its Quarto
  tutorial.
- **Evidence for plots** is a screenshot: “Take a screenshot of the plot
  in your rendered page and paste it below.” with
  `allow_image = TRUE, allow_text = FALSE`. Everything else done in the
  QMD is submitted with `show_file()`.
- **Data** comes from the book’s R packages: **openintro**, **usdata**,
  **cherryblossom**, and **palmerpenguins**.
- **Simulation before formulas.** The book teaches inference by
  randomization and the bootstrap (Part 4) before the normal model, and
  the tutorials do the same: students simulate first, then check the
  result against the formula. Our answer chunks simulate with
  **[infer](https://infer.netlify.app/)**, whose verbs (specify,
  hypothesize, generate, calculate) match the book’s vocabulary.
  Students’ AI may simulate any way it likes, since what they compare is
  the result.
- **Help-page exercises:** each of the first three tutorials (Chapters 1
  to 3) has exactly one, on the dataset whose help page teaches
  something, such as `?stent365`, which misstates when the outcomes were
  measured. Later tutorials have none.

## Departures from the guide

Each entry names the rule, says what this package does instead, and why.
An entry marked *not yet resolved* has no recorded reason: either fix
the tutorials or record a reason here.

- **One exercise per library.** The guide (§4, *Introduction exercises*,
  step 2) loads every library in one exercise. Here each library gets
  its own exercise, per *Tutorials for Books*, adding to the setup chunk
  in turn. Each is a chance for a knowledge drop about that package’s
  place in the book.
- **No caching.** The guide (§2, *Caching*) walks every tutorial through
  a three-exercise cache arc. Students learned caching before these
  tutorials, and the focus here is statistics, so no tutorial caches a
  chunk, adds `analysis_cache` to `.gitignore`, or has a clean-up
  exercise that exists only to prepare for caching.
- **Answer chunks are labeled `-test`, not `-answer`.** The guide (§6,
  *Code chunk conventions*) uses `section-name-N-answer`. The suffix is
  cosmetic, and only a question’s label keys a student’s saved answer,
  so the existing tutorials keep `-test` rather than churn.
- **Student downloads come from `inst/extdata/`.** The guide (§6, *Data
  handling*) points download URLs at `inst/tutorials/<name>/data/`. Here
  each file students download lives in `inst/extdata/`, so renaming a
  tutorial never breaks a URL, with an identical copy in the tutorial’s
  `data/` for its answer chunks to read. The download URL is
  `https://raw.githubusercontent.com/learnr2-tutorials/ims.tutorials/main/inst/extdata/<file>`,
  and `tests/testthat/test-downloads.R` checks each URL and that the two
  copies match.
