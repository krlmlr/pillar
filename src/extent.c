#include "pillar.h"
#include <string.h>

// The number of columns for printable ASCII with or without colors,
// NA for everything else, which is left to cli.
static int plain_extent(SEXP string) {
  const char *s = R_CHAR(string);
  int out = 0;

  while (*s) {
    if (*s >= ' ' && *s <= '~') {
      out++;
      s++;
    } else if (*s == '\033' && s[1] == '[') {
      s += 2;
      while ((*s >= '0' && *s <= '9') || *s == ';') s++;
      if (*s != 'm') return NA_INTEGER;
      s++;
    } else {
      return NA_INTEGER;
    }
  }
  return out;
}

SEXP pillar_extent(SEXP x) {
  R_xlen_t n = Rf_xlength(x);
  SEXP out = PROTECT(Rf_allocVector(INTSXP, n));
  int *p = INTEGER(out);
  for (R_xlen_t i = 0; i < n; i++) {
    p[i] = plain_extent(STRING_ELT(x, i));
  }
  UNPROTECT(1);
  return out;
}

// Pads all strings to the same width, their maximum extent if `width` is NULL.
// Returns NULL if one of them needs cli.
SEXP pillar_pad(SEXP x, SEXP width, SEXP left, SEXP space) {
  R_xlen_t n = Rf_xlength(x);
  SEXP extent = PROTECT(pillar_extent(x));
  const int *p = INTEGER(extent);

  int max = 0;
  size_t bytes = 0;
  for (R_xlen_t i = 0; i < n; i++) {
    if (p[i] == NA_INTEGER) {
      UNPROTECT(1);
      return R_NilValue;
    }
    if (p[i] > max) max = p[i];
    size_t len = strlen(R_CHAR(STRING_ELT(x, i)));
    if (len > bytes) bytes = len;
  }

  int target = Rf_isNull(width) ? max : Rf_asInteger(width);
  int is_left = Rf_asLogical(left);
  char fill = R_CHAR(STRING_ELT(space, 0))[0];
  char *buffer = R_alloc(bytes + (target > 0 ? target : 0) + 1, 1);

  SEXP out = PROTECT(Rf_allocVector(STRSXP, n));
  for (R_xlen_t i = 0; i < n; i++) {
    const char *s = R_CHAR(STRING_ELT(x, i));
    size_t len = strlen(s);
    size_t pad = target > p[i] ? target - p[i] : 0;
    memcpy(buffer + (is_left ? 0 : pad), s, len);
    memset(buffer + (is_left ? len : 0), fill, pad);
    SET_STRING_ELT(out, i, Rf_mkCharLen(buffer, (int) (len + pad)));
  }
  UNPROTECT(2);
  return out;
}
