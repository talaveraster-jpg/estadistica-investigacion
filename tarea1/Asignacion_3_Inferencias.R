# =========================================================
# ASIGNACIÓN 3 — INFERENCIAS SOBRE UNA POBLACIÓN
# Prueba t de Student para una muestra | alpha = 0.05
# Curso 2026
# =========================================================

# ---------------------------------------------------------
# EJERCICIO 3.1 — ÁRBOLES
# ---------------------------------------------------------

# Importación de datos desde el repositorio del profesor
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

# Gráficas
hist(
  diametro,
  breaks = 8,
  main = "Árboles: distribución del diámetro",
  xlab = "Diámetro (cm)",
  ylab = "Frecuencia"
)
abline(v = mu0, lty = 2, lwd = 2)
abline(v = media, lwd = 2)

boxplot(
  diametro,
  horizontal = TRUE,
  main = "Árboles: diagrama de caja",
  xlab = "Diámetro (cm)"
)
abline(v = mu0, lty = 2, lwd = 2)

qqnorm(diametro, main = "Árboles: gráfico Q-Q")
qqline(diametro)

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

# Gráficas
hist(
  costal,
  breaks = 8,
  main = "Costales: distribución del peso",
  xlab = "Peso neto (kg)",
  ylab = "Frecuencia"
)
abline(v = mu0, lty = 2, lwd = 2)
abline(v = media, lwd = 2)

boxplot(
  costal,
  horizontal = TRUE,
  main = "Costales: diagrama de caja",
  xlab = "Peso neto (kg)"
)
abline(v = mu0, lty = 2, lwd = 2)

qqnorm(costal, main = "Costales: gráfico Q-Q")
qqline(costal)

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
# =========================================================
