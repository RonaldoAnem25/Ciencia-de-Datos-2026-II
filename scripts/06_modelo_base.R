if (!requireNamespace("randomForest",quietly=TRUE))
  stop("Ejecute install.packages('randomForest') y vuelva a ejecutar main.R")
medir <- function(real,pred) {
  m <- table(real,pred)
  vn <- unname(m[1,1]); fp <- unname(m[1,2])
  fn <- unname(m[2,1]); vp <- unname(m[2,2])
  c(balanceada=mean(c(vp/(vp+fn),vn/(vn+fp))), exactitud=(vp+vn)/sum(m),
    precision=vp/max(1,vp+fp), sensibilidad=vp/(vp+fn), F1=2*vp/(2*vp+fp+fn),
    VN=vn,FP=fp,FN=fn,VP=vp)
}
evaluar <- function(entrena,evalua,p) {
  set.seed(42)
  bosque <- randomForest::randomForest(x=x[entrena,],y=y[entrena],
    mtry=p$mtry, ntree=p$ntree, nodesize=p$nodesize)
  medir(y[evalua],predict(bosque,x[evalua,]))
}
validacion <- function(p) {
  scores <- sapply(validar,function(a)
    evaluar(which(anio<a),which(anio==a),p)[["balanceada"]])
  mean(scores)
}
base <- data.frame(mtry=floor(sqrt(ncol(x))),ntree=500,nodesize=1)
base$cv <- validacion(base)
print(base)

