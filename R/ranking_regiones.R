ranking_regiones <- function(datos, anio_elegido = 2025, variable = "plazas", n = 3) {

  if (!is.data.frame(datos)) {
    stop("'datos' debe ser un data.frame.")
  }

  if (!anio_elegido %in% datos$anio) {
    stop("'anio_elegido' no esta en los datos.")
  }

  if (!variable %in% c("establecimientos", "plazas", "tasa_ocupacion")) {
    stop("'variable' debe ser 'establecimientos', 'plazas' o 'tasa_ocupacion'.")
  }

  if (!is.numeric(n) || length(n) != 1 || n < 1 || n > 7) {
    stop("'n' debe ser un numero entre 1 y 7.")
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
