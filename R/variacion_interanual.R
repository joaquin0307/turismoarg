#' Variación interanual de viajeros por región
#'
#' Suma los viajeros hospedados de cada región en cada año y calcula la
#' variación respecto del año anterior.
#'
#' @param datos Un data frame con la estructura de [viajeros]. Tiene que tener
#'   las columnas `fecha`, `region` y `viajeros`.
#' @param como_porcentaje `TRUE` o `FALSE`. Si es `TRUE` (por defecto), la
#'   variación se expresa como porcentaje. Si es `FALSE`, como proporción.
#'
#' @return Un data frame con las columnas `region`, `anio`, `total` y
#'   `variacion`, ordenado por `region` y `anio`. El primer año de cada región
#'   tiene variación `NA` porque no hay año anterior. Los meses sin datos no se
#'   suman, por eso el total de 2020 es menor.
#'
#' @examples
#' variacion_interanual(viajeros)
#' variacion_interanual(viajeros, como_porcentaje = FALSE)
#'
#' @export
variacion_interanual <- function(datos, como_porcentaje = TRUE) {
  # Problema 1 (resuelto): validación de argumentos
  if (!is.data.frame(datos)) {
    cli::cli_abort(c(
      "{.arg datos} debe ser un data frame.",
      "x" = "Recibi\u00f3 un objeto de clase {.cls {class(datos)}}."
    ))
  }

  columnas <- c("fecha", "region", "viajeros")
  if (!all(columnas %in% names(datos))) {
    cli::cli_abort(c(
      "A {.arg datos} le faltan columnas.",
      "i" = "Tiene que tener las columnas {.field {columnas}}."
    ))
  }

  if (!is.logical(como_porcentaje) || length(como_porcentaje) != 1 ||
      is.na(como_porcentaje)) {
    cli::cli_abort("{.arg como_porcentaje} debe ser TRUE o FALSE.")
  }

  resultado <- datos |>
    dplyr::mutate(anio = lubridate::year(fecha)) |>
    dplyr::group_by(region, anio) |>
    # Problema 2 (resuelto): suma el total anual e ignora los meses sin datos
    dplyr::summarise(total = sum(viajeros, na.rm = TRUE), .groups = "drop") |>
    dplyr::group_by(region) |>
    # Problema 3 (resuelto): diferencia con el año anterior dividida por el
    # total del año anterior
    dplyr::mutate(
      variacion = (total - dplyr::lag(total)) / dplyr::lag(total)
    ) |>
    dplyr::ungroup()

  # Problema 4 (resuelto): porcentaje cuando se pide, y orden por region y anio
  if (como_porcentaje) {
    resultado <- resultado |>
      dplyr::mutate(variacion = variacion * 100)
  }

  resultado |>
    dplyr::arrange(region, anio)
}
