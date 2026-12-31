format_exp <- function(exp, si) {
  if (si) {
    si(exp)
  } else {
    supernum(exp)
  }
}

si <- function(x) {
  num <- !is.na(x)
  if (!any(num)) {
    return(rep_along(x, ""))
  }

  if (all(x[num] == 0L)) {
    return(rep_along(x, ""))
  }

  si_prefixes <- c(
    "y", "z", "a", "f", "p", "n", "\u00b5", "m", " ", "k", "M", "G", "T", "P", "E", "Z", "Y"
  )

  idx <- (x / 3) + 9
  idx[is.na(idx)] <- 9
  style_bold(si_prefixes[idx])
}

supernum <- function(x) {
  stopifnot(is.integer(x))

  num <- !is.na(x)
  if (!any(num)) {
    return(rep_along(x, ""))
  }

  neg <- num & x < 0
  if (any(neg)) {
    # Faster than ifelse(neg, "-", "+"): FALSE + 1L is 1, TRUE + 1L is 2, no missing values
    neg_chr <- c("+", "-")[neg + 1L]
    neg_chr[!num] <- " "
  } else {
    neg_chr <- rep("", length(x))
  }

  digits <- as.character(abs(x))
  digits[!num] <- ""
  width <- nchar(digits)

  exp <- paste0(neg_chr, strrep(" ", max(width) - width), digits)

  # Faster than ifelse(num, "e", " "), see above
  e_chr <- c(" ", "e")[num + 1L]
  paste0(style_subtle(e_chr), style_num(exp, neg))
}
