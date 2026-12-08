# `split_decimal()` snapshot test

    Code
      split_decimal(c(1.5, -10, NA), sigfig = 3)[c("neg", "lhs", "rhs", "rhs_digits",
        "dec", "exp", "unit")]
    Output
      $neg
      [1] FALSE  TRUE FALSE
      
      $lhs
      [1] "1"  "10" "NA"
      
      $rhs
      [1] 0.5 0.0  NA
      
      $rhs_digits
      [1] 1 0 0
      
      $dec
      [1]  TRUE FALSE FALSE
      
      $exp
      [1] NA NA NA
      
      $unit
      NULL
      
    Code
      split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 1)[c("neg", "lhs", "rhs",
        "rhs_digits", "dec", "exp", "unit")]
    Output
      $neg
      [1] FALSE FALSE
      
      $lhs
      [1] "1" "1"
      
      $rhs
      [1] 0.50 0.23
      
      $rhs_digits
      [1] 1 2
      
      $dec
      [1] TRUE TRUE
      
      $exp
      [1] 0 4
      
      $unit
      NULL
      
    Code
      split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 3, si = TRUE)[c("neg", "lhs",
        "rhs", "rhs_digits", "dec", "exp", "unit")]
    Output
      $neg
      [1] FALSE FALSE
      
      $lhs
      [1] "1"  "12"
      
      $rhs
      [1] 0.5 0.3
      
      $rhs_digits
      [1] 1 1
      
      $dec
      [1] TRUE TRUE
      
      $exp
      [1] 0 3
      
      $unit
      NULL
      
    Code
      split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 1, fixed_exponent = 3)[c(
        "neg", "lhs", "rhs", "rhs_digits", "dec", "exp", "unit")]
    Output
      $neg
      [1] FALSE FALSE
      
      $lhs
      [1] "0"  "12"
      
      $rhs
      [1] 0.0015 0.3000
      
      $rhs_digits
      [1] 4 1
      
      $dec
      [1] TRUE TRUE
      
      $exp
      [1] NA NA
      
      $unit
      [1] 3
      
    Code
      split_decimal(c(1.2345, 10), sigfig = 3, digits = 2)[c("neg", "lhs", "rhs",
        "rhs_digits", "dec", "exp", "unit")]
    Output
      $neg
      [1] FALSE FALSE
      
      $lhs
      [1] "1"  "10"
      
      $rhs
      [1] 0.23 0.00
      
      $rhs_digits
      [1] 2
      
      $dec
      [1] TRUE TRUE
      
      $exp
      [1] NA NA
      
      $unit
      NULL
      
    Code
      split_decimal(c(1.2345, 10), sigfig = 3, digits = -2)[c("neg", "lhs", "rhs",
        "rhs_digits", "dec", "exp", "unit")]
    Output
      $neg
      [1] FALSE FALSE
      
      $lhs
      [1] "1"  "10"
      
      $rhs
      [1] 0.23 0.00
      
      $rhs_digits
      [1] 2 0
      
      $dec
      [1]  TRUE FALSE
      
      $exp
      [1] NA NA
      
      $unit
      NULL
      
    Code
      split_decimal(c(0, 1e-10, Inf), sigfig = 3)[c("neg", "lhs", "rhs", "rhs_digits",
        "dec", "exp", "unit")]
    Output
      $neg
      [1] FALSE FALSE FALSE
      
      $lhs
      [1] "0"   "0"   "Inf"
      
      $rhs
      [1] 0e+00 1e-10   NaN
      
      $rhs_digits
      [1]  0 10  0
      
      $dec
      [1] FALSE  TRUE FALSE
      
      $exp
      [1] NA NA NA
      
      $unit
      NULL
      
    Code
      get_width(split_decimal(c(1.5, -10, NA), sigfig = 3))
    Output
      [1] 5

---

    Code
      split_decimal(1, sigfig = 0)
    Condition
      Error in `check_sigfig()`:
      ! Must show at least one significant figure

# `fix_exp()` snapshot test

    Code
      fix_exp(c(TRUE, TRUE), c(0L, 4L), NULL, 1, FALSE)
    Output
      [1] 0 4
    Code
      fix_exp(c(TRUE, TRUE), c(0L, 4L), NULL, 3, FALSE)
    Output
      [1] 0 3
    Code
      fix_exp(c(TRUE, TRUE), c(-30L, 30L), NULL, 3, TRUE)
    Output
      [1] -24  24
    Code
      fix_exp(c(TRUE, TRUE, FALSE), c(0L, 4L, NA), 3, 1, FALSE)
    Output
      [1]  3  3 NA
      attr(,"unit")
      [1] 3
    Code
      fix_exp(c(TRUE, TRUE), c(0L, 4L), Inf, 1, FALSE)
    Output
      [1] 4 4
      attr(,"unit")
      [1] 4
    Code
      fix_exp(c(TRUE, TRUE), c(0L, 4L), -Inf, 1, FALSE)
    Output
      [1] 0 0
      attr(,"unit")
      [1] 0
    Code
      fix_exp(FALSE, NA_integer_, Inf, 1, FALSE)
    Output
      [1] NA
      attr(,"unit")
      [1] 0

# `get_decimal_width()` snapshot test

    Code
      get_decimal_width(split_decimal(c(1.5, -10), sigfig = 3))
    Output
      [1] 5
    Code
      get_decimal_width(split_decimal(123456, sigfig = 3))
    Output
      [1] 6
    Code
      get_decimal_width(split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 1))
    Output
      [1] 6
    Code
      get_decimal_width(split_decimal(c(1.5e-10, 12345), sigfig = 3, sci_mod = 1))
    Output
      [1] 8
    Code
      get_decimal_width(split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 3, si = TRUE))
    Output
      [1] 5

# `safe_signif()` snapshot test

    Code
      safe_signif(c(123.456, 0.0123456), 3)
    Output
      [1] 123.0000   0.0123
    Code
      safe_signif(123.456, 1:5)
    Output
      [1] 100.00 120.00 123.00 123.50 123.46
    Code
      safe_signif(numeric(), 3)
    Output
      numeric(0)

# `safe_divide_10_to()` snapshot test

    Code
      safe_divide_10_to(c(1234, 0.5), c(3, -1))
    Output
      [1] 1.234 5.000
    Code
      safe_divide_10_to(1e+300, 300)
    Output
      [1] 1

# `within_tolerance()` snapshot test

    Code
      within_tolerance(c(1, 1, 1, 0.3), c(1, 1 + 1e-15, 1 + 1e-10, 0.1 + 0.2))
    Output
      [1]  TRUE FALSE FALSE  TRUE
    Code
      within_tolerance(c(1, NA), c(2, 1))
    Output
      [1] FALSE FALSE

# `compute_rhs_digits()` snapshot test

    Code
      compute_rhs_digits(c(1.5, 10.25, 123.456, 0.001234), 3)
    Output
      [1] 1 1 0 5
    Code
      compute_rhs_digits(c(1, 10, 100), 3)
    Output
      [1] 0 0 0
    Code
      compute_rhs_digits(1:3, 3)
    Output
      [1] 0 0 0
    Code
      compute_rhs_digits(c(0.5, 0.25), 2, offset = c(1, 10))
    Output
      [1] 1 2
    Code
      compute_rhs_digits(c(1.5, NA, Inf), 3)
    Output
      [1] 1 0 0

# `compute_min_sigfig()` snapshot test

    Code
      compute_min_sigfig(c(0.012, 1, 12, 123.4, 0, NA, Inf))
    Output
      [1] -1  1  2  3 NA NA NA

# `compute_extra_sigfig()` snapshot test

    Code
      compute_extra_sigfig(c(123.456, 123.457))
    Output
      [1] 5
    Code
      compute_extra_sigfig(c(1, 2, 3))
    Output
      [1] 0
    Code
      compute_extra_sigfig(c(1, 1))
    Output
      [1] 0
    Code
      compute_extra_sigfig(1)
    Output
      [1] 0
    Code
      compute_extra_sigfig(c(-100, 100.5, NA))
    Output
      [1] 2

# `compute_exp_display()` snapshot test

    Code
      compute_exp_display(c(0.012, 1, 12, 999.4, 999.5, 0, NA, Inf), 3)
    Output
      [1] -2  0  1  2  3 NA NA NA
    Code
      compute_exp_display(c(0.012, 1, 12, 999.4, 999.5), 6)
    Output
      [1] -2  0  1  2  2
    Code
      compute_exp_display(c(0.012, 99.4, 99.5), NULL, digits = -2)
    Output
      [1] -2  1  1

# `compute_exp()` snapshot test

    Code
      compute_exp(c(0.012, 1, 12, 999.9, 1000, 0, NA, Inf), 3)
    Output
      [1] -2  0  1  2  3 NA NA NA

# `format_mantissa()` snapshot test

    Code
      format_mantissa(split_decimal(c(1.5, -10, 0.012, NA), sigfig = 3))
    Output
      [1] "1.5  "   "-10    " "0.012"   "NA    " 
    Code
      format_mantissa(split_decimal(c(1.5, 12345), sigfig = 3, sci_mod = 1))
    Output
      [1] "1.5 " "1.23"

# `format_neg()` snapshot test

    Code
      format_neg(split_decimal(c(1.5, -10, NA, -Inf), sigfig = 3))
    Output
      [1] ""  "-" ""  "-"

# `format_lhs()` snapshot test

    Code
      format_lhs(split_decimal(c(1.5, -10, 0.012, 123456, NA, Inf), sigfig = 3))
    Output
      [1] "1"      "-10"    "0"      "123456" "NA"     "Inf"   
    Code
      local({
        local_colors()
        format_lhs(split_decimal(c(-1.5, 0.012, 1234567, NA), sigfig = 3))
      })
    Output
      [1] "-\033[31m1\033[39m"                                  
      [2] "0"                                                   
      [3] "1\033[4m2\033[24m\033[4m3\033[24m\033[4m4\033[24m567"
      [4] "\033[31mNA\033[39m"                                  

# `underline_3_back()` snapshot test

    Code
      underline_3_back(c("1", "2", "3"))
    Output
      [1] "1" "2" "3"
    Code
      underline_3_back(strsplit("1234567", "")[[1]])
    Output
      [1] "1"                "\033[4m2\033[24m" "\033[4m3\033[24m" "\033[4m4\033[24m"
      [5] "5"                "6"                "7"               
    Code
      underline_3_back(character())
    Output
      character(0)

# `format_dec()` snapshot test

    Code
      format_dec(split_decimal(c(1.5, -10, 0.012, NA), sigfig = 3))
    Output
      [1] "." " " "." " "
    Code
      format_dec(split_decimal(c(1, 10), sigfig = 3))
    Output
      [1] "" ""

# `format_rhs()` snapshot test

    Code
      format_rhs(split_decimal(c(1.5, -10, 0.012, NA), sigfig = 3))
    Output
      [1] "5  " "   " "012" "   "
    Code
      format_rhs(split_decimal(c(1, 10), sigfig = 3))
    Output
      [1] "" ""
    Code
      local({
        local_colors()
        format_rhs(split_decimal(c(0.00012345, -1.5), sigfig = 5))
      })
    Output
      [1] "000\033[4m1\033[24m\033[4m2\033[24m\033[4m3\033[24m45"        
      [2] "\033[31m5\033[39m                                            "

# `underline_3()` snapshot test

    Code
      underline_3(c("1", "2", "3"))
    Output
      [1] "1" "2" "3"
    Code
      underline_3(strsplit("1234567", "")[[1]])
    Output
      [1] "1"                "2"                "3"                "\033[4m4\033[24m"
      [5] "\033[4m5\033[24m" "\033[4m6\033[24m" "7"               
    Code
      underline_3(character())
    Output
      character(0)

# `style_num()` snapshot test

    Code
      style_num(c("1", "2", "3", "4"), c(FALSE, TRUE, FALSE, TRUE), c(TRUE, TRUE,
        FALSE, FALSE))
    Output
      [1] "1"                 "\033[31m2\033[39m" "3"                
      [4] "\033[31m4\033[39m"
    Code
      style_num(c("1", "2"), c(FALSE, TRUE))
    Output
      [1] "1"                 "\033[31m2\033[39m"

# `assemble_decimal()` snapshot test

    Code
      assemble_decimal(split_decimal(c(1.5, -10, 0.012, NA), sigfig = 3))
    Output
      [1] "1.5  "   "-10    " "0.012"   "NA    " 
    Code
      assemble_decimal(split_decimal(c(1.5, 12345, NA), sigfig = 3, sci_mod = 1))
    Output
      [1] "1.5 e0"  "1.23e4"  "NA     "
    Code
      assemble_decimal(split_decimal(c(1.5, 12345, NA), sigfig = 3, sci_mod = 3, si = TRUE))
    Output
      [1] "1.5 "  "12.3k" "NA   "

# `format.pillar_shaft_decimal()` snapshot test

    Code
      format(pillar_shaft(c(1.5, -10, 12345.678)), width = 10)
    Output
      <pillar_ornament>
             1.5
           -10  
         12346. 
    Code
      format(pillar_shaft(c(1.5, -10, 12345.678)), width = 8)
    Output
      <pillar_ornament>
           1.5
         -10  
       12346. 
    Code
      format(pillar_shaft(c(1.5, -10, 12345.678)), width = 7)
    Output
      <pillar_ornament>
          1.5
        -10  
      12346. 
    Code
      format(pillar_shaft(numeric()), width = 5)
    Output
      character(0)

---

    Code
      format(pillar_shaft(c(1.5, -10, 12345.678)), width = 6)
    Condition
      Error:
      ! Need at least width 7, requested 6.

