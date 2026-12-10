# `keep_empty()` snapshot test

    Code
      upper <- keep_empty(toupper)
      upper(c("a", "", NA, "b"))
    Output
      [1] "A" ""  NA  "B"
    Code
      upper(character())
    Output
      character(0)

# `style_subtle_num()` snapshot test

    Code
      style_subtle_num(c("1", "-1"), c(FALSE, TRUE))
    Output
      [1] "1"                  "\033[31m-1\033[39m"
    Code
      withr::with_options(list(pillar.subtle_num = TRUE), style_subtle_num(c("1",
        "-1"), c(FALSE, TRUE)))
    Output
      [1] "\033[90m1\033[39m"  "\033[90m-1\033[39m"

# `style_spark_na()` snapshot test

    Code
      style_spark_na("NA")
    Output
      [1] "\033[33mNA\033[39m"

# `style_na()` snapshot test

    Code
      style_na("NA")
    Output
      [1] "\033[31mNA\033[39m"

# `style_na_if()` snapshot test

    Code
      style_na_if(c("a", "NA", "NA"), c(FALSE, TRUE, TRUE))
    Output
      [1] "a"                  "\033[31mNA\033[39m" "\033[31mNA\033[39m"
    Code
      style_na_if(c("a", "b"), c(FALSE, FALSE))
    Output
      [1] "a" "b"
    Code
      style_na_if(character(), logical())
    Output
      character(0)

# `pillar_na()` snapshot test

    Code
      pillar_na()
    Output
      [1] "NA"
    Code
      pillar_na(use_brackets_if_no_color = TRUE)
    Output
      [1] "<NA>"
    Code
      local({
        local_colors()
        pillar_na(use_brackets_if_no_color = TRUE)
      })
    Output
      [1] "\033[31mNA\033[39m"

# `style_list()` snapshot test

    Code
      style_list(c("<int [1]>", ""))
    Output
      [1] "\033[90m<int [1]>\033[39m" ""                         

# `make_style_fast()` snapshot test

    Code
      style <- make_style_fast("blue")
      style("a", "b")
    Output
      [1] "ab"
    Code
      local({
        local_colors()
        style("a", "b")
      })
    Output
      [1] "\033[34mab\033[39m"
    Code
      local({
        local_colors()
        withr::local_options(cli.num_colors = 256L)
        num_colors(forget = TRUE)
        make_style_fast(grDevices::grey(0.6), grey = TRUE)("a")
      })
    Output
      [1] "\033[38;5;246ma\033[39m"

# `crayon_underline()` snapshot test

    Code
      crayon_underline("a")
    Output
      [1] "\033[4ma\033[24m"

# `crayon_italic()` snapshot test

    Code
      crayon_italic("a")
    Output
      [1] "\033[3ma\033[23m"

# `crayon_red()` snapshot test

    Code
      crayon_red("a")
    Output
      [1] "\033[31ma\033[39m"

# `crayon_yellow()` snapshot test

    Code
      crayon_yellow("a")
    Output
      [1] "\033[33ma\033[39m"

# `crayon_bold()` snapshot test

    Code
      crayon_bold("a")
    Output
      [1] "\033[1ma\033[22m"

# `crayon_grey_0.6()` snapshot test

    Code
      crayon_grey_0.6("a")
    Output
      [1] "\033[90ma\033[39m"

# `crayon_grey_0.8()` snapshot test

    Code
      crayon_grey_0.8("a")
    Output
      [1] "\033[90ma\033[39m"

