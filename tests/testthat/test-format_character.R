chartype_frame <- function() {
  chars <- character()
  desc <- character()

  chars[1] <- "\u0001\u001f"
  desc[1] <- "C0 control code"

  chars[2] <- "\a\b\f\n\r\t"
  desc[2] <- "Named control code"

  chars[3] <- "abcdefuvwxyz"
  desc[3] <- "ASCII"

  chars[4] <- "\u0080\u009f"
  desc[4] <- "C1 control code"

  chars[5] <- paste0(
    "\u00a0\u00a1\u00a2\u00a3\u00a4\u00a5",
    "\u00fa\u00fb\u00fc\u00fd\u00fe\u00ff"
  )
  desc[5] <- "Latin-1"

  chars[6] <- paste0(
    "\u0100\u0101\u0102\u0103\u0104\u0105",
    "\u0106\u0107\u0108\u0109\u010a\u010b"
  )
  desc[6] <- "Unicode"

  chars[7] <- "\uff01\uff02\uff03\uff04\uff05\uff06"
  desc[7] <- "Unicode wide"

  chars[8] <- "\ue00\u2029"
  desc[8] <- "Unicode control"

  chars[9] <- paste0(
    "x\u00adx\u200bx\u200cx\u200dx\u200ex\u200f",
    "x\u034fx\ufeffx", intToUtf8(0xE0001), "x",
    intToUtf8(0xE0020), "x", intToUtf8(0xE01EF), "x"
  )
  desc[9] <- "Unicode ignorable"

  chars[10] <- paste0(
    "a\u0300a\u0301a\u0302a\u0303a\u0304a\u0305",
    "a\u0306a\u0307a\u0308a\u0309a\u030aa\u030b"
  )
  desc[10] <- "Unicode mark"

  chars[11] <- paste0(
    intToUtf8(0x1F600), intToUtf8(0x1F601),
    intToUtf8(0x1F602), intToUtf8(0x1F603),
    intToUtf8(0x1F604), intToUtf8(0x1F483)
  )
  desc[11] <- "Emoji"

  chars[12] <- paste0("x", intToUtf8(0x10ffff), "x")
  desc[12] <- "Unassigned"

  chars[13] <- "\xfd\xfe\xff"
  desc[13] <- "Invalid"

  chars[14] <- "\\"
  desc[14] <- "Backslash"

  chars[15] <- '"'
  desc[15] <- "Quote"

  Encoding(chars) <- "UTF-8"

  data.frame(chars, desc, stringsAsFactors = FALSE)
}

test_that("output test", {
  expect_snapshot({
    pillar(add_special(letters[1:5]))
    pillar(add_special(paste(letters, collapse = "")))
    pillar(add_special(paste(letters, collapse = "")), width = 10)
    pillar(add_special(paste(letters, collapse = "")), width = 3)
    pillar(add_special(c("")), width = 5)
    pillar(add_special(c(" ")), width = 5)
    pillar(add_special(c(" a")), width = 5)
    pillar(add_special(c("a ")), width = 5)
    pillar(add_special(c("a b")), width = 5)
    pillar(add_special(c("\t")), width = 10)
    pillar(add_special(c("a\nb")), width = 10)
    pillar(add_special(c("a\001b")), width = 10)
  })
})

test_that("output test (not on Windows)", {
  skip_on_os("windows")

  if (getRversion() == "4.0.4") {
    # This seems to show differently on the Mac:
    # writeLines(evaluate::evaluate('c("\\u6210", "\\u6210")')[[1]]$src)
    skip_on_os("mac")
  }

  expect_snapshot({
    pillar(add_special("\u6210\u4ea4\u65e5"), title = "\u6210\u4ea4")
    pillar(add_special("\u6210\u4ea4"), title = "\u6210\u4ea4\u65e5")
    pillar(add_special(1L), title = "\u6210\u4ea4\u65e5")
  })

  # Spurious warnings on Windows
  skip_on_os("solaris")
  suppressWarnings(
    expect_snapshot({
      ctl_colonnade(chartype_frame(), width = 50)
    })
  )
})

test_that("escape sequences are never cut when shortening", {
  expect_snapshot({
    pillar(" 1234\n", width = 8)
    pillar(c(" 1\t234\n\"x", "abcdefghijkl", "a\001b\\\\\\", NA), width = 6)
    pillar(char(c(" 1\t234\n\"x", "abcdefghijkl", "a\001b\\\\\\", NA), shorten = "front"), width = 6)
    pillar(char(c(" 1\t234\n\"x", "abcdefghijkl", "a\001b\\\\\\", NA), shorten = "mid"), width = 6)
    pillar(char(c(" 1\t234\n\"x", "abcdefghijkl", "a\001b\\\\\\", NA), shorten = "mid"), width = 9)
  })
})

test_that("escape sequences are located and cut points moved", {
  esc <- str_locate_escapes(
    c("a\\nb\\u00e4\\\\n", "abc", "\\U0001f600\\xff\\\"", "e\u0301\\n\u65e5\\t")
  )
  expect_equal(esc$ascii, c(1L, 3L))
  expect_equal(esc$idx, c(1L, 1L, 1L, 3L, 3L, 3L, 4L, 4L))
  expect_equal(esc$start, c(2, 5, 11, 1, 11, 15, 2, 5))
  expect_equal(esc$end, c(3, 10, 12, 10, 14, 16, 3, 6))
  expect_null(str_locate_escapes(c("abc", "\u65e5")))

  esc <- str_locate_escapes(rep("a\\nb\\u00e4\\\\n", 6))
  expect_equal(escape_cut_back(c(1, 2, 3, 9, 10, 11), esc), c(1, 1, 3, 4, 10, 10))
  expect_equal(escape_cut_front(c(2, 3, 4, 6, 10, 12), esc), c(2, 4, 4, 11, 11, 13))
  expect_equal(escape_cut_back(3, NULL), 3)
  expect_equal(escape_cut_front(3, NULL), 3)
})

test_that("escape sequences next to wide and combined characters are never cut", {
  local_utf8()
  shorten <- function(x, shorten, width) {
    map_chr(width, function(width) {
      shaft <- pillar_shaft(char(x, shorten = shorten))
      trimws(format(format(shaft, width = width)), "right")
    })
  }

  # Combining mark
  x <- "e\u0301\nabc\te\u0301"
  expect_equal(
    shorten(x, "back", 1:6),
    c("\u2026", "\"\u2026", "\"e\u0301\u2026", "\"e\u0301\u2026", "\"e\u0301\\n\u2026", "\"e\u0301\\na\u2026")
  )
  expect_equal(
    shorten(x, "front", 1:6),
    c("\u2026", "\u2026\"", "\u2026e\u0301\"", "\u2026e\u0301\"", "\u2026\\te\u0301\"", "\u2026c\\te\u0301\"")
  )
  expect_equal(
    shorten(x, "mid", c(1:5, 8:9)),
    c(
      "\u2026", "\u2026\"", "\"\u2026\"", "\"\u2026e\u0301\"", "\"e\u0301\u2026e\u0301\"",
      "\"e\u0301\u2026\\te\u0301\"", "\"e\u0301\\n\u2026\\te\u0301\""
    )
  )

  # Emoji with modifier
  x <- "\U0001f44d\U0001f3fd\nabc\t\U0001f44d\U0001f3fd"
  thumb <- "\U0001f44d\U0001f3fd"
  expect_equal(
    shorten(x, "back", 1:5),
    c("\u2026", "\"\u2026", paste0("\"", thumb, c("\u2026", "\u2026", "\\n\u2026")))
  )
  expect_equal(
    shorten(x, "front", c(5, 7)),
    paste0("\u2026", c("", "\\t"), thumb, "\"")
  )
  expect_equal(
    shorten(x, "mid", c(5, 9)),
    paste0("\"", thumb, c("\u2026", paste0("\\n\u2026", thumb, "\"")))
  )

  # Wide character
  x <- "\u65e5\nabc\t\u65e5"
  expect_equal(
    shorten(x, "back", 1:5),
    c("\u2026", "\"\u2026", "\"\u65e5\u2026", "\"\u65e5\u2026", "\"\u65e5\\n\u2026")
  )
  expect_equal(
    shorten(x, "front", c(5, 7)),
    c("\u2026\u65e5\"", "\u2026\\t\u65e5\"")
  )
  expect_equal(
    shorten(x, "mid", c(5, 9)),
    c("\"\u65e5\u2026", "\"\u65e5\\n\u2026\u65e5\"")
  )
})

test_that("long escape sequences are never cut", {
  local_utf8()
  shorten <- function(x, shorten, width) {
    map_chr(width, function(width) {
      shaft <- pillar_shaft(char(x, shorten = shorten))
      trimws(format(format(shaft, width = width)), "right")
    })
  }

  x <- "a\U0010ffff\u0001b"
  expect_equal(
    shorten(x, "back", c(1:3, 12, 13, 18, 19)),
    paste0(
      c("", "\"", "\"a", "\"a", "\"a\\U0010ffff", "\"a\\U0010ffff", "\"a\\U0010ffff\\u0001"),
      "\u2026"
    )
  )
  expect_equal(
    shorten(x, "front", c(1:3, 8, 9, 18, 19)),
    paste0(
      "\u2026",
      c("", "\"", "b\"", "b\"", "\\u0001b\"", "\\u0001b\"", "\\U0010ffff\\u0001b\"")
    )
  )
  expect_equal(
    shorten(x, "mid", c(1:3, 10, 11, 19)),
    c(
      "\u2026", "\u2026\"", "\"\u2026\"", "\"a\u2026b\"", "\"a\u2026\\u0001b\"",
      "\"a\u2026\\u0001b\""
    )
  )
  expect_equal(shorten(x, "mid", 20), "\"a\\U0010ffff\\u0001b\"")

  # Invalid UTF-8 is shown as bytes
  x <- "a\xffb"
  expect_equal(shorten(x, "back", 8), "\"a\\xffb\"")
  expect_equal(shorten(x, "back", 3:7), paste0("\"a", c("", "", "", "", "\\xff"), "\u2026"))
  expect_equal(shorten(x, "front", 3:7), paste0("\u2026", c("", "", "", "", "\\xff"), "b\""))
  expect_equal(shorten(x, "mid", 4:7), c("\"\u2026b\"", rep("\"a\u2026b\"", 3)))
})

test_that("escape sequences are never cut with colors", {
  local_utf8()
  local_colors()

  quote <- style_subtle("\"")
  expect_true(cli::ansi_has_any(quote))
  expect_equal(
    format(format(pillar_shaft(char("e\u0301\nabc", shorten = "back")), width = 5)),
    paste0(quote, "e\u0301\\n\u2026")
  )
  expect_equal(
    format(format(pillar_shaft(char("abc\ne\u0301", shorten = "front")), width = 5)),
    paste0("\u2026\\ne\u0301", quote)
  )
  expect_equal(
    format(format(pillar_shaft(char("e\u0301\nabc\n\ne\u0301", shorten = "mid")), width = 8)),
    paste0(quote, "e\u0301\u2026\\ne\u0301", quote, " ")
  )
})

test_that("columns freed by moving a cut are used when shortening in the middle", {
  local_utf8()
  shaft <- pillar_shaft(char("\n\n\n\n\n\n", shorten = "mid"))
  expect_equal(
    map_chr(4:7, function(width) trimws(format(format(shaft, width = width)))),
    c("\"\u2026\"", "\"\u2026\\n\"", "\"\u2026\\n\"", "\"\\n\u2026\\n\"")
  )
})

test_that("strings without escape handling are shortened as before", {
  expect_equal(str_trunc("a\\nbc", 3), paste0("a\\", get_ellipsis()))
  expect_equal(str_trunc("a\\nbc", 3, escapes = TRUE), paste0("a", get_ellipsis()))
})
