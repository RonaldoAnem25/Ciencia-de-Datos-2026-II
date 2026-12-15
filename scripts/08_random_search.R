set.seed(2026)
sorteo <- sample(seq_len(nrow(espacio)),5,replace=FALSE)
azar <- buscar(espacio[sorteo,],"random_search")

