test_that("restore_capitals() restores capitals in whole words, including special characters", {
  x <- "Should i tell c-3po the french call him z-6po?"
  expect_equal(
    restore_capitals(x, c("I", "C-3PO", "French", "Z-6PO")),
    "Should I tell C-3PO the French call him Z-6PO?"
  )
})

test_that("restore_capitals() only touches whole words", {
  expect_equal(
    restore_capitals("i like r and r2-d2", c("R", "R2-D2")),
    "i like R and R2-D2"
  )
  expect_equal(
    restore_capitals("british britishness", "British"),
    "British britishness"
  )
  expect_equal(restore_capitals("my_r_file", "R"), "my_r_file")
})

test_that("restore_capitals() leaves the string alone if there's nothing to restore", {
  expect_equal(restore_capitals("nothing here", "R"), "nothing here")
  expect_equal(restore_capitals("nothing here", character(0)), "nothing here")
})

test_that("restore_capitals() works on a vector of strings, keeping missing ones missing", {
  expect_equal(restore_capitals(c("i am", "am i"), "I"), c("I am", "am I"))
  expect_equal(restore_capitals(c("i am", NA), "I"), c("I am", NA))
})

test_that("restore_capitals() matches items literally", {
  expect_equal(
    restore_capitals("call mr. smith", "Mr. Smith"),
    "call Mr. Smith"
  )
  expect_equal(restore_capitals("mrx smith", "Mr. Smith"), "mrx smith")
  expect_equal(restore_capitals("a+b", "A+B"), "A+B")
  expect_equal(restore_capitals("the (c) symbol", "(C)"), "the (C) symbol")
  expect_equal(
    restore_capitals("see [r] or $r", c("[R]", "$R")),
    "see [R] or $R"
  )
  expect_equal(restore_capitals("a\\b", "A\\B"), "A\\B")
})

test_that("restore_capitals() restores partially lost capitalisation too", {
  expect_equal(
    restore_capitals("Ebook and ebook", "eBook"),
    "eBook and eBook"
  )
  expect_equal(
    restore_capitals("Should I Tell C-3po?", "C-3PO"),
    "Should I Tell C-3PO?"
  )
})

test_that("restore_capitals() handles accented letters", {
  expect_equal(restore_capitals("bonjour éric", "Éric"), "bonjour Éric")
  expect_equal(restore_capitals("éricé", "Éric"), "éricé")
})

test_that("restore_capitals() works inside dplyr::mutate()", {
  skip_if_not_installed("dplyr")
  df <- data.frame(x = c("i like r", "r is fun"))
  out <- dplyr::mutate(df, x = restore_capitals(x, c("I", "R")))
  expect_equal(out$x, c("I like R", "R is fun"))
})
