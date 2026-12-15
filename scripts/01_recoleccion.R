# Ejecutar desde la raiz del proyecto
dir.create("datos/originales", recursive=TRUE, showWarnings=FALSE)
dir.create("resultados", showWarnings=FALSE)
archivo <- "datos/originales/FINAL_UNIFICADO.csv"
if (!file.exists(archivo)) {
  options(timeout=600)
  download.file("https://zenodo.org/records/24371365/files/FINAL_UNIFICADO.csv",
                archivo, mode="wb")
}
stopifnot(tools::md5sum(archivo)[[1]] == "b3375764c88669302a3b27c4b6763dc5")
ena <- read.csv(archivo, na.strings=c("", " ", "NA"), strip.white=TRUE, encoding="UTF-8")



names(ena)[1] <- "ANIO"
