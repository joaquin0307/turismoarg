datos_prueba <- data.frame(
  fecha = as.Date(c("2020-01-01", "2020-02-01", "2021-01-01", "2021-02-01")),
  region = c("A", "A", "A", "A"),
  viajeros = c(50, 50, 150, NA)
)

test_that("calcula bien el total y la variación", {
  resultado <- variacion_interanual(datos_prueba)
  expect_equal(resultado$total, c(100, 150))
  expect_equal(resultado$variacion, c(NA, 50))

  proporcion <- variacion_interanual(datos_prueba, como_porcentaje = FALSE)
  expect_equal(proporcion$variacion, c(NA, 0.5))
})

test_that("devuelve las columnas esperadas", {
  resultado <- variacion_interanual(viajeros)
  expect_s3_class(resultado, "data.frame")
  expect_named(resultado, c("region", "anio", "total", "variacion"))
})

test_that("da error con argumentos incorrectos", {
  expect_error(variacion_interanual("viajeros"), "data frame")
  expect_error(variacion_interanual(datos_prueba[, c("fecha", "region")]), "faltan columnas")
  expect_error(variacion_interanual(datos_prueba, como_porcentaje = "si"), "TRUE o FALSE")
})
