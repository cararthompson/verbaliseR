# Pluralise words if their accompanying number is not 1

Pluralise words if their accompanying number is not 1

## Usage

``` r
pluralise(
  word,
  count,
  plural = "s",
  add_or_swap = c("add", "swap"),
  include_number = TRUE,
  sentence_start = FALSE,
  zero_or_no = "no",
  uk_or_us = c("UK", "US"),
  big_mark = ","
)
```

## Arguments

- word:

  A word which should be returned as plural if `count` is not equal to
  1.

- count:

  A number to apply to `word`. Can be a vector (e.g. a column in
  [`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html)),
  in which case `word` and `plural` can either be single words or
  vectors of the same length as `count`. Missing counts return missing
  values.

- plural:

  How to make the plural; defaults to an "s" which is added at the end
  of the word. Can be anything. See `add_or_swap`.

- add_or_swap:

  Choose between `add` (add the plural form (e.g. "s") onto the end;
  e.g. `house` becomes `houses`) and `swap` (swap for the plural form;
  e.g. `mouse` becomes `mice`)

- include_number:

  Logical. If `TRUE`, the number will be turned into text, as per
  [`num_to_text()`](num_to_text.md), using `zero_or_no`, `uk_or_us` and
  `big_mark`.

- sentence_start:

  Logical. Defaults to `FALSE`, which results in only numbers 0-10 being
  written out in full. If `TRUE`, numbers 11-1000 are written out in
  full if included. (If `include_number` is `FALSE`, the first letter of
  `word` is capitalised, and the rest of the word is left as is.)

- zero_or_no:

  Specify what to print when the number is 0. Defaults to "no". Can be
  any string.

- uk_or_us:

  Defaults to UK which adds an "and" between "hundred" and other numbers
  (e.g. "One hundred and five"). If "US" is chosen, the "and" is removed
  (e.g. "One hundred five").

- big_mark:

  Defaults to "," (e.g. "1,999").

## Value

A word which is pluralised or not based on the value of `count`, or a
character vector the same length as the longest of `word`, `count` and
`plural`

## See also

Other verbaliseR functions: [`listify()`](listify.md),
[`num_to_text()`](num_to_text.md),
[`prettify_date()`](prettify_date.md),
[`restore_capitals()`](restore_capitals.md)

## Examples

``` r
pluralise("penguin", 3)
#> [1] "three penguins"
pluralise("bateau", 1234, "x")
#> Warning: Numbers greater than 1000 are returned as numerals, regardless of their place
#> in the sentence.
#> [1] "1,234 bateaux"
pluralise("sheep", 333, "sheep", add_or_swap = "swap", sentence_start = TRUE)
#> [1] "Three hundred and thirty-three sheep"
pluralise(c("penguin", "seal"), c(1, 3))
#> [1] "one penguin" "three seals"
```
