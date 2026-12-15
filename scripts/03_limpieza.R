# Unidades de Puno con encuesta completa y codigo de productor pequeno o mediano
puno <- subset(ena, CCDD==21 & RESFIN==1 & CODIGO==1)
variables <- c("CCPP",paste0("P601_",1:5),"P603","P604","P602_4")
limpia <- puno[complete.cases(puno[,variables]) & puno$P602_4 %in% 0:1,
               c("ANIO",variables)]
dir.create("datos/procesados",showWarnings=FALSE)
write.csv(limpia,"datos/procesados/ENA_Puno_limpia.csv",row.names=FALSE)
print(c(puno=sum(ena$CCDD==21,na.rm=TRUE), elegibles=nrow(puno), final=nrow(limpia)))
print(table(limpia$ANIO,limpia$P602_4))

