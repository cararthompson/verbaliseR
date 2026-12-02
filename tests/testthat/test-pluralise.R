test_that("pluralise() adds an 's' by default when count is not 1", {
  expect_equal(pluralise("penguin", 3), "three penguins")
  expect_equal(pluralise("penguin", 0), "no penguins")
})

test_that("pluralise() leaves the word alone when count is 1", {
  expect_equal(pluralise("penguin", 1), "one penguin")
  expect_equal(pluralise("penguin", 1, include_number = FALSE), "penguin")
})

test_that("pluralise() accepts a custom plural ending", {
  expect_equal(
    pluralise("bateau", 3, plural = "x", include_number = FALSE),
    "bateaux"
  )
})

test_that("pluralise() can swap the word for its plural", {
  expect_equal(
    pluralise("sheep", 3, plural = "sheep", add_or_swap = "swap"),
    "three sheep"
  )
  expect_equal(
    pluralise("mouse", 2, plural = "mice", add_or_swap = "swap"),
    "two mice"
  )
  expect_equal(
    pluralise("mouse", 1, plural = "mice", add_or_swap = "swap"),
    "one mouse"
  )
  expect_equal(
    pluralise("mouse", 2, plural = "mice", add_or_swap = "Swap"),
    "two mice"
  )
})

test_that("pluralise() capitalises the word at the start of a sentence when there's no number", {
  expect_equal(
    pluralise("penguin", 3, include_number = FALSE, sentence_start = TRUE),
    "Penguins"
  )
})

test_that("sentence_start only capitalises the first letter, keeping the rest", {
  expect_equal(
    pluralise("NHS trust", 2, include_number = FALSE, sentence_start = TRUE),
    "NHS trusts"
  )
  expect_equal(
    pluralise("eBook", 2, include_number = FALSE, sentence_start = TRUE),
    "EBooks"
  )
})

test_that("pluralise() applies num_to_text() rules to the number", {
  expect_equal(pluralise("penguin", 1, sentence_start = TRUE), "One penguin")
  expect_equal(pluralise("penguin", 333), "333 penguins")
  expect_equal(
    pluralise("penguin", 333, sentence_start = TRUE),
    "Three hundred and thirty-three penguins"
  )
  expect_equal(
    pluralise("penguin", 105, sentence_start = TRUE, uk_or_us = "US"),
    "One hundred five penguins"
  )
  expect_equal(pluralise("penguin", 0, zero_or_no = "zero"), "zero penguins")
  expect_equal(pluralise("degree", -3), "minus three degrees")
})

test_that("pluralise() passes big_mark through for big numbers", {
  expect_equal(
    suppressWarnings(pluralise("penguin", 33333, sentence_start = TRUE)),
    "33,333 penguins"
  )
  expect_equal(
    suppressWarnings(pluralise("penguin", 33333, big_mark = " ")),
    "33 333 penguins"
  )
  expect_equal(
    suppressWarnings(pluralise("bateau", 1234, "x")),
    "1,234 bateaux"
  )
})

test_that("pluralise() passes num_to_text() warnings on", {
  expect_warning(
    pluralise("penguin", 33333),
    class = "verbaliseR_warning_big_number"
  )
  expect_warning(
    out <- pluralise("unit", 12345.67),
    class = "verbaliseR_warning_not_whole"
  )
  expect_equal(out, "12345.67 units")
})

test_that("pluralise() complains about invalid options", {
  expect_error(
    pluralise("sheep", 3, add_or_swap = "replace"),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    pluralise("sheep", 3, uk_or_us = "Canada"),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    pluralise("sheep", 3, include_number = "no"),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    pluralise("sheep", 3, sentence_start = NA),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    pluralise("penguin", "lots"),
    class = "verbaliseR_error_not_number"
  )
  expect_error(
    pluralise("penguin", 0, zero_or_no = c("no", "zero")),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    pluralise("penguin", 5000, big_mark = 1),
    class = "verbaliseR_error_invalid_option"
  )
})

# Vectors ----

test_that("pluralise() works on a vector of counts", {
  expect_equal(
    pluralise("penguin", c(0, 1, 2)),
    c("no penguins", "one penguin", "two penguins")
  )
  expect_equal(
    pluralise("penguin", c(1, 2), include_number = FALSE),
    c("penguin", "penguins")
  )
})

test_that("pluralise() works on vectors of words and plurals", {
  expect_equal(
    pluralise(c("penguin", "seal"), c(1, 3)),
    c("one penguin", "three seals")
  )
  expect_equal(
    pluralise(
      c("mouse", "goose"),
      2,
      plural = c("mice", "geese"),
      add_or_swap = "swap"
    ),
    c("two mice", "two geese")
  )
  expect_equal(
    pluralise(factor(c("penguin", "seal")), 2),
    c("two penguins", "two seals")
  )
})

test_that("pluralise() complains if the vectors don't match up", {
  expect_error(
    pluralise(c("a", "b", "c"), c(1, 2)),
    class = "verbaliseR_error_length"
  )
})

test_that("pluralise() returns nothing for an empty input", {
  expect_equal(pluralise("penguin", numeric(0)), character(0))
})

test_that("missing counts give missing values", {
  expect_equal(pluralise("penguin", c(2, NA)), c("two penguins", NA))
  expect_equal(pluralise("penguin", NA, include_number = FALSE), NA_character_)
})

test_that("pluralise() works inside dplyr::mutate()", {
  skip_if_not_installed("dplyr")
  df <- data.frame(
    animal = c("penguin", "seal", "whale"),
    n = c(1, 12, 0)
  )
  out <- dplyr::mutate(df, label = pluralise(animal, n, sentence_start = TRUE))
  expect_equal(out$label, c("One penguin", "Twelve seals", "No whales"))
})

# Messages ----

test_that("pluralise() errors are informative", {
  expect_snapshot(
    pluralise("sheep", 3, "sheep", add_or_swap = TRUE),
    error = TRUE
  )
  expect_snapshot(pluralise("sheep", 3, include_number = "no"), error = TRUE)
  expect_snapshot(pluralise("penguin", "lots"), error = TRUE)
  expect_snapshot(pluralise(c("a", "b", "c"), c(1, 2)), error = TRUE)
  expect_snapshot(pluralise("penguin", 5000, big_mark = 1), error = TRUE)
})
