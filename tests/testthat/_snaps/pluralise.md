# `pluralise()` snapshot test

    Code
      pluralise("Column(s) [is](are) missing.", "x")
    Output
      [1] "Column is missing."
    Code
      pluralise("Column(s) [is](are) missing.", c("x", "y"))
    Output
      [1] "Columns are missing."
    Code
      pluralise("Column(s) [is](are) missing.", character())
    Output
      [1] "Columns are missing."

# `pluralise_n()` snapshot test

    Code
      pluralise_n("Row(s) [is](are) missing.", 1)
    Output
      [1] "Row is missing."
    Code
      pluralise_n("Row(s) [is](are) missing.", 2)
    Output
      [1] "Rows are missing."
    Code
      pluralise_n("Row(s) [is](are) missing.", 0)
    Output
      [1] "Rows are missing."
    Code
      pluralise_n("keeps (this text) and [that text]", 1)
    Output
      [1] "keeps (this text) and [that text]"

---

    Code
      pluralise_n("row(s)", -1)
    Condition
      Error in `pluralise_n()`:
      ! n >= 0 is not TRUE

