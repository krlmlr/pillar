# Usage: Rscript numbers.R <lib> <out.rds> <seed> <n>
#
# Formats random numeric columns with the pillar in <lib>, and saves everything that comes out.
a <- commandArgs(TRUE)
library(pillar, lib.loc = a[1])
stopifnot(normalizePath(dirname(getNamespaceInfo("pillar", "path"))) == normalizePath(a[1]))
ns <- asNamespace("pillar"); suppressMessages(library(bit64))
set.seed(as.integer(a[3])); N <- as.integer(a[4])
spec <- c(NA, NaN, Inf, -Inf, 0, -0, 1e-320, 4.9e-324, 1e308, .Machine$double.xmax, 0.9995, 0.9994999, 9.995, 999.5, 1000.5, 1e15, 2^53+2, 0.1+0.2, 1-1e-16, 123456.789, 1e5, 1e-5)
gen <- function() {
  n <- sample(c(0,1,2,5,10,20),1,prob=c(1,3,2,3,3,3)); k <- sample(10,1)
  sgn <- sample(c(-1,1),n,TRUE)
  x <- switch(k, rnorm(n)*10^runif(n,-320,308), rnorm(n)*10^runif(1,-10,10), rnorm(n)*10^sample(-3:6,n,TRUE),
    sample(-1e6:1e6,n,TRUE), as.integer(sgn*10^runif(n,0,9.3)), round(rnorm(n,0,1000),sample(0:4,1)),
    sample(spec,n,TRUE), as.numeric(sample(-3:3,n,TRUE)), as.integer64(trunc(sgn*10^runif(n,0,18.9))), signif(10^runif(n,0,22),sample(1:15,1)))
  if (n && k!=7 && runif(1)<.4) { i <- sample(n,ceiling(n/5)); x[i] <- if (is.double(x) && k!=9) sample(spec,length(i),TRUE) else NA }
  if (n && k!=9 && runif(1)<.1) names(x) <- paste0("n",seq_len(n))
  x
}
cap <- function(e) { cnd <- character(); v <- withCallingHandlers(tryCatch(e, error=function(e) structure(conditionMessage(e),class="ERR")),
  warning=function(w){cnd<<-c(cnd,conditionMessage(w)); invokeRestart("muffleWarning")}, message=function(m){cnd<<-c(cnd,conditionMessage(m)); invokeRestart("muffleMessage")}); list(v,cnd) }
may <- function(p, e) if (runif(1)<p) e
res <- lapply(seq_len(N), function(i) {
  x <- gen()
  o <- list(cli.num_colors=sample(c(1L,8L,16L,256L,16777216L),1), pillar.subtle_num=runif(1)<.5, pillar.neg=runif(1)<.7, pillar.subtle=runif(1)<.7,
    pillar.bold=runif(1)<.3, pillar.max_dec_width=sample(c(13L,5L,400L),1,prob=c(6,2,1)), pillar.sigfig=sample(1:15,1), OutDec=if (runif(1)<.1) "," else ".", scipen=sample(c(0,-10,10),1))
  options(o); ns$num_colors(TRUE)
  sf <- may(.5,sample(1:15,1)); dg <- may(.4,sample(c(-15:15,2.5,-1.5),1)); nt <- may(.7,sample(c("fit","dec","sci","eng","si"),1))
  fe <- may(.4,sample(c(-Inf,Inf,-30:30),1)); es <- may(.2,TRUE)
  # pillar_shaft.integer64() passes nothing but sigfig
  if (is.integer64(x)) dg <- nt <- fe <- es <- NULL
  if (!is.null(dg) && runif(1)<.9) sf <- NULL
  if (!is.null(dg)) es <- NULL
  int <- cap(ns$pillar_shaft_number(x, sf, dg, nt, fe, es))
  pub <- cap(if (is.integer64(x)) pillar_shaft(x) else pillar_shaft(num(x, sigfig=sf, digits=dg, notation=nt, fixed_exponent=if (!identical(nt,"dec")) fe, extra_sigfig=es)))
  plain <- cap(pillar_shaft(x))
  f <- lapply(list(int[[1]],pub[[1]],plain[[1]]), function(s) if (inherits(s,"pillar_shaft")) { w <- c(attr(s,"width"),attr(s,"min_width")); lapply(c(w, w[1]+3L, w[2]-1L), function(w) cap(format(s,width=w))) })
  list(x=x,o=o,args=list(sf,dg,nt,fe,es),shafts=list(int,pub,plain),f=f)
})
saveRDS(res, a[2])
