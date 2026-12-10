test_that("devuelve n regiones del año elegido, ordenadas", {
  resultado <- ranking_regiones(establecimientos, anio_elegido = 2025, n = 3)
  expect_equal(nrow(resultado), 3)
  expect_true(all(resultado$anio == 2025))
  expect_true(all(diff(resultado$plazas) <= 0))
})

test_that("ordena según la variable elegida", {
  resultado <- ranking_regiones(establecimientos, variable = "tasa_ocupacion", n = 7)
  expect_s3_class(resultado, "data.frame")
  expect_true(all(diff(resultado$tasa_ocupacion) <= 0))
})

test_that("da error con argumentos incorrectos", {
  expect_error(ranking_regiones("establecimientos"), "data frame")
  expect_error(ranking_regiones(establecimientos, anio_elegido = 1990), "no est")
  expect_error(ranking_regiones(establecimientos, variable = "otra"), "plazas")
  expect_error(ranking_regiones(establecimientos, n = 0), "entre 1 y 7")
})
