# Proceso de datos -------------------------------------------------------------
# Crea los datasets `viajeros` y `establecimientos` a partir de los archivos
# originales de data_raw y los agrega al paquete.
# Se corre desde la carpeta del proyecto: source("data_raw/proceso_datos.R")

# 1. Viajeros --------------------------------------------------------------------
# El archivo está separado por ";", codificado en latin1, y usa "s/d" para los
# datos faltantes. readr::locale() permite indicar el encoding:
# https://readr.tidyverse.org/reference/locale.html
viajeros_crudo <- readr::read_delim(
  "data_raw/viajeros.csv",
  delim = ";",
  na = "s/d",
  locale = readr::locale(encoding = "latin1"),
  show_col_types = FALSE
)

# Datos faltantes: de abril a septiembre de 2020 (2020-04-01 a 2020-09-01) no
# hay datos de ninguna región, por el cierre de la actividad turística durante
# la pandemia de COVID-19. Quedan como NA.
# Lo revisamos con: dplyr::filter(viajeros_crudo, is.na(Cuyo))

# El archivo tiene una columna por región: lo pasamos a formato largo.
viajeros <- viajeros_crudo |>
  tidyr::pivot_longer(
    cols = -indice_tiempo,
    names_to = "region",
    values_to = "viajeros"
  ) |>
  dplyr::mutate(
    fecha = as.Date(indice_tiempo),
    region = dplyr::case_when(
      region == "CABA" ~ "Ciudad de Buenos Aires",
      TRUE ~ region
    ),
    viajeros = as.integer(viajeros)
  ) |>
  dplyr::select(fecha, region, viajeros)

# 2. Establecimientos ------------------------------------------------------------
establecimientos_crudo <- readr::read_csv(
  "data_raw/establecimientos.csv",
  show_col_types = FALSE
)

# Las regiones vienen en mayúscula y sin tilde ("CORDOBA"): las recodificamos
# para que sean iguales a las del dataset viajeros.
# La tasa de ocupación viene como texto con coma decimal y signo % ("48,7%"):
# readr::parse_number() extrae el número, y con locale(decimal_mark = ",") le
# indicamos que la coma es el separador decimal:
# https://readr.tidyverse.org/reference/parse_number.html
establecimientos <- establecimientos_crudo |>
  dplyr::mutate(
    region = dplyr::case_when(
      region == "BUENOS AIRES" ~ "Buenos Aires",
      region == "CABA" ~ "Ciudad de Buenos Aires",
      region == "CORDOBA" ~ "Córdoba",
      region == "CUYO" ~ "Cuyo",
      region == "LITORAL" ~ "Litoral",
      region == "NORTE" ~ "Norte",
      region == "PATAGONIA" ~ "Patagonia"
    ),
    anio = as.integer(anio),
    cantidad_establecimientos = as.integer(cantidad_establecimientos),
    plazas_disponibles = as.integer(plazas_disponibles),
    tasa_ocupacion = readr::parse_number(
      tasa_ocupacion,
      locale = readr::locale(decimal_mark = ",")
    )
  ) |>
  dplyr::select(
    region,
    anio,
    establecimientos = cantidad_establecimientos,
    plazas = plazas_disponibles,
    tasa_ocupacion
  )

# 3. Agregar los datasets al paquete ---------------------------------------------
usethis::use_data(viajeros, establecimientos, overwrite = TRUE)
