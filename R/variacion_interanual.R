#' Variacion interanual
#'
#' Calcula la variacion.
#'
#' @param datos datos
#'
#' @export
variacion_interanual <- function(datos, como_porcentaje = TRUE) {
  # Problema 1: no hay validación de argumentos (datos debe ser un data
  # frame con las columnas fecha, region y viajeros; como_porcentaje debe
  # ser TRUE o FALSE)

  resultado <- datos |>
    dplyr::mutate(anio = lubridate::year(fecha)) |>
    dplyr::group_by(region, anio) |>
    # Problema 2: calcula el promedio mensual en lugar del total anual de
    # viajeros, y no tiene en cuenta los meses sin datos
    dplyr::summarise(total = mean(viajeros), .groups = "drop") |>
    dplyr::group_by(region) |>
    # Problema 3: la variación está mal calculada, debería ser la diferencia
    # con el año anterior dividida por el total del año anterior
    dplyr::mutate(variacion = total - dplyr::lag(total)) |>
    dplyr::ungroup()

  # Problema 4: no expresa la variación como porcentaje cuando
  # como_porcentaje es TRUE, y no ordena el resultado por region y anio
  resultado
}
