stopifnot(nrow(ena)==306966, ncol(ena)==47)
print(dim(ena))
print(table(ena$ANIO))
guardar <- function(x, nombre) {
  write.csv(x, file.path("resultados", paste0(nombre,".csv")), row.names=FALSE)
}
guardar(data.frame(variable=names(ena), faltantes=colSums(is.na(ena))), "diagnostico")
guardar(as.data.frame(table(ena$ANIO)), "cobertura_nacional")

