# Ventanas crecientes con tres ediciones de validacion
validar <- c(2022,2023,2024)
desarrollo <- which(anio<2025)
prueba <- which(anio==2025)
stopifnot(length(prueba)>0, all(levels(x$CCPP) %in% x$CCPP[anio<2022]))
guardar(data.frame(anio=sort(unique(anio)), n=as.integer(table(anio))),"cobertura_puno")

