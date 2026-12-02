#' Spell out numbers if they are smaller than ten
#'
#' @param number Whole number(s) as `numeric` or `integer`, to be turned into
#' text. Numbers 0-10 (as well as 100 and 1000) are always written out in full,
#' regardless of their place in the sentence. Numbers 11-1000 are written out
#' in full if they are at the beginning of a sentence. Numbers greater than
#' 1000 are returned as numerals, formatted with `big_mark`. Negative numbers
#' follow the same rules, with "minus" in front (e.g. "minus three"). Numbers
#' with decimals are always returned as numerals. Can be a vector (e.g. a
#' column in `dplyr::mutate()`), in which case each number is turned into text;
#' missing values stay missing.
#' @param sentence_start Logical. If `TRUE`, numbers up to 1000 are written out
#' in full, and their first letter is capitalised.
#' @param zero_or_no Specify what to print when the number is 0. Defaults to
#' "no". Can be any string.
#' @param uk_or_us Defaults to UK which adds an "and" between "hundred" and
#' other numbers (e.g. "One hundred and five"). If "US" is chosen, the "and" is
#' removed (e.g. "One hundred five").
#' @param big_mark Defaults to "," (e.g. "1,999").
#'
#' @returns A character vector the same length as `number`
#' @family verbaliseR functions
#' @export
#'
#' @examples
#' num_to_text(3)
#' num_to_text(333, sentence_start = TRUE)
#' num_to_text(-3)
#' num_to_text(c(0, 5, 50, 5000))
#'
num_to_text <- function(
  number,
  sentence_start = FALSE,
  zero_or_no = "no",
  uk_or_us = c("UK", "US"),
  big_mark = ","
) {
  check_flag(sentence_start)
  check_string(zero_or_no)
  check_string(big_mark)
  uk_or_us <- match_choice(uk_or_us)

  x <- to_number(number)
  known <- !is.na(x)
  whole <- known & x %% 1 == 0
  size <- abs(x)

  not_whole <- unique(x[known & !whole])
  if (length(not_whole) > 0) {
    cli::cli_warn(
      paste(
        "{.val {and_list(not_whole)}} {cli::qty(length(not_whole))}",
        "{?is not a whole number/are not whole numbers}.",
        "{?It is/They are} kept as {?a numeral/numerals}."
      ),
      class = "verbaliseR_warning_not_whole"
    )
  }

  too_big <- whole & size > 1000
  if (any(too_big)) {
    cli::cli_warn(
      paste0(
        "Numbers greater than 1000",
        if (any(too_big & x < 0)) " (or smaller than -1000)",
        " are returned as numerals, regardless of their place in the sentence."
      ),
      class = "verbaliseR_warning_big_number"
    )
  }

  # Decimals are returned exactly as they were given
  output <- as.character(number)
  output[whole] <- formatC(
    x[whole],
    format = "f",
    digits = 0,
    big.mark = big_mark
  )

  spell_out <- whole &
    (size <= 10 | size %in% c(100, 1000) | (sentence_start & size <= 1000))
  output[spell_out] <- paste0(
    ifelse(x[spell_out] < 0, "minus ", ""),
    vapply(
      size[spell_out],
      number_to_words,
      character(1),
      zero_or_no = zero_or_no,
      uk_or_us = uk_or_us
    )
  )

  output[!known] <- NA_character_

  if (sentence_start) {
    output <- capitalise_first(output)
  }

  output
}

ones <- c(
  "one",
  "two",
  "three",
  "four",
  "five",
  "six",
  "seven",
  "eight",
  "nine"
)
teens <- c(
  "ten",
  "eleven",
  "twelve",
  "thirteen",
  "fourteen",
  "fifteen",
  "sixteen",
  "seventeen",
  "eighteen",
  "nineteen"
)
tens <- c(
  "twenty",
  "thirty",
  "forty",
  "fifty",
  "sixty",
  "seventy",
  "eighty",
  "ninety"
)

#' Write out a single whole number between 0 and 1000
#' @noRd
number_to_words <- function(n, zero_or_no, uk_or_us) {
  if (n == 0) {
    return(zero_or_no)
  }
  if (n == 1000) {
    return("one thousand")
  }

  hundreds <- n %/% 100
  rest <- n %% 100

  rest_words <- if (rest == 0) {
    ""
  } else if (rest < 10) {
    ones[rest]
  } else if (rest < 20) {
    teens[rest - 9]
  } else {
    paste0(
      tens[rest %/% 10 - 1],
      if (rest %% 10 != 0) paste0("-", ones[rest %% 10])
    )
  }

  if (hundreds == 0) {
    return(rest_words)
  }

  hundreds_words <- paste(ones[hundreds], "hundred")
  if (rest == 0) {
    return(hundreds_words)
  }

  paste(
    c(hundreds_words, if (uk_or_us == "UK") "and", rest_words),
    collapse = " "
  )
}
