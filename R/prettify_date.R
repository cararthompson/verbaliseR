#' Render ordinal dates in UK or US style
#'
#' @param date_to_format The date to use. It must be either be of class `Date`
#' or a string written as "YYYY-MM-DD" or "YYYY/MM/DD". Can be a vector (e.g. a
#' column in `dplyr::mutate()`); missing dates stay missing.
#' @param uk_or_us Defaults to "UK", which results in outputs like "12th
#' September 2022"; if "US", the output resembles "September 12th, 2022".
#' @param formal_or_informal Defaults to "informal", so the ordinals are
#' included (e.g. "st", "nd", "rd", "th"). If "formal" is chosen, the ordinals
#' are omitted (e.g. "12 September 2022").
#'
#' @returns A string (e.g. "12th September 2022"), or a character vector the
#' same length as `date_to_format`
#' @family verbaliseR functions
#' @export
#'
#' @examples
#' prettify_date(Sys.Date(), "UK", "informal")
#' prettify_date(c("2022-09-01", "2022-09-02"), "US", "formal")
prettify_date <- function(
  date_to_format = Sys.Date(),
  uk_or_us = c("UK", "US"),
  formal_or_informal = c("informal", "formal")
) {
  uk_or_us <- match_choice(uk_or_us)
  formal_or_informal <- match_choice(formal_or_informal)

  dates <- to_date(date_to_format)

  day_num <- as.integer(format(dates, "%d"))
  day <- if (formal_or_informal == "informal") {
    paste0(day_num, ordinal_suffix(day_num))
  } else {
    as.character(day_num)
  }
  # month.name keeps month names in English, whatever the locale
  month <- month.name[as.integer(format(dates, "%m"))]
  year <- format(dates, "%Y")

  output <- if (uk_or_us == "UK") {
    paste(day, month, year)
  } else {
    paste0(month, " ", day, ", ", year)
  }

  output[is.na(dates)] <- NA_character_

  output
}

#' Turn Dates, or strings written as "YYYY-MM-DD" or "YYYY/MM/DD", into Dates
#' @noRd
to_date <- function(x, call = rlang::caller_env()) {
  if (inherits(x, "POSIXct")) {
    # Use the date-time's own time zone, rather than UTC (the default in older
    # versions of R), so 00:30 on the 15th in Auckland stays the 15th
    tz <- attr(x, "tzone")
    tz <- if (is.null(tz)) "" else tz[[1]]
    return(as.Date(x, tz = tz))
  }
  if (inherits(x, c("Date", "POSIXlt"))) {
    return(as.Date(x))
  }

  x <- as.character(x)
  parsed <- as.Date(gsub("/", "-", x), format = "%Y-%m-%d")

  well_formed <- grepl("^[0-9]{4}[-/][0-9]{1,2}[-/][0-9]{1,2}$", x)
  not_dates <- unique(x[!is.na(x) & (!well_formed | is.na(parsed))])
  if (length(not_dates) > 0) {
    cli::cli_abort(
      paste(
        "{.val {and_list(not_dates)}} {cli::qty(length(not_dates))}",
        "{?is not a date/are not dates}",
        "written as {.str YYYY-MM-DD} or {.str YYYY/MM/DD}."
      ),
      class = "verbaliseR_error_not_date",
      call = call
    )
  }

  parsed
}

#' Pick "st", "nd", "rd" or "th" for each day number
#' @noRd
ordinal_suffix <- function(day_num) {
  suffixes <- c("th", "st", "nd", "rd", rep("th", 6))
  ifelse(day_num %in% 11:13, "th", suffixes[day_num %% 10 + 1])
}
