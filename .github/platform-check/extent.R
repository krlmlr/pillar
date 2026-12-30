# Usage: Rscript extent.R <lib> <old extent.R>
#
# Compares get_extent(), get_max_extent() and align() of the pillar in <lib> with the functions in the old source file.
a <- commandArgs(TRUE)
library(pillar, lib.loc = a[1])
stopifnot(normalizePath(dirname(getNamespaceInfo("pillar", "path"))) == normalizePath(a[1]))
library(cli)
new <- asNamespace("pillar")
old <- new.env(parent = parent.env(new))
sys.source(a[2], old)
cap<-function(e){w<-character();v<-tryCatch(withCallingHandlers(e,warning=function(c){w<<-c(w,conditionMessage(c));invokeRestart("muffleWarning")}),error=function(c)paste("ERR",conditionMessage(c)));list(v,w)}
l1<-"\xe9\xad";Encoding(l1)<-"latin1";by<-"\xe9z";Encoding(by)<-"bytes";inv<-"\xff"
sgr<-c("\033[m","\033[0m","\033[31m","\033[38;5;246m","\033[48;2;1;22;255m","\033[;m","\033[1234m","\033[39m","\033[1:2m")
oth<-c("\033","\033[","[","m","31m","\033[31","\033[2K","\033[1A","\033M","\033]8;;http://a.b\033\\","\033]8;;\033\\","\033]8;;x\a","\u009b31m","\u009b","\a","\t","\n","\r\n","\x7f","\b","\001")
wide<-c("\u904b","\u00e9","e\u0301","\u0301","\u200b","\u200d","\u00ad","\U1F600","\U1F468\u200D\U1F469\u200D\U1F467","\U1F1E8\U1F1ED","\u2026","\ufe0f","\u00d7")
asc<-c(""," ","a","~","0.12","abc","`x`")
bad<-c(l1,by,inv,"\xe9")
set.seed(as.integer(Sys.getenv("SEED","1")));n<-0;nerr<-0;fail<-0
pools<-list(asc,c(asc,sgr),c(asc,wide),c(asc,sgr,wide),c(asc,sgr,oth),c(asc,sgr,oth,wide),c(asc,l1,sgr))
if(length(bad))pools<-c(pools,list(c(asc,sgr,bad)))
one<-function(p){k<-sample(0:6,1);s<-sample(p,k,TRUE); if(k==0)return(""); if(k==1||any(s%in%bad[2:3])) return(s[1]); 
 if (any(Encoding(s)=="bytes")) s[1] else paste(s,collapse="")}
chk<-function(f,...){a<-cap(old[[f]](...));b<-cap(new[[f]](...));n<<-n+1;if(is.character(a[[1]])&&any(startsWith(a[[1]],"ERR"),na.rm=TRUE))nerr<<-nerr+1
 if(!identical(a,b)||!identical(if(is.character(a[[1]]))Encoding(a[[1]]),if(is.character(b[[1]]))Encoding(b[[1]]))){fail<<-fail+1;if(fail<8){cat("DIFF",f,"\n");dput(list(...));print(a);print(b)}}}
for(i in 1:15000){p<-pools[[sample(length(pools),1)]];x<-vapply(seq_len(sample(c(0,1,2,5,15,if(i%%10==0)130),1)),function(i)one(p),"")
 if(length(x)){x[runif(length(x))<.1]<-NA; if(runif(1)<.2)names(x)<-paste0("n",seq_along(x)); if(runif(1)<.1)dim(x)<-c(1,length(x)); if(runif(1)<.1)class(x)<-"pillar_ornament"}
 chk("get_extent",x);chk("get_max_extent",x)
 w<-sample(list(NULL,0,3,8L,NA,Inf,-1),1)[[1]]; if(length(x)&&runif(1)<.1) w<-sample(0:9,length(x),TRUE)
 al<-sample(list("left","right",NULL,"r","center",c("left","right"),c("right","left"),NA_character_,1),1)[[1]]
 chk("align",x,w,al,sample(c(" ","-","\u00a0"),1))}
for(x in list(NULL,NA,1:3,c(a=1.5,b=NA),TRUE,factor(c("b\u00e9","a",NA)),list("a",1:3,"\u904b"),quote(abc),as.Date("2020-01-01"),mean,data.frame(a=1:2),Inf,1e10,as.POSIXct(0,tz="UTC"),raw(2),1i)){chk("get_extent",x);chk("get_max_extent",x);chk("align",x)}
cat(Sys.getlocale("LC_CTYPE"),"checks",n,"errors in old",nerr,"diffs",fail,"\n")
if (fail) quit(status = 1)
