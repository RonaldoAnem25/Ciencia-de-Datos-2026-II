# No usar otras opciones de P602 como predictores
x <- limpia[,setdiff(variables,"P602_4")]
x$CCPP <- factor(x$CCPP)
x$P603 <- factor(x$P603)
x$P604 <- factor(x$P604)
y <- factor(limpia$P602_4,levels=0:1,labels=c("No","Si"))
anio <- limpia$ANIO
stopifnot(!anyNA(x), !anyNA(y))

