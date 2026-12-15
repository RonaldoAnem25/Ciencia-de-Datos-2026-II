espacio <- expand.grid(mtry=c(1,3,6),ntree=c(51,101),nodesize=c(1,25))
buscar <- function(candidatos,nombre) {
  candidatos$cv <- vapply(seq_len(nrow(candidatos)),
    function(i) validacion(candidatos[i,]),numeric(1))
  tabla <- candidatos[order(-candidatos$cv,candidatos$ntree,candidatos$mtry),]
  guardar(tabla,nombre)
  tabla[1,]
}
grid <- buscar(espacio,"grid_search")

