# `s3_register()` snapshot test

    Code
      s3_register("type_sum", "pillar_test_s3_register", method)
    Condition
      Error in `s3_register()`:
      ! length(pieces) == 2 is not TRUE
    Code
      s3_register("pillar::type_sum", c("a", "b"), method)
    Condition
      Error in `s3_register()`:
      ! length(class) == 1 is not TRUE

# `.rlang_s3_register_compat()` snapshot test

    Code
      .rlang_s3_register_compat("inform", try_rlang = FALSE)(c("a", "b"))
    Message
      a
      b
    Code
      .rlang_s3_register_compat("warn", try_rlang = FALSE)(c("a", "b"))
    Condition
      Warning:
      a
      b

---

    Code
      .rlang_s3_register_compat("abort", try_rlang = FALSE)(c("a", "b"))
    Condition
      Error:
      ! a
      b
    Code
      .rlang_s3_register_compat("unknown")
    Condition
      Error in `.rlang_s3_register_compat()`:
      ! Internal error in rlang shims: Unknown function `unknown()`.

