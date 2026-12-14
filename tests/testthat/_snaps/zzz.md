# `activate_debugme()` snapshot test

    Code
      activate_debugme()
    Message
      DEBUGME=foo,!!pillar
    Code
      Sys.getenv("DEBUGME")
    Output
      [1] "foo,!!pillar"

---

    Code
      activate_debugme(level = 4)
    Message
      DEBUGME=!!!!pillar
    Code
      Sys.getenv("DEBUGME")
    Output
      [1] "!!!!pillar"

# `deactivate_debugme()` snapshot test

    Code
      deactivate_debugme()
    Message
      DEBUGME=foo,
    Code
      Sys.getenv("DEBUGME")
    Output
      [1] "foo,"

# `get_debugme()` snapshot test

    Code
      get_debugme()
    Output
      [1] "foo,!!pillar"

# `set_debugme()` snapshot test

    Code
      set_debugme("!!pillar")
    Message
      DEBUGME=!!pillar
    Code
      Sys.getenv("DEBUGME")
    Output
      [1] "!!pillar"

# `remove_from_logging()` snapshot test

    Code
      remove_from_logging("foo,!!pillar")
    Output
      [1] "foo,"
    Code
      remove_from_logging("foo,pillar,bar")
    Output
      [1] "foo,bar"
    Code
      remove_from_logging("foo,bar")
    Output
      [1] "foo,bar"
    Code
      remove_from_logging("")
    Output
      [1] ""

# `debug_info()` snapshot test

    Code
      debug_info()
    Output
      [1] "!!!!!!DEBUG Level 6"

# `get_pkgname()` snapshot test

    Code
      get_pkgname()
    Output
      [1] "pillar"

