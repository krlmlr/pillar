#' Calculate display width
#'
#' `get_extent()` calculates the display width for each string in a character vector.
#'
#' @param x A character vector.
#' @export
#' @importFrom cli ansi_strip
#' @importFrom cli utf8_nchar
#' @examples
#' get_extent(c("abc", "de"))
#' get_extent("\u904b\u6c23")
get_extent <- function(x) {
  if (!is.character(x)) {
    x <- as.character(x)
  }

  extent <- .Call(pillar_extent, x)
  if (anyNA(extent)) {
    rest <- which(is.na(extent))
    extent[rest] <- get_extent_r(unclass(x)[rest])
  }
  extent
}

get_extent_r <- function(x) {
  # The cli functions are accurate but have a high fixed cost.
  # Printable ASCII, colored or not, is by far the most common input
  # and has one column per byte.
  plain <- x
  special <- grep_special(plain)
  if (length(special) > 0 && has_escape(x)) {
    plain <- strip_sgr(x)
    special <- grep_special(plain)
  }

  # as.integer() drops names and dimensions
  extent <- as.integer(nchar(plain, "bytes", keepNA = FALSE))

  if (length(special) > 0) {
    rest <- unclass(plain)[special]
    if (has_escape(rest)) {
      # From the original, because removing colors can form new sequences
      rest <- ansi_strip(unclass(x)[special])
    }
    extent[special] <- utf8_nchar(rest, "width")
  }
  extent
}

# Never matches NA
grep_special <- function(x) {
  grep("[^ -~]", x, perl = TRUE, useBytes = TRUE)
}

has_escape <- function(x) {
  any(grepl("\033", x, fixed = TRUE, useBytes = TRUE))
}

strip_sgr <- function(x) {
  # The regular expression is faster only for short vectors
  if (length(x) > 100) {
    return(ansi_strip(x))
  }

  out <- gsub("\033\\[[0-9;]*m", "", x, perl = TRUE, useBytes = TRUE)
  # Lost due to useBytes = TRUE
  Encoding(out) <- Encoding(x)
  out
}

#' @description
#' `get_max_extent()` calculates the maximum display width of all strings in a character vector,
#' zero for empty vectors.
#' @export
#' @rdname get_extent
#' @examples
#' get_max_extent(c("abc", "de"))
get_max_extent <- function(x) {
  max(get_extent(x), 0L, na.rm = TRUE)
}

#' Alignment helper
#'
#' Facilitates easy alignment of strings within a character vector.
#' Designed to help implementers of formatters for custom data types.
#'
#' @param x A character vector
#' @param width The width that each string is padded to.
#'   If `NULL`, the maximum display width of the character vector is used (see [get_max_extent()]).
#' @param align How should strings be aligned?
#'   If `align = left` then padding appears on the `right`, and vice versa.
#' @param space What character should be used for the padding?
#' @export
#' @examples
#' align(c("abc", "de"), align = "left")
#' align(c("abc", "de"), align = "right")
align <- function(x, width = NULL, align = c("left", "right"), space = " ") {
  "!!!!!DEBUG align(`v(x)`, `v(class(x))`)"

  # match.arg() is slow
  if (!identical(align, "left") && !identical(align, "right")) {
    align <- match.arg(align)
  }

  if (is.character(x) && !is.object(x) && length(x) > 0 && identical(space, " ") &&
    (is.null(width) || is_integerish(width, n = 1L, finite = TRUE))) {
    out <- .Call(pillar_pad, x, width, align == "left", space)
    if (!is.null(out)) {
      return(out)
    }
  }

  extent <- get_extent(x)
  if (is.null(width)) {
    width <- max(extent)
  }
  align_impl(x, width, align, space, extent)
}

align_impl <- function(x, width, align, space, extent) {
  # Faster than pmax()
  spaces <- width - extent
  spaces[spaces < 0] <- 0L
  if (align == "left") {
    paste0(x, strrep(space, spaces))
  } else {
    paste0(strrep(space, spaces), x)
  }
}
