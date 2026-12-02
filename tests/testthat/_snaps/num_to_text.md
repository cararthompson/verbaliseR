# num_to_text() warnings are informative

    Code
      num_to_text(1.25)
    Condition
      Warning:
      1.25 is not a whole number. It is kept as a numeral.
    Output
      [1] "1.25"
    Code
      num_to_text(c(1.5, 2, 2.5))
    Condition
      Warning:
      1.5 and 2.5 are not whole numbers. They are kept as numerals.
    Output
      [1] "1.5" "two" "2.5"
    Code
      num_to_text(c(1.5, 2.5, 3.5, 4.5, 5.5, 6.5, 7.5))
    Condition
      Warning:
      1.5, 2.5, 3.5, ..., 6.5 and 7.5 are not whole numbers. They are kept as numerals.
    Output
      [1] "1.5" "2.5" "3.5" "4.5" "5.5" "6.5" "7.5"
    Code
      num_to_text(3333)
    Condition
      Warning:
      Numbers greater than 1000 are returned as numerals, regardless of their place in the sentence.
    Output
      [1] "3,333"
    Code
      num_to_text(c(3333, -3333))
    Condition
      Warning:
      Numbers greater than 1000 (or smaller than -1000) are returned as numerals, regardless of their place in the sentence.
    Output
      [1] "3,333"  "-3,333"

# num_to_text() errors are informative

    Code
      num_to_text("abc")
    Condition
      Error in `num_to_text()`:
      ! "abc" is not a number.

---

    Code
      num_to_text(c("abc", "xyz", "1"))
    Condition
      Error in `num_to_text()`:
      ! "abc" and "xyz" are not numbers.

---

    Code
      num_to_text(Inf)
    Condition
      Error in `num_to_text()`:
      ! Inf is not a finite number.

---

    Code
      num_to_text(c(Inf, -Inf))
    Condition
      Error in `num_to_text()`:
      ! Inf and -Inf are not finite numbers.

---

    Code
      num_to_text(3, sentence_start = "yes")
    Condition
      Error in `num_to_text()`:
      ! `sentence_start` must be `TRUE` or `FALSE`, not "yes".

---

    Code
      num_to_text(3, uk_or_us = "Canada")
    Condition
      Error in `num_to_text()`:
      ! `uk_or_us` must be "UK" or "US", not "Canada".

---

    Code
      num_to_text(0, zero_or_no = c("no", "none"))
    Condition
      Error in `num_to_text()`:
      ! `zero_or_no` must be a single string, not a character vector.

---

    Code
      num_to_text(5000, big_mark = NULL)
    Condition
      Error in `num_to_text()`:
      ! `big_mark` must be a single string, not NULL.

