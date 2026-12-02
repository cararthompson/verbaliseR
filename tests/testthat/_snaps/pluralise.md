# pluralise() errors are informative

    Code
      pluralise("sheep", 3, "sheep", add_or_swap = TRUE)
    Condition
      Error in `pluralise()`:
      ! `add_or_swap` must be "add" or "swap", not `TRUE`.

---

    Code
      pluralise("sheep", 3, include_number = "no")
    Condition
      Error in `pluralise()`:
      ! `include_number` must be `TRUE` or `FALSE`, not "no".

---

    Code
      pluralise("penguin", "lots")
    Condition
      Error in `pluralise()`:
      ! "lots" is not a number.

---

    Code
      pluralise(c("a", "b", "c"), c(1, 2))
    Condition
      Error in `pluralise()`:
      ! `word`, `count` and `plural` must be the same length, or length 1.

---

    Code
      pluralise("penguin", 5000, big_mark = 1)
    Condition
      Error in `pluralise()`:
      ! `big_mark` must be a single string, not a number.

