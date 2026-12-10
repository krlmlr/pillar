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

