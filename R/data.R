#' Viajeros hospedados por región y mes
#'
#' Cantidad mensual de viajeros hospedados en establecimientos hoteleros de
#' cada región turística de Argentina, entre enero de 2019 y diciembre de
#' 2025. Los meses de abril a septiembre de 2020 no tienen datos (cierre de
#' la actividad turística por la pandemia) y figuran como `NA`.
#'
#' @format Un data frame con 588 filas y 3 columnas:
#' \describe{
#'   \item{fecha}{Primer día del mes.}
#'   \item{region}{Región turística.}
#'   \item{viajeros}{Cantidad de viajeros hospedados en el mes.}
#' }
#' @source Datos simulados para practicar, con la estructura de los datos de
#'   turismo de Datos Argentina (<https://datos.gob.ar/>). El procesamiento
#'   está en `data_raw/proceso_datos.R`.
#'
#' @examples
#' head(viajeros)
"viajeros"

#' Oferta hotelera por región y año
#'
#' Cantidad de establecimientos hoteleros, plazas disponibles y tasa de
#' ocupación de cada región turística de Argentina, entre 2019 y 2025.
#'
#' @format Un data frame con 49 filas y 5 columnas:
#' \describe{
#'   \item{region}{Región turística.}
#'   \item{anio}{Año.}
#'   \item{establecimientos}{Cantidad de establecimientos hoteleros.}
#'   \item{plazas}{Cantidad de plazas disponibles.}
#'   \item{tasa_ocupacion}{Tasa de ocupación, en porcentaje.}
#' }
#' @source Datos simulados para practicar, con la estructura de los datos de
#'   turismo de Datos Argentina (<https://datos.gob.ar/>). El procesamiento
#'   está en `data_raw/proceso_datos.R`.
#'
#' @examples
#' head(establecimientos)
"establecimientos"
