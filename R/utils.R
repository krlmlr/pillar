#' @importFrom utils head
df_head <- function(x, n) {
  if (!is.data.frame(x)) {
    as.data.frame(head(x, n))
  } else {
    vec_head(as.data.frame(x), n)
  }
}

vec_head <- function(x, n) {
  n <- min(n, vec_size(x))
  vec_slice(x, seq_len(n))
}

cat_line <- function(...) {
  cat(..., "\n", sep = "")
}

#' @importFrom cli ansi_substr
str_trunc <- function(x, width, shorten = NULL, escapes = FALSE) {
  if (all(is.infinite(width))) {
    return(x)
  }

  str_width <- get_extent(x)

  too_wide <- which(!is.na(x) & str_width > width)
  if (any(too_wide)) {
    x[too_wide] <- str_add_ellipsis(
      x[too_wide],
      str_width[too_wide],
      width,
      shorten,
      escapes
    )
  }

  x
}

str_add_ellipsis <- function(x, str_width, width, shorten, escapes = FALSE) {
  if (length(x) == 0L) {
    return(x)
  }
  shorten <- shorten %||% "back"

  # With escapes = TRUE, every backslash in x starts an escape sequence,
  # the cut points below are moved so that no sequence is cut.
  esc <- NULL
  if (escapes && shorten %in% c("back", "front", "mid")) {
    esc <- str_locate_escapes(x)
  }

  thing <- switch(shorten,
    back = {
      end <- escape_cut_back(rep_len(width - 1, length(x)), esc)
      abbr <- ansi_substr(x, 1, end)
      paste0(abbr, get_ellipsis())
    },
    untick = str_add_ellipsis_untick(x, str_width, width),
    untick_footnote = str_add_ellipsis_untick(x, str_width, width, footnote = TRUE),
    front = {
      start <- escape_cut_front(str_width - width + 2, esc)
      abbr <- ansi_substr(x, start, escape_cut_back(str_width, esc))
      paste0(get_ellipsis(), abbr)
    },
    mid = {
      front_width <- ceiling(width / 2) - 1
      back_width <- width - front_width - 1
      end <- escape_cut_back(rep_len(front_width, length(x)), esc)
      start <- escape_cut_front(str_width - back_width + 1, esc)
      # Each side can use the columns freed by moving the other cut.
      # Only for ASCII strings, where positions and columns coincide.
      ascii <- esc$ascii
      if (length(ascii) > 0L) {
        start[ascii] <- escape_cut_front(str_width - (width - 1 - end) + 1, esc)[ascii]
        end[ascii] <- escape_cut_back(width - 1 - (str_width - start + 1), esc)[ascii]
      }
      abbr_front <- ansi_substr(x, 1, end)
      abbr_back <- ansi_substr(x, start, escape_cut_back(str_width, esc))
      paste0(abbr_front, get_ellipsis(), abbr_back)
    },
    abbreviate = {
      abbreviate(x, minlength = width, strict = TRUE)
    }
  )
  thing
}

# Positions of the escape sequences in strings encoded by utf8::utf8_encode(),
# ignoring ANSI styling.
# Positions count grapheme clusters, the unit of cli::ansi_substr().
# Returns NULL if there are none, otherwise parallel vectors idx, start and end,
# with idx the index into x of the string that contains the sequence,
# and in ascii the indexes of the strings that are ASCII only.
str_locate_escapes <- function(x) {
  idx <- grep("\\", x, fixed = TRUE)
  if (length(idx) == 0L) {
    return(NULL)
  }

  text <- enc2utf8(as.character(cli::ansi_strip(x[idx])))

  # One search over all strings, an encoded string contains no raw newline
  bytes <- nchar(text, "bytes")
  offset <- cumsum(bytes + 1) - (bytes + 1)
  match <- gregexpr(
    "\\\\(?:u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|x[0-9a-fA-F]{2}|.)",
    paste(text, collapse = "\n"),
    perl = TRUE,
    useBytes = TRUE
  )[[1]]
  start <- as.vector(match)
  if (start[[1]] < 0L) {
    return(NULL)
  }
  id <- findInterval(start - 1, offset)
  end <- start + attr(match, "match.length") - 1 - offset[id]
  start <- start - offset[id]

  # The search counts bytes, map them to the grapheme that holds them.
  # Both are the same in ASCII strings.
  ascii <- bytes == nchar(text, "chars")
  if (!all(ascii)) {
    graphemes <- cli::utf8_graphemes(text[!ascii])
    n_graphemes <- lengths(graphemes)
    grapheme_end <- cumsum(nchar(unlist(graphemes), "bytes"))
    grapheme_offset <- cumsum(n_graphemes) - n_graphemes
    byte_offset <- c(0, grapheme_end)[grapheme_offset + 1L]

    mapped <- which(!ascii[id])
    string <- cumsum(!ascii)[id[mapped]]
    to_grapheme <- function(pos) {
      findInterval(pos + byte_offset[string] - 1, grapheme_end) + 1 - grapheme_offset[string]
    }
    start[mapped] <- to_grapheme(start[mapped])
    end[mapped] <- to_grapheme(end[mapped])
  }

  list(ascii = idx[ascii], idx = idx[id], start = start, end = end)
}

# Last position to keep, moved in front of an escape sequence that would be cut
escape_cut_back <- function(end, esc) {
  if (is.null(esc)) {
    return(end)
  }
  at <- end[esc$idx]
  cut <- which(esc$start <= at & at < esc$end)
  end[esc$idx[cut]] <- esc$start[cut] - 1
  end
}

# First position to keep, moved behind an escape sequence that would be cut
escape_cut_front <- function(start, esc) {
  if (is.null(esc)) {
    return(start)
  }
  at <- start[esc$idx]
  cut <- which(esc$start < at & at <= esc$end)
  start[esc$idx[cut]] <- esc$end[cut] + 1
  start
}

str_add_ellipsis_untick <- function(x, str_width, width, footnote = FALSE) {
  stopifnot(length(x) == 1)
  stopifnot(str_width > width)

  if (footnote) {
    width <- width - 1L
  }

  # Removing ticks due to https://github.com/tidyverse/tibble/issues/838
  x_unticked <- gsub("`", "", x, fixed = TRUE)
  if (x_unticked != x) {
    x <- x_unticked
    str_width <- get_extent(x)
  }

  # Add ellipsis even if short enough after removal of ticks
  # TODO use ansi_strim()
  abbr <- ansi_substr(x, 1, width - 1L)
  abbr <- paste0(abbr, get_ellipsis())

  if (footnote) {
    # Placeholder, regular title can't end with this string,
    # we can use this to detect a footnote
    abbr <- paste0(abbr, "\u02df")
  }

  abbr
}

paste_with_space_if_needed <- function(x, y) {
  if (y == "") {
    x
  } else {
    paste(x, y)
  }
}

check_sigfig <- function(x) {
  stopifnot(is.numeric(x), length(x) == 1)
  x <- as.integer(x)
  if (x < 1L) {
    cli::cli_abort("Must show at least one significant figure")
  }
  if (x > 15L) {
    cli::cli_abort("{.arg sigfig} cannot be larger than {.val {15}}.")
  }

  x
}

slice <- function(df, index) {
  df[index, , drop = FALSE]
}

bind_rows <- function(x) {
  if (length(x) == 0) {
    return(data.frame())
  }
  eval_tidy(quo(rbind(!!!x)))
}

get_ellipsis <- function() {
  symbol$continue
}

is_latex_output <- function() {
  if (!("knitr" %in% loadedNamespaces())) {
    return(FALSE)
  }
  get("is_latex_output", asNamespace("knitr"))()
}

remove_as_is_class <- function(x) {
  if (all(class(x) == "AsIs")) {
    return(unclass(x))
  }
  class(x) <- setdiff(class(x), "AsIs")
  x
}

v <- function(x) {
  expr <- rlang::expr_deparse(substitute(x), width = Inf)
  paste0(expr, " = ", rlang::expr_deparse(x, width = 80)[[1]])
}

# Needed for R 3.4 and earlier
safe_is_na <- function(x) {
  if (is.null(x)) {
    return(logical())
  }
  is.na(x)
}

safe_any_na <- function(x) {
  anyNA(x)
}

vec_lead <- function(x, default = NULL) {
  n <- vec_size(x)
  if (n == 0) {
    return(x)
  }
  if (is.null(default)) {
    default <- vec_slice(x, NA_integer_)
  }
  vec_c(vec_slice(x, -1), default)
}

vec_lag <- function(x, default = vec_slice(x, NA_integer_)) {
  n <- vec_size(x)
  if (n == 0) {
    return(x)
  }
  if (is.null(default)) {
    default <- vec_slice(x, NA_integer_)
  }
  vec_c(default, vec_slice(x, -n))
}

super <- c(
  "\u00b9", "\u00b2", "\u00b3", "\u2074",
  "\u2075", "\u2076", "\u2077", "\u2078", "\u2079",
  "\u02df"
)

superdigit <- function(x) {
  if (cli::is_utf8_output()) {
    super[[min(x, 10)]]
  } else {
    if (x >= 10) "*" else as.character(x)
  }
}

superdigit_sep_default <- function() {
  if (cli::is_utf8_output()) {
    "\u200b"
  } else {
    ": "
  }
}
