elegidos <- rbind(Inicial=base,Grid=grid,Aleatoria=azar)
print(elegidos)
final <- t(vapply(1:3,function(i)
  evaluar(desarrollo,prueba,elegidos[i,]),numeric(9)))
tabla <- data.frame(modelo=rownames(elegidos),elegidos,final)
guardar(tabla,"metricas")
print(tabla)
png("resultados/comparacion.png",width=1200,height=720,res=135)
par(mar=c(4,5,4,1))
barras <- barplot(100*tabla$balanceada,names.arg=tabla$modelo,ylim=c(0,100),
  col=c("#526277","#00796B","#2462AB"),border=NA,ylab="Exactitud balanceada (%)",
  main="Uso de residuos pecuarios como abono en Puno | ENA 2025")
text(barras,100*tabla$balanceada+5,sprintf("%.2f %%",100*tabla$balanceada))
invisible(dev.off())

