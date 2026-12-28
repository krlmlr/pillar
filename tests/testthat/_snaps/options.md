# `tibble_opt()` snapshot test

    Code
      tibble_opt("pillar_test_opt", "default")
    Output
      [1] "default"
    Code
      withr::with_options(list(dplyr.pillar_test_opt = "dplyr"), tibble_opt(
        "pillar_test_opt", "default"))
    Output
      [1] "dplyr"
    Code
      withr::with_options(list(tibble.pillar_test_opt = "tibble",
        dplyr.pillar_test_opt = "dplyr"), tibble_opt("pillar_test_opt", "default"))
    Output
      [1] "tibble"

# `get_width_print()` snapshot test

    Code
      get_width_print(40)
    Output
      [1] 40
    Code
      get_width_print(NULL)
    Output
      [1] 80
    Code
      withr::with_options(list(pillar.width = 60), get_width_print(NULL))
    Output
      [1] 60
    Code
      withr::with_options(list(pillar.width = Inf), get_width_print(NULL))
    Output
      [1] Inf

# `get_width_glimpse()` snapshot test

    Code
      get_width_glimpse(40)
    Output
      [1] 40
    Code
      get_width_glimpse(NULL)
    Output
      [1] 80
    Code
      get_width_glimpse(Inf)
    Output
      [1] 80
    Code
      withr::with_options(list(pillar.width = Inf, width = 70), get_width_glimpse(
        NULL))
    Output
      [1] 70

# `get_n_print()` snapshot test

    Code
      get_n_print(5, 100)
    Output
      [1] 5
    Code
      get_n_print(NULL, 15)
    Output
      [1] 15
    Code
      get_n_print(NULL, 100)
    Output
      [1] 10
    Code
      get_n_print(-1, 100)
    Output
      [1] 10
    Code
      get_n_print(NULL, NA)
    Output
      [1] 10
      attr(,"max")
      [1] 20
    Code
      withr::with_options(list(pillar.print_min = 3, pillar.print_max = 6),
      get_n_print(NULL, 7))
    Output
      [1] 3

# `get_max_extra_cols()` snapshot test

    Code
      get_max_extra_cols(5)
    Output
      [1] 5
    Code
      get_max_extra_cols(0)
    Output
      [1] 0
    Code
      get_max_extra_cols(NULL)
    Output
      [1] 100
    Code
      get_max_extra_cols(-1)
    Output
      [1] 100
    Code
      withr::with_options(list(pillar.max_extra_cols = 3), get_max_extra_cols(NULL))
    Output
      [1] 3

# `get_max_footer_lines()` snapshot test

    Code
      get_max_footer_lines(5)
    Output
      [1] 5
    Code
      get_max_footer_lines(0)
    Output
      [1] 0
    Code
      get_max_footer_lines(NULL)
    Output
      [1] 7
    Code
      get_max_footer_lines(-1)
    Output
      [1] 7
    Code
      withr::with_options(list(pillar.max_footer_lines = 3), get_max_footer_lines(
        NULL))
    Output
      [1] 3

