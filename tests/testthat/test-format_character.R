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
  esc <- str_locate_escapes(c("a\\nb\\u00e4\\\\n", "abc", "\\U0001f600\\xff\\\""))
  expect_equal(esc[[1]], list(start = c(2L, 5L, 11L), end = c(3L, 10L, 12L)))
  expect_equal(esc[[2]], list(start = integer(), end = integer()))
  expect_equal(esc[[3]], list(start = c(1L, 11L, 15L), end = c(10L, 14L, 16L)))

  expect_equal(escape_cut_back(c(1, 2, 3, 9, 10, 11), esc[rep(1, 6)]), c(1, 1, 3, 4, 10, 10))
  expect_equal(escape_cut_front(c(2, 3, 4, 6, 10, 12), esc[rep(1, 6)]), c(2, 4, 4, 11, 11, 13))
  expect_equal(escape_cut_back(3, esc[2]), 3)
  expect_equal(escape_cut_front(3, esc[2]), 3)
})

test_that("strings without escape handling are shortened as before", {
  expect_equal(str_trunc("a\\nbc", 3), paste0("a\\", get_ellipsis()))
  expect_equal(str_trunc("a\\nbc", 3, escapes = TRUE), paste0("a", get_ellipsis()))
})
