
<!-- README.md se genera a partir de README.Rmd. Editar este archivo. -->

# turismoarg

<!-- badges: start -->

[![R-CMD-check](https://github.com/joaquin0307/turismoarg/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/joaquin0307/turismoarg/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

`turismoarg` es un paquete de R para analizar el turismo interno en
Argentina. Incluye dos conjuntos de datos, `viajeros` (viajeros
hospedados por mes y región) y `establecimientos` (oferta hotelera anual
por región), y dos funciones:

| Función | Qué hace |
|----|----|
| `variacion_interanual()` | Calcula la variación de viajeros de cada región respecto del año anterior. |
| `ranking_regiones()` | Ordena las regiones según establecimientos, plazas o tasa de ocupación de un año. |

## Instalación

Se puede instalar la versión en desarrollo desde GitHub:

``` r
# install.packages("devtools")
devtools::install_github("joaquin0307/turismoarg")
```

## Ejemplos rápidos

``` r
library(turismoarg)
```

Variación interanual de los viajeros de cada región (primeras filas):

``` r
head(variacion_interanual(viajeros))
#> # A tibble: 6 × 4
#>   region        anio   total variacion
#>   <chr>        <dbl>   <int>     <dbl>
#> 1 Buenos Aires  2019 6048278     NA   
#> 2 Buenos Aires  2020 1727370    -71.4 
#> 3 Buenos Aires  2021 3683986    113.  
#> 4 Buenos Aires  2022 5806692     57.6 
#> 5 Buenos Aires  2023 6288419      8.30
#> 6 Buenos Aires  2024 5928575     -5.72
```

Las 3 regiones con más plazas disponibles en 2025:

``` r
ranking_regiones(establecimientos, anio_elegido = 2025, variable = "plazas", n = 3)
#> # A tibble: 3 × 5
#>   region        anio establecimientos plazas tasa_ocupacion
#>   <chr>        <int>            <int>  <int>          <dbl>
#> 1 Buenos Aires  2025             3300 144380           46.5
#> 2 Córdoba       2025             2002 112385           51.5
#> 3 Patagonia     2025             2374  91953           54.4
```

Para un ejemplo más completo, ver la viñeta:
`vignette("turismo", package = "turismoarg")`.

## Uso de IA

Parte del código de este paquete se generó con Claude (Anthropic).
Sesión: <https://claude.ai/share/6cb76866-df35-4009-a013-d80d062b36a6>
