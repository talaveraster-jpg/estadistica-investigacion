# =========================================================
# ASIGNACIÓN 3 — INFERENCIAS SOBRE UNA POBLACIÓN
# Prueba t de Student para una muestra | alpha = 0.05
# Curso 2026

# =========================================================

# ---------------------------------------------------------
# CONFIGURACIÓN DE SALIDA GRÁFICA
# ---------------------------------------------------------
dir.create("figuras_asignacion3", showWarnings = FALSE)

# Función auxiliar para guardar figuras PNG en alta resolución
guardar_png <- function(nombre, expresion) {
  # Captura la expresión una sola vez para poder ejecutarla
  # tanto en el archivo PNG como en el dispositivo gráfico de RStudio.
  expr <- substitute(expresion)
  env <- parent.frame()

  # 1. Guardar figura en PNG de alta resolución
  png(
    filename = file.path("figuras_asignacion3", nombre),
    width = 2400,
    height = 1600,
    res = 300,
    type = "cairo-png"
  )

  par(
    mar = c(4.8, 5.0, 3.2, 1.2),
    mgp = c(2.8, 0.9, 0),
    las = 1,
    bty = "l",
    cex.axis = 1.05,
    cex.lab = 1.15,
    cex.main = 1.20
  )

  tryCatch(
    eval(expr, envir = env),
    finally = dev.off()
  )

  # 2. Mostrar la misma figura en el panel Plots de RStudio
  par(
    mar = c(4.8, 5.0, 3.2, 1.2),
    mgp = c(2.8, 0.9, 0),
    las = 1,
    bty = "l",
    cex.axis = 1.05,
    cex.lab = 1.15,
    cex.main = 1.20
  )

  eval(expr, envir = env)
}

# ---------------------------------------------------------
# EJERCICIO 3.1 — ÁRBOLES
# ---------------------------------------------------------

# Importación de datos desde el repositorio
url <- paste0(
  "https://raw.githubusercontent.com/mgtagle/",
  "Estadistica_Investigacion_2026/refs/heads/main/",
  "Datos/Crudos/cuadro1.csv"
)

cuadro1 <- read.csv(url, header = TRUE)
head(cuadro1)
str(cuadro1)

# Variable y valor de referencia
diametro <- cuadro1$Diametro
mu0 <- 16.5

# Estadística descriptiva
n <- length(diametro)
media <- mean(diametro)
desv <- sd(diametro)
error <- desv / sqrt(n)

n
media
desv
error

# Hipótesis
# H0: mu = 16.5 cm
# H1: mu != 16.5 cm

# Prueba t bilateral
resultado_arboles <- t.test(
  diametro,
  mu = mu0,
  alternative = "two.sided",
  conf.level = 0.95
)

resultado_arboles

# Diagnóstico de normalidad
shapiro.test(diametro)

# Estadístico de efecto descriptivo
d_arboles <- (media - mu0) / desv
d_arboles

# ---------------------------------------------------------
# FIGURAS 1–5 — ÁRBOLES
# ---------------------------------------------------------

# Figura 1. Distribución de diámetros y valores de referencia
guardar_png(
  "Figura_01_Arboles_Histograma.png",
  {
    h <- hist(
      diametro,
      breaks = 8,
      plot = FALSE
    )

    plot(
      h,
      col = "steelblue3",
      border = "gray25",
      main = "Árboles — distribución del diámetro",
      xlab = "Diámetro (cm)",
      ylab = "Frecuencia",
      ylim = c(0, max(h$counts) * 1.15)
    )

    # Curva normal ajustada, en escala de frecuencia
    dens_arboles <- density(diametro)
    escala_arboles <- length(diametro) * diff(h$breaks)[1]
    lines(
      dens_arboles$x,
      dens_arboles$y * escala_arboles,
      col = "darkorange3",
      lwd = 3
    )

    abline(v = mu0, col = "steelblue4", lty = 2, lwd = 3)
    abline(v = media, col = "steelblue4", lty = 1, lwd = 3)

    legend(
      "topright",
      legend = c(
        bquote(mu[0] == .(mu0) ~ "cm"),
        bquote(bar(x) == .(round(media, 3)) ~ "cm"),
        "Curva normal ajustada"
      ),
      lty = c(2, 1, 1),
      lwd = 3,
      col = c("steelblue4", "steelblue4", "darkorange3"),
      bty = "n"
    )
  }
)

# Figura 2. Diagrama de caja
guardar_png(
  "Figura_02_Arboles_Boxplot.png",
  {
    boxplot(
      diametro,
      horizontal = TRUE,
      col = "gray90",
      border = "gray30",
      main = "Árboles — diagrama de caja",
      xlab = "Diámetro (cm)",
      frame.plot = FALSE
    )

    abline(v = mu0, col = "steelblue4", lty = 2, lwd = 3)

    legend(
      "topright",
      legend = bquote(mu[0] == .(mu0) ~ "cm"),
      lty = 2,
      lwd = 3,
      col = "steelblue4",
      bty = "n"
    )
  }
)

# Figura 3. Gráfico Q-Q normal
guardar_png(
  "Figura_03_Arboles_QQ.png",
  {
    qqnorm(
      diametro,
      pch = 19,
      col = "blue3",
      cex = 0.85,
      main = "Árboles — gráfico Q-Q normal",
      xlab = "Theoretical quantiles",
      ylab = "Ordered Values"
    )
    qqline(
      diametro,
      col = "red3",
      lwd = 2.5
    )
  }
)

# Figura 4. Distribución t bilateral y estadístico observado
guardar_png(
  "Figura_04_Arboles_Distribucion_t.png",
  {
    gl_arboles <- resultado_arboles$parameter
    t_obs_arboles <- unname(resultado_arboles$statistic)
    t_crit_arboles <- qt(0.975, df = gl_arboles)

    x <- seq(-4, 4, length.out = 2000)
    y <- dt(x, df = gl_arboles)

    plot(
      x, y,
      type = "l",
      lwd = 3,
      col = "steelblue4",
      main = "Árboles — distribución t, prueba bilateral",
      xlab = "Valor de t",
      ylab = "Densidad",
      ylim = c(0, max(y) * 1.12)
    )

    # Regiones críticas
    x_left <- x[x <= -t_crit_arboles]
    y_left <- dt(x_left, df = gl_arboles)
    polygon(
      c(x_left, -t_crit_arboles),
      c(y_left, 0),
      col = "lightsteelblue2",
      border = NA
    )

    x_right <- x[x >= t_crit_arboles]
    y_right <- dt(x_right, df = gl_arboles)
    polygon(
      c(t_crit_arboles, x_right),
      c(0, y_right),
      col = "lightsteelblue2",
      border = NA
    )

    lines(x, y, lwd = 3, col = "steelblue4")

    abline(v = t_obs_arboles, col = "steelblue4", lty = 2, lwd = 3)
    abline(v = c(-t_crit_arboles, t_crit_arboles),
           col = "steelblue4", lty = 3, lwd = 2)

    legend(
      "topright",
      legend = bquote(t[observado] == .(round(t_obs_arboles, 3))),
      lty = 2,
      lwd = 3,
      col = "steelblue4",
      bty = "n"
    )
  }
)

# Figura 5. IC95% de la diferencia respecto de 16.5 cm
guardar_png(
  "Figura_05_Arboles_IC95_Diferencia.png",
  {
    diferencia_arboles <- media - mu0
    ic_arboles <- resultado_arboles$conf.int - mu0

    plot(
      NA,
      xlim = range(c(ic_arboles, 0)) + c(-0.12, 0.12),
      ylim = c(0.7, 1.3),
      yaxt = "n",
      ylab = "",
      xlab = "Diferencia de medias (unidad)",
      main = "Árboles — IC95% de la diferencia respecto de 16.5 cm"
    )

    axis(2, at = 1, labels = "", tick = FALSE)
    abline(v = 0, col = "steelblue4", lty = 2, lwd = 3)

    segments(
      ic_arboles[1], 1,
      ic_arboles[2], 1,
      col = "steelblue4",
      lwd = 5
    )

    points(
      diferencia_arboles, 1,
      pch = 19,
      cex = 1.4,
      col = "steelblue4"
    )

    points(
      c(ic_arboles[1], ic_arboles[2]), c(1, 1),
      pch = 16,
      cex = 1.0,
      col = "steelblue4"
    )

    legend(
      "topright",
      legend = "Diferencia nula",
      lty = 2,
      lwd = 3,
      col = "steelblue4",
      bty = "n"
    )
  }
)

# ---------------------------------------------------------
# EJERCICIO 3.2 — COSTALES
# ---------------------------------------------------------

# Ingreso de los 44 datos
costal <- c(
  87.7, 80.01, 77.28, 78.76, 81.52, 74.2, 80.71, 79.5,
  77.87, 81.94, 80.7, 82.32, 75.78, 80.19, 83.91, 79.4,
  77.52, 77.62, 81.4, 74.89, 82.95, 73.59, 77.92, 77.18,
  79.83, 81.23, 79.28, 78.44, 79.01, 80.47, 76.23, 78.89,
  77.14, 69.94, 78.54, 79.7, 82.45, 77.29, 75.52, 77.21,
  75.99, 81.94, 80.41, 77.7
)

mu0 <- 80

# Estadística descriptiva
n <- length(costal)
media <- mean(costal)
desv <- sd(costal)
error <- desv / sqrt(n)

n
media
desv
error

# Hipótesis
# H0: mu = 80 kg
# H1: mu < 80 kg

# Prueba t unilateral de cola izquierda
resultado_costales <- t.test(
  costal,
  mu = mu0,
  alternative = "less",
  conf.level = 0.95
)

resultado_costales

# Diagnóstico de normalidad
shapiro.test(costal)

# Estadístico de efecto descriptivo
d_costales <- (media - mu0) / desv
d_costales

# ---------------------------------------------------------
# FIGURAS 6–10 — COSTALES
# ---------------------------------------------------------

# Figura 6. Distribución del peso de los costales
guardar_png(
  "Figura_06_Costales_Histograma.png",
  {
    h <- hist(
      costal,
      breaks = 8,
      plot = FALSE
    )

    plot(
      h,
      col = "steelblue3",
      border = "gray25",
      main = "Costales — distribución del peso",
      xlab = "Peso neto (kg)",
      ylab = "Frecuencia",
      ylim = c(0, max(h$counts) * 1.15)
    )

    # Curva normal ajustada, en escala de frecuencia
    dens_costales <- density(costal)
    escala_costales <- length(costal) * diff(h$breaks)[1]
    lines(
      dens_costales$x,
      dens_costales$y * escala_costales,
      col = "darkorange3",
      lwd = 3
    )

    abline(v = mu0, col = "steelblue4", lty = 2, lwd = 3)
    abline(v = media, col = "steelblue4", lty = 1, lwd = 3)

    legend(
      "topright",
      legend = c(
        bquote(mu[0] == .(mu0) ~ "kg"),
        bquote(bar(x) == .(round(media, 3)) ~ "kg"),
        "Curva normal ajustada"
      ),
      lty = c(2, 1, 1),
      lwd = 3,
      col = c("steelblue4", "steelblue4", "darkorange3"),
      bty = "n"
    )
  }
)

# Figura 7. Diagrama de caja
guardar_png(
  "Figura_07_Costales_Boxplot.png",
  {
    boxplot(
      costal,
      horizontal = TRUE,
      col = "gray90",
      border = "gray30",
      main = "Costales — diagrama de caja",
      xlab = "Peso neto (kg)",
      frame.plot = FALSE
    )

    abline(v = mu0, col = "steelblue4", lty = 2, lwd = 3)

    legend(
      "topright",
      legend = bquote(mu[0] == .(mu0) ~ "kg"),
      lty = 2,
      lwd = 3,
      col = "steelblue4",
      bty = "n"
    )
  }
)

# Figura 8. Gráfico Q-Q normal
guardar_png(
  "Figura_08_Costales_QQ.png",
  {
    qqnorm(
      costal,
      pch = 19,
      col = "blue3",
      cex = 0.85,
      main = "Costales — gráfico Q-Q normal",
      xlab = "Theoretical quantiles",
      ylab = "Ordered Values"
    )
    qqline(
      costal,
      col = "red3",
      lwd = 2.5
    )
  }
)

# Figura 9. Distribución t unilateral de cola izquierda
guardar_png(
  "Figura_09_Costales_Distribucion_t.png",
  {
    gl_costales <- resultado_costales$parameter
    t_obs_costales <- unname(resultado_costales$statistic)
    t_crit_costales <- qt(0.05, df = gl_costales)

    x <- seq(-4, 4, length.out = 2000)
    y <- dt(x, df = gl_costales)

    plot(
      x, y,
      type = "l",
      lwd = 3,
      col = "steelblue4",
      main = "Costales — distribución t, prueba unilateral",
      xlab = "Valor de t",
      ylab = "Densidad",
      ylim = c(0, max(y) * 1.12)
    )

    # Región crítica de cola izquierda
    x_left <- x[x <= t_crit_costales]
    y_left <- dt(x_left, df = gl_costales)

    polygon(
      c(x_left, t_crit_costales),
      c(y_left, 0),
      col = "lightsteelblue2",
      border = NA
    )

    lines(x, y, lwd = 3, col = "steelblue4")

    abline(v = t_obs_costales, col = "steelblue4", lty = 2, lwd = 3)
    abline(v = t_crit_costales, col = "steelblue4", lty = 3, lwd = 2)

    legend(
      "topright",
      legend = bquote(t[observado] == .(round(t_obs_costales, 3))),
      lty = 2,
      lwd = 3,
      col = "steelblue4",
      bty = "n"
    )
  }
)

# Figura 10. Límite superior unilateral del 95 %
#
# Importante: el reporte muestra el límite superior de la MEDIA
# (79.6852 kg). Para mantener una escala estadísticamente coherente
# con el eje de diferencia, se transforma a:
# 79.6852 - 80 = -0.3148 kg.
guardar_png(
  "Figura_10_Costales_Limite_Superior.png",
  {
    diferencia_costales <- media - mu0
    limite_superior_diferencia <- resultado_costales$conf.int[2] - mu0

    xlim_fig10 <- range(
      c(diferencia_costales, limite_superior_diferencia, 0)
    )
    margen <- diff(xlim_fig10) * 0.18

    plot(
      NA,
      xlim = xlim_fig10 + c(-margen, margen),
      ylim = c(0.7, 1.3),
      yaxt = "n",
      ylab = "",
      xlab = "Diferencia de medias: x̄ − 80 kg",
      main = "Costales — límite superior unilateral del 95 %"
    )

    axis(2, at = 1, labels = "", tick = FALSE)
    abline(v = 0, col = "steelblue4", lty = 2, lwd = 3)

    segments(
      diferencia_costales, 1,
      limite_superior_diferencia, 1,
      col = "steelblue4",
      lwd = 5
    )

    points(
      diferencia_costales, 1,
      pch = 19,
      cex = 1.4,
      col = "steelblue4"
    )

    points(
      limite_superior_diferencia, 1,
      pch = 19,
      cex = 1.2,
      col = "darkorange2"
    )

    legend(
      "topright",
      legend = "Diferencia nula (0 kg)",
      lty = 2,
      lwd = 3,
      col = "steelblue4",
      bty = "n"
    )
  }
)

# ---------------------------------------------------------
# RESULTADOS NUMÉRICOS ESPERADOS
# ---------------------------------------------------------
# Árboles: n=50; media=15.7940; sd=3.2270;
# t=-1.546994; gl=49; p=0.128300;
# IC95%=[14.8769,16.7111].
#
# Costales: n=44; media=78.9107; sd=3.0560;
# t=-2.364419; gl=43; p=0.011322;
# límite superior unilateral 95%=79.6852 kg.
#
# Regla de decisión con alpha=0.05:
# p >= 0.05 -> no rechazar H0
# p < 0.05  -> rechazar H0
#
# Archivos generados:
# figuras_asignacion3/Figura_01_Arboles_Histograma.png
# figuras_asignacion3/Figura_02_Arboles_Boxplot.png
# figuras_asignacion3/Figura_03_Arboles_QQ.png
# figuras_asignacion3/Figura_04_Arboles_Distribucion_t.png
# figuras_asignacion3/Figura_05_Arboles_IC95_Diferencia.png
# figuras_asignacion3/Figura_06_Costales_Histograma.png
# figuras_asignacion3/Figura_07_Costales_Boxplot.png
# figuras_asignacion3/Figura_08_Costales_QQ.png
# figuras_asignacion3/Figura_09_Costales_Distribucion_t.png
# figuras_asignacion3/Figura_10_Costales_Limite_Superior.png
# =========================================================
