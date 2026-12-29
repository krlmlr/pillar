#ifndef PILLAR_H
#define PILLAR_H

#define R_NO_REMAP
#include <R.h>
#include <Rinternals.h>

SEXP pillar_split(SEXP abs_x, SEXP mnt, SEXP exp, SEXP neg, SEXP sigfig);
SEXP pillar_mantissa(SEXP parts, SEXP styles, SEXP subtle_num);

#endif
