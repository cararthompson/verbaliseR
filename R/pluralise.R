#' Pluralise words if their accompanying number is not 1
#'
#' @param word A word which should be returned as plural if `count` is not
#' equal to 1.
#' @param count A number to apply to `word`. Can be a vector (e.g. a column in
#' `dplyr::mutate()`), in which case `word` and `plural` can either be single
#' words or vectors of the same length as `count`. Missing counts return
#' missing values.
#' @param plural How to make the plural; defaults to an "s" which is added at
#' the end of the word. Can be anything. See `add_or_swap`.
#' @param add_or_swap Choose between `add` (add the plural form (e.g. "s") onto
#' the end; e.g. `house` becomes `houses`) and `swap` (swap for the plural
#' form; e.g. `mouse` becomes `mice`)
#' @param include_number Logical. If `TRUE`, the number will be turned into
#' text, as per `num_to_text()`, using `zero_or_no`, `uk_or_us` and `big_mark`.
#' @param sentence_start Logical. Defaults to `FALSE`, which results in only
#' numbers 0-10 being written out in full. If `TRUE`, numbers 11-1000 are
#' written out in full if included. (If `include_number` is `FALSE`, the first
#' letter of `word` is capitalised, and the rest of the word is left as is.)
#' @inheritParams num_to_text
#'
#' @returns A word which is pluralised or not based on the value of `count`, or
#' a character vector the same length as the longest of `word`, `count` and
#' `plural`
#' @family verbaliseR functions
#' @export
#'
#' @examples
#' pluralise("penguin", 3)
#' pluralise("bateau", 1234, "x")
#' pluralise("sheep", 333, "sheep", add_or_swap = "swap", sentence_start = TRUE)
#' pluralise(c("penguin", "seal"), c(1, 3))
#'
pluralise <- function(
  word,
  count,
  plural = "s",
  add_or_swap = c("add", "swap"),
  include_number = TRUE,
  sentence_start = FALSE,
  zero_or_no = "no",
  uk_or_us = c("UK", "US"),
  big_mark = ","
) {
  add_or_swap <- match_choice(add_or_swap)
  uk_or_us <- match_choice(uk_or_us)
  check_flag(include_number)
  check_flag(sentence_start)
  check_string(zero_or_no)
  check_string(big_mark)

  n <- common_length(word = word, count = count, plural = plural)
  word <- rep_len(as.character(word), n)
  plural <- rep_len(as.character(plural), n)
  count_num <- rep_len(to_number(count), n)

  plural_form <- if (add_or_swap == "swap") plural else paste0(word, plural)
  output <- ifelse(count_num == 1, word, plural_form)

  if (include_number) {
    number_text <- num_to_text(
      number = count,
      sentence_start = sentence_start,
      zero_or_no = zero_or_no,
      uk_or_us = uk_or_us,
      big_mark = big_mark
    )
    output <- paste(rep_len(number_text, n), output)
  } else if (sentence_start) {
    output <- capitalise_first(output)
  }

  output[is.na(count_num)] <- NA_character_

  output
}
