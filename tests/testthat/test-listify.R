test_that("listify() joins three or more items with commas and the linking word", {
  expect_equal(listify(c("a", "b", "c")), "a, b and c")
  expect_equal(listify(c("a", "b", "c", "d")), "a, b, c and d")
})

test_that("listify() joins two items with just the linking word", {
  expect_equal(listify(c("a", "b")), "a and b")
})

test_that("listify() returns a single item unchanged", {
  expect_equal(listify("a"), "a")
})

test_that("listify() accepts any linking word", {
  expect_equal(listify(c("a", "b", "c"), "or"), "a, b or c")
  expect_equal(
    listify(c("a", "b", "c"), linking_word = "but most certainly not"),
    "a, b but most certainly not c"
  )
})

test_that("listify() adds an Oxford comma when asked", {
  expect_equal(listify(c("a", "b", "c"), oxford_comma = TRUE), "a, b, and c")
  expect_equal(
    listify(c("a", "b", "c"), linking_word = "or", oxford_comma = TRUE),
    "a, b, or c"
  )
})

test_that("listify() can be nested, as in the README", {
  expect_equal(
    listify(
      c(listify(c("a", "b", "c"), linking_word = "or"), "d"),
      linking_word = "but most certainly not",
      oxford_comma = TRUE
    ),
    "a, b or c, but most certainly not d"
  )
})

test_that("listify() turns non-character vectors into text", {
  expect_equal(listify(1:3), "1, 2 and 3")
  expect_equal(
    listify(factor(c("Adelie", "Gentoo", "Chinstrap"))),
    "Adelie, Gentoo and Chinstrap"
  )
})

test_that("listify() returns an empty character vector when given nothing", {
  expect_equal(listify(character(0)), character(0))
})

test_that("an Oxford comma is added to a list of two items too (useful for nesting)", {
  expect_equal(listify(c("a", "b"), oxford_comma = TRUE), "a, and b")
})

# Messages ----

test_that("listify() complains if oxford_comma isn't TRUE or FALSE", {
  expect_error(
    listify(c("a", "b"), oxford_comma = NA),
    class = "verbaliseR_error_invalid_option"
  )
  expect_snapshot(listify(c("a", "b", "c"), oxford_comma = "yes"), error = TRUE)
})

test_that("listify() complains if linking_word isn't a single string", {
  expect_error(
    listify(c("a", "b"), linking_word = c("and", "or")),
    class = "verbaliseR_error_invalid_option"
  )
  expect_error(
    listify(c("a", "b"), linking_word = NA),
    class = "verbaliseR_error_invalid_option"
  )
  expect_snapshot(
    listify(c("a", "b"), linking_word = c("and", "or")),
    error = TRUE
  )
  expect_snapshot(listify(c("a", "b"), linking_word = 3), error = TRUE)
})
