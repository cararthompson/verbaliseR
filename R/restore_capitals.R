#' Restore custom capitalisation in a string
#'
#' @param x A string (or vector of strings) in which capitalisation needs to be
#' restored
#' @param items_to_capitalise Whole words or acronyms in which capitalisation
#' must be retained; special characters can be included (e.g. "R2-D2").
#' Matching ignores case, so items are restored whether their capitalisation
#' has been lost completely (e.g. "ebook") or partially (e.g. "Ebook").
#'
#' @returns A string (or vector of strings) with restored capitals
#' @family verbaliseR functions
#' @export
#'
#' @examples
#' x <- "Should i tell c-3po the french call him z-6po?"
#' restore_capitals(x, c("I", "C-3PO", "French", "Z-6PO"))
#'
restore_capitals <- function(x, items_to_capitalise) {
  for (item in items_to_capitalise) {
    # Match the item literally, as a whole word: not preceded or followed by
    # a letter, digit or underscore. (*UCP) makes this work beyond ASCII.
    pattern <- paste0("(*UCP)(?<![\\w])", escape_regex(item), "(?![\\w])")
    x <- gsub(
      pattern,
      escape_replacement(item),
      x,
      ignore.case = TRUE,
      perl = TRUE
    )
  }

  x
}

#' Escape characters that have special meaning in regular expressions
#' @noRd
escape_regex <- function(x) {
  gsub("([][{}()|^$.*+?\\\\])", "\\\\\\1", x)
}

#' Escape backslashes so they are kept as is in a replacement
#' @noRd
escape_replacement <- function(x) {
  gsub("\\\\", "\\\\\\\\", x)
}
