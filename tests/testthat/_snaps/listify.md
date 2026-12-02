# listify() complains if oxford_comma isn't TRUE or FALSE

    Code
      listify(c("a", "b", "c"), oxford_comma = "yes")
    Condition
      Error in `listify()`:
      ! `oxford_comma` must be `TRUE` or `FALSE`, not "yes".

# listify() complains if linking_word isn't a single string

    Code
      listify(c("a", "b"), linking_word = c("and", "or"))
    Condition
      Error in `listify()`:
      ! `linking_word` must be a single string, not a character vector.

---

    Code
      listify(c("a", "b"), linking_word = 3)
    Condition
      Error in `listify()`:
      ! `linking_word` must be a single string, not a number.

