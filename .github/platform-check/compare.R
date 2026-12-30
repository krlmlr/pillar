# Usage: Rscript compare.R <old.rds> <new.rds>
#
# Fails if the results of numbers.R differ.
a <- commandArgs(TRUE); o <- readRDS(a[1]); n <- readRDS(a[2])
# `lhs` inside the shaft no longer has names, which nothing reads
norm <- function(z) { z$shafts <- lapply(z$shafts, function(s) { y <- s[[1]]; if (is.list(y)) { at <- attributes(y); y <- unclass(y); for (d in intersect(names(y),c("dec","sci"))) if (!is.null(y[[d]])) names(y[[d]]$lhs) <- NULL; attributes(y) <- at; s[[1]] <- y }; s }); z }
o <- lapply(o,norm); n <- lapply(n,norm)
stopifnot(length(o)==length(n), identical(lapply(o,`[`,c("x","o","args")), lapply(n,`[`,c("x","o","args"))))
bad <- which(!mapply(identical,o,n))
fs <- unlist(lapply(o,function(z) unlist(lapply(z$f,function(q) lapply(q,function(r) inherits(r[[1]],"pillar_ornament"))))))
cat(length(o),"cases,",sum(fs),"formatted outputs,",sum(!fs),"errors or empty, shaft errors",sum(sapply(o,function(z) sum(sapply(z$shafts,function(s) inherits(s[[1]],"ERR"))))),", DIFFERING",length(bad),"\n")
for (i in head(bad,4)) { cat("case",i,deparse(o[[i]]$args),deparse(o[[i]]$o$cli.num_colors),"\n"); print(o[[i]]$x); print(all.equal(o[[i]],n[[i]]))
  p <- o[[i]]$f; q <- n[[i]]$f; for (j in 1:3) for (w in seq_along(p[[j]])) if (!identical(p[[j]][[w]],q[[j]][[w]])) { u<-p[[j]][[w]][[1]]; v<-q[[j]][[w]][[1]]; k<-which(u!=v)[1]; print(substr(c(old=u[k],new=v[k]),1,400)) } }
if (length(bad)) quit(status = 1)
