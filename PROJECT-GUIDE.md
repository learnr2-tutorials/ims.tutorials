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

Each chapter and its tutorial are listed, with links, in
making-tutorials’
[projects.md](https://github.com/learnr2-tutorials/making-tutorials/blob/main/projects.md#imstutorials).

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
- **Data** comes from the book’s R packages: **openintro**, **usdata**,
  **cherryblossom**, and **palmerpenguins**. Four chapters give some
  data only as counts or in their code, so their tutorials build small
  CSVs that students download (`applications-explore`,
  `applications-infer`, `confidence-intervals-bootstrap`,
  `inference-for-a-single-proportion`).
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

- **`inst/extdata/` is not yet deleted** (*not yet done*). Student
  downloads now come from each tutorial’s `data/`, as the guide (§6,
  *Data handling*) says. The old copies in `inst/extdata/` stay only
  because the package installed in the student image still downloads
  from them. Delete the directory once the image ships this version.
