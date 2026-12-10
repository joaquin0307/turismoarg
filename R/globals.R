# Columnas que se usan dentro de dplyr. Se declaran para evitar la nota
# "no visible binding for global variable" de R CMD check.
utils::globalVariables(c(
  "fecha", "region", "viajeros", "anio", "total", "variacion",
  "establecimientos", "plazas", "tasa_ocupacion"
))
