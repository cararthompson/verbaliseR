# Internal helpers shared across functions. None of these are exported.

#' Check that an argument is a single TRUE or FALSE
#' @noRd
check_flag <- function(
  x,
  arg = rlang::caller_arg(x),
  call = rlang::caller_env()
) {
  if (!is.logical(x) || length(x) != 1 || is.na(x)) {
    cli::cli_abort(
      paste0(
        "{.arg {arg}} must be {.code TRUE} or {.code FALSE}, not ",
        describe_input(x),
        "."
      ),
      class = "verbaliseR_error_invalid_option",
      call = call
    )
  }
  invisible(x)
}

#' Check that an argument is a single string (an empty string is fine)
#' @noRd
check_string <- function(
  x,
  arg = rlang::caller_arg(x),
  call = rlang::caller_env()
) {
  if (!is.character(x) || length(x) != 1 || is.na(x)) {
    cli::cli_abort(
      paste0(
        "{.arg {arg}} must be a single string, not ",
        describe_input(x),
        "."
      ),
      class = "verbaliseR_error_invalid_option",
      call = call
    )
  }
  invisible(x)
}

#' Match an argument against its options, ignoring case
#'
#' The options are the argument's default value in the calling function (e.g.
#' `uk_or_us = c("UK", "US")`), so they only need writing down once. If the
#' argument is left as its default, the first option is used. Returns the
#' option as spelled in the default, so "uk" becomes "UK".
#' @noRd
match_choice <- function(
  x,
  arg = rlang::caller_arg(x),
  call = rlang::caller_env()
) {
  choices <- eval(formals(rlang::caller_fn())[[arg]])

  if (identical(x, choices)) {
    return(choices[[1]])
  }

  if (is.character(x) && length(x) == 1 && !is.na(x)) {
    match <- choices[tolower(choices) == tolower(x)]
    if (length(match) == 1) {
      return(match)
    }
  }

  cli::cli_abort(
    paste0(
      "{.arg {arg}} must be {.val {or_list(choices)}}, not ",
      describe_input(x),
      "."
    ),
    class = "verbaliseR_error_invalid_option",
    call = call
  )
}

#' Check that vectors can be recycled together, and return the common length
#'
#' Follows the tidyverse rule: only vectors of length 1 are recycled.
#' @noRd
common_length <- function(..., call = rlang::caller_env()) {
  lens <- lengths(list(...))
  if (any(lens == 0)) {
    return(0L)
  }

  n <- max(lens)
  if (any(!lens %in% c(1L, n))) {
    cli::cli_abort(
      "{.arg {and_list(names(lens))}} must be the same length, or length 1.",
      class = "verbaliseR_error_length",
      call = call
    )
  }
  n
}

#' Turn input into numbers, with friendly errors
#'
#' Missing values stay missing. Anything else that can't be read as a number,
#' and infinite values, cause an error.
#' @noRd
to_number <- function(x, call = rlang::caller_env()) {
  if (is.factor(x)) {
    x <- as.character(x)
  }
  num <- suppressWarnings(as.numeric(x))

  not_numbers <- unique(x[is.na(num) & !is.na(x)])
  if (length(not_numbers) > 0) {
    cli::cli_abort(
      paste(
        "{.val {and_list(not_numbers)}} {cli::qty(length(not_numbers))}",
        "{?is not a number/are not numbers}."
      ),
      class = "verbaliseR_error_not_number",
      call = call
    )
  }

  infinite <- unique(num[is.infinite(num)])
  if (length(infinite) > 0) {
    cli::cli_abort(
      paste(
        "{.val {and_list(infinite)}} {cli::qty(length(infinite))}",
        "{?is not a finite number/are not finite numbers}."
      ),
      class = "verbaliseR_error_not_number",
      call = call
    )
  }

  num
}

#' Describe what the user gave, for error messages
#'
#' Single strings are shown as they are (e.g. "Canada"); anything else is
#' described by its type (e.g. `TRUE`, a number, a character vector). Returns
#' cli markup that refers to `x` in the calling environment.
#' @noRd
describe_input <- function(x) {
  if (is.character(x) && length(x) == 1 && !is.na(x)) {
    "{.val {x}}"
  } else {
    "{.obj_type_friendly {x}}"
  }
}

#' Collapse vectors in messages the verbaliseR way: no Oxford comma, and long
#' vectors shortened
#' @noRd
and_list <- function(x) {
  cli::cli_vec(x, list("vec-last" = " and ", "vec-trunc" = 5))
}

#' @rdname and_list
#' @noRd
or_list <- function(x) {
  cli::cli_vec(
    x,
    list("vec-last" = " or ", "vec-sep2" = " or ", "vec-trunc" = 5)
  )
}

#' Capitalise the first letter only, leaving the rest as is
#'
#' Unlike `stringr::str_to_sentence()`, this keeps "NHS" and "eBook" intact.
#' @noRd
capitalise_first <- function(x) {
  has_text <- !is.na(x)
  x[has_text] <- paste0(
    toupper(substr(x[has_text], 1, 1)),
    substring(x[has_text], 2)
  )
  x
}
