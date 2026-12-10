#' Ranking de regiones por oferta hotelera
#'
#' Ordena las regiones según la cantidad de establecimientos, de plazas o la
#' tasa de ocupación de un año, y devuelve las primeras `n`.
#'
#' @param datos Un data frame con la estructura de [establecimientos].
#' @param anio_elegido Año a analizar. Tiene que estar en los datos. Por
#'   defecto 2025.
#' @param variable Variable para ordenar: `"establecimientos"`, `"plazas"`
#'   (por defecto) o `"tasa_ocupacion"`.
#' @param n Cantidad de regiones a devolver, entre 1 y 7. Por defecto 3.
#'
#' @return Un data frame con las `n` regiones con mayor valor de `variable`
#'   en `anio_elegido`, ordenado de mayor a menor.
#'
#' @examples
#' ranking_regiones(establecimientos)
#' ranking_regiones(establecimientos, anio_elegido = 2019,
#'                  variable = "tasa_ocupacion", n = 5)
#'
#' @export
ranking_regiones <- function(datos, anio_elegido = 2025, variable = "plazas", n = 3) {

  if (!is.data.frame(datos)) {
    cli::cli_abort(c(
      "{.arg datos} debe ser un data frame.",
      "x" = "Recibi\u00f3 un objeto de clase {.cls {class(datos)}}."
    ))
  }

  if (!anio_elegido %in% datos$anio) {
    cli::cli_abort(c(
      "{.arg anio_elegido} no est\u00e1 en los datos.",
      "x" = "Recibi\u00f3 {.val {anio_elegido}}."
    ))
  }

  if (length(variable) != 1 ||
      !variable %in% c("establecimientos", "plazas", "tasa_ocupacion")) {
    cli::cli_abort(c(
      "{.arg variable} debe ser {.val establecimientos}, {.val plazas} o {.val tasa_ocupacion}.",
      "x" = "Recibi\u00f3 {.val {variable}}."
    ))
  }

  if (!is.numeric(n) || length(n) != 1 || n < 1 || n > 7) {
    cli::cli_abort(c(
      "{.arg n} debe ser un n\u00famero entre 1 y 7.",
      "x" = "Recibi\u00f3 {.val {n}}."
    ))
  }

  resultado <- datos |>
    dplyr::filter(anio == anio_elegido)

  if (variable == "establecimientos") {
    resultado <- resultado |>
      dplyr::arrange(dplyr::desc(establecimientos))
  } else if (variable == "plazas") {
    resultado <- resultado |>
      dplyr::arrange(dplyr::desc(plazas))
  } else {
    resultado <- resultado |>
      dplyr::arrange(dplyr::desc(tasa_ocupacion))
  }

  resultado |>
    dplyr::slice_head(n = n)
}
