# `pillar_shaft.vctrs_unspecified()` snapshot test

    Code
      pillar_shaft(vctrs::unspecified(3))
    Output
      <pillar_ornament>
      .
      .
      .

# `pillar_shaft.vctrs_vctr()` snapshot test

    Code
      pillar_shaft(vctrs::new_vctr(c(1.5, 10)))
    Output
      <pillar_ornament>
       1.5
      10.0
    Code
      pillar_shaft(vctrs::new_vctr(c("a", "bcd")))
    Output
      <pillar_ornament>
      a  
      bcd

# `type_sum.vctrs_vctr()` snapshot test

    Code
      type_sum(vctrs::new_vctr(1:3))
    Output
      [1] "vctrs_vc"
    Code
      type_sum(vctrs::new_vctr(1:3, class = "my_cls"))
    Output
      [1] "my_cls"
    Code
      type_sum(vctrs::new_vctr(1:3, pillar = list(label = "lbl")))
    Output
      [1] "lbl"

# `pillar_shaft.vctrs_list_of()` snapshot test

    Code
      pillar_shaft(vctrs::list_of(1:3, 4L, integer()))
    Output
      <pillar_ornament>
      [3]
      [1]
      [0]

