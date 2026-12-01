##Examen final Estadística en la investigación
##Aplicaciones en ciencias forestales · Posgrado
##Dr. Marco Aurelio González Tagle · 26 de octubre de 2026

##1. Presentación e instrucciones

##Contenido: 
##10 preguntas de opción múltiple con cuatro opciones, dos ejercicios para completar funciones en R y un ejercicio estadístico integrador.

##Alcance: correlación de Pearson, regresión lineal simple, prueba t para dos muestras independientes y ANOVA de un factor para tres muestras independientes. Los procedimientos inferenciales son paramétricos.
##Seleccione una sola respuesta por pregunta. En las preguntas inferenciales utilice α = 0.05 y pruebas bilaterales, salvo indicación distinta. Justifique las decisiones mediante el diseño, los supuestos y los resultados.
##Todos los ejemplos y datos son simulados. Representan un problema aplicable a las ciencias forestales, pero no corresponden a un experimento documentado ni sustentan una recomendación de manejo.

##2. Preguntas de opción múltiple
##2.1. Pregunta 
##1. Selección del análisis
##Un investigador desea evaluar si existe una asociación lineal entre el diámetro y la altura. Cada par de mediciones corresponde a un árbol seleccionado en una parcela independiente. ¿Qué análisis responde directamente a la pregunta?
##A. Prueba t para muestras independientes. B. Correlación de Pearson. C. ANOVA de un factor. D. Comparación de las medias de diámetro y altura.
##Respuesta: B. Correlación de Pearson.

##2.2. Pregunta 2. Interpretación de una correlación

##Se obtiene r = −0.78 entre densidad del rodal e incremento diamétrico individual. ¿Cuál es la interpretación adecuada?
##A. La densidad causa una reducción del crecimiento de 78 %.  
##B. El incremento disminuye exactamente 0.78 cm por cada árbol adicional.
##C. Existe una asociación lineal negativa: densidades mayores tienden a acompañarse de incrementos menores. 
##D. No existe asociación porque el coeficiente es negativo.
##Respuesta: C. Existe una asociación lineal negativa; no demuestra causalidad ni un cambio unitario.


##2.3. Pregunta 3. Hipótesis de la correlación
##¿Cuál es la hipótesis nula de una prueba bilateral de correlación de Pearson?
## A. H₀: ρ = 0. B. H₀: r = 1. C. H₀: μX = μY. D. H₀: β₀ = 0.
##Respuesta: A. H₀: ρ = 0.
  
##2.4. Pregunta 4. Interpretación de la pendiente
  ##Se ajustó el modelo: Altura estimada = 2.5 + 0.45 DAP. La altura está en metros y el DAP en centímetros. ##¿Qué significa la pendiente?
  ##A. Todos los árboles tienen una altura de 0.45 m. 
  ##B. El DAP explica el 45 % de la variación de la altura. 
  ##C. Cada metro adicional de altura produce 0.45 cm de DAP. 
  ##D. Por cada centímetro adicional de DAP, la altura media estimada aumenta 0.45 m.
  ##Respuesta: 
  ##D. Por cada centímetro adicional de DAP, la altura media estimada aumenta 0.45 m.
 
 ##2.5. Pregunta 5. Coeficiente de determinación
  ##Una regresión lineal simple con intercepto presenta R² = 0.64. ¿Qué significa?
  ##A. La correlación necesariamente es r = 0.64. 
  ##B. El modelo explica el 64 % de la variabilidad observada de la respuesta en la muestra. 
  ##C. El predictor provoca un incremento de 64 % en la respuesta. 
  ##D. El modelo predice correctamente el 64 % de las parcelas.
  ##Respuesta: B. El modelo explica el 64 % de la variabilidad observada de la respuesta en la muestra.
  
##2.6. Pregunta 6. Evaluación de una regresión
  ##El gráfico de residuos frente a valores ajustados muestra una curvatura marcada. 
  ##¿Qué debería concluirse?
  ##A. El patrón sugiere que la relación lineal puede ser inadecuada. 
  ##B. El modelo es adecuado porque los residuos tienen un patrón claro. 
  ##La curvatura demuestra que los errores son normales. 
  ##D. El patrón puede ignorarse si R² es alto.
  ##Respuesta: A. La curvatura sugiere que la relación lineal puede ser inadecuada.
  
##2.7. Pregunta 7. Comparación de dos muestras
  ##Se compara la altura media de plántulas de dos tratamientos. Cada plántula constituye una unidad experimental independiente y recibió un tratamiento asignado aleatoriamente. Se consideran razonables la normalidad de los errores y la igualdad de varianzas. ¿Qué procedimiento corresponde?
  ##A. Correlación de Pearson entre el código del tratamiento y la altura. B. Prueba t pareada. C. Prueba t de Student para dos muestras independientes con varianza combinada. D. Regresión de la altura sobre el número de identificación de la plántula.
  ##Respuesta: C. Prueba t de Student para dos muestras independientes con varianza combinada.
  
##2.8. Pregunta 8. Decisión en una prueba t
  ##Una prueba bilateral para comparar dos medias produce p = 0.12. ¿Cuál es la conclusión adecuada con α = 0.05?
  ##A. Se demuestra que las medias poblacionales son iguales. B. Existe una probabilidad de 12 % de que la hipótesis nula sea verdadera. C. Debe rechazarse la hipótesis nula porque p > 0.05. D. No se rechaza la hipótesis nula; la evidencia es insuficiente para afirmar una diferencia.
  ##Respuesta: D. No se rechaza H₀; la evidencia es insuficiente para afirmar una diferencia.
 
 ##2.9. Pregunta 9. Hipótesis del ANOVA
  ##Se compara el incremento medio entre parcelas testigo, con aclareo ligero y con aclareo moderado. ¿Cuál es la hipótesis nula del ANOVA?
  ##A. Las tres medias poblacionales son diferentes entre sí. B. μT = μL = μM. C. Las tres varianzas poblacionales son iguales. D. La correlación entre tratamientos es cero.
  ##Respuesta: B. μT = μL = μM.
  
##2.10. Pregunta 10. Interpretación del ANOVA
  ##Un ANOVA para tres tratamientos produce p = 0.003. ¿Qué conclusión permite la prueba global?
  ##A. Existe evidencia de que al menos una media poblacional difiere de otra. B. Los tres tratamientos difieren necesariamente entre sí. C. El tratamiento con mayor media observada es significativamente superior a los otros dos. D. El tratamiento explica el 99.7 % de la variabilidad.
  ##Respuesta: A. Existe evidencia de que al menos una media poblacional difiere; la prueba global no indica cuáles.
  
##3. Completar funciones en R
  ##Los objetos datos y dos grupos se construyen en el ejercicio integrador. Los siguientes fragmentos son plantillas incompletas y no se ejecutan al compilar.
  
##3.1. Ejercicio 11. Comparación de dos muestras independientes
  ##Complete el nombre de la función y sus argumentos para aplicar una prueba t bilateral de Student con igualdad de varianzas. Plantee las hipótesis y explique cómo interpretaría el resultado.
##resultado_t <- t.test(
##Incremento ~ Tratamiento,
##data = dos_grupos,
##alternative = "two.sided",
## var.equal = TRUE
## )
  
  ##Hipótesis: H₀: μ₁ = μ₂; H₁: μ₁ ≠ μ₂. Se compara el valor p con α = 0.05. Si p < 0.05, se rechaza H₀; si p ≥ 0.05, no se rechaza H₀.
  
##3.2. Ejercicio 12. Comparación de tres muestras independientes
  ##Complete el código para comparar el incremento medio de los tres tratamientos mediante ANOVA. Identifique respuesta y factor, y explique el alcance de una prueba global significativa.
##modelo_anova <- aov(
##Incremento ~ Tratamiento,
##data = datos
## )
##summary(modelo_anova)
  
  ##Respuesta: la variable respuesta es Incremento y el factor es Tratamiento. H₀: μT = μL = μM. H₁: no todas las medias poblacionales son iguales. Una prueba global significativa indica que al menos una media difiere; no identifica cuáles.
  
##4. Ejercicio 13. Caso forestal integrador
  
##4.1. Planteamiento y diseño
  ##Se desea estudiar si la intensidad del aclareo se relaciona con diferencias en el incremento del área basal de un bosque de pino. Para el caso hipotético se seleccionaron 30 parcelas de condiciones iniciales comparables, y se asignaron aleatoriamente diez a cada tratamiento: testigo, ligero y moderado.
  ##Se registró el área basal antes de la intervención y el incremento anual posterior, calculado respecto del área basal remanente inmediatamente después de la intervención.
  ##La parcela es la unidad experimental. Cada fila es una parcela distinta e independiente. Los identificadores no representan pares o bloques. Los árboles de una misma parcela no se contabilizan como réplicas independientes del tratamiento.
  ##Variable	Descripción	Unidad
  ##Parcela	Identificación de la unidad experimental	Sin unidad
  ##Tratamiento	Intensidad de aclareo	Categoría
  ##Area_basal_inicial	Área basal antes del tratamiento	m² ha⁻¹
  ##Incremento	Incremento anual del área basal	m² ha⁻¹ año⁻¹
  
  ##4.2. Construcción de los datos
  ##Ejecute el código.
  datos <-data.frame(
    Parcela= sprintf("P%02d",1:30),
    Tratamiento= factor(
      rep(c("Testigo", "Ligero", "Moderado"), each= 10),
      levels= c("Testigo","Ligero", "Moderado")
    ),
    Area_basal_inicial= c(
      32,26,39,29, 43, 35, 28, 41, 34, 37,
      31,42,27,38, 33, 45, 29, 40, 36, 44,
      30,37,46,28, 41, 34, 43, 32, 39, 35
    ),
    Incremento= c(
      1.32, 1.16,1.61,1.42, 1.59,
      1.27, 1.35,1.54,1.43, 1.62,
      1.48, 1.72,1.39,1.82, 1.61,
      1.53, 1.88,1.67,1.59, 1.76,
      1.57, 1.93,1.81,2.08, 1.69,
      1.84, 2.16,1.73,1.98, 1.88
    )
  )
  testigo<-subset(datos,Tratamiento== "Testigo")
  dos_grupos<-droplevels(
    subset(datos,Tratamiento %in% c("Testigo","Moderado"))
  )
  4
  str(datos)
  
  ##Resultado de str(datos): 30 observaciones y 4 variables. Tratamiento es un factor de tres niveles; las variables Area_basal_inicial e Incremento son numéricas.
  ##Resultado de table(datos$Tratamiento): Testigo = 10; Ligero = 10; Moderado = 10.
  
  ##4.3. Actividad A. Estadística descriptiva
  ##Calcule por tratamiento: tamaño de muestra, media, mediana, desviación estándar, varianza, mínimo, máximo y coeficiente de variación del incremento. Puede emplear mean, median, sd, var, min y max.
  ##Indique qué tratamiento presenta mayor media, mayor dispersión absoluta y mayor dispersión relativa. ##Explique por qué la descripción no demuestra diferencias entre medias poblacionales.
  estadisticas <- do.call(rbind, lapply(
    split(datos$Incremento, datos$Tratamiento),
    function(x) c(
      n = length(x),
      Media = mean(x),
      Mediana = median(x),
      Desviacion = sd(x),
      Varianza = var(x),
      Minimo = min(x),
      Maximo = max(x),
      CV = sd(x) / mean(x) * 100
    )
  ))
  print(estadisticas)
  
  
  ##Estadisticas
  ##Tratamiento	n	Media	Mediana	Desviación	Varianza	Mínimo	Máximo	CV
  ##Testigo	10	1.4310	1.4250	0.1575	0.02481	1.1600	1.6200	11.0071
  ##Ligero	10	1.6450	1.6400	0.1546	0.02389	1.3900	1.8800	9.3969
  ##Moderado	10	1.8670	1.8600	0.1796	0.03227	1.5700	2.1600	9.6214
  
  ##Respuesta: Moderado presenta la mayor media observada y la mayor dispersión absoluta (desviación estándar). Testigo presenta la mayor dispersión relativa (CV). La descripción de la muestra no demuestra diferencias entre medias poblacionales.
 
   ##4.4. Actividad B. Representación gráfica
  ##Elabore dos figuras: (1) cajas y puntos individuales por tratamiento; describa medianas, dispersión, superposición y posibles valores extremos. (2) Dispersión en el testigo, con recta ajustada; área basal inicial en el eje horizontal e incremento en el vertical; describa dirección, forma y dispersión alrededor de la recta.
  ##Figura 1. Diagrama de cajas y puntos individuales por tratamiento. 
  # Guardar la configuración gráfica
  op <- par(no.readonly = TRUE)
  
  # Márgenes: inferior, izquierdo, superior y derecho
  par(mar = c(5, 7, 3, 2))
  
  boxplot(
    Incremento ~ Tratamiento,
    data = datos,
    col = c("#D9D9D9", "#A6CEE3", "#B2DF8A"),
    xlab = "Tratamiento",
    ylab = expression(
      "Incremento de área basal (" *
        plain(m)^2 ~ plain(ha)^{-1} ~ "año"^{-1} * ")"
    ),
    outline = FALSE
  )
  
  set.seed(123)
  
  stripchart(
    Incremento ~ Tratamiento,
    data = datos,
    vertical = TRUE,
    method = "jitter",
    jitter = 0.10,
    pch = 16,
    col = "#333333",
    add = TRUE
  )
  
  # Restaurar configuración gráfica
  par(op)
  
  
  ##Interpretación: las medianas aumentan desde Testigo hacia Moderado. La dispersión absoluta es mayor en Moderado y la variabilidad relativa es mayor en Testigo. Existe superposición entre tratamientos adyacentes. ##La gráfica describe los datos y no constituye por sí sola una prueba inferencial.
  ##Figura 2. Dispersión de área basal inicial e incremento en el Testigo, con recta ajustada.
  modelo_reg <- lm(
    Incremento ~ Area_basal_inicial,
    data = testigo
  )
  
  plot(
    testigo$Area_basal_inicial, testigo$Incremento,
    pch = 16,
    xlab = "Área basal inicial (m² ha⁻¹)",
    ylab = "Incremento de área basal (m² ha⁻¹ año⁻¹)"
  )
  abline(modelo_reg, lwd = 2)
  
  ##Interpretación: la dirección es positiva y la forma es aproximadamente lineal. Los puntos presentan dispersión alrededor de la recta; a medida que aumenta el área basal inicial, tiende a aumentar el incremento.
  
  ##4.5. Actividad C. Correlación de Pearson
  
  ##Utilice solamente el Testigo. Plantee H₀: ρ = 0 frente a H₁: ρ ≠ 0. Calcule r, intervalo de confianza y p. ##Interprete dirección e intensidad y explique por qué la asociación no demuestra causalidad. 
  
  ##El uso del testigo permite estudiar la relación dentro de una condición de manejo.
  ##Hipótesis: H₀: ρ = 0; H₁: ρ ≠ 0.
  resultado_cor <- cor.test(
    testigo$Area_basal_inicial,
    testigo$Incremento,
    method = "pearson",
    alternative = "two.sided"
  )
  resultado_cor
  
  ##Resultados: r = 0.7953; t = 3.7103; grados de libertad = 8; p = 0.005954; intervalo de confianza del 95 % aproximadamente 0.3318 a 0.9495.
  ##Interpretación: la asociación lineal es positiva y fuerte. Como p < 0.05, se rechaza H₀. En el Testigo, valores mayores de área basal inicial tienden a asociarse con mayor incremento. La correlación no demuestra causalidad.
  
  ##4.6. Actividad D. Regresión lineal simple
  ##Ajuste en el Testigo. Identifique respuesta y predictor. Escriba la ecuación estimada, interprete pendiente y R², y estime el incremento medio para un área basal inicial de 36 m² ha⁻¹. Explique por qué interpretar el intercepto como condición observada sería inadecuado y por qué debe evitarse extrapolar sin justificación.
  modelo_reg <- lm(
    Incremento ~ Area_basal_inicial,
    data = testigo
  )
  summary(modelo_reg)
  
  confint(modelo_reg)
  
  predict(
    modelo_reg,
    newdata = data.frame(Area_basal_inicial = 36),
    interval = "confidence",
    level = 0.95
  )
  
  ##Ecuación estimada: Incremento = 0.6750 + 0.0219767 × Area_basal_inicial.
  ##Pendiente: por cada unidad adicional de área basal inicial, el incremento medio estimado aumenta aproximadamente 0.02198 unidades, dentro del rango observado. R² ≈ 0.6325; aproximadamente 63.25 % de la variabilidad muestral del incremento se explica por el modelo lineal.
  ##Estimación para 36 m² ha⁻¹: aproximadamente 1.4662 m² ha⁻¹ año⁻¹. El intercepto corresponde a área basal igual a cero, fuera del rango observado, por lo que no debe interpretarse como condición forestal observada. Evite extrapolar sin justificación.
  
  ##4.7. Actividad E. Comparación de dos muestras
  ##Aplique una prueba t bilateral con varianza combinada para Testigo frente a Moderado. Esta comparación se considera especificada antes de examinar los datos y se presenta con fines didácticos junto al ANOVA.
  ##H₀: μT = μM; H₁: μT ≠ μM. La diferencia se reporta como Testigo − Moderado.
  resultado_t <- t.test(
    Incremento ~ Tratamiento,
    data = dos_grupos,
    alternative = "two.sided",
    var.equal = TRUE
  )
  resultado_t
  
  ##Resultados: media Testigo = 1.431; media Moderado = 1.867; diferencia Testigo − Moderado = −0.436; t = −5.7710; gl = 18; p = 1.8073 × 10⁻⁵; IC 95 % de la diferencia = −0.5947 a −0.2773.
  ##Decisión: p < 0.05, por lo que se rechaza H₀. Existe evidencia de diferencia entre las medias de los dos tratamientos comparados.
  
  ##4.8. Actividad F. Comparación de tres muestras
  ##Aplique ANOVA de un factor: H₀: μT = μL = μM; H₁: no todas las medias poblacionales son iguales.
  modelo_anova <- aov(
    Incremento ~ Tratamiento,
    data = datos
  )
  summary(modelo_anova)
  
  ##Resultados: F = 17.6095; grados de libertad del tratamiento = 2; grados de libertad residuales = 27; p ≈ 1.2748 × 10⁻⁵.
  ##Decisión: se rechaza H₀. Existe evidencia de que al menos una media poblacional difiere. La prueba global no identifica qué medias difieren. No se incorporan comparaciones adicionales.
  
  ##4.9. Actividad G. Evaluación de supuestos y entrega
  ##Considere independencia de unidades, normalidad aproximada de errores y homogeneidad de varianzas para la prueba t combinada y el ANOVA. En regresión, examine linealidad, independencia, varianza constante y normalidad de errores para la inferencia clásica exacta. La inferencia clásica de Pearson se fundamenta en pares independientes y, para su justificación exacta habitual, normalidad bivariada.
  ##Examine residuos frente a ajustados y gráficos Q–Q. La independencia debe sustentarse en el diseño. En ANOVA, los tres agrupamientos de valores ajustados corresponden a las medias de los grupos y no constituyen por sí mismos una violación.
  # Diagnósticos de regresión
  par(mfrow = c(2, 2), mar = c(4.5, 4.5, 3, 1))
  plot(fitted(modelo_reg), resid(modelo_reg), pch = 16,
       xlab = "Valores ajustados", ylab = "Residuos",
       main = "Regresión: residuos vs ajustados")
  abline(h = 0, lty = 2, col = "red")
  qqnorm(resid(modelo_reg), pch = 16, main = "Regresión: Q-Q de residuos")
  qqline(resid(modelo_reg), col = "red")
  
  # Diagnósticos de ANOVA
  par(mfrow = c(2, 2), mar = c(4.5, 4.5, 3, 1))
  plot(fitted(modelo_anova), resid(modelo_anova), pch = 16,
       xlab = "Valores ajustados", ylab = "Residuos",
       main = "ANOVA: residuos vs ajustados")
  abline(h = 0, lty = 2, col = "red")
  qqnorm(resid(modelo_anova), pch = 16, main = "ANOVA: Q-Q de residuos")
  qqline(resid(modelo_anova), col = "red")
  
  
  