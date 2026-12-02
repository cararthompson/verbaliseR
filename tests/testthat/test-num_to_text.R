test_that("num_to_text() writes out 1-10 in full, mid-sentence", {
  expect_equal(num_to_text(1), "one")
  expect_equal(num_to_text(3), "three")
  expect_equal(num_to_text(9), "nine")
  expect_equal(num_to_text(10), "ten")
})

test_that("num_to_text() writes out 1-10 in full with a capital at the start of a sentence", {
  expect_equal(num_to_text(3, sentence_start = TRUE), "Three")
  expect_equal(num_to_text(10, sentence_start = TRUE), "Ten")
})

test_that("num_to_text() uses zero_or_no for 0", {
  expect_equal(num_to_text(0), "no")
  expect_equal(num_to_text(0, zero_or_no = "none"), "none")
  expect_equal(num_to_text(0, sentence_start = TRUE), "No")
  expect_equal(
    num_to_text(0, sentence_start = TRUE, zero_or_no = "none"),
    "None"
  )
})

test_that("zero_or_no only affects 0", {
  expect_equal(num_to_text(5, zero_or_no = "none"), "five")
})

test_that("num_to_text() keeps 11-999 as numerals mid-sentence, as text", {
  expect_equal(num_to_text(11), "11")
  expect_equal(num_to_text(50), "50")
  expect_equal(num_to_text(999), "999")
})

test_that("num_to_text() writes out one hundred mid-sentence", {
  expect_equal(num_to_text(100), "one hundred")
})

test_that("num_to_text() writes out the teens at the start of a sentence", {
  expect_equal(num_to_text(11, sentence_start = TRUE), "Eleven")
  expect_equal(num_to_text(15, sentence_start = TRUE), "Fifteen")
  expect_equal(num_to_text(19, sentence_start = TRUE), "Nineteen")
})

test_that("num_to_text() writes out the tens at the start of a sentence", {
  expect_equal(num_to_text(20, sentence_start = TRUE), "Twenty")
  expect_equal(num_to_text(21, sentence_start = TRUE), "Twenty-one")
  expect_equal(num_to_text(42, sentence_start = TRUE), "Forty-two")
  expect_equal(num_to_text(99, sentence_start = TRUE), "Ninety-nine")
})

test_that("num_to_text() writes out the hundreds at the start of a sentence, UK style", {
  expect_equal(num_to_text(100, sentence_start = TRUE), "One hundred")
  expect_equal(num_to_text(300, sentence_start = TRUE), "Three hundred")
  expect_equal(num_to_text(105, sentence_start = TRUE), "One hundred and five")
  expect_equal(num_to_text(110, sentence_start = TRUE), "One hundred and ten")
  expect_equal(
    num_to_text(115, sentence_start = TRUE),
    "One hundred and fifteen"
  )
  expect_equal(
    num_to_text(333, sentence_start = TRUE),
    "Three hundred and thirty-three"
  )
  expect_equal(
    num_to_text(999, sentence_start = TRUE),
    "Nine hundred and ninety-nine"
  )
})

test_that("num_to_text() writes out the hundreds at the start of a sentence, US style", {
  expect_equal(
    num_to_text(300, sentence_start = TRUE, uk_or_us = "US"),
    "Three hundred"
  )
  expect_equal(
    num_to_text(42, sentence_start = TRUE, uk_or_us = "US"),
    "Forty-two"
  )
  expect_equal(
    num_to_text(105, sentence_start = TRUE, uk_or_us = "US"),
    "One hundred five"
  )
  expect_equal(
    num_to_text(999, sentence_start = TRUE, uk_or_us = "US"),
    "Nine hundred ninety-nine"
  )
})

test_that("uk_or_us is not case sensitive, and defaults to UK", {
  expect_equal(
    num_to_text(105, sentence_start = TRUE, uk_or_us = "uk"),
    "One hundred and five"
  )
  expect_equal(
    num_to_text(105, sentence_start = TRUE, uk_or_us = "us"),
    "One hundred five"
  )
  expect_equal(
    num_to_text(105, sentence_start = TRUE, uk_or_us = c("UK", "US")),
    "One hundred and five"
  )
})

test_that("num_to_text() writes out one thousand, without a warning", {
  expect_no_warning(out <- num_to_text(1000))
  expect_equal(out, "one thousand")
  expect_equal(num_to_text(1000, sentence_start = TRUE), "One thousand")
})

test_that("num_to_text() keeps numbers above 1000 as numerals with a big mark, and warns", {
  expect_warning(
    out <- num_to_text(1001),
    class = "verbaliseR_warning_big_number"
  )
  expect_equal(out, "1,001")

  expect_warning(
    out <- num_to_text(3333, sentence_start = TRUE),
    class = "verbaliseR_warning_big_number"
  )
  expect_equal(out, "3,333")

  expect_warning(
    out <- num_to_text(1234567, big_mark = " "),
    class = "verbaliseR_warning_big_number"
  )
  expect_equal(out, "1 234 567")
})

test_that("large round numbers are not printed in scientific notation", {
  expect_equal(suppressWarnings(num_to_text(100000)), "100,000")
  expect_equal(suppressWarnings(num_to_text(1e6)), "1,000,000")
})

test_that("num_to_text() keeps decimals as numerals, as given, and warns", {
  expect_warning(
    out <- num_to_text(1.25),
    class = "verbaliseR_warning_not_whole"
  )
  expect_equal(out, "1.25")

  expect_warning(
    out <- num_to_text(1.25, sentence_start = TRUE),
    class = "verbaliseR_warning_not_whole"
  )
  expect_equal(out, "1.25")

  expect_warning(
    out <- num_to_text(12345.67),
    class = "verbaliseR_warning_not_whole"
  )
  expect_equal(out, "12345.67")

  expect_warning(
    out <- num_to_text("1.50"),
    class = "verbaliseR_warning_not_whole"
  )
  expect_equal(out, "1.50")
})

test_that("negative numbers follow the same rules as positive numbers, with 'minus'", {
  expect_equal(num_to_text(-3), "minus three")
  expect_equal(num_to_text(-10), "minus ten")
  expect_equal(num_to_text(-100), "minus one hundred")
  expect_equal(num_to_text(-1000), "minus one thousand")
  expect_equal(num_to_text(-15), "-15")

  expect_equal(num_to_text(-3, sentence_start = TRUE), "Minus three")
  expect_equal(num_to_text(-15, sentence_start = TRUE), "Minus fifteen")
  expect_equal(
    num_to_text(-105, sentence_start = TRUE),
    "Minus one hundred and five"
  )
  expect_equal(
    num_to_text(-105, sentence_start = TRUE, uk_or_us = "US"),
    "Minus one hundred five"
  )

  expect_warning(
    out <- num_to_text(-1500),
    class = "verbaliseR_warning_big_number"
  )
  expect_equal(out, "-1,500")

  expect_warning(
    out <- num_to_text(-3.5),
    class = "verbaliseR_warning_not_whole"
  )
  expect_equal(out, "-3.5")
})

test_that("num_to_text() accepts integers, and numbers stored as text or factors", {
  expect_equal(num_to_text(5L), "five")
  expect_equal(num_to_text("7"), "seven")
  expect_equal(num_to_text(factor("7")), "seven")
})

test_that("num_to_text() errors on things that aren't numbers", {
  expect_error(num_to_text("abc"), class = "verbaliseR_error_not_number")
  expect_error(num_to_text(Inf), class = "verbaliseR_error_not_number")
})

test_that("num_to_text() errors on text without an extra coercion warning", {
  expect_no_warning(try(num_to_text("abc"), silent = TRUE))
})

test_that("num_to_text() complains about invalid options", {
  expect_error(
    num_to_text(3, sentence_start = "yes"),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    num_to_text(3, uk_or_us = "Canada"),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    num_to_text(3, uk_or_us = c("UK", "us")),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    num_to_text(0, zero_or_no = c("no", "none")),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    num_to_text(5, zero_or_no = NA_character_),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    num_to_text(5000, big_mark = NULL),
    class = "verbaliseR_error_invalid_option"
  )
})

test_that("an empty big_mark leaves big numbers unformatted", {
  expect_equal(suppressWarnings(num_to_text(5000, big_mark = "")), "5000")
})

# Vectors ----

test_that("num_to_text() always returns text", {
  expect_type(num_to_text(11), "character")
  expect_type(suppressWarnings(num_to_text(1.5)), "character")
  expect_type(num_to_text(numeric(0)), "character")
})

test_that("num_to_text() turns each number in a vector into text", {
  expect_equal(
    num_to_text(c(0, 3, 11, 100)),
    c("no", "three", "11", "one hundred")
  )
  expect_equal(
    num_to_text(c(0, 3, 21), sentence_start = TRUE),
    c("No", "Three", "Twenty-one")
  )
  expect_equal(num_to_text(c(-2, 2)), c("minus two", "two"))
  expect_equal(num_to_text(numeric(0)), character(0))
})

test_that("missing values stay missing", {
  expect_equal(num_to_text(NA), NA_character_)
  expect_equal(
    num_to_text(c(3, NA, 21), sentence_start = TRUE),
    c("Three", NA, "Twenty-one")
  )
})

test_that("vectors give one warning per problem", {
  expect_warning(
    out <- num_to_text(c(1.5, 2, 2.5)),
    class = "verbaliseR_warning_not_whole"
  )
  expect_equal(out, c("1.5", "two", "2.5"))

  warnings <- character(0)
  withCallingHandlers(
    num_to_text(c(2000, 3000, 4000)),
    warning = function(w) {
      warnings <<- c(warnings, conditionMessage(w))
      invokeRestart("muffleWarning")
    }
  )
  expect_length(warnings, 1)
})

test_that("num_to_text() works inside dplyr::mutate()", {
  skip_if_not_installed("dplyr")
  df <- data.frame(n = c(0, 1, 15, NA))
  out <- dplyr::mutate(df, n_text = num_to_text(n, sentence_start = TRUE))
  expect_equal(out$n_text, c("No", "One", "Fifteen", NA))
})

# Messages ----

test_that("num_to_text() warnings are informative", {
  expect_snapshot({
    num_to_text(1.25)
    num_to_text(c(1.5, 2, 2.5))
    num_to_text(c(1.5, 2.5, 3.5, 4.5, 5.5, 6.5, 7.5))
    num_to_text(3333)
    num_to_text(c(3333, -3333))
  })
})

test_that("num_to_text() errors are informative", {
  expect_snapshot(num_to_text("abc"), error = TRUE)
  expect_snapshot(num_to_text(c("abc", "xyz", "1")), error = TRUE)
  expect_snapshot(num_to_text(Inf), error = TRUE)
  expect_snapshot(num_to_text(c(Inf, -Inf)), error = TRUE)
  expect_snapshot(num_to_text(3, sentence_start = "yes"), error = TRUE)
  expect_snapshot(num_to_text(3, uk_or_us = "Canada"), error = TRUE)
  expect_snapshot(num_to_text(0, zero_or_no = c("no", "none")), error = TRUE)
  expect_snapshot(num_to_text(5000, big_mark = NULL), error = TRUE)
})
