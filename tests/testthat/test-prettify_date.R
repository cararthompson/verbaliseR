test_that("prettify_date() defaults to UK style with ordinals", {
  expect_equal(prettify_date("2022-09-15"), "15th September 2022")
})

test_that("prettify_date() defaults to today's date", {
  expect_equal(prettify_date(), prettify_date(Sys.Date()))
})

test_that("prettify_date() accepts Dates, date-times and both string formats", {
  expect_equal(prettify_date(as.Date("2022-09-15")), "15th September 2022")
  expect_equal(prettify_date("2022/09/15"), "15th September 2022")
  expect_equal(prettify_date("2022-9-5"), "5th September 2022")
  expect_equal(
    prettify_date(as.POSIXct("2022-09-15 10:00:00", tz = "UTC")),
    "15th September 2022"
  )
  expect_equal(
    prettify_date(as.POSIXlt("2022-09-15 10:00:00", tz = "UTC")),
    "15th September 2022"
  )
})

test_that("date-times keep the date in their own time zone", {
  # 00:30 on the 15th in Auckland is still the 14th in UTC
  expect_equal(
    prettify_date(as.POSIXct("2022-09-15 00:30:00", tz = "Pacific/Auckland")),
    "15th September 2022"
  )
  expect_equal(
    prettify_date(as.POSIXlt("2022-09-15 00:30:00", tz = "Pacific/Auckland")),
    "15th September 2022"
  )

  # Date-times without a time zone use the local one
  withr::local_timezone("Pacific/Auckland")
  utc_time <- as.POSIXct("2022-09-14 12:30:00", tz = "UTC")
  expect_equal(
    prettify_date(.POSIXct(as.numeric(utc_time))),
    "15th September 2022"
  )
})

test_that("prettify_date() picks the right ordinal for every day of the month", {
  expected <- c(
    "1st",
    "2nd",
    "3rd",
    "4th",
    "5th",
    "6th",
    "7th",
    "8th",
    "9th",
    "10th",
    "11th",
    "12th",
    "13th",
    "14th",
    "15th",
    "16th",
    "17th",
    "18th",
    "19th",
    "20th",
    "21st",
    "22nd",
    "23rd",
    "24th",
    "25th",
    "26th",
    "27th",
    "28th",
    "29th",
    "30th",
    "31st"
  )
  dates <- sprintf("2022-01-%02d", 1:31)
  expect_equal(prettify_date(dates), paste(expected, "January 2022"))
})

test_that("prettify_date() does US style", {
  expect_equal(
    prettify_date("2022-09-15", uk_or_us = "US"),
    "September 15th, 2022"
  )
  expect_equal(
    prettify_date("2022-09-01", uk_or_us = "US"),
    "September 1st, 2022"
  )
})

test_that("prettify_date() drops the ordinals when formal", {
  expect_equal(
    prettify_date("2022-09-15", formal_or_informal = "formal"),
    "15 September 2022"
  )
  expect_equal(
    prettify_date("2022-09-15", uk_or_us = "US", formal_or_informal = "formal"),
    "September 15, 2022"
  )
})

test_that("options are not case sensitive", {
  expect_equal(
    prettify_date("2022-09-15", uk_or_us = "uk"),
    "15th September 2022"
  )
  expect_equal(
    prettify_date("2022-09-15", uk_or_us = "us"),
    "September 15th, 2022"
  )
  expect_equal(
    prettify_date("2022-09-15", formal_or_informal = "Informal"),
    "15th September 2022"
  )
})

test_that("prettify_date() complains about invalid options", {
  expect_error(
    prettify_date("2022-09-15", uk_or_us = "FR"),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    prettify_date("2022-09-15", formal_or_informal = "casual"),
    class = "verbaliseR_error_invalid_option"
  )
})

test_that("prettify_date() errors on strings it can't read as dates", {
  expect_error(prettify_date("not a date"), class = "verbaliseR_error_not_date")
  expect_error(prettify_date("15/09/2022"), class = "verbaliseR_error_not_date")
  expect_error(prettify_date("2022-13-45"), class = "verbaliseR_error_not_date")
})

test_that("month names are in English, whatever the locale", {
  skip_on_cran()
  french <- tryCatch(
    withr::with_locale(
      c(LC_TIME = "fr_FR.UTF-8"),
      format(as.Date("2022-09-15"), "%B")
    ),
    warning = function(w) NA
  )
  skip_if(is.na(french) || french == "September", "French locale not available")
  withr::local_locale(c(LC_TIME = "fr_FR.UTF-8"))
  expect_equal(prettify_date("2022-09-15"), "15th September 2022")
})

# Vectors ----

test_that("prettify_date() works on a vector of dates, keeping missing ones missing", {
  expect_equal(
    prettify_date(c("2022-09-01", "2022/09/02")),
    c("1st September 2022", "2nd September 2022")
  )
  expect_equal(
    prettify_date(as.Date(c("2022-09-01", NA))),
    c("1st September 2022", NA)
  )
  expect_equal(
    prettify_date(c("2022-09-01", NA), uk_or_us = "US"),
    c("September 1st, 2022", NA)
  )
})

test_that("prettify_date() works inside dplyr::mutate()", {
  skip_if_not_installed("dplyr")
  df <- data.frame(day = as.Date(c("2022-09-01", "2022-12-25")))
  out <- dplyr::mutate(df, pretty = prettify_date(day, "US", "formal"))
  expect_equal(out$pretty, c("September 1, 2022", "December 25, 2022"))
})

# Messages ----

test_that("prettify_date() errors are informative", {
  expect_snapshot(prettify_date("not a date"), error = TRUE)
  expect_snapshot(prettify_date(c("15/09/2022", "09/15/2022")), error = TRUE)
  expect_snapshot(prettify_date("2022-09-15", uk_or_us = "FR"), error = TRUE)
  expect_snapshot(
    prettify_date("2022-09-15", formal_or_informal = "casual"),
    error = TRUE
  )
})
