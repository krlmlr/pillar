# `tbl_format_footer()` snapshot test

    Code
      x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30))
      tbl_format_footer(x, tbl_format_setup(x, width = 30, n = 3))
    Output
      [1] "# i 27 more rows"
    Code
      tbl_format_footer(x, tbl_format_setup(x, width = 30, n = 30))
    Output
      character(0)

# `tbl_format_footer.pillar_tbl_format_setup()` snapshot test

    Code
      x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30))
      tbl_format_footer(tbl_format_setup(x, width = 30, n = 3))
    Output
      <tbl_format_footer(setup)>
      # i 27 more rows

# `tbl_format_footer.tbl()` snapshot test

    Code
      x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30, d = 1:30))
      tbl_format_footer(x, tbl_format_setup(x, width = 20, n = 3))
    Output
      [1] "# i 27 more rows" "# i 2 more"       "#   variables:"   "#   c <int>,"    
      [5] "#   d <int>"     
    Code
      tbl_format_footer(x, tbl_format_setup(x, width = 20, n = 3, max_footer_lines = 1))
    Output
      [1] "# i 27 more ..."
    Code
      tbl_format_footer(x, tbl_format_setup(x, width = 20, n = 3, max_extra_cols = 1))
    Output
      [1] "# i 27 more rows" "# i 2 more"       "#   variables:"   "#   c <int>, ..."
    Code
      tbl_format_footer(x, tbl_format_setup(x, width = 80, n = 30))
    Output
      character(0)
    Code
      withr::with_options(list(pillar.advice = TRUE), tbl_format_footer(x,
        tbl_format_setup(x, width = 40, n = 3, max_extra_cols = 0)))
    Output
      [1] "# i 27 more rows"                         
      [2] "# i Use `print(n = ...)` to see more rows"

# `format_footer()` snapshot test

    Code
      x <- new_tbl(list(a = 1:30, b_long_name = 1:30, c = 1:30, d = 1:30))
      format_footer(x, tbl_format_setup(x, width = 20, n = 3))
    Output
      [[1]]
      [1] "27"   "more" "rows"
      
      [[2]]
      [1] "2"          "more"       "variables:" "c <int>,"   "d <int>"   
      
    Code
      format_footer(x, tbl_format_setup(x, width = 80, n = 30))
    Output
      list()

# `format_footer_extra_rows()` snapshot test

    Code
      x <- new_tbl(list(a = 1:3000))
      format_footer_extra_rows(x, tbl_format_setup(x, n = 3))
    Output
      [1] "2,997" "more"  "rows" 
    Code
      format_footer_extra_rows(x, tbl_format_setup(x, n = 2999))
    Output
      [1] "1"    "more" "row" 
    Code
      format_footer_extra_rows(x, tbl_format_setup(x, n = 3000))
      format_footer_extra_rows(x, new_tbl_format_setup(80, "x", df = x, rows_missing = NA))
    Output
      [1] "more" "rows"
    Code
      format_footer_extra_rows(x, new_tbl_format_setup(80, "x", df = new_tbl(n = 5L),
      rows_total = NA))
    Output
      [1] "at"    "least" "5"     "rows"  "total"
    Code
      format_footer_extra_rows(x, new_tbl_format_setup(80, "x", df = new_tbl(n = 5L),
      rows_total = 5L))

# `format_footer_abbrev_cols()` snapshot test

    Code
      format_footer_abbrev_cols(NULL, list(abbrev_cols = character()))
    Output
      NULL
    Code
      format_footer_abbrev_cols(NULL, list(abbrev_cols = "a_long_name"))
    Output
      [1] "abbreviated"    "name:"          "1: a_long_name"
    Code
      format_footer_abbrev_cols(NULL, list(abbrev_cols = c("a_long_name",
        "`another name`", "c")))
    Output
      [1] "abbreviated"        "names:"             "1: a_long_name,"   
      [4] "2: `another name`," "3: c"              

# `format_footer_extra_cols()` snapshot test

    Code
      x <- new_tbl(list(a = 1:3, b = c("x", "y", "z")))
      format_footer_extra_cols(x, tbl_format_setup(x, width = 30))
    Output
      NULL
    Code
      format_footer_extra_cols(x, tbl_format_setup(x, width = 8))
    Output
      [1] "1"         "more"      "variable:" "b <chr>"  
    Code
      format_footer_extra_cols(x, tbl_format_setup(x, width = 2))
    Output
      [1] "2"          "more"       "variables:" "a <int>,"   "b <chr>"   
    Code
      format_footer_extra_cols(x, tbl_format_setup(x, width = 2, max_extra_cols = 1))
    Output
      [1] "2"          "more"       "variables:" "a <int>,"   "..."       
    Code
      format_footer_extra_cols(x[0, ], tbl_format_setup(x[0, ], width = 30))
    Output
      [1] "2"          "variables:" "a <int>,"   "b <chr>"   

# `format_extra_vars()` snapshot test

    Code
      format_extra_vars(list(a = 1:3, `b c` = c("x", "y", "z")), 2)
    Output
      [1] "a <int>,"  "b c <chr>"
    Code
      format_extra_vars(list(a = 1:3, `b c` = c("x", "y", "z")), 5)
    Output
      [1] "a <int>,"   "b c <chr>," "..."       
    Code
      format_extra_vars(list(a = 1:3), 1)
    Output
      [1] "a <int>"

# `format_footer_advice()` snapshot test

    Code
      x <- new_tbl(list(a = 1:30, b = 1:30, c = 1:30))
      format_footer_advice(x, tbl_format_setup(x, width = 30))
    Output
      [1] "Use `print(n = ...)` to see more rows"
    Code
      format_footer_advice(x, tbl_format_setup(x, width = 30, n = 30))
    Output
      NULL
    Code
      format_footer_advice(x, tbl_format_setup(x, width = 8, n = 30, max_extra_cols = 1))
    Output
      [1] "Use `colnames()` to see all variable names"
    Code
      format_footer_advice(x, tbl_format_setup(x, width = 8, max_extra_cols = 1))
    Output
      [1] "Use `print(n = ...)` to see more rows, and `colnames()` to see all variable names"
    Code
      withr::with_options(list(pillar.advice = FALSE), format_footer_advice(x,
        tbl_format_setup(x, width = 30)))
    Output
      NULL

# `wrap_footer_bullet()` snapshot test

    Code
      footers <- list(c("27", "more", "rows"), c("2", "more", "variables:",
        "b_long_name <int>,", "c <int>"))
      wrap_footer_bullet(footers, list(width = 30, max_footer_lines = 7))
    Output
                             1                        1                        2 
            "# i 27 more rows"  "# i 2 more variables:" "#   b_long_name <int>," 
                             3 
                 "#   c <int>" 
    Code
      wrap_footer_bullet(footers, list(width = 30, max_footer_lines = 2))
    Output
                                1                           1 
               "# i 27 more rows" "# i 2 more variables: ..." 
    Code
      wrap_footer_bullet(footers, list(width = 30, max_footer_lines = 0))
    Output
      character(0)
    Code
      wrap_footer_bullet(footers, list(width = 30), lines = 3, ellipsis = FALSE,
      bullet = "*")
    Output
                             1                        1                        2 
            "# * 27 more rows"  "# * 2 more variables:" "#   b_long_name <int>," 
    Code
      wrap_footer_bullet(list(), list(width = 30, max_footer_lines = 7))
    Output
      character(0)

# `wrap_footer_bullet_one()` snapshot test

    Code
      footer <- c("2", "more", "variables:", "b_long_name <int>,", "c <int>")
      wrap_footer_bullet_one(footer, list(width = 80), 7, TRUE, "i")
    Output
                                                       1 
      "# i 2 more variables: b_long_name <int>, c <int>" 
    Code
      wrap_footer_bullet_one(footer, list(width = 30), 7, TRUE, "i")
    Output
                             1                        2                        3 
       "# i 2 more variables:" "#   b_long_name <int>,"            "#   c <int>" 
    Code
      wrap_footer_bullet_one(footer, list(width = 30), 1, TRUE, "i")
    Output
                                1 
      "# i 2 more variables: ..." 
    Code
      wrap_footer_bullet_one(footer, list(width = 30), 1, FALSE, "i")
    Output
                            1 
      "# i 2 more variables:" 
    Code
      wrap_footer_bullet_one("a_word_that_is_much_wider_than_the_width", list(width = 20),
      7, TRUE, "i")
    Output
                                                   1 
      "# i a_word_that_is_much_wider_than_the_width" 

# `get_footer_tier_widths_bullets()` snapshot test

    Code
      get_footer_tier_widths_bullets(c("a", "b", "c"), 79, 7)
    Output
      [1] 75 75 71
    Code
      get_footer_tier_widths_bullets(c("a", "b", "c"), 79, 2)
    Output
      [1] 75 71
    Code
      get_footer_tier_widths_bullets(c("a", "b", "c"), 79, 2, ellipsis = FALSE)
    Output
      [1] 75 75
    Code
      get_footer_tier_widths_bullets("a", 79, 7)
    Output
      [1] 71

# `pre_dots()` snapshot test

    Code
      pre_dots("and 3 more")
    Output
      [1] "... and 3 more"
    Code
      pre_dots(c("a", "b"))
    Output
      [1] "... a" "... b"
    Code
      pre_dots(character())
    Output
      character(0)

# `collapse()` snapshot test

    Code
      collapse(c("a", "b", "c"))
    Output
      [1] "a, b, c"
    Code
      collapse("a")
    Output
      [1] "a"
    Code
      collapse(character())
    Output
      [1] ""

# `split_lines()` snapshot test

    Code
      split_lines("a\nb")
    Output
      [1] "a" "b"
    Code
      split_lines(c("a\nb", "c"))
    Output
      [1] "a" "b" "c"
    Code
      split_lines(character())
    Output
      character(0)
    Code
      split_lines(NULL)
    Output
      character(0)

# `enum_collapse()` snapshot test

    Code
      enum_collapse(c("a", "b", "c"))
    Output
      [[1]]
      [1] "a,"
      
      [[2]]
      [1] "b,"
      
      [[3]]
      [1] "and"
      
      [[4]]
      [1] "c"
      
    Code
      enum_collapse(c("a", "b"))
    Output
      [[1]]
      [1] "a,"
      
      [[2]]
      [1] "and"
      
      [[3]]
      [1] "b"
      
    Code
      enum_collapse("a")
    Output
      [1] "a"
    Code
      enum_collapse(character())
    Output
      character(0)

# tbl_format_footer() results

    Code
      tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))
    Output
      [1m<tbl_format_footer(setup)>[22m
      [90m# i 13 more variables: n <chr>, o <chr>, p <chr>, q <chr>, r <chr>, s <chr>,[39m
      [90m#   t <chr>, u <chr>, v <chr>, w <chr>, x <chr>, y <chr>, z <chr>[39m
    Code
      tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 30))
    Output
      [1m<tbl_format_footer(setup)>[22m
      [90m# i 22 more variables:[39m
      [90m#   e <chr>, f <chr>,[39m
      [90m#   g <chr>, h <chr>,[39m
      [90m#   i <chr>, j <chr>,[39m
      [90m#   k <chr>, l <chr>,[39m
      [90m#   m <chr>, n <chr>,[39m
      [90m#   o <chr>, p <chr>, ...[39m

# wrapping column names with spaces in the footer

    Code
      tbl_format_footer(tbl_format_setup(new_tbl(list2(!!!set_names(letters), !!paste(
        letters, collapse = " ") := 2)), width = 70))
    Output
      <tbl_format_footer(setup)>
      # i 16 more variables: l <chr>, m <chr>, n <chr>, o <chr>, p <chr>,
      #   q <chr>, r <chr>, s <chr>, t <chr>, u <chr>, v <chr>, w <chr>,
      #   x <chr>, y <chr>, z <chr>,
      #   `a b c d e f g h i j k l m n o p q r s t u v w x y z` <dbl>

# overflow

    Code
      tbl_format_footer(tbl_format_setup(new_tbl(list2(!!!set_names(rep(letters, 6)))),
      width = 70))
    Output
      <tbl_format_footer(setup)>
      # i 145 more variables: l <chr>, m <chr>, n <chr>, o <chr>, p <chr>,
      #   q <chr>, r <chr>, s <chr>, t <chr>, u <chr>, v <chr>, w <chr>,
      #   x <chr>, y <chr>, z <chr>, a <chr>, b <chr>, c <chr>, d <chr>,
      #   e <chr>, f <chr>, g <chr>, h <chr>, i <chr>, j <chr>, k <chr>,
      #   l <chr>, m <chr>, n <chr>, o <chr>, p <chr>, q <chr>, r <chr>,
      #   s <chr>, t <chr>, u <chr>, v <chr>, w <chr>, x <chr>, y <chr>,
      #   z <chr>, a <chr>, b <chr>, c <chr>, d <chr>, e <chr>, ...

# max_footer_lines option

    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl("")))
    Output
      <tbl_format_footer(setup)>
      # i 39 more variables: bg <int>, ah <int>, bh <int>, ai <int>, bi <int>,
      #   aj <int>, bj <int>, ak <int>, bk <int>, al <int>, bl <int>, am <int>,
      #   bm <int>, an <int>, bn <int>, ao <int>, bo <int>, ap <int>, bp <int>,
      #   aq <int>, bq <int>, ar <int>, br <int>, as <int>, bs <int>, at <int>,
      #   bt <int>, au <int>, bu <int>, av <int>, bv <int>, aw <int>, bw <int>,
      #   ax <int>, bx <int>, ay <int>, by <int>, az <int>, bz <int>
    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl("prefix_")))
    Output
      <tbl_format_footer(setup)>
      # i 45 more variables: prefix_bd <int>, prefix_ae <int>, prefix_be <int>,
      #   prefix_af <int>, prefix_bf <int>, prefix_ag <int>, prefix_bg <int>,
      #   prefix_ah <int>, prefix_bh <int>, prefix_ai <int>, prefix_bi <int>,
      #   prefix_aj <int>, prefix_bj <int>, prefix_ak <int>, prefix_bk <int>,
      #   prefix_al <int>, prefix_bl <int>, prefix_am <int>, prefix_bm <int>,
      #   prefix_an <int>, prefix_bn <int>, prefix_ao <int>, prefix_bo <int>,
      #   prefix_ap <int>, prefix_bp <int>, prefix_aq <int>, prefix_bq <int>, ...
    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl("a_very_long_prefix_")))
    Output
      <tbl_format_footer(setup)>
      # i 49 more variables: a_very_long_prefix_bb <int>,
      #   a_very_long_prefix_ac <int>, a_very_long_prefix_bc <int>,
      #   a_very_long_prefix_ad <int>, a_very_long_prefix_bd <int>,
      #   a_very_long_prefix_ae <int>, a_very_long_prefix_be <int>,
      #   a_very_long_prefix_af <int>, a_very_long_prefix_bf <int>,
      #   a_very_long_prefix_ag <int>, a_very_long_prefix_bg <int>,
      #   a_very_long_prefix_ah <int>, a_very_long_prefix_bh <int>, ...
    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl(""), max_footer_lines = 3))
    Output
      <tbl_format_footer(setup)>
      # i 39 more variables: bg <int>, ah <int>, bh <int>, ai <int>, bi <int>,
      #   aj <int>, bj <int>, ak <int>, bk <int>, al <int>, bl <int>, am <int>,
      #   bm <int>, an <int>, bn <int>, ao <int>, bo <int>, ap <int>, bp <int>, ...
    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl("prefix_"), max_footer_lines = 3))
    Output
      <tbl_format_footer(setup)>
      # i 45 more variables: prefix_bd <int>, prefix_ae <int>, prefix_be <int>,
      #   prefix_af <int>, prefix_bf <int>, prefix_ag <int>, prefix_bg <int>,
      #   prefix_ah <int>, prefix_bh <int>, prefix_ai <int>, prefix_bi <int>, ...
    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl("a_very_long_prefix_"),
      max_footer_lines = 3))
    Output
      <tbl_format_footer(setup)>
      # i 49 more variables: a_very_long_prefix_bb <int>,
      #   a_very_long_prefix_ac <int>, a_very_long_prefix_bc <int>,
      #   a_very_long_prefix_ad <int>, a_very_long_prefix_bd <int>, ...
    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl(""), max_footer_lines = Inf))
    Output
      <tbl_format_footer(setup)>
      # i 39 more variables: bg <int>, ah <int>, bh <int>, ai <int>, bi <int>,
      #   aj <int>, bj <int>, ak <int>, bk <int>, al <int>, bl <int>, am <int>,
      #   bm <int>, an <int>, bn <int>, ao <int>, bo <int>, ap <int>, bp <int>,
      #   aq <int>, bq <int>, ar <int>, br <int>, as <int>, bs <int>, at <int>,
      #   bt <int>, au <int>, bu <int>, av <int>, bv <int>, aw <int>, bw <int>,
      #   ax <int>, bx <int>, ay <int>, by <int>, az <int>, bz <int>
    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl("prefix_"), max_footer_lines = Inf))
    Output
      <tbl_format_footer(setup)>
      # i 45 more variables: prefix_bd <int>, prefix_ae <int>, prefix_be <int>,
      #   prefix_af <int>, prefix_bf <int>, prefix_ag <int>, prefix_bg <int>,
      #   prefix_ah <int>, prefix_bh <int>, prefix_ai <int>, prefix_bi <int>,
      #   prefix_aj <int>, prefix_bj <int>, prefix_ak <int>, prefix_bk <int>,
      #   prefix_al <int>, prefix_bl <int>, prefix_am <int>, prefix_bm <int>,
      #   prefix_an <int>, prefix_bn <int>, prefix_ao <int>, prefix_bo <int>,
      #   prefix_ap <int>, prefix_bp <int>, prefix_aq <int>, prefix_bq <int>,
      #   prefix_ar <int>, prefix_br <int>, prefix_as <int>, prefix_bs <int>,
      #   prefix_at <int>, prefix_bt <int>, prefix_au <int>, prefix_bu <int>,
      #   prefix_av <int>, prefix_bv <int>, prefix_aw <int>, prefix_bw <int>,
      #   prefix_ax <int>, prefix_bx <int>, prefix_ay <int>, prefix_by <int>,
      #   prefix_az <int>, prefix_bz <int>
    Code
      tbl_format_footer(tbl_format_setup(new_footer_tbl("a_very_long_prefix_"),
      max_footer_lines = Inf))
    Output
      <tbl_format_footer(setup)>
      # i 49 more variables: a_very_long_prefix_bb <int>,
      #   a_very_long_prefix_ac <int>, a_very_long_prefix_bc <int>,
      #   a_very_long_prefix_ad <int>, a_very_long_prefix_bd <int>,
      #   a_very_long_prefix_ae <int>, a_very_long_prefix_be <int>,
      #   a_very_long_prefix_af <int>, a_very_long_prefix_bf <int>,
      #   a_very_long_prefix_ag <int>, a_very_long_prefix_bg <int>,
      #   a_very_long_prefix_ah <int>, a_very_long_prefix_bh <int>,
      #   a_very_long_prefix_ai <int>, a_very_long_prefix_bi <int>,
      #   a_very_long_prefix_aj <int>, a_very_long_prefix_bj <int>,
      #   a_very_long_prefix_ak <int>, a_very_long_prefix_bk <int>,
      #   a_very_long_prefix_al <int>, a_very_long_prefix_bl <int>,
      #   a_very_long_prefix_am <int>, a_very_long_prefix_bm <int>,
      #   a_very_long_prefix_an <int>, a_very_long_prefix_bn <int>,
      #   a_very_long_prefix_ao <int>, a_very_long_prefix_bo <int>,
      #   a_very_long_prefix_ap <int>, a_very_long_prefix_bp <int>,
      #   a_very_long_prefix_aq <int>, a_very_long_prefix_bq <int>,
      #   a_very_long_prefix_ar <int>, a_very_long_prefix_br <int>,
      #   a_very_long_prefix_as <int>, a_very_long_prefix_bs <int>,
      #   a_very_long_prefix_at <int>, a_very_long_prefix_bt <int>,
      #   a_very_long_prefix_au <int>, a_very_long_prefix_bu <int>,
      #   a_very_long_prefix_av <int>, a_very_long_prefix_bv <int>,
      #   a_very_long_prefix_aw <int>, a_very_long_prefix_bw <int>,
      #   a_very_long_prefix_ax <int>, a_very_long_prefix_bx <int>,
      #   a_very_long_prefix_ay <int>, a_very_long_prefix_by <int>,
      #   a_very_long_prefix_az <int>, a_very_long_prefix_bz <int>

# pillar.advice option (#575)

    Code
      tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))
    Output
      <tbl_format_footer(setup)>
      # i 13 more variables: n <chr>, o <chr>, p <chr>, q <chr>, r <chr>, s <chr>,
      #   t <chr>, u <chr>, v <chr>, w <chr>, x <chr>, y <chr>, z <chr>

# colnames() hint (#622)

    Code
      tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters2))),
      width = 80))
    Output
      <tbl_format_footer(setup)>
      # i 663 more variables: na <chr>, oa <chr>, pa <chr>, qa <chr>, ra <chr>,
      #   sa <chr>, ta <chr>, ua <chr>, va <chr>, wa <chr>, xa <chr>, ya <chr>,
      #   za <chr>, ab <chr>, bb <chr>, cb <chr>, db <chr>, eb <chr>, fb <chr>,
      #   gb <chr>, hb <chr>, ib <chr>, jb <chr>, kb <chr>, lb <chr>, mb <chr>,
      #   nb <chr>, ob <chr>, pb <chr>, qb <chr>, rb <chr>, sb <chr>, tb <chr>,
      #   ub <chr>, vb <chr>, wb <chr>, xb <chr>, yb <chr>, zb <chr>, ac <chr>,
      #   bc <chr>, cc <chr>, dc <chr>, ec <chr>, fc <chr>, gc <chr>, hc <chr>, ...
      # i Use `colnames()` to see all variable names

# advice when interactive (#575)

    Code
      tbl_format_footer(tbl_format_setup(new_tbl(as.list(set_names(letters))), width = 80))
    Output
      <tbl_format_footer(setup)>
      # i 13 more variables: n <chr>, o <chr>, p <chr>, q <chr>, r <chr>, s <chr>,
      #   t <chr>, u <chr>, v <chr>, w <chr>, x <chr>, y <chr>, z <chr>
    Code
      tbl_format_footer(tbl_format_setup(new_tbl(list(a = 1:30)), width = 80))
    Output
      <tbl_format_footer(setup)>
      # i 20 more rows
      # i Use `print(n = ...)` to see more rows

