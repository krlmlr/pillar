#include "pillar.h"
#include <Rmath.h>
#include <float.h>
#include <math.h>
#include <stdio.h>
#include <string.h>

// DBL_MAX has 309 digits
#define NUMBER_SIZE 320

// Like sprintf("%.0f", x) in R
static int format_whole(char *buffer, double x) {
  if (R_FINITE(x)) {
    return snprintf(buffer, NUMBER_SIZE, "%.0f", x);
  }
  const char *text = R_IsNA(x) ? "NA" : ISNAN(x) ? "NaN" : x > 0 ? "Inf" : "-Inf";
  strcpy(buffer, text);
  return (int) strlen(text);
}

// The same as within_tolerance() in R
static int within_tolerance(double x, double y) {
  if (x == y) return 1;
  double l2x = nearbyint(log2(x));
  double l2y = nearbyint(log2(y));
  return l2x == l2y && fabs((x - y) * R_pow(2, -l2x)) <= 2 * DBL_EPSILON;
}

// The second part of split_decimal(), for doubles and significant digits.
SEXP pillar_split(SEXP abs_x, SEXP mnt, SEXP exp, SEXP neg, SEXP sigfig) {
  R_xlen_t n = Rf_xlength(abs_x);
  const double *p_abs = REAL(abs_x);
  const double *p_mnt = REAL(mnt);
  const int *p_exp = INTEGER(exp);
  const int *p_neg = LOGICAL(neg);
  int one_exp = Rf_xlength(exp) == 1;
  int sig = Rf_asInteger(sigfig);

  const char *names[] = {"lhs", "lhs_zero", "rhs", "rhs_digits", "dec", "width", ""};
  SEXP out = PROTECT(Rf_mkNamed(VECSXP, names));
  SEXP lhs = Rf_allocVector(STRSXP, n);
  SET_VECTOR_ELT(out, 0, lhs);
  SEXP lhs_zero = Rf_allocVector(LGLSXP, n);
  SET_VECTOR_ELT(out, 1, lhs_zero);
  SEXP rhs = Rf_allocVector(REALSXP, n);
  SET_VECTOR_ELT(out, 2, rhs);
  SEXP rhs_digits = Rf_allocVector(REALSXP, n);
  SET_VECTOR_ELT(out, 3, rhs_digits);
  SEXP dec = Rf_allocVector(LGLSXP, n);
  SET_VECTOR_ELT(out, 4, dec);

  // Whole numbers have no digits after the decimal point, however many are asked for
  int whole = 1;
  for (R_xlen_t i = 0; i < n && whole; i++) {
    whole = !R_FINITE(p_mnt[i]) || p_mnt[i] == trunc(p_mnt[i]);
  }

  char buffer[NUMBER_SIZE];
  int max_lhs = 0, any_dec = 0;
  double max_rhs = 0;

  for (R_xlen_t i = 0; i < n; i++) {
    double x = p_mnt[i];
    int finite = R_FINITE(x);
    int nonzero = finite && x != 0;
    int magnitude = nonzero ? (int) floor(log10(x)) : 0;

    double rounded = x;
    if (nonzero) {
      rounded = Rf_fprec(x, magnitude + 1 > sig ? magnitude + 1 : sig);
    }
    double left = trunc(rounded);
    double right = rounded - left;

    double digits = 0;
    if (!whole && nonzero && magnitude <= sig) {
      digits = sig - 1 - magnitude;
      while (digits > 0) {
        // Drop trailing zeros
        double value = x * R_pow(10, digits - 1);
        if (!within_tolerance(value, nearbyint(value))) break;
        digits--;
      }
    }

    int is_dec = 0;
    if (R_FINITE(p_abs[i])) {
      int e = p_exp[one_exp ? 0 : i];
      double scale = e == NA_INTEGER ? NA_REAL : R_pow(10, e);
      is_dec = !(x == 0 || (right == 0 && within_tolerance(left * scale, p_abs[i])));
    }

    int size = format_whole(buffer, left);
    SET_STRING_ELT(lhs, i, Rf_mkCharLen(buffer, size));
    LOGICAL(lhs_zero)[i] = ISNAN(left) ? NA_LOGICAL : left == 0;
    REAL(rhs)[i] = right;
    REAL(rhs_digits)[i] = digits;
    LOGICAL(dec)[i] = is_dec;

    if (size + p_neg[i] > max_lhs) max_lhs = size + p_neg[i];
    if (digits > max_rhs) max_rhs = digits;
    any_dec |= is_dec;
  }

  // As in get_mantissa_width()
  SET_VECTOR_ELT(out, 5, Rf_ScalarReal(max_lhs + any_dec + max_rhs));
  UNPROTECT(1);
  return out;
}

typedef struct {
  const char *open;
  const char *close;
  size_t n_open;
  size_t n_close;
} style;

// `x` is the letter x in this style
static style get_style(SEXP styles, int i) {
  style out;
  out.open = R_CHAR(STRING_ELT(styles, i));
  out.close = strchr(out.open, 'x') + 1;
  out.n_open = out.close - out.open - 1;
  out.n_close = strlen(out.close);
  return out;
}

static char *append(char *to, const char *from, size_t n) {
  memcpy(to, from, n);
  return to + n;
}

// Styles `n` characters, and underlines every other group of three.
// `offset` is the position of the first one, see underline_3().
static char *append_digits(char *to, const char *from, int n, int offset,
                           const style *color, const style *underline) {
  if (n <= 0) return to;
  if (color) to = append(to, color->open, color->n_open);
  int position = offset % 6;
  if (position < 0) position += 6;
  for (int i = 0; i < n; i++) {
    int underlined = position >= 3;
    if (underlined) to = append(to, underline->open, underline->n_open);
    *to++ = from[i];
    if (underlined) to = append(to, underline->close, underline->n_close);
    position = (position + 1) % 6;
  }
  if (color) to = append(to, color->close, color->n_close);
  return to;
}

static SEXP get_part(SEXP parts, const char *name, SEXPTYPE type) {
  SEXP names = Rf_getAttrib(parts, R_NamesSymbol);
  for (R_xlen_t i = 0; i < Rf_xlength(parts); i++) {
    if (strcmp(R_CHAR(STRING_ELT(names, i)), name) == 0) {
      SEXP out = VECTOR_ELT(parts, i);
      if ((SEXPTYPE) TYPEOF(out) == type) return out;
    }
  }
  Rf_error("Internal error: no `%s` of the expected type", name);
}

// The same as format_mantissa() in R.
// `styles` has a styled letter x for negative, subtle, missing and underlined,
// or is NULL without colors.
SEXP pillar_mantissa(SEXP parts, SEXP styles, SEXP subtle_num) {
  SEXP lhs = get_part(parts, "lhs", STRSXP);
  const int *neg = LOGICAL(get_part(parts, "neg", LGLSXP));
  const int *num = LOGICAL(get_part(parts, "num", LGLSXP));
  const int *lhs_zero = LOGICAL(get_part(parts, "lhs_zero", LGLSXP));
  const int *dec = LOGICAL(get_part(parts, "dec", LGLSXP));
  const double *rhs = REAL(get_part(parts, "rhs", REALSXP));
  const double *rhs_digits = REAL(get_part(parts, "rhs_digits", REALSXP));
  int sigfig = Rf_asInteger(get_part(parts, "sigfig", INTSXP));
  R_xlen_t n = Rf_xlength(lhs);

  int has_color = !Rf_isNull(styles);
  int is_subtle_num = Rf_asLogical(subtle_num);
  style negative, subtle, missing, underline;
  size_t per_digit = 1, fixed = 2;
  if (has_color) {
    negative = get_style(styles, 0);
    subtle = get_style(styles, 1);
    missing = get_style(styles, 2);
    underline = get_style(styles, 3);
    per_digit += underline.n_open + underline.n_close;
    // At most five parts of a number have a style of their own
    fixed += 5 * (negative.n_open + negative.n_close + subtle.n_open +
      subtle.n_close + missing.n_open + missing.n_close);
  }

  int max_digits = 0, any_dec = 0;
  size_t max_lhs = 0;
  for (R_xlen_t i = 0; i < n; i++) {
    if (rhs_digits[i] > max_digits) max_digits = (int) rhs_digits[i];
    any_dec |= dec[i];
    size_t size = strlen(R_CHAR(STRING_ELT(lhs, i)));
    if (size > max_lhs) max_lhs = size;
  }
  char *buffer = R_alloc(fixed + (max_lhs + max_digits) * per_digit, 1);
  char *zeros = R_alloc(max_digits + 1, 1);
  memset(zeros, '0', max_digits);
  char number[NUMBER_SIZE];

  SEXP out = PROTECT(Rf_allocVector(STRSXP, n));
  for (R_xlen_t i = 0; i < n; i++) {
    char *to = buffer;
    const char *text = R_CHAR(STRING_ELT(lhs, i));
    int width = (int) strlen(text);
    int is_zero = num[i] && lhs_zero[i];

    // Styles for significant and for other digits, see color_num()
    const style *sig = has_color && neg[i] ? &negative : NULL;
    const style *non = has_color && is_subtle_num ? &subtle : sig;
    const style *ul = has_color ? &underline : NULL;

    if (neg[i]) *to++ = '-';
    if (!has_color) {
      to = append(to, text, width);
    } else if (!num[i]) {
      to = append(to, missing.open, missing.n_open);
      to = append(to, text, width);
      to = append(to, missing.close, missing.n_close);
    } else {
      int split = sigfig < width ? sigfig : width;
      to = append_digits(to, text, split, 3 - width, is_zero ? non : sig, ul);
      to = append_digits(to, text + split, width - split, split + 3 - width, non, ul);
    }

    if (dec[i]) {
      const style *point = is_zero ? non : sig;
      if (point) to = append(to, point->open, point->n_open);
      *to++ = '.';
      if (point) to = append(to, point->close, point->n_close);
    } else if (any_dec) {
      *to++ = ' ';
    }

    int digits = dec[i] && rhs_digits[i] > 0 ? (int) rhs_digits[i] : 0;
    if (digits > 0) {
      // This should almost be an integer
      double value = fabs(nearbyint(rhs[i] * R_pow(10, digits)));
      int size = value == 0 ? 0 : format_whole(number, value);
      if (size > digits) size = digits;
      int n_zeros = digits - size;
      if (has_color) {
        to = append_digits(to, zeros, n_zeros, 0, is_zero ? non : sig, ul);
        to = append_digits(to, number, size, n_zeros, sig, ul);
      } else {
        to = append(to, zeros, n_zeros);
        to = append(to, number, size);
      }
    }

    // All have the same number of characters after the decimal point
    memset(to, ' ', max_digits - digits);
    to += max_digits - digits;
    SET_STRING_ELT(out, i, Rf_mkCharLen(buffer, (int) (to - buffer)));
  }
  UNPROTECT(1);
  return out;
}
