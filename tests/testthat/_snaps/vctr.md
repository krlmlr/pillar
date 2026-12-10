# `pillar_shaft.pillar_vctr()` snapshot test

    Code
      pillar_shaft(vctrs::new_vctr(c(1.5, 10), class = "pillar_vctr"))
    Output
      <pillar_ornament>
       1.5
      10  
    Code
      pillar_shaft(vctrs::new_vctr(c("a", "bcd"), class = "pillar_vctr"))
    Output
      <pillar_ornament>
      a  
      bcd

# `vec_ptype_full.pillar_vctr()` snapshot test

    Code
      vctrs::vec_ptype_full(vctrs::new_vctr(1, pillar = attr(num(1, sigfig = 3),
      "pillar"), class = "pillar_vctr"))
    Output
      [1] "pillar_num:3"

# `print.pillar_vctr()` snapshot test

    Code
      print(num(c(1.5, 10)))
    Output
      <pillar_num[2]>
      [1]  1.5 10  
    Code
      print(char(letters), max = 3)
    Output
      <pillar_char[26]>
      [1] a b c
      ... and 23 more
    Code
      print(num(numeric()))
    Output
      <pillar_num[0]>

# `obj_print_header.pillar_vctr()` snapshot test

    Code
      vctrs::obj_print_header(num(c(1.5, 10)), .size = 2)
    Output
      <pillar_num[2]>
    Code
      vctrs::obj_print_header(num(c(1.5, 10), notation = "sci", fixed_exponent = 3),
      .size = 5)
    Output
      <pillar_num(sci)|3[5]>
      Fixed exponent: [e3]
    Code
      vctrs::obj_print_header(char("a", shorten = "front"), .size = 1)
    Output
      <pillar_char<[1]>

# `obj_print_data.pillar_vctr()` snapshot test

    Code
      vctrs::obj_print_data(num(c(1.5, 10)), .size = 2)
    Output
      [1]  1.5 10  
    Code
      vctrs::obj_print_data(num(c(a = 1.5, b = 10)), .size = 2)
    Output
         a    b 
       1.5 10   
    Code
      vctrs::obj_print_data(char(c("a", "bcd")), .size = 2)
    Output
      [1] a   bcd
    Code
      vctrs::obj_print_data(num(numeric()), .size = 0)

# `obj_print_footer.pillar_vctr()` snapshot test

    Code
      vctrs::obj_print_footer(num(c(1.5, 10)), .size = 2)
      vctrs::obj_print_footer(num(c(1.5, 10)), .size = 5)
    Output
      ... and 3 more

# `print.pillar_vctr_attr()` snapshot test

    Code
      print(attr(num(1, sigfig = 3), "pillar"))
    Output
      pillar_num:3
    Code
      print(attr(char("a", min_chars = 5), "pillar"))
    Output
      pillar_char(5)

# `vec_proxy_compare.pillar_vctr()` snapshot test

    Code
      vctrs::vec_proxy_compare(num(c(3, 1, 2)))
    Output
      [1] 3 1 2
    Code
      num(c(3, 1, 2)) < 2
    Output
      [1] FALSE  TRUE FALSE
    Code
      sort(char(c("b", "c", "a")))
    Output
      <pillar_char[3]>
      [1] a b c

# `vec_proxy_order.pillar_vctr()` snapshot test

    Code
      vctrs::vec_proxy_order(num(c(3, 1, 2)))
    Output
      [1] 3 1 2
    Code
      vctrs::vec_order(num(c(3, 1, 2)))
    Output
      [1] 2 3 1
    Code
      vctrs::vec_order(char(c("b", "c", "a")))
    Output
      [1] 3 1 2

# max argument

    Code
      print(num(1:10), max = 5)
    Output
      <pillar_num[10]>
      [1] 1 2 3 4 5
      ... and 5 more
    Code
      print(char(letters), max = 10)
    Output
      <pillar_char[26]>
       [1] a b c d e f g h i j
      ... and 16 more

# max.print option

    Code
      num(1:10)
    Output
      <pillar_num[10]>
      [1] 1 2 3
      ... and 7 more
    Code
      char(letters)
    Output
      <pillar_char[26]>
      [1] a b c
      ... and 23 more

