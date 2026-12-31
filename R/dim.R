#' Format dimensions
#'
#' Multi-dimensional objects are formatted as `a x b x ...`,
#' for vectors the length is returned.
#'
#' @param x The object to format the dimensions for
#'
#' @export
#' @examples
#' dim_desc(1:10)
#' dim_desc(Titanic)
dim_desc <- function(x) {
  dim <- dim2(x)
  # Looking up the symbol is slow, and vectors don't need it
  collapse <- if (length(dim) > 1) spaces_around(mult_sign()) else ""
  paste0(big_mark(dim), collapse = collapse)
}

# https://github.com/r-lib/vctrs/pull/467
dim2 <- function(x) {
  dim(x) %||% vec_size(x)
}

mult_sign <- function() {
  symbol$times
}

spaces_around <- function(x) {
  paste0(" ", x, " ")
}

# function for the thousand separator,
# returns "," unless it's used for the decimal point, in which case returns "."
big_mark <- function(x) {
  # Same as formatC(), which is slow, for plain integers from 0 to 999:
  # they need no mark, sign or padding, and have no names or dimensions to keep.
  # NA fails the test.
  if (is.integer(x) && is.null(attributes(x)) && isTRUE(all(x >= 0L & x < 1000L))) {
    return(as.character(x))
  }

  # The thousand separator,
  # "," unless it's used for the decimal point, in which case "."
  mark <- if (identical(getOption("OutDec"), ",")) "." else ","
  # Inserting the mark is slow.
  # Skip it if all numbers have at most three digits, because they don't get one.
  if (!any(x > 999 | x < -999, na.rm = TRUE)) {
    mark <- ""
  }
  ret <- formatC(x, big.mark = mark, format = "d", preserve.width = "individual")
  ret[is.na(x)] <- "??"
  ret
}
