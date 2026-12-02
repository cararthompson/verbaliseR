# prettify_date() errors are informative

    Code
      prettify_date("not a date")
    Condition
      Error in `prettify_date()`:
      ! "not a date" is not a date written as "YYYY-MM-DD" or "YYYY/MM/DD".

---

    Code
      prettify_date(c("15/09/2022", "09/15/2022"))
    Condition
      Error in `prettify_date()`:
      ! "15/09/2022" and "09/15/2022" are not dates written as "YYYY-MM-DD" or "YYYY/MM/DD".

---

    Code
      prettify_date("2022-09-15", uk_or_us = "FR")
    Condition
      Error in `prettify_date()`:
      ! `uk_or_us` must be "UK" or "US", not "FR".

---

    Code
      prettify_date("2022-09-15", formal_or_informal = "casual")
    Condition
      Error in `prettify_date()`:
      ! `formal_or_informal` must be "informal" or "formal", not "casual".

