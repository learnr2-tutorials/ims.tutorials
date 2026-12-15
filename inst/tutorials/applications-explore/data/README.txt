brexit.csv

Results of a YouGov poll of 1,643 adults in Great Britain, 2-3 September 2019,
asked "How well or badly do you think the government are doing at handling
Britain's exit from the European Union?", by region. The counts are copied from
the code of Chapter 6 of Introduction to Modern Statistics (2e), which builds
the same table by hand:
https://github.com/OpenIntroStat/ims/blob/main/explore-applications.qmd

One row per region and opinion; columns region, opinion, n. The chapter's text
says 1,639 respondents, but its own counts sum to 1,643.

expenses.csv

The costs of a manufacturing company, as percents of the total, in five
categories, from the "Keep it simple" section of Chapter 6. The numbers are
copied from the chapter's code, which types them in as proportions (0.03, 0.22,
0.31, 0.27, 0.17); we store them as percents. Columns category, percent.

duke_hires.csv

The number of people Duke University hired in each month from 2010 to 2015,
from the "Tell a story" section of Chapter 6. The book's data file,
https://raw.githubusercontent.com/OpenIntroStat/ims/main/data/duke-hires.csv
has Duke's counts for 2010 and empty columns for 2011 to 2015. This file is
that table after the chapter's code fills those columns (set.seed(1234), then
runif() offsets from 2010 and a few fixed values), as in
https://github.com/OpenIntroStat/ims/blob/main/explore-applications.qmd
Columns month (1 to 12), 2010, 2011, 2012, 2013, 2014, 2015.
