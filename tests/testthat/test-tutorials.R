# Each test skips rather than fails if, for some reason, no tutorials are
# installed (for example, an incomplete build).

tutorial_names <- function() {
  learnr2::available_tutorials(package = "openintro.modern")$name
}

test_that("every tutorial directory holds a .qmd", {
  tutorials <- learnr2::available_tutorials(package = "openintro.modern")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")
  expect_true(all(tutorials$format == "quarto"))
})

# The making-tutorials guide (§8, *Files and format*) requires each tutorial's .qmd file name and its download-answers
# filename_prefix to equal the directory name.
test_that("each tutorial's file name and download prefix match its directory", {
  tutorials <- learnr2::available_tutorials(package = "openintro.modern")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")

  for (i in seq_len(nrow(tutorials))) {
    name <- tutorials$name[i]
    expect_equal(basename(tutorials$path[i]), paste0(name, ".qmd"), label = name)
    contents <- paste(readLines(tutorials$path[i], warn = FALSE), collapse = "\n")
    expect_match(contents, paste0('filename_prefix = "', name, '"'),
                 fixed = TRUE, label = name)
  }
})

# learnr2's one-call check for a content package: check_tutorial()'s static
# checks on every tutorial, a real render of each, and a check that each
# rendered page's download names this package, its version, and the tutorial.
test_that("every tutorial passes learnr2's checks", {
  testthat::skip_on_cran() # Rendering needs the Quarto CLI.
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  expect_no_error(learnr2::check_tutorials(
    "openintro.modern", render = !is.null(quarto::quarto_path())
  ))
})

# R CMD check gives a NOTE for any package path over 100 bytes, the limit for
# portable tarballs. Long tutorial slugs plus long figure names reach it easily
# (see the making-tutorials guide, §7, *A book chapter*).
test_that("every tutorial file has a portable path", {
  root <- system.file("tutorials", package = "openintro.modern")
  skip_if(!nzchar(root), "No tutorials installed")
  files <- list.files(root, recursive = TRUE)
  paths <- file.path("openintro.modern", "inst", "tutorials", files)
  long <- paths[nchar(paths, type = "bytes") > 100]
  expect_equal(long, character(0))
})

tutorial_lines <- function(name) {
  dir <- system.file("tutorials", name, package = "openintro.modern")
  qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
  readLines(qmd, warn = FALSE)
}

# Quarto renders a missing image as a broken link without failing, so check
# here that every image a tutorial references exists and that every file in
# its images/ directory is used.
test_that("tutorial images exist and are used", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "openintro.modern")
    lines <- tutorial_lines(name)
    refs <- unlist(regmatches(lines, gregexpr("images/[^)\"' ]+", lines)))
    files <- list.files(file.path(dir, "images"))

    for (ref in refs) {
      expect_true(file.exists(file.path(dir, ref)), label = paste(name, ref))
    }
    for (file in files) {
      expect_true(paste0("images/", file) %in% refs,
                  label = paste(name, file, "is used"))
    }
  }
})

# Rules from the guide and PROJECT-GUIDE.md that a tutorial could drift from: every
# tutorial credits the book's license for the sentences and figures it copies
# ("Use the book's own words"), shows the chapter's summary as plain prose
# rather than a block quote, never caches (no tutorial has a slow chunk, so
# the guide's caching rule asks for none), and has exactly one help-page
# exercise in Chapters 1 to 3 and none after ("Help-page exercises").
test_that("tutorials follow the book-text, caching, and help-page rules", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    chapter <- as.integer(sub(".*ordering:\\s*", "",
                              grep("^\\s+ordering:", lines, value = TRUE)[1]))

    expect_true(any(grepl("CC BY-SA 3.0 license", lines, fixed = TRUE)),
                label = paste(name, "acknowledges the book's license"))
    expect_false(any(grepl("in the authors' words", lines, fixed = TRUE)),
                 label = paste(name, "has no block-quoted chapter summary"))
    expect_false(any(grepl("cache: true|analysis_cache", lines)),
                 label = paste(name, "does no caching"))
    expect_equal(sum(grepl("run \\?[A-Za-z]", lines)),
                 if (chapter <= 3) 1 else 0,
                 label = paste(name, "help-page exercises"))
  }
})

# A file students download is served from the tutorial's own data/ directory on
# GitHub, the copy its answer chunks read, so the URL must name that tutorial
# and a file that is there.
test_that("every download URL points at a file in its tutorial's data/", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")
  prefix <- "https://github.com/learnr2-tutorials/openintro.modern/raw/refs/heads/main/inst/tutorials/"

  for (name in tutorial_names()) {
    lines <- tutorial_lines(name)
    urls <- unique(unlist(regmatches(
      lines, gregexpr("https://[^ )`\"]*openintro\\.modern[^ )`\"]*/data/[^ )`\"]+", lines)
    )))
    for (url in urls) {
      expect_true(startsWith(url, paste0(prefix, name, "/data/")), label = url)
      file <- system.file("tutorials", name, "data", basename(url),
                          package = "openintro.modern")
      expect_true(nzchar(file), label = paste(url, "exists"))
    }
  }
})

# The learnr2 equivalent of tutorial.helpers::check_tutorial_defaults(): the
# student-information chunk at the top and the download button at the bottom.
test_that("tutorials have default components", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "openintro.modern")
    qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
    contents <- paste(readLines(qmd), collapse = "\n")
    expect_match(contents, "learnr2::student_info()", fixed = TRUE, label = name)
    expect_match(contents, "learnr2::download_answers_button(", fixed = TRUE, label = name)
  }
})
