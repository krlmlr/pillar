# `tbl_format_header()` snapshot test

    Code
      x <- new_tbl(list(a = 1:3, b = c("x", "y", "z")))
      tbl_format_header(x, tbl_format_setup(x, width = 30))
    Output
      [1] "# A data frame: 3 x 2"

# `tbl_format_header.tbl()` snapshot test

    Code
      x <- new_tbl(list(a = 1:3, b = c("x", "y", "z")))
      tbl_format_header(x, list(tbl_sum = c(`A data frame` = "3 x 2", Groups = "b [3]"),
      width = 30))
    Output
      [1] "# A data frame: 3 x 2" "# Groups:       b [3]"
    Code
      tbl_format_header(x, list(tbl_sum = "An unnamed header", width = 30))
    Output
      [1] "# An unnamed header"
    Code
      tbl_format_header(x, list(tbl_sum = c(`A data frame with a long description` = "3 x 2"),
      width = 20))
    Output
      [1] "# A data frame with\n#   a long\n#   description: 3\n#   x 2"
    Code
      tbl_format_header(structure(x, pillar_focus = c("b", "a b")), tbl_format_setup(
        x, width = 30))
    Output
      [1] "# A data frame:  3 x 2"    "# Focus columns: b, `a b`"

# `tbl_format_header.pillar_tbl_format_setup()` snapshot test

    Code
      tbl_format_header(tbl_format_setup(new_tbl(list(a = 1:3, b = c("x", "y", "z"))),
      width = 30))
    Output
      <tbl_format_header(setup)>
      # A data frame: 3 x 2

# tbl_format_header() results

    Code
      tbl_format_header(tbl_format_setup(as_tbl(mtcars), width = 80))
    Output
      <tbl_format_header(setup)>
      # A data frame: 32 x 11
    Code
      tbl_format_header(tbl_format_setup(as_unknown_rows(trees), width = 30, n = 10))
    Output
      <tbl_format_header(setup)>
      # Unknown rows: ?? x 3
    Code
      # Narrow
      tbl_format_header(tbl_format_setup(as_tbl(mtcars), width = 10))
    Output
      <tbl_format_header(setup)>
      # A data
      #   frame:
      #   32 x
      #   11
    Code
      # Custom tbl_sum()
      tbl_format_header(tbl_format_setup(new_foo_tbl(), width = 30))
    Output
      <tbl_format_header(setup)>
      # A data frame: 0 x 0
      # foo:          bar
    Code
      # Focus columns
      tbl_format_header(tbl_format_setup(new_tbl(trees, pillar_focus = "Volume"),
      width = 30))
    Output
      <tbl_format_header(setup)>
      # A data frame:  31 x 3
      # Focus columns: Volume

