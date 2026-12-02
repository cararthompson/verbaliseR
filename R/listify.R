#' Turn vectors into lists with any specified linking word
#'
#' @param items A vector of items to turn into a list phrase (e.g. c("a", "b",
#' "c")).
#' @param linking_word Defaults to "and". Can be anything.
#' @param oxford_comma `logical`. Defaults to `FALSE`. If TRUE, an oxford comma
#' is added (e.g. "a, b, and c"). This also applies to lists of two items,
#' which is useful when nesting lists (e.g. "a, b or c, and d").
#'
#' @returns A string in the form of a list (e.g. "a, b and c")
#' @family verbaliseR functions
#' @export
#'
#' @examples
#' listify(c("a", "b", "c"), "or")
#' listify(c("a", "b", "c"), oxford_comma = TRUE)
#'
listify <- function(items, linking_word = "and", oxford_comma = FALSE) {
  check_string(linking_word)
  check_flag(oxford_comma)

  n <- length(items)
  if (n < 2) {
    return(paste(items))
  }

  paste0(
    paste(items[-n], collapse = ", "),
    if (oxford_comma) ",",
    " ",
    linking_word,
    " ",
    items[n]
  )
}
