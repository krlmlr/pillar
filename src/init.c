#include "pillar.h"
#include <R_ext/Rdynload.h>

static const R_CallMethodDef call_methods[] = {
  {"pillar_extent", (DL_FUNC) &pillar_extent, 1},
  {"pillar_pad", (DL_FUNC) &pillar_pad, 4},
  {"pillar_split", (DL_FUNC) &pillar_split, 5},
  {"pillar_mantissa", (DL_FUNC) &pillar_mantissa, 3},
  {NULL, NULL, 0}
};

void R_init_pillar(DllInfo *dll) {
  R_registerRoutines(dll, NULL, call_methods, NULL, NULL);
  R_useDynamicSymbols(dll, FALSE);
  R_forceSymbols(dll, TRUE);
}
