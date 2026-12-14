# `colonnade()` snapshot test

    Code
      colonnade(list(a = 1:3))
    Condition
      Error:
      ! `colonnade()` was deprecated in pillar 1.9.0 and is now defunct.
      i Please use `tbl_format_setup()` instead.

# `flatten_colonnade()` snapshot test

    Code
      flatten_colonnade(list(a = 1:3, `b c` = c("x", "y", "z")))
    Output
        names    data
      1     a 1, 2, 3
      2 `b c` x, y, z
    Code
      flatten_colonnade(list(a = 1:3, df = data.frame(b = 4:6, c = 7:9), m = matrix(1:
        6, nrow = 3)))
    Output
        names    data
      1     a 1, 2, 3
      2  df$b 4, 5, 6
      3    $c 7, 8, 9
      4 m[,1] 1, 2, 3
      5  [,2] 4, 5, 6
    Code
      flatten_colonnade(list(1:3))
    Output
        names    data
      1       1, 2, 3
    Code
      flatten_colonnade(list())
    Output
      [1] names data 
      <0 rows> (or 0-length row.names)

# `flatten_column()` snapshot test

    Code
      flatten_column(1:3, "a")
    Output
        names    data
      1     a 1, 2, 3
    Code
      flatten_column(1:3, "a b")
    Output
        names    data
      1 `a b` 1, 2, 3
    Code
      flatten_column(1:3, "")
    Output
        names    data
      1       1, 2, 3
    Code
      flatten_column(data.frame(b = 4:6), "df")
    Output
        names    data
      1  df$b 4, 5, 6
    Code
      flatten_column(matrix(1:6, nrow = 3), "m")
    Output
        names    data
      1 m[,1] 1, 2, 3
      2  [,2] 4, 5, 6

# `flatten_df_column()` snapshot test

    Code
      flatten_df_column(data.frame(b = 4:6, c = 7:9), "df")
    Output
        names    data
      1  df$b 4, 5, 6
      2    $c 7, 8, 9
    Code
      flatten_df_column(data.frame(b = 4:6)[0], "df")
    Output
        names data
      1    df NULL

# `flatten_matrix_column()` snapshot test

    Code
      flatten_matrix_column(matrix(1:6, nrow = 3), "m")
    Output
        names    data
      1 m[,1] 1, 2, 3
      2  [,2] 4, 5, 6
    Code
      flatten_matrix_column(matrix(1:6, nrow = 3, dimnames = list(NULL, c("x", "y"))),
      "m")
    Output
          names    data
      1 m[,"x"] 1, 2, 3
      2  [,"y"] 4, 5, 6
    Code
      flatten_matrix_column(matrix(integer(), nrow = 3, ncol = 0), "m")
    Output
        names data
      1     m     

# `new_empty_col_sentinel()` snapshot test

    Code
      new_empty_col_sentinel(1:3)
    Output
      [[1]]
      [1] 1 2 3
      
      attr(,"class")
      [1] "pillar_empty_col"

# `squeeze()` snapshot test

    Code
      squeeze(new_test_colonnade(list(a = 1:3)))
    Condition
      Error:
      ! `squeeze()` was deprecated in pillar 1.5.0 and is now defunct.

# `squeeze_impl()` snapshot test

    Code
      squeeze_impl(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"))))
    Output
            a b    
        <int> <chr>
      1     1 x    
      2     2 y    
      3     3 z    
    Code
      squeeze_impl(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"), c = c(1.5,
        2, 3)), has_row_id = FALSE), width = 12)
    Output
          a b    
      <int> <chr>
          1 x    
          2 y    
          3 z    
    Code
      squeeze_impl(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z")),
      has_row_id = "*", width = 30))
    Output
            a b    
      * <int> <chr>
      1     1 x    
      2     2 y    
      3     3 z    
    Code
      squeeze_impl(new_test_colonnade(list(a = integer())))
      squeeze_impl(new_test_colonnade(list()))

# `get_rowid_from_colonnade()` snapshot test

    Code
      get_rowid_from_colonnade(new_test_colonnade(list(a = 1:3)))
    Output
      <pillar>
       
       
      1
      2
      3
    Code
      get_rowid_from_colonnade(new_test_colonnade(list(1:3), has_row_id = "*"))
    Output
      <pillar>
      *
      1
      2
      3
    Code
      get_rowid_from_colonnade(new_test_colonnade(list(a = 1:3), has_row_id = FALSE))
    Output
      NULL
    Code
      get_rowid_from_colonnade(new_test_colonnade(list()))
    Output
      NULL

# `new_colonnade_squeezed()` snapshot test

    Code
      colonnade <- new_test_colonnade(list(a = 1:3, b = c("x", "y", "z")))
      tier <- list(pillar_format_parts(rowidformat(3, has_title_row = TRUE), 1),
      pillar_format_parts(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)),
      5))
      x <- new_colonnade_squeezed(list(tier), colonnade, 2L)
      x
    Output
            a
        <int>
      1     1
      2     2
      3     3
    Code
      attr(x, "extra_cols")
    Output
        b    
        <chr>
      1 x    
      2 y    
      3 z    
    Code
      new_colonnade_squeezed(list(), colonnade, 1:2)

# `format_colonnade_tier()` snapshot test

    Code
      format_colonnade_tier(list(pillar_format_parts(rowidformat(3, has_title_row = TRUE),
      1), pillar_format_parts(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:
      3)), 5), pillar_format_parts(new_pillar_1e(pillar_capital(c("x", "y", "z"), "b"),
      pillar_shaft(c("x", "y", "z"))), 5)))
    Output
      [1] "      a b    " "  <int> <chr>" "1     1 x    " "2     2 y    "
      [5] "3     3 z    "
    Code
      format_colonnade_tier(list())
    Output
      character(0)

# `format.pillar_squeezed_colonnade()` snapshot test

    Code
      format(squeeze_impl(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z")))))
    Output
            a b    
        <int> <chr>
      1     1 x    
      2     2 y    
      3     3 z    
    Code
      format(squeeze_impl(new_test_colonnade(list(a = integer()))))

# `print.pillar_squeezed_colonnade()` snapshot test

    Code
      out <- print(squeeze_impl(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z")))))
    Output
            a b    
        <int> <chr>
      1     1 x    
      2     2 y    
      3     3 z    
    Code
      class(out)
    Output
      [1] "pillar_squeezed_colonnade"

# `extra_cols()` snapshot test

    Code
      extra_cols(squeeze_impl(new_test_colonnade(list(a = 1:3))))
    Condition
      Error:
      ! `extra_cols()` was deprecated in pillar 1.5.0 and is now defunct.

# `extra_cols.pillar_squeezed_colonnade()` snapshot test

    Code
      gsub(NBSP, "_", extra_cols.pillar_squeezed_colonnade(x))
    Output
      [1] "b_<chr>" "c_<dbl>"
    Code
      gsub(NBSP, "_", extra_cols.pillar_squeezed_colonnade(x, n = 1))
    Output
      [1] "b_<chr>" NA       

# `extra_cols_impl()` snapshot test

    Code
      gsub(NBSP, "_", extra_cols_impl(x))
    Output
      [1] "b_<chr>" "c_<dbl>"
    Code
      gsub(NBSP, "_", extra_cols_impl(x, n = 1))
    Output
      [1] "b_<chr>" NA       
    Code
      extra_cols_impl(squeeze_impl(new_test_colonnade(list(a = 1:3))))
    Output
      character(0)

# `format.pillar_colonnade()` snapshot test

    Code
      format(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"))))
    Output
            a b    
        <int> <chr>
      1     1 x    
      2     2 y    
      3     3 z    
    Code
      format(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"))), width = 8)
    Output
            a
        <int>
      1     1
      2     2
      3     3

# `print.pillar_colonnade()` snapshot test

    Code
      print(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z"))))
    Output
            a b    
        <int> <chr>
      1     1 x    
      2     2 y    
      3     3 z    
    Code
      print(new_test_colonnade(list(a = 1:3, b = c("x", "y", "z")), has_row_id = FALSE,
      width = 8))
    Output
          a
      <int>
          1
          2
          3

# `colonnade_get_width()` snapshot test

    Code
      out <- colonnade_get_width(x, 30, 2)
      out[names(out) != "pillar"]
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1     5           11
      3  3    1     5           17
    Code
      map_chr(out$pillar, function(x) class(x)[[1]])
    Output
      [1] "pillar_1e" "pillar_1e" "pillar_1e"
    Code
      out <- colonnade_get_width(x, 14, 2)
      out[names(out) != "pillar"]
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1     5           11

# `get_tier_widths()` snapshot test

    Code
      get_tier_widths(60, 5, 2, tier_width = 80)
    Output
      [1] 58
    Code
      get_tier_widths(80, 5, 2, tier_width = 80)
    Output
      [1] 78
    Code
      get_tier_widths(200, 5, 2, tier_width = 80)
    Output
      [1] 78 78 78
    Code
      get_tier_widths(Inf, 3, 2, tier_width = 80)
    Output
      [1] 78 78 78
    Code
      get_tier_widths(2, 3, 2, tier_width = 80)
    Output
      numeric(0)
    Code
      withr::with_options(list(width = 50), get_tier_widths(100, 5, 0))
    Output
      [1] 50 50

# `colonnade_compute_tiered_col_widths()` snapshot test

    Code
      pillars <- list(new_pillar_1e(pillar_capital(1:3, "a"), pillar_shaft(1:3)),
      new_pillar_1e(pillar_capital("x", "a_long_title"), pillar_shaft(
        "abcdefghijklmnopqrstuvwxyz")))
      out <- colonnade_compute_tiered_col_widths(pillars, 40)
      out[names(out) != "pillar"]
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1    26           32
    Code
      identical(out$pillar, pillars)
    Output
      [1] TRUE
    Code
      out <- colonnade_compute_tiered_col_widths(pillars, 20)
      out[names(out) != "pillar"]
    Output
        id tier width offset_after max_widths
      1  1    1     5            5          5
      2  2    1    12           20         20

# `colonnade_compute_tiered_col_widths_df()` snapshot test

    Code
      colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5), 40)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1    10           16
      3  3    1    15           32
    Code
      colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5), c(20, 20))
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1    10           16
      3  3    2    15           15
    Code
      colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5), 20)
    Output
        id tier width offset_after max_widths
      1  1    1     5            5          5
      2  2    1     5           14         10
      3  3    1     5           20         15
    Code
      colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5), 12)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1     5           11
      3  3   NA     5           NA
    Code
      colonnade_compute_tiered_col_widths_df(c(5, 100), c(5, 50), 20)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2   NA    20           NA

# `combine_pillar_distributions()` snapshot test

    Code
      max_fit <- distribute_pillars(c(5, 10, 15), 20)
      min_fit_rev <- distribute_pillars_rev(c(5, 5, 5), 20)
      max_fit
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1    10           16
      3  3   NA    15           NA
    Code
      min_fit_rev
    Output
        id tier width offset_after
      1  1    1     5            8
      2  2    1     5           14
      3  3    1     5           20
    Code
      combine_pillar_distributions(max_fit, min_fit_rev, 20)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1     5           14
      3  3    1     5           20

# `distribute_pillars()` snapshot test

    Code
      distribute_pillars(c(5, 10, 15), 40)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1    10           16
      3  3    1    15           32
    Code
      distribute_pillars(c(5, 10, 15), c(20, 20))
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1    10           16
      3  3    2    15           15
    Code
      distribute_pillars(c(5, 10, 15), 20)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1    10           16
      3  3   NA    15           NA
    Code
      distribute_pillars(c(5, 30, 5), c(20, 20))
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2   NA    30           NA
      3  3   NA     5           NA
    Code
      distribute_pillars(numeric(), 20)
    Output
      [1] id           tier         width        offset_after
      <0 rows> (or 0-length row.names)

# `distribute_pillars_rev()` snapshot test

    Code
      distribute_pillars_rev(c(5, 10, 15), 40)
    Output
        id tier width offset_after
      1  1    1     5           13
      2  2    1    10           24
      3  3    1    15           40
    Code
      distribute_pillars_rev(c(5, 10, 15), c(20, 20))
    Output
        id tier width offset_after
      1  1    1     5            9
      2  2    1    10           20
      3  3    2    15           20

# `all_pillars_fit()` snapshot test

    Code
      all_pillars_fit(distribute_pillars(c(5, 10, 15), 40))
    Output
      [1] TRUE
    Code
      all_pillars_fit(distribute_pillars(c(5, 10, 15), 20))
    Output
      [1] FALSE
    Code
      all_pillars_fit(distribute_pillars(numeric(), 20))
    Output
      [1] TRUE

# `colonnade_distribute_space_df()` snapshot test

    Code
      col_widths_df <- colonnade_compute_tiered_col_widths_df(c(5, 10, 15), c(5, 5, 5),
      26)
      col_widths_df
    Output
        id tier width offset_after max_widths
      1  1    1     5            5          5
      2  2    1    10           16         10
      3  3    1     5           26         15
    Code
      colonnade_distribute_space_df(col_widths_df, 26)
    Output
        id tier width offset_after max_widths
      1  1    1     5            5          5
      2  2    1    10           16         10
      3  3    1     9           26         15
    Code
      colonnade_distribute_space_df(colonnade_compute_tiered_col_widths_df(c(5, 10,
        15), c(5, 5, 5), c(20, 20)), c(20, 20))
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1    10           16
      3  3    2    15           15

# `colonnade_distribute_space()` snapshot test

    Code
      colonnade_distribute_space(c(5, 5, 5), c(5, 10, 15), 26)
    Output
      [1] 0 3 6
    Code
      colonnade_distribute_space(c(5, 5, 5), c(5, 10, 15), 40)
    Output
      [1]  0  5 10
    Code
      colonnade_distribute_space(c(5, 5, 5), c(5, 10, 15), 17)
    Output
      [1] 0 0 0
    Code
      colonnade_distribute_space(c(5, 10), c(5, 10), 40)
    Output
      [1] 0 0

# colonnade_compute_tiered_col_widths_df()

    Code
      colonnade_compute_tiered_col_widths_df(rep(30, 4), rep(15, 4), rep(60, 4))
    Output
        id tier width offset_after
      1  1    1    30           30
      2  2    2    30           30
      3  3    3    30           30
      4  4    4    30           30
    Code
      colonnade_compute_tiered_col_widths_df(rep(30, 4), rep(15, 4), rep(60, 3))
    Output
        id tier width offset_after max_widths
      1  1    1    30           30         30
      2  2    2    30           30         30
      3  3    3    30           30         30
      4  4    3    15           60         30
    Code
      colonnade_compute_tiered_col_widths_df(rep(30, 4), rep(15, 4), rep(60, 2))
    Output
        id tier width offset_after max_widths
      1  1    1    30           30         30
      2  2    2    15           28         30
      3  3    2    15           44         30
      4  4    2    15           60         30
    Code
      colonnade_compute_tiered_col_widths_df(rep(30, 5), rep(15, 5), rep(60, 3))
    Output
        id tier width offset_after max_widths
      1  1    1    30           30         30
      2  2    2    30           30         30
      3  3    3    15           28         30
      4  4    3    15           44         30
      5  5    3    15           60         30
    Code
      colonnade_compute_tiered_col_widths_df(rep(30, 5), rep(15, 5), rep(60, 4))
    Output
        id tier width offset_after max_widths
      1  1    1    30           30         30
      2  2    2    30           30         30
      3  3    3    30           30         30
      4  4    4    30           30         30
      5  5    4    15           60         30
    Code
      colonnade_compute_tiered_col_widths_df(rep(30, 10), rep(15, 10), rep(60, 5))
    Output
         id tier width offset_after max_widths
      1   1    1    30           30         30
      2   2    2    30           30         30
      3   3    3    30           30         30
      4   4    3    15           60         30
      5   5    4    15           28         30
      6   6    4    15           44         30
      7   7    4    15           60         30
      8   8    5    15           28         30
      9   9    5    15           44         30
      10 10    5    15           60         30
    Code
      colonnade_compute_tiered_col_widths_df(c(6, 5, 10), c(5, 5, 10), 21)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1     5           11
      3  3   NA    10           NA
    Code
      colonnade_compute_tiered_col_widths_df(c(6, 5, 10), c(5, 5, 10), 22)
    Output
        id tier width offset_after max_widths
      1  1    1     5            5          6
      2  2    1     5           11          5
      3  3    1    10           22         10
    Code
      colonnade_compute_tiered_col_widths_df(c(6, 5, 10), c(5, 5, 10), 23)
    Output
        id tier width offset_after
      1  1    1     6            6
      2  2    1     5           12
      3  3    1    10           23
    Code
      colonnade_compute_tiered_col_widths_df(c(5, 6, 10), c(5, 5, 10), 21)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1     5           11
      3  3   NA    10           NA
    Code
      colonnade_compute_tiered_col_widths_df(c(5, 6, 10), c(5, 5, 10), 22)
    Output
        id tier width offset_after max_widths
      1  1    1     5            5          5
      2  2    1     5           11          6
      3  3    1    10           22         10
    Code
      colonnade_compute_tiered_col_widths_df(c(5, 6, 10), c(5, 5, 10), 23)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    1     6           12
      3  3    1    10           23

# distribute_pillars()

    Code
      distribute_pillars(1:3, 10)
    Output
        id tier width offset_after
      1  1    1     1            1
      2  2    1     2            4
      3  3    1     3            8
    Code
      distribute_pillars(1:3, 5)
    Output
        id tier width offset_after
      1  1    1     1            1
      2  2    1     2            4
      3  3   NA     3           NA
    Code
      distribute_pillars(1:3, c(5, 5))
    Output
        id tier width offset_after
      1  1    1     1            1
      2  2    1     2            4
      3  3    2     3            3
    Code
      distribute_pillars(1:5, 7:9)
    Output
        id tier width offset_after
      1  1    1     1            1
      2  2    1     2            4
      3  3    2     3            3
      4  4    2     4            8
      5  5    3     5            5
    Code
      distribute_pillars(3:5, 8:10)
    Output
        id tier width offset_after
      1  1    1     3            3
      2  2    1     4            8
      3  3    2     5            5
    Code
      distribute_pillars(5:3, 9:8)
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    2     4            4
      3  3    2     3            8
    Code
      distribute_pillars(c(5, 5), c(2, 8, 8))
    Output
        id tier width offset_after
      1  1    2     5            5
      2  2    3     5            5
    Code
      distribute_pillars(c(5, 5), c(8, 8, 2))
    Output
        id tier width offset_after
      1  1    1     5            5
      2  2    2     5            5

# distribute_pillars_rev()

    Code
      distribute_pillars_rev(1:3, 10)
    Output
        id tier width offset_after
      1  1    1     1            3
      2  2    1     2            6
      3  3    1     3           10
    Code
      distribute_pillars_rev(1:3, 5)
    Output
        id tier width offset_after
      1  1   NA     1            5
      2  2   NA     2           NA
      3  3    1     3           NA
    Code
      distribute_pillars_rev(1:3, c(5, 5))
    Output
        id tier width offset_after
      1  1    1     1            2
      2  2    1     2            5
      3  3    2     3            5
    Code
      distribute_pillars_rev(1:5, 7:9)
    Output
        id tier width offset_after
      1  1    1     1            4
      2  2    1     2            7
      3  3    2     3            3
      4  4    2     4            8
      5  5    3     5            9
    Code
      distribute_pillars_rev(3:5, 8:10)
    Output
        id tier width offset_after
      1  1    2     3            9
      2  2    3     4            4
      3  3    3     5           10
    Code
      distribute_pillars_rev(5:3, 9:8)
    Output
        id tier width offset_after
      1  1    1     5            9
      2  2    2     4            4
      3  3    2     3            8
    Code
      distribute_pillars_rev(c(5, 5), c(8, 8, 2))
    Output
        id tier width offset_after
      1  1    1     5            8
      2  2    2     5            8
    Code
      distribute_pillars_rev(c(5, 5), c(2, 8, 8))
    Output
        id tier width offset_after
      1  1    2     5            8
      2  2    3     5            8

