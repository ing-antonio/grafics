# script.R

# Cargar las librerías necesarias
# Si no las tienes instaladas, descomenta y ejecuta las siguientes líneas:
# install.packages("here")
# install.packages("readr")
# install.packages("dplyr")
# install.packages("plotly")

library(here)
library(readr)
library(dplyr)
library(plotly)

# -----------------
# 1. Cargar y leer los datos
# -----------------
# Usamos here() para construir la ruta al archivo de datos de forma independiente del directorio de trabajo.
# Esto asegura que el script funcione correctamente sin importar dónde esté.
ruta_datos <- here("datos", "carpetas_procesadas_por_sector_con_variacion_y_eficiencia.csv")
datos <- read_csv(ruta_datos)

datos <- datos %>% 
  mutate(tooltip = paste(
    "Sector: ",nombre_sec, "<br>",
    "Variación Porcentual: ",variacion_porcentual, "<br>",
    "Eficiencia: ",eficiencia, "<br>"
  ))

colors <- colorRampPalette(c("green", "yellow", "red"))(3)

# -----------------
# 2. Generar el diagrama de dispersión interactivo con plotly
# -----------------
# Se crea un objeto plotly.
# x = total_delitos_segunda
# y = total_delitos_primera
# Se agrega la capa de puntos.
# Se personalizan los tooltips para mostrar la información deseada.
# La función `paste()` se usa para dar formato al texto que aparecerá en el tooltip.
p <- datos %>%
  plot_ly(
    x = ~total_delitos_primera,
    y = ~total_delitos_segunda,
    type = 'scatter',
    mode = 'markers',
    marker = list(size = 15, color = ~variacion_porcentual, opacity = 0.8),
    hovertext = ~tooltip
  ) %>%
  layout(
    title = "Diagrama de Dispersión de Carpetas Procesadas por Sector",
    xaxis = list(title = "Total de Delitos (Segundo Periodo)"),
    yaxis = list(title = "Total de Delitos (Primer Periodo)")
  )

# -----------------
# 3. Guardar el gráfico como un archivo HTML independiente
# -----------------
# Se construye la ruta de salida usando here() y se guarda el gráfico.
ruta_salida_html <- here("salidas", "diagrama_dispersion.html")
htmlwidgets::saveWidget(p, file = ruta_salida_html)

cat("Gráfico guardado en:", ruta_salida_html, "\n")

